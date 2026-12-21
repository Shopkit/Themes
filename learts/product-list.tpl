{% from 'macros.tpl' import product_list %}

{% for product in products %}
    <div class="col">
        {{ product_list(store, product) }}
    </div>
{% endfor %}