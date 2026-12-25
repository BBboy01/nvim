local env = require('luasnip').get_snip_env()
local s, sn, i, d, fmt, fmta = env.s, env.sn, env.i, env.d, env.fmt, env.fmta

local insert_capitalize = function(args)
  local text = args[1][1]
  local placeholder = text:sub(1, 1):upper() .. text:sub(2)
  return sn(nil, {
    i(1, placeholder),
  })
end

local lazyImport = s(
  {
    trig = 'lazyImport',
    desc = "const Component = lazy(() => import('path'))",
  },
  fmt([[const {name} = lazy(() => import('{path}'))]], {
    name = i(1),
    path = i(2),
  })
)

local useCallback = s(
  {
    trig = 'useCallback',
    desc = 'const name = useCallback(() => {}, [])',
  },
  fmta(
    [[
    const 6cachedFn9 = useCallback(() => {
      6ends9
    }, [])
    ]],
    {
      cachedFn = i(1),
      ends = i(0),
    },
    {
      delimiters = '69',
    }
  )
)

local useContext = s(
  {
    trig = 'useContext',
    desc = 'const value = useContext(context)',
  },
  fmta([[const <value> = useContext(<context>)]], {
    value = i(1),
    context = i(2),
  })
)

local useEffect = s(
  {
    trig = 'useEffect',
    desc = 'useEffect(() => {}, [])',
  },
  fmta(
    [[
    useEffect(() => {
      6ends9
    }, [])
    ]],
    {
      ends = i(0),
    },
    {
      delimiters = '69',
    }
  )
)

local useLayoutEffect = s(
  {
    trig = 'useLayoutEffect',
    desc = 'useLayoutEffect(() => {}, [])',
  },
  fmta(
    [[
    useLayoutEffect(() => {
      6ends9
    }, [])
    ]],
    {
      ends = i(0),
    },
    {
      delimiters = '69',
    }
  )
)

local useMemo = s(
  {
    trig = 'useMemo',
    desc = 'const cachedValue = useMemo(() => {}, [])',
  },
  fmta(
    [[
    const 6cachedValue9 = useMemo(() => {
      6ends9
    }, [])
    ]],
    {
      cachedValue = i(1),
      ends = i(0),
    },
    {
      delimiters = '69',
    }
  )
)

local useReducer = s(
  {
    trig = 'useReducer',
    desc = 'const [state, dispatch] = useReducer(params)',
  },
  fmta(
    [[
    const [<state>, <dispatch>] = useReducer(<params>)
    ]],
    {
      state = i(1),
      dispatch = i(2),
      params = i(3),
    }
  )
)

local useRef = s(
  {
    trig = 'useRef',
    desc = 'const ref = useRef(initialValue)',
  },
  fmta([[const <ref> = useRef(<initialValue>)]], {
    ref = i(1),
    initialValue = i(2),
  })
)

local useState = s(
  {
    trig = 'useState',
    desc = 'const [state, setState] = useState()',
  },
  fmta([[const [<state>, set<State>] = useState(<ends>)]], {
    state = i(1),
    State = d(2, insert_capitalize, 1),
    ends = i(0),
  })
)

return {
  lazyImport,
  useCallback,
  useContext,
  useEffect,
  useLayoutEffect,
  useMemo,
  useReducer,
  useRef,
  useState,
}
