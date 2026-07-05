const { add, subtract, multiply, divide, power, percentage } = require("../src/calculator");

test("adds two numbers", () => {
  expect(add(2, 3)).toBe(5);
});

test("subtracts two numbers", () => {
  expect(subtract(10, 4)).toBe(6);
});

test("multiplies two numbers", () => {
  expect(multiply(3, 4)).toBe(12);
});

test("divides two numbers", () => {
  expect(divide(10, 2)).toBe(5);
});

test("throws on divide by zero", () => {
  expect(() => divide(5, 0)).toThrow("Cannot divide by zero");
});

test("raises base to power", () => {
  expect(power(2, 10)).toBe(1024);
});

test("calculates percentage", () => {
  expect(percentage(50, 200)).toBe(25);
});

test("throws when percentage total is zero", () => {
  expect(() => percentage(10, 0)).toThrow("Total cannot be zero");
});
