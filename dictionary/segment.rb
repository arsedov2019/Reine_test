require 'set'

def can_segment?(s, dict)
    dict_set = dict.to_set
    dp = Array.new(s.length + 1, false)
    dp[0] = true
  
    (1..s.length).each do |i|
      (0...i).each do |j|
        if dp[j] && dict_set.include?(s[j...i])
          dp[i] = true
          break
        end
      end
    end
  
    dp[s.length]
  end
  
s = 'дветeысячи'
d = ['две', 'сотни', 'тысячи']
puts can_segment?(s, d)  # => true