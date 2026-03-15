"use strict";
const counters = {};
counters['likes'] = 3;
counters['comments'] = 1;
counters['shares'] = 100;
const mm = { likes: 3, shares: 4, views: 4 };
// dynamic keys at runtime
const priceMap = new Map();
priceMap.set('likes', 3);
const lm = {};
lm['x'] = undefined;
lm['y'] = 3;
