import gleam/bool
import gleam/int
import gleam/result

/// 递归的状态
pub type Next(st, res) {
  /// 继续
  Continue(state: st)
  /// 退出
  Break(result: res)
}

pub fn run(state: st, f: fn(st) -> Next(st, res)) -> res {
  case f(state) {
    // 继续递归
    Continue(state) -> run(state, f)
    // 退出递归并返回结果
    Break(result) -> result
  }
}

pub fn run_n(state: res, n: Int, f: fn(res) -> res) -> res {
  // 'n'小于等于'0'则返回初始'state'
  use <- bool.guard(n <= 0, state)
  // 递归'n'次获取结果
  use state, _ <- int.range(0, n, state)
  f(state)
}

pub fn try_run(
  state: st,
  f: fn(st) -> Result(Next(st, res), err),
) -> Result(res, err) {
  // 'Ok'继续'Error'返回
  use next <- result.try(f(state))
  case next {
    // 继续递归
    Continue(state) -> try_run(state, f)
    // 退出递归并返回结果
    Break(result) -> Ok(result)
  }
}
