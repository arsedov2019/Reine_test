class TrieNode
    attr_accessor :children, :is_word
  
    def initialize
      @children = {}
      @is_word = false
    end
end
  
class Trie
    def initialize(words)
    @root = TrieNode.new
    words.each { |word| insert(word) }
    end

    def insert(word)
    node = @root
    word.each_char do |char|
        node.children[char] ||= TrieNode.new
        node = node.children[char]
    end
    node.is_word = true
    end

    def root
    @root
    end
end
  