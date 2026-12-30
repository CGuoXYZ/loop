/// 循环状态
pub type Next(res, st) {
  /// 结束
  Break(res)
  /// 继续
  Continue(st)
}

/// `Break`的快捷函数
pub fn break(res: res) -> Next(res, st) {
  Break(res)
}

/// `Continue`的快捷函数
pub fn continue(st: st) -> Next(res, st) {
  Continue(st)
}

/// `Next`转`Result`
pub fn to_result(next: Next(res, st)) -> Result(res, st) {
  case next {
    Break(ok) -> Ok(ok)
    Continue(err) -> Error(err)
  }
}

/// `Result`转`Next`
pub fn from_result(result: Result(ok, err)) -> Next(ok, err) {
  case result {
    Ok(res) -> Break(res)
    Error(st) -> Continue(st)
  }
}
