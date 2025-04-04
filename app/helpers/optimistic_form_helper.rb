module OptimisticFormHelper
  def optimistic_form_for(record, **options, &block)
    options[:builder] = OptimisticFormBuilder

    options[:html][:data] ||= {}
    stimulus_controller = options[:html][:data][:controller]
    options[:html][:data][:controller] = stimulus_controller.blank? ? "optimistic-form" : "#{stimulus_controller} optimistic-form"

    stimulus_action = options[:html][:data][:action]
    options[:html][:data][:action] = stimulus_action.blank? ? "turbo:submit-start->optimistic-form#apply turbo:submit-end->optimistic-form#refresh" : "#{stimulus_action} turbo:submit-start->optimistic-form#apply turbo:submit-end->optimistic-form#refresh"

    form_for(record, **options, &block)
  end

  def optimistic_form_with(**options, &block)
    options[:builder] = OptimisticFormBuilder
    form_with(**options, &block)
  end
end
