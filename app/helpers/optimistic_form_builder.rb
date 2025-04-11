class OptimisticFormBuilder < ActionView::Helpers::FormBuilder
  def optimistic_template(&)
    @template.content_tag "template", data: { optimistic_form_target: "template" }, &
    # TODO could we come up with a decent default here?
  end
end
