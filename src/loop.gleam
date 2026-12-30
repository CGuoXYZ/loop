import gleam/bool
import gleam/int
import gleam/result

import loop/next.{type Next, Break, Continue}

type Frame(st) {
  Frame(step: Int, state: st)
}

/// 递归执行，直到`Break`返回结果
pub fn run(state: st, f: fn(st) -> Next(res, st)) -> res {
  case f(state) {
    // 返回
    Break(res) -> res
    // 继续
    Continue(st) -> run(st, f)
  }
}

/// 指定递归上限，上限小于等于`0`直接返回，不执行
/// 
/// `Ok`->包含正常返回的结果
/// 
/// `Error`->包含递归上限的状态
pub fn bounded(
  state: st,
  n: Int,
  f: fn(st) -> Next(res, st),
) -> Result(res, st) {
  // 上限小于等于`0`直接返回
  use <- bool.guard(n <= 0, Error(state))
  // 记录当前次数和状态
  use frame <- attempt(Frame(step: 0, state: state))
  // 当前次数大于等于`n`返回
  use <- bool.guard(frame.step >= n, Error(frame.state))
  case f(frame.state) {
    // 返回
    Break(res) -> Break(res)
    // 继续
    Continue(st) -> Continue(Frame(step: frame.step + 1, state: st))
  }
  |> Ok()
}

/// 指定递归次数，次数小于等于`0`直接返回，不执行
pub fn iterate(state: st, n: Int, f: fn(st) -> st) -> st {
  // 次数小于等于`0`直接返回
  use <- bool.guard(n <= 0, state)
  // 执行`n`次
  use state, _ <- int.range(0, n, state)
  f(state)
}

/// 无限递归，不返回结果
pub fn forever(state: st, f: fn(st) -> st) -> Nil {
  f(state) |> forever(f)
}

/// 与`run`函数相同，但可用`Error`提前返回
/// 
/// `Ok`->包含正常返回的结果
/// 
/// `Error`->包含错误返回的错误
pub fn attempt(
  state: st,
  f: fn(st) -> Result(Next(res, st), err),
) -> Result(res, err) {
  // `Error`返回
  use next <- result.try(f(state))
  case next {
    // 返回
    Break(res) -> Ok(res)
    // 继续
    Continue(st) -> attempt(st, f)
  }
}
