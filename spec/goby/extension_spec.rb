# frozen_string_literal: true

require 'goby'

RSpec.describe Array do
  context 'nonempty?' do
    it 'returns true when the array contains elements' do
      expect([1].nonempty?).to be true
      expect(['Hello'].nonempty?).to be true
      expect([false, false].nonempty?).to be true
    end

    it 'returns false when the array contains no elements' do
      expect([].nonempty?).to be false
      expect([].nonempty?).to be false
    end
  end
end

RSpec.describe Integer do
  context 'is positive?' do
    it 'returns true for an integer value that is greater than zero' do
      expect(0.positive?).to be false
      expect(1.positive?).to be true
      expect(-1.positive?).to be false
    end
  end

  context 'is nonpositive?' do
    it 'returns true for an integer value less than or equal to zero' do
      expect(0.nonpositive?).to be true
      expect(1.nonpositive?).to be false
      expect(-1.nonpositive?).to be true
    end
  end

  context 'is negative?' do
    it 'returns true for an integer value less than zero' do
      expect(0.negative?).to be false
      expect(1.negative?).to be false
      expect(-1.negative?).to be true
    end
  end

  context 'is nonnegative?' do
    it 'returns true for an integer value greater than or equal to zero' do
      expect(0.nonnegative?).to be true
      expect(1.nonnegative?).to be true
      expect(-1.nonnegative?).to be false
    end
  end
end

RSpec.describe String do
  context 'positive?' do
    it 'returns true for a positive string' do
      expect('y'.positive?).to be true
      expect('yes'.positive?).to be true
      expect('yeah'.positive?).to be true
      expect('ok'.positive?).to be true
    end

    it 'returns false for a non-positive string' do
      expect('maybe'.positive?).to be false
      expect('whatever'.positive?).to be false
      expect('no'.positive?).to be false
      expect('nah'.positive?).to be false
    end
  end

  context 'negative?' do
    it 'returns true for a negative string' do
      expect('n'.negative?).to be true
      expect('no'.negative?).to be true
      expect('nah'.negative?).to be true
      expect('nope'.negative?).to be true
    end

    it 'returns false for a non-negative string' do
      expect('maybe'.negative?).to be false
      expect('whatever'.negative?).to be false
      expect('sure'.negative?).to be false
      expect('okey dokey'.negative?).to be false
    end
  end
end
