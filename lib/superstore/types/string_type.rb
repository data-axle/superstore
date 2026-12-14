module Superstore
  module Types
    class StringType < Base
      def serialize(str)
        return if str.nil?

        unless str.encoding == Encoding::UTF_8
          str.dup.force_encoding('UTF-8')
        else
          str
        end
      end

      def cast_value(value)
        value.to_s
      end
    end
  end
end
