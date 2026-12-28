# simple_job_queue.rb
class Job
  attr_accessor :id, :task, :attempts, :max_retries, :status

  def initialize(id:, task:, max_retries: 3)
    @id = id
    @task = task
    @attempts = 0
    @max_retries = max_retries
    @status = :pending
  end

  def fail!
    @attempts += 1
    @status = @attempts >= @max_retries ? :dead : :failed
  end
end

class JobQueue
  attr_reader :jobs, :dead_letter

  def initialize
    @jobs = []
    @dead_letter = []
  end

  def enqueue(job)
    @jobs << job
  end

  def process_all
    @jobs.each do |job|
      begin
        run_task(job)
        job.status = :done
        @jobs.delete(job)
      rescue StandardError
        job.fail!
        if job.status == :dead
          @dead_letter << @jobs.delete(job)
        end
      end
    end
  end

  private

  def run_task(job)
    raise "Invalid task" if job.task.nil? || job.task.empty?
    raise "Temporary error" if job.task == "flaky" && job.attempts < 4

    true
    print "Job #{job.id} completed successfully.\n"
  end
end

# --- Sample run ---
queue = JobQueue.new
queue.enqueue(Job.new(id: 1, task: "send_email"))
queue.enqueue(Job.new(id: 2, task: " process_payment"))
queue.enqueue(Job.new(id: 3, task: "flaky"))
queue.enqueue(Job.new(id: 4, task: "generate_report"))
queue.enqueue(Job.new(id: 5, task: "")) # This will fail immediately

queue.process_all

puts "Jobs left: #{queue.jobs.map(&:id)}"
puts "Dead: #{queue.dead_letter.map(&:id)}"