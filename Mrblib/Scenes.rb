# MIT LICENSE - Copyright (c) Ralph Desir 2026
# Description: A scene manager for scene transition handling.

module ::Scenes
  @scene = nil
  @stack = []
  @data  = {}

  def self.update
    @scene&.before_update if @scene.respond_to? :before_update

    Renderer.refresh

    @scene&.update

    Renderer.draw

    @scene&.after_update if @scene.respond_to? :after_update
  end

  def self.goto(scene, with_this: data={})
    @scene = scene.new with_this
  end

  def self.call(scene, with_this: data={})
    @stack.push @scene

    @scene = scene.new with_this
  end

  def self.return(from: nil, with_this: nil)
    @scene = @stack.pop
    @data  = {from: from, with_this: with_this}
  end

  def self.return_data
    @data.clone
  end

  def self.clear_return_data
    @data.clear
  end

  def self.current
    @scene
  end

  def self.stack
    @stack
  end

  def self.empty?
    @stack.empty?
  end
end
