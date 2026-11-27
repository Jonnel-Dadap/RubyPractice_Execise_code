class Task
  attr_accessor :title, :description

  def initialize(title:, description: nil)
    @title = title
    @description = description
  end
end