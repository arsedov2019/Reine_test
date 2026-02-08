# lib/quicksort.rb
# Модуль с реализацией in-place QuickSort для сортировки массивов Transaction по alose_mount
module Quicksort
  def self.sort!(arr)
    quicksort!(arr, 0, arr.size - 1)
  end

  def self.quicksort!(arr, low, high)
    return if low >= high
    pivot_idx = partition(arr, low, high)
    quicksort!(arr, low, pivot_idx - 1)
    quicksort!(arr, pivot_idx + 1, high)
  end

  def self.partition(arr, low, high)
    pivot = arr[high].alose_mount
    i = low
    (low...high).each do |j|
      if arr[j].alose_mount >= pivot
        arr[i], arr[j] = arr[j], arr[i]
        i += 1
      end
    end
    arr[i], arr[high] = arr[high], arr[i]
    i
  end
end
