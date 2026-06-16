function f(a, b) {
  if (b === undefined) {
    return (b) => a + b;
  }
  return a + b;
}

console.log(f(1, 5));  // 6
console.log(f(1)(5));  // 6
