class Agent
  # This will already be implemented and is not part of this exercise
  def initialize; end

  # This will return the amount (integer) by which the agent wants to increase its bid
  # (i.e. how much they want to add onto their bid as it stands so far)
  # This will already be implemented and is not part of this exercise
  def get_bid_increase; end
end

class Bidding
  def initialize(agents)
    @agents = agents
    @active_agents = Array.new(agents.length, true) # Tracks if agent has withdrawn
    @bids = Array.new(agents.length, 0)              # Tracks current bid per agent
  end

  def run
    loop do
      changed = false

      @agents.each_with_index do |agent, index|
        next unless @active_agents[index]

        current_bid = @bids[index]
        max_bid = highest_bid

        # If agent already at highest bid, skip
        if current_bid == max_bid
          next
        end

        # Agent must at least match the highest bid
        required_increase = max_bid - current_bid
        proposed_increase = agent.get_bid_increase

        if proposed_increase < required_increase
          # Agent can't catch up, so withdraw
          @active_agents[index] = false
          @bids[index] = nil
        else
          # Agent increases their bid
          @bids[index] += proposed_increase
          changed = true if @bids[index] > max_bid
        end
      end

      # End condition: all active agents have equal bids (the max bid)
      break if all_active_bids_equal?
    end
  end

  def highest_bid
    @bids.compact.max || 0
  end

  def all_active_bids_equal?
    active_bids = @bids.each_with_index.map { |b, i| @active_agents[i] ? b : nil }.compact
    active_bids.uniq.length == 1
  end
end
