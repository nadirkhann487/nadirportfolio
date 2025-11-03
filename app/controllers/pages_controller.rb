# frozen_string_literal: true

class PagesController < ApplicationController
  def index
    @skills = Skill.all
    @items = PortfolioItem.all
    @item1 = PortfolioItem.find_by(id: 2)
    @item2 = PortfolioItem.find_by(id: 1)
  end
end
