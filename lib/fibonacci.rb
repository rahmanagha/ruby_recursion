# Fibonacci method with help of an iterator
def fibs(num)
  return [] if num <= 0
  prev = 0
  curr = 1
  return [prev] if num == 1
  result = [prev, curr]
  return result if num == 2
  (num-2).times do 
    next_fib = prev + curr
    result << next_fib
    prev, curr = curr, next_fib
  end
  result
end

