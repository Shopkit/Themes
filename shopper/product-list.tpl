{% from 'macros.tpl' import product_list %}

{% set col_mapping = {
    1 : 'span12',
    2 : 'span6',
    3 : 'span4',
    4 : 'span3'
} %}

{% set row_col = col_mapping[products_per_row] is defined ? col_mapping[products_per_row] : col_mapping[3] %}

<div class="products {{ css_class_wrapper }}">
	<div class="row-fluid">
		{% for product in products %}
			<div class="{{ row_col }}">
				{{ product_list(product) }}
			</div>
		{% else %}
			<div class="span9">
				<h4 class="margin-bottom-lg margin-top-0 text-gray light">{{ 'lang.storefront.product_list.no_products'|t }}</h4>
			</div>
		{% endfor %}
	</div>
</div