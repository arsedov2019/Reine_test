# lib/heap.rb
# Класс MinHeap для k-way merge: хранит кортежи [-alose_mount, transaction, file]
class MinHeap
  def initialize
    @heap = []
  end

  def push(item)
    @heap << item
    sift_up(@heap.size - 1)
  end

  def pop
    return if @heap.empty?
    root = @heap.first
    if @heap.size > 1
      @heap[0] = @heap.pop
      sift_down(0)
    else
      @heap.pop
    end
    root
  end

  def empty?
    @heap.empty?
  end

  private

  def sift_up(idx)
    while idx > 0
      parent = (idx - 1) / 2
      break if @heap[parent][0] <= @heap[idx][0]
      @heap[parent], @heap[idx] = @heap[idx], @heap[parent]
      idx = parent
    end
  end

  def sift_down(idx)
    size = @heap.size
    loop do
      l = 2*idx + 1
      r = l + 1
      smallest = idx
      smallest = l if l < size && @heap[l][0] < @heap[smallest][0]
      smallest = r if r < size && @heap[r][0] < @heap[smallest][0]
      break if smallest == idx
      @heap[idx], @heap[smallest] = @heap[smallest], @heap[idx]
      idx = smallest
    end
  end
end
