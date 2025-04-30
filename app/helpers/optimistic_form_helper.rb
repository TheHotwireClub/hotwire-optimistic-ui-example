module OptimisticFormHelper
  def optimistic_form_for(record, **options, &block)
    options[:builder] = OptimisticFormBuilder

    enrich_form_with_optimistic_options(options)

    form_for(record, **options) do |form|
      concat form.optimistic_hidden_field

      concat capture(form, &block)
    end
  end

  def optimistic_form_with(**options, &block)
    options[:builder] = OptimisticFormBuilder

    enrich_form_with_optimistic_options(options)

    form_with(**options) do |form|
      concat form.optimistic_hidden_field

      concat capture(form, &block)
    end
  end

  private

  def enrich_form_with_optimistic_options(options)
    options[:html] ||= {}
    options[:html][:data] ||= {}

    options[:html][:data][:controller] = [options[:html][:data][:controller], "optimistic-form"].compact.join(" ")
    options[:html][:data][:action] = [options[:html][:data][:action], "turbo:submit-start->optimistic-form#apply turbo:submit-end->optimistic-form#refresh"].compact.join(" ")
  end
end
