class KinsController < ApplicationController
  def index
    @kins = Kin.all
  end
end
