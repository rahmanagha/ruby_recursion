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

def fibs_rec(num)
  return [] if num <= 0
  return [0] if num == 1
  return [0, 1] if num == 2
  previous_sequence = fibs_rec(num - 1)   
  last, second_last = previous_sequence[-1], previous_sequence[-2]
  previous_sequence + [last + second_last]
end
