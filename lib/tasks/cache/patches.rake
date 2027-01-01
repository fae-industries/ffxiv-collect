namespace :cache do
  desc 'Cache the list of patches'
  task patches: :environment do
    log('Caching patches')

    patches = [Achievement, Mount, Minion, Hairstyle, Emote, Orchestrion, Frame, Barding, Fashion, Facewear, Outfit, Armoire, Card].flat_map do |model|
      model.distinct.pluck(:patch)
    end

    Redis.current.set('patches', patches.uniq.sort.join(','))
  end
end
