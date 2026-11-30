class Project
  attr_accessor :name, :tasks

  def initialize(name:)
    @name = name
    @tasks = []
  end

  def add_task(task)
    @tasks << task
  end
end