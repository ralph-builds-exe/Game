# MIT LICENSE - Copyright (c) Ralph Desir 2026
# Description: Scene Manager Test

PATH_SCENES_SCRIPT = 'Graphics/Scenes.rb'.freeze

module ::Scenes
  def self.reset
    @scene = nil
    @stack = []
    @data  = {}
  end
end

class SceneA
  def initialize(data={})
  end

  def update
  end
end

class SceneB
  def initialize(data={})
  end

  def update
  end
end

class SceneC
  def initialize(data={})
  end

  def update
  end
end

def methods_defined?
  %w(
      update
      goto
      call
      return
      return_data
      clear_return_data
      current
    ).methods_defined? :within => Scenes
end

def methods_kinds?
  # NOTE: Only testing the methods, that don't just return a generic Object.
  Scenes.return_data.hash?       &&
  Scenes.clear_return_data.hash? &&
  Scenes.stack.array?            &&
  Scenes.empty?.bool?
end

def methods_values_stack_goto?
  status_initial = Scenes.empty?
  Scenes.goto SceneA
  status_after_goto = Scenes.empty?

  status_initial && status_after_goto
end

def methods_values_stack_call?
  Scenes.call SceneB
  Scenes.call SceneC

  !Scenes.empty?                    &&
  Scenes.stack.size.eql?(2)         &&
  Scenes.stack.last.kind_of?(SceneB)
end

def methods_values_stack?
  status_goto = methods_values_stack_goto?

  Scenes.reset

  status_call = methods_values_stack_call?

  status_goto && status_call
end

def methods_values_data?
  Scenes.call SceneA

  Scenes.current.kind_of? SceneA
end

def methods_values?
  status_stack = methods_values_stack?

  Scenes.reset

  status_data = methods_values_data?

  status_data && status_stack
end

send_test :found_at => PATH_SCENES_SCRIPT, :within_block => :methods? do
  failure? methods_defined?

  failure? methods_kinds?,  :message => 'Method is the wrong kind!'
  failure? methods_values?, :message => 'Method is the wrong value!'

  PASSING
end

send_test :found_at => PATH_SCENES_SCRIPT, :within_block => :rendering? do
  simulate_main_loop do
    Scenes.update

    break
  end

  PASSING
end
