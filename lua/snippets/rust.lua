local env = require('luasnip').get_snip_env()
local s, i, fmta, dl, l = env.s, env.i, env.fmta, env.dl, env.l

local a = s(
  {
    trig = 'a',
    desc = 'assert',
  },
  fmta([[assert!(<ends>)]], {
    ends = i(0),
  })
)

local ae = s(
  {
    trig = 'ae',
    desc = 'assert_eq',
  },
  fmta([[assert_eq!(<left>, <right>)]], {
    left = i(1),
    right = i(2),
  })
)

local bfn = s(
  {
    trig = 'bfn',
    desc = 'bench function',
  },
  fmta(
    [[
    #[bench]
    fn <name>(b: &mut test::Bencher) {
        b.iter(||);<ends>
    }
    ]],
    {
      name = i(1),
      ends = i(0),
    }
  )
)

local closure = s(
  {
    trig = 'closure',
    desc = 'closure',
  },
  fmta([[|<param>| <param_copy>]], {
    param = i(1),
    param_copy = dl(2, l._1, 1),
  })
)

-- TODO: Only in struct
local f = s(
  {
    trig = 'f',
    desc = 'field',
  },
  fmta([[<ident>: <type>]], {
    ident = i(1, 'foo'),
    type = i(2, 'u32'),
  })
)

local fmt = s(
  {
    trig = 'fmt',
    desc = 'format!',
  },
  fmta([[format!(<ends>)]], {
    ends = i(0),
  })
)

local fors = s(
  {
    trig = 'for',
    desc = 'iterate (for ... in ...)',
  },
  fmta(
    [[
    for <var> in <iterable> {
        <ends>
    }
    ]],
    {
      var = i(2),
      iterable = i(1),
      ends = i(0),
    }
  )
)

local fori = s(
  {
    trig = 'fori',
    desc = 'iterate over range (for ... in range)',
  },
  fmta(
    [[
    for <index> in <start>..<stop> {
        <ends>
    }
    ]],
    {
      index = i(3),
      start = i(1, '0'),
      stop = i(2),
      ends = i(0),
    }
  )
)

local ifl = s(
  {
    trig = 'ifl',
    desc = 'if let ... statement',
  },
  fmta(
    [[
    if let <pattern> = <expression> {
        <ends>
    }
    ]],
    {
      pattern = i(2),
      expression = i(1),
      ends = i(0),
    }
  )
)

local ifls = s(
  {
    trig = 'ifl',
    desc = 'if let Some(...) statement',
  },
  fmta(
    [[
    if let Some(<var>) = <expression> {
        <ends>
    }
    ]],
    {
      var = i(2),
      expression = i(1),
      ends = i(0),
    }
  )
)

local impl = s(
  {
    trig = 'impl',
    desc = 'impl Foo {} declaration',
  },
  fmta(
    [[
    impl <name> {
        <ends>
    }
    ]],
    {
      name = i(1),
      ends = i(0),
    }
  )
)

local implt = s(
  {
    trig = 'implt',
    desc = 'impl Foo for Bar {} declaration',
  },
  fmta(
    [[
    impl <trait> for <name> {
        <ends>
    }
    ]],
    {
      trait = i(1),
      name = i(2),
      ends = i(0),
    }
  )
)

local iter = s(
  {
    trig = 'iter',
    desc = 'iterate (for ... in ...)',
  },
  fmta(
    [[
    for <var> in <iterable> {
        <ends>
    }
    ]],
    {
      var = i(2),
      iterable = i(1),
      ends = i(0),
    }
  )
)

local loop = s(
  {
    trig = 'loop',
    desc = 'infinite loop',
  },
  fmta(
    [[
    loop {
        <ends>
    }
    ]],
    {
      ends = i(0),
    }
  )
)

local macro = s(
  {
    trig = 'macro',
    desc = 'macro_rules! declaration',
  },
  fmta(
    [[
    macro_rules! 6name9 {
        (6matcher9) => {6transcriber9};6ends9
    }
    ]],
    {
      name = i(1),
      matcher = i(2),
      transcriber = i(3),
      ends = i(0),
    },
    {
      delimiters = '69',
    }
  )
)

local main = s(
  {
    trig = 'main',
    desc = 'main function',
  },
  fmta(
    [[
    fn main() {
        <ends>
    }
    ]],
    {
      ends = i(0),
    }
  )
)

local p = s(
  {
    trig = 'p',
    desc = 'println!',
  },
  fmta([[println!(<ends>)]], {
    ends = i(0),
  })
)

local pd = s(
  {
    trig = 'pd',
    desc = 'debug eprintln! value',
  },
  fmta([[eprintln!("<expression_copy> = {:?}", <expression>)]], {
    expression = i(1),
    expression_copy = dl(2, l._1, 1),
  })
)

-- TODO: Only in struct
local pf = s(
  {
    trig = 'pf',
    desc = 'pub field',
  },
  fmta([[pub <ident>: <type>]], {
    ident = i(1, 'foo'),
    type = i(2, 'u32'),
  })
)

local ppd = s(
  {
    trig = 'ppd',
    desc = 'debug pretty eprintln! value',
  },
  fmta([[eprintln!("<expression_copy> = {:#?}", <expression>)]], {
    expression = i(1),
    expression_copy = dl(2, l._1, 1),
  })
)

local pr = s(
  {
    trig = 'pr',
    desc = 'print!',
  },
  fmta([[print!(<ends>)]], {
    ends = i(0),
  })
)

local tfn = s(
  {
    trig = 'tfn',
    desc = 'test function',
  },
  fmta(
    [[
    #[test]
    fn <name>() {
        <ends>
    }
    ]],
    {
      name = i(1),
      ends = i(0),
    }
  )
)

local tmod = s(
  {
    trig = 'tmod',
    desc = 'test module',
  },
  fmta(
    [[
    #[cfg(test)]
    mod <name> {
        use super::*;

        <ends>
    }
    ]],
    {
      name = i(1),
      ends = i(0),
    }
  )
)

local whiles = s(
  {
    trig = 'while',
    desc = 'while loop',
  },
  fmta(
    [[
    while <condition> {
        <ends>
    }
    ]],
    {
      condition = i(1),
      ends = i(0),
    }
  )
)

local whilel = s(
  {
    trig = 'whilel',
    desc = 'while let ... loop',
  },
  fmta(
    [[
    while let <pattern> = <expression> {
        <ends>
    }
    ]],
    {
      pattern = i(2),
      expression = i(1),
      ends = i(0),
    }
  )
)

local whilels = s(
  {
    trig = 'whilels',
    desc = 'while let Some(...) loop',
  },
  fmta(
    [[
    while let Some(<var>) = <iterable> {
        <ends>
    }
    ]],
    {
      var = i(2),
      iterable = i(1),
      ends = i(0),
    }
  )
)

local wrt = s(
  {
    trig = 'wrt',
    desc = 'write! to buffer',
  },
  fmta([[write!(<buffer>, "<ends>")]], {
    buffer = i(1),
    ends = i(0),
  })
)

local wrtn = s(
  {
    trig = 'wrtn',
    desc = 'writeln! to buffer',
  },
  fmta([[writeln!(<buffer>, "<ends>")]], {
    buffer = i(1),
    ends = i(0),
  })
)

return {
  -- From IntelliJ
  a,
  ae,
  bfn,
  closure,
  f,
  fmt,
  fors,
  fori,
  ifl,
  ifls,
  impl,
  implt,
  iter,
  loop,
  macro,
  main,
  p,
  pd,
  pf,
  ppd,
  pr,
  tfn,
  tmod,
  whiles,
  whilel,
  whilels,
  wrt,
  wrtn,
}
