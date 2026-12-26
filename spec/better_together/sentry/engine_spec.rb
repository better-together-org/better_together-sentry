# frozen_string_literal: true

require 'rails_helper'

RSpec.describe BetterTogether::Sentry do
  it 'is bundled into the host app Community Engine boots' do
    expect(Gem.loaded_specs).to include('better_together-sentry')
  end

  it 'declares a version' do
    expect(BetterTogether::Sentry::VERSION).to match(/\A\d+\.\d+\.\d+/)
  end
end
