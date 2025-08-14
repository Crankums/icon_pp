class CulturesController < ApplicationController
  def index
    @cultures = Culture.all
  end
end
