module OptimisticFormHelper
  def optimistic_form_for(record, **options, &block)
    options[:builder] = OptimisticFormBuilder

    options[:html] ||= {}
    options[:html][:data] ||= {}

    options[:html][:data][:controller] = [options[:html][:data][:controller], "optimistic-form"].compact.join(" ")
    options[:html][:data][:action] = [options[:html][:data][:action], "turbo:submit-start->optimistic-form#apply turbo:submit-end->optimistic-form#refresh"].compact.join(" ")

    form_for(record, **options, &block)
  end

  def optimistic_form_with(**options, &block)
    options[:builder] = OptimisticFormBuilder
    form_with(**options, &block)
  end
end
