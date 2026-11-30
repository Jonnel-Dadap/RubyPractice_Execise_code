require_relative "app/controllers/projects_controller"

controller = ProjectsController.new

params = {
  name: "Taskora",
  tasks: [
    { title: "Login", description: "Authentication" },
    { title: "Dashboard", description: "Task overview" }
  ]
}

project = controller.create(params)

puts project.name

project.tasks.each do |task|
  puts task.title
end