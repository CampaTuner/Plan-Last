

type NumberDict = { [k: string]: number }
const counters: NumberDict = {}

counters['likes'] = 3
counters['comments'] = 1
counters['shares'] = 100

// records - finite numbers (same)
type Metrices = Record<'likes' | 'views' | 'shares', number> // tight and safer

const mm: Metrices = { likes: 3, shares: 4, views: 4 }

// dynamic keys at runtime
const priceMap = new Map<string, number>()
priceMap.set('likes', 3)


type LooseMap = Record<string, number | undefined>
const lm: LooseMap = {}

lm['x'] = undefined
lm['y'] = 3
