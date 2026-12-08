require 'active_support/inflector'

class ActiveObject
  attr_reader :data

  def initialize(data)
    @data = data
    data.each do |key, value|
      define(key) { value }
      next unless value.is_a?(Array)

      one = key.to_s.singularize
      define("first_#{one}") { value.first }
      define("last_#{one}") { value.last }
      define("average_#{one}") { value.sum * 1.0 / value.count }
      define("min_#{one}") { value.min }
      define("max_#{one}") { value.max }
      define("#{one}_at") { |index| value[index] }
      define("sum_#{key}") { value.sum }
      define("sort_#{key}") { value.sort }
      define("count_#{key}") { value.count }
    end
  end

  private

  # Methods live on the instance, so they never leak to other instances.
  def define(name, &block)
    define_singleton_method(name, &block)
  end
end
