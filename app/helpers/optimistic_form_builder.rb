class OptimisticFormBuilder < ActionView::Helpers::FormBuilder
  def optimistic_template(target = nil, template = nil, &)
    optimistic_template = @template.turbo_stream_action_tag :update, target: target, template: template

    if block_given?
      optimistic_template = @template.capture { yield }
    end

    @template.content_tag "template", data: { optimistic_form_target: "template" } do
      optimistic_template
    end
  end

  def optimistic_hidden_field
    attribute_name = options.delete(:attribute_name)
    value = options.delete(:value)

    return if attribute_name.blank? || value.nil?

    hidden_field attribute_name, value: value
  end
end
