{#
Description: About page
#}

{% import 'macros.tpl' as generic_macros %}

{% extends 'base.tpl' %}

{% block content %}

	{% set social_on_page_about = store.theme_options.social_on_page_about == 'show' ? 'hidden' : 'show' %}

	<section class="affected-by-mobile-nav site-content">

		<div class="{{ layout_container }}">

			<h1 data-animation="fadeIn" data-delay="0">{{ store.page.about.title }}</h1>
			<h2 class="sr-only">{{ store.page.about.title }}</h2>

			<div class="row">

				<div class="col-md-{{ social_on_page_about == 'show' ? '7' : '12' }}">
					<div class="page-content" data-animation="fadeIn" data-delay="0.5">
						{{ store.page.about.content }}
					</div>
				</div>

				<div class="col-sm-4 col-sm-offset-1 {{ social_on_page_about }}">

					{% if store.description %}
						<p class="lead">{{ store.description }}</p>
						<hr>
					{% endif %}

					{% if apps.facebook_page %}
						<div class="fb-page" data-href="{{ apps.facebook_page.facebook_url }}" data-small-header="true" data-adapt-container-width="true" data-hide-cover="false" data-show-facepile="true"><blockquote cite="{{ apps.facebook_page.facebook_url }}" class="fb-xfbml-parse-ignore"><a href="{{ apps.facebook_page.facebook_url }}">{{ 'lang.storefront.layout.social.facebook'|t }}</a></blockquote></div>
						<hr>
					{% endif %}

					<div data-animation="fadeInUp" data-delay="1">
						{% if store.facebook %}
							<p>
								<a href="{{ store.facebook }}" class="link-neutral" target="_blank">
									<span class="fa-stack fa-lg">
										{{ icons('circle', 'fa-stack-2x') }}
										{{ icons('facebook-f', 'fa-stack-1x fa-inverse') }}
									</span>
									{{ 'lang.storefront.layout.social.facebook'|t }}
								</a>
							</p>
						{% endif %}

						{% if store.twitter %}
							<p>
								<a href="{{ store.twitter }}" class="link-neutral" target="_blank">
									<span class="fa-stack fa-lg">
										{{ icons('circle', 'fa-stack-2x') }}
										{{ icons('twitter', 'fa-stack-1x fa-inverse') }}
									</span>
									{{ 'lang.storefront.layout.social.twitter'|t }}
								</a>
							</p>
						{% endif %}

						{% if store.instagram %}
							<p>
								<a href="{{ store.instagram }}" class="link-neutral" target="_blank">
									<span class="fa-stack fa-lg">
										{{ icons('circle', 'fa-stack-2x') }}
										{{ icons('instagram', 'fa-stack-1x fa-inverse') }}
									</span>
									{{ 'lang.storefront.layout.social.instagram'|t }}
								</a>
							</p>
						{% endif %}

						{% if store.pinterest %}
							<p>
								<a href="{{ store.pinterest }}" class="link-neutral" target="_blank">
									<span class="fa-stack fa-lg">
										{{ icons('circle', 'fa-stack-2x') }}
										{{ icons('pinterest', 'fa-stack-1x fa-inverse') }}
									</span>
									{{ 'lang.storefront.layout.social.pinterest'|t }}
								</a>
							</p>
						{% endif %}

						{% if store.youtube %}
							<p>
								<a href="{{ store.youtube }}" class="link-neutral" target="_blank">
									<span class="fa-stack fa-lg">
										{{ icons('circle', 'fa-stack-2x') }}
										{{ icons('youtube', 'fa-stack-1x fa-inverse') }}
									</span>
									{{ 'lang.storefront.layout.social.youtube'|t }}
								</a>
							</p>
						{% endif %}

						{% if store.linkedin %}
							<p>
								<a href="{{ store.linkedin }}" class="link-neutral" target="_blank">
									<span class="fa-stack fa-lg">
										{{ icons('circle', 'fa-stack-2x') }}
										{{ icons('linkedin-square', 'fa-stack-1x fa-inverse') }}
									</span>
									{{ 'lang.storefront.layout.social.linkedin'|t }}
								</a>
							</p>
						{% endif %}

						{% if store.tiktok %}
							<p>
								<a href="{{ store.tiktok }}" class="link-neutral" target="_blank">
									<span class="fa-stack fa-lg">
										{{ icons('circle', 'fa-stack-2x') }}
										{{ icons('tiktok', 'fa-stack-1x fa-inverse') }}
									</span>
									{{ 'lang.storefront.layout.social.tiktok'|t }}
								</a>
							</p>
						{% endif %}

						<p>
							<a href="{{ site_url('rss') }}" class="link-neutral" target="_blank" title="{{ 'lang.storefront.layout.social.rss'|t }}">
								<span class="fa-stack fa-lg">
									{{ icons('circle', 'fa-stack-2x') }}
									{{ icons('rss', 'fa-stack-1x fa-inverse') }}
								</span>
								{{ 'lang.storefront.layout.social.rss'|t }}
							</a>
						</p>
					</div>

				</div>

			</div>
		</div>
	</section>

{% endblock %}
