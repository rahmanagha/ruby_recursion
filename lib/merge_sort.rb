def merge_arrays(arr1, arr2, result = [])
  return result if arr1.empty? && arr2.empty?
  unless arr1.empty? || arr2.empty?
    if arr1[0] < arr2[0]
      result << arr1.shift
    else
      result << arr2.shift
    end
  end
  if arr1.empty?
    result.push(*arr2)
    arr2 = []
  end
  if arr2.empty?
    result.push(*arr1)
    arr1 = []
  end
  merge_arrays(arr1, arr2, result)
end

def merge_sort(arr)
  length = arr.length
  return arr if length <= 1
  left_arr = arr[0...length/2]
  right_arr = arr[length/2...length]
  sorted_left = merge_sort(left_arr)
  sorted_right = merge_sort(right_arr)
  merge_arrays(sorted_left, sorted_right)
end
