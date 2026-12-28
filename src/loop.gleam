/// 递归的状态
pub type Next(st, res) {
  /// 继续
  Continue(state: st)
  /// 退出
  Break(result: res)
}

pub fn run(state: st, f: fn(st) -> Next(st, res)) -> res {
  // 执行函数递归
  case f(state) {
    // 继续递归
    Continue(state) -> run(state, f)
    // 退出递归并返回结果
    Break(result) -> result
  }
}
