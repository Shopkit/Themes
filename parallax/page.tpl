{% import 'macros.tpl' as generic_macros %}

{% extends 'base.tpl' %}

{% block content %}

	<section class="affected-by-mobile-nav site-content">
		<div class="{{ layout_container }}">

			<div class="row">
				<div class="col-sm-10 col-sm-offset-1 col-md-8 col-md-offset-2">

					<h1 class="margin-bottom" data-animation="fadeInUp" data-delay="0">{{ page.title }}</h1>
					<h2 class="sr-only">{{ page.title }}</h2>

					<div class="well well-default {{ store.theme_options.well_default_shadow }}" data-animation="fadeInUp" data-delay="0.5">
						{{ page.content }}
					</div>

				</div>
			</div>
		</div>
	</section>

{% endblock %}