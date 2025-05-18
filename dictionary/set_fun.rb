require 'set'
require_relative 'trie_word_break'

def can_segment?(s, dict)
  trie = Trie.new(dict)
  visited = Set.new
  queue = [0]

  while !queue.empty?
    start = queue.shift
    next if visited.include?(start)
    node = trie.root

    (start...s.length).each do |i|
      char = s[i]
      break unless node.children[char]
      node = node.children[char]

      if node.is_word
        return true if i + 1 == s.length
        queue << i + 1
      end
    end

    visited << start
  end

  false
end

if __FILE__ == $0
  s = 'двесlотни'
  dict = ['две', 'сотни', 'тысячи']

  result = can_segment?(s, dict)
  puts "Разбиение строки возможно? → #{result}"
end
