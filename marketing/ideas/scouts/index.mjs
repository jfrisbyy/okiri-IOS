// Scout registry. Each scout: { name, network: bool, find(ctx) -> finds[] }.
import viral from "./viral.mjs";
import news from "./news.mjs";
import discover from "./discover.mjs";
import dubs from "./dubs.mjs";
import sports from "./sports.mjs";
import pronunciation from "./pronunciation.mjs";
import frequency from "./frequency.mjs";
import calendar from "./calendar.mjs";
import comments from "./comments.mjs";
import rhymes from "./rhymes.mjs";

export const SCOUT_REGISTRY = { viral, news, discover, dubs, sports, pronunciation, frequency, calendar, comments, rhymes };
