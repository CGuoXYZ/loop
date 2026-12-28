/// 递归的状态
pub type Next(v) {
  /// 继续
  Continue(state: v)
  /// 退出
  Break(result: v)
}
