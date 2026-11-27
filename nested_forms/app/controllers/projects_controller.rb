require_relative "../models/project"
require_relative "../models/task"

class ProjectsController
  def create(params)
    project = Project.new(name: params[:name])

    params[:tasks].each do |task_params|
      task = Task.new(
        title: task_params[:title],
        description: task_params[:description]
      )

      project.add_task(task)
    end

    project
  end
end