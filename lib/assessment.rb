# frozen_string_literal: true

class Assessment
  class << self

    def compare(str1, str2)
      return false if str1.nil? || str2.nil?
  
      str1.downcase == str2.downcase
    end

    def anagram?(str1, str2)
      return false if str1.nil? || str2.nil?

      str1_clean = str1.downcase
      str2_clean = str2.downcase
      
      return false if str1_clean.length != str2_clean.length

      str1_clean.chars.sort == str2_clean.chars.sort
    end

    def hash_keys(hash = {})
      hash.keys.map(&:to_s).sort_by(&:length)
    end

    def product(values)
      return 0 if values.nil?

      values.reduce(1, :*)
    end

    def domino_tiles
      (0..6).flat_map do |first|
        (first..6).map { |second| [first, second] }
      end
    end

  end
end
