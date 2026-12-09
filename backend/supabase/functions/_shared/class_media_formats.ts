// Shallow container checks before the school processor decodes and re-encodes the media.
const text = new TextDecoder("ascii");
const PNG_SIGNATURE = [137, 80, 78, 71, 13, 10, 26, 10];
const PNG_DERIVATIVE_CHUNKS = new Set(["IHDR", "PLTE", "IDAT", "IEND", "tRNS", "sRGB"]);
const MP4_BRANDS = new Set(["isom", "iso2", "mp41", "mp42", "avc1"]);
const MP4_DERIVATIVE_BOXES = new Set(["ftyp", "free", "moov", "mdat"]);
const MP4_METADATA_BOXES = new Set(["udta", "meta", "uuid", "©xyz", "loci"]);
const MP4_CONTAINERS = new Set(["moov", "trak", "mdia", "minf", "stbl", "edts", "dinf"]);

export function classMediaPng(bytes: Uint8Array, derivative = false): boolean {
  if (!PNG_SIGNATURE.every((byte, i) => bytes[i] === byte)) return false;
  const view = new DataView(bytes.buffer, bytes.byteOffset, bytes.byteLength);
  let hasData = false;
  for (let offset = PNG_SIGNATURE.length; offset + 12 <= bytes.length;) {
    const length = view.getUint32(offset);
    const type = text.decode(bytes.subarray(offset + 4, offset + 8));
    const next = offset + length + 12;
    if (next > bytes.length || !/^[A-Za-z]{4}$/.test(type)) return false;
    if (derivative && !PNG_DERIVATIVE_CHUNKS.has(type)) return false;
    if (offset === PNG_SIGNATURE.length) {
      if (type !== "IHDR" || length !== 13) return false;
      const width = view.getUint32(offset + 8);
      const height = view.getUint32(offset + 12);
      if (!width || !height || width > 4_096 || height > 4_096) return false;
    } else if (type === "IHDR") return false;
    if (type === "IDAT" && length > 0) hasData = true;
    if (type === "IEND") return hasData && length === 0 && next === bytes.length;
    offset = next;
  }
  return false;
}

interface Box {
  type: string;
  start: number;
  end: number;
}

function readBoxes(bytes: Uint8Array, view: DataView, start: number, end: number): Box[] | null {
  const boxes: Box[] = [];
  for (let offset = start; offset < end;) {
    if (offset + 8 > end || boxes.length >= 1_024) return null;
    const size = view.getUint32(offset);
    if (size < 8 || offset + size > end) return null;
    boxes.push({ type: text.decode(bytes.subarray(offset + 4, offset + 8)), start: offset + 8, end: offset + size });
    offset += size;
  }
  return boxes;
}

function hasMetadata(bytes: Uint8Array, view: DataView, boxes: Box[], depth = 0): boolean {
  if (depth > 8) return true;
  for (const box of boxes) {
    if (MP4_METADATA_BOXES.has(box.type)) return true;
    if (MP4_CONTAINERS.has(box.type)) {
      const children = readBoxes(bytes, view, box.start, box.end);
      if (!children || hasMetadata(bytes, view, children, depth + 1)) return true;
    }
  }
  return false;
}

function hasVideoHandler(bytes: Uint8Array, view: DataView, track: Box): boolean {
  const media = readBoxes(bytes, view, track.start, track.end)?.find(({ type }) => type === "mdia");
  if (!media) return false;
  const handler = readBoxes(bytes, view, media.start, media.end)?.find(({ type }) => type === "hdlr");
  return !!handler && handler.start + 12 <= handler.end && text.decode(bytes.subarray(handler.start + 8, handler.start + 12)) === "vide";
}

export function classMediaMp4Duration(bytes: Uint8Array, derivative = false): number | null {
  const view = new DataView(bytes.buffer, bytes.byteOffset, bytes.byteLength);
  const boxes = readBoxes(bytes, view, 0, bytes.length);
  const ftyp = boxes?.[0];
  if (!boxes || ftyp?.type !== "ftyp" || ftyp.end - ftyp.start < 8) return null;
  if (!MP4_BRANDS.has(text.decode(bytes.subarray(ftyp.start, ftyp.start + 4)))) return null;
  if (
    derivative && (boxes.some(({ type, start, end }) => !MP4_DERIVATIVE_BOXES.has(type) || (type === "free" && start !== end)) ||
      hasMetadata(bytes, view, boxes))
  ) return null;
  const movie = boxes.find(({ type }) => type === "moov");
  if (!movie || !boxes.some(({ type, start, end }) => type === "mdat" && end > start)) return null;
  const children = readBoxes(bytes, view, movie.start, movie.end);
  const header = children?.find(({ type }) => type === "mvhd");
  if (!header || !children?.some((box) => box.type === "trak" && hasVideoHandler(bytes, view, box))) return null;
  const version = bytes[header.start];
  const clock = header.start + (version === 0 ? 12 : 20);
  if ((version !== 0 && version !== 1) || clock + (version === 0 ? 8 : 12) > header.end) return null;
  const timescale = view.getUint32(clock);
  const ticks = version === 0 ? view.getUint32(clock + 4) : Number(view.getBigUint64(clock + 4));
  const ms = Math.ceil(ticks * 1_000 / timescale);
  return timescale > 0 && Number.isSafeInteger(ms) && ms > 0 ? ms : null;
}
