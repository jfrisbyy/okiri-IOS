// Streaming ZIP (stored entries). The central directory retains only one small record per file.
export interface ClassExportZipEntry {
  name: string;
  bytes: AsyncIterable<Uint8Array>;
}

const encoder = new TextEncoder();
const MAX_U32 = 0xffffffff;
const FLAGS = 0x0808; // UTF-8 names and sizes supplied after each entry's bytes.
const CRC_TABLE = Uint32Array.from({ length: 256 }, (_, value) => {
  for (let bit = 0; bit < 8; bit++) value = (value >>> 1) ^ (value & 1 ? 0xedb88320 : 0);
  return value;
});

function header(length: number, signature: number): DataView {
  const view = new DataView(new ArrayBuffer(length));
  view.setUint32(0, signature, true);
  return view;
}

export async function* classExportZip(entries: AsyncIterable<ClassExportZipEntry>): AsyncGenerator<Uint8Array> {
  const directory: Uint8Array[] = [];
  const names = new Set<string>();
  let directorySize = 0;
  let offset = 0;
  for await (const entry of entries) {
    const name = encoder.encode(entry.name);
    if (name.length > 0xffff || directory.length >= 0xfffe || names.has(entry.name)) {
      throw new Error("invalid ZIP entry");
    }
    names.add(entry.name);
    const local = header(30, 0x04034b50);
    local.setUint16(4, 20, true);
    local.setUint16(6, FLAGS, true);
    local.setUint16(12, 33, true); // DOS 1980-01-01.
    local.setUint16(26, name.length, true);
    yield new Uint8Array(local.buffer);
    yield name;

    let size = 0;
    let crc = 0xffffffff;
    for await (const chunk of entry.bytes) {
      size += chunk.byteLength;
      if (offset + size + 46 + name.length >= MAX_U32) throw new Error("ZIP size limit");
      for (const byte of chunk) crc = (crc >>> 8) ^ CRC_TABLE[(crc ^ byte) & 0xff];
      yield chunk;
    }
    crc = (crc ^ 0xffffffff) >>> 0;
    const descriptor = header(16, 0x08074b50);
    descriptor.setUint32(4, crc, true);
    descriptor.setUint32(8, size, true);
    descriptor.setUint32(12, size, true);
    yield new Uint8Array(descriptor.buffer);

    const central = header(46 + name.length, 0x02014b50);
    central.setUint16(4, 20, true);
    central.setUint16(6, 20, true);
    central.setUint16(8, FLAGS, true);
    central.setUint16(14, 33, true);
    central.setUint32(16, crc, true);
    central.setUint32(20, size, true);
    central.setUint32(24, size, true);
    central.setUint16(28, name.length, true);
    central.setUint32(42, offset, true);
    const record = new Uint8Array(central.buffer);
    record.set(name, 46);
    directory.push(record);
    directorySize += record.byteLength;
    offset += 46 + name.length + size;
    if (offset + directorySize + 22 >= MAX_U32) throw new Error("ZIP size limit");
  }

  for (const record of directory) yield record;
  const end = header(22, 0x06054b50);
  end.setUint16(8, directory.length, true);
  end.setUint16(10, directory.length, true);
  end.setUint32(12, directorySize, true);
  end.setUint32(16, offset, true);
  yield new Uint8Array(end.buffer);
}
