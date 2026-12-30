import gleam/bool
import gleam/int
import gleam/result

import loop/next.{type Next, Break, Continue}

type Frame(st) {
  Frame(count: Int, state: st)
}

/// 继续递归`Continue`
/// 
/// 结束递归返回结果`Break`
pub fn run(state: st, f: fn(st) -> Next(res, st)) -> res {
  case f(state) {
    // 返回
    Break(res) -> res
    // 继续
    Continue(st) -> run(st, f)
  }
}

/// 指定递归的次数上限，执行到指定次数直接返回
/// 
/// 次数小于等于`0`直接返回，不执行函数
/// 
/// 继续递归`Continue`
/// 
/// 结束递归返回结果`Break`
pub fn bounded(
  state: st,
  n: Int,
  f: fn(st) -> Next(res, st),
) -> Result(res, st) {
  // 次数小于等于`0`直接返回
  use <- bool.guard(n <= 0, Error(state))
  // 记录当前次数和状态
  use frame <- attempt(Frame(count: 0, state: state))
  // 当前次数大于等于`n`返回`Error`
  use <- bool.guard(frame.count >= n, Error(frame.state))
  case f(frame.state) {
    // 返回
    Break(res) -> Break(res)
    // 继续
    Continue(st) -> Continue(Frame(count: frame.count + 1, state: st))
  }
  |> Ok()
}

/// 指定递归的次数，执行到指定次数返回
/// 
/// 次数小于等于`0`直接返回，不执行函数
pub fn iterate(state: st, n: Int, f: fn(st) -> st) -> st {
  // 次数小于等于`0`直接返回
  use <- bool.guard(n <= 0, state)
  // 执行`n`次
  use state, _ <- int.range(0, n, state)
  f(state)
}

/// 无限递归
pub fn forever(state: st, f: fn(st) -> st) -> Nil {
  f(state) |> forever(f)
}

/// 继续递归`Continue`|`Ok`
/// 
/// 结束递归返回结果`Break`|`Error`
/// 
/// 可以失败的递归
pub fn attempt(
  state: st,
  f: fn(st) -> Result(Next(res, st), err),
) -> Result(res, err) {
  // `Ok`继续`Error`返回
  use next <- result.try(f(state))
  case next {
    // 返回
    Break(res) -> Ok(res)
    // 继续
    Continue(st) -> attempt(st, f)
  }
}
