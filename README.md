# loop
递归运行匿名函数，填补`Gleam`的一个痛点

# Example
```gleam
import loop
import loop/next.{type Next}

pub fn main() {
  assert len([1, 2, 3, 4, 5]) == 5
}

fn len(l: List(v)) -> Int {
  use p <- run(#(l, 0))
  let #(l, acc) = p
  case l {
    [] -> next.break(acc)
    [_, ..l] -> next.continue(#(l, acc + 1))
  }
}
```
