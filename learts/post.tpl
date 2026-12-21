{#
Description: Blog post Page
#}

{% import 'macros.tpl' as generic_macros %}

{% extends 'base.tpl' %}

{% block content %}

    <div class="page-title-section section">
        <div class="{{ layout_container }}">
            <div class="row">
                <div class="col">

                    <div class="page-title">
                        <h1 class="title margin-bottom-sm">{{ blog_post.title }}</h1>
                        <ul class="breadcrumb">
                            <li class="breadcrumb-item"><a href="{{ site_url() }}">{{ 'lang.storefront.layout.breadcrumb.home'|t }}</a></li>
                            <li class="breadcrumb-item"><a href="{{ site_url('blog') }}">{{ 'lang.storefront.blog.title'|t }}</a></li>
                            <li class="breadcrumb-item active">{{ blog_post.title }}</li>
                        </ul>
                    </div>

                </div>
            </div>
        </div>
    </div>

    <div class="section section-padding section-padding-top-mobile">
        <div class="{{ layout_container }}">
            <div class="row">

                <div class="col-12">
                    <div class="single-blog">
                        {% if blog_post.image %}
                            <div class="image mb-5">
                                <a href="{{ blog_post.url }}"><img src="{{ assets_url('assets/store/img/no-img.png') }}" data-src="{{ blog_post.image.full }}" alt="{{ blog_post.image.alt ? blog_post.image.alt : blog_post.title|e_attr }}" title="{{ blog_post.title|e_attr }}" class="lazy"></a>
                            </div>
                        {% endif %}
                        <div class="row">
                            <div class="col-xl-9 col-lg-10 col-12 mx-auto">
                                <div class="content">
                                    {% if blog_post.author.name or blog_post.date or blog_post.tags %}
                                        <ul class="meta justify-content-center margin-bottom">
                                            {% if blog_post.author.name %}
                                                <li>{{ 'lang.storefront.blog.post_author'|t([icons('user', 'margin-right-xxs'), site_url('blog?id_author=' ~ blog_post.author.id), blog_post.author.name]) }}</li>
                                            {% endif %}
                                            {% if blog_post.date %}
                                                <li>{{ icons('calendar', 'margin-right-xxs') }}{{ 'lang.storefront.blog.post_date_simple'|t([blog_post.date|format_datetime('long','none')]) }}</li>
                                            {% endif %}
                                            {% if blog_post.tags %}
                                                <li>
                                                    {{ icons('tags', 'margin-right-xxs') }}
                                                    {% for tag in blog_post.tags %}
                                                        <a href="{{ site_url('blog?tag=' ~ tag.handle) }}" class="link-inherit" rel="tag">{{ tag.title }}</a>{% if not loop.last %}, {% endif %}
                                                    {% endfor %}
                                                </li>
                                            {% endif %}
                                        </ul>
                                    {% endif %}

                                    <div class="desc post-content">
                                        {{ blog_post.text }}
                                    </div>
                                </div>
                                <div class="blog-footer row no-gutters justify-content-between align-items-center">
                                    <div class="col-auto ml-auto">
                                        <div class="post-share">
                                            Partilhe este post
                                            <span class="toggle">{{ icons('share-alt') }}</span>
                                            <ul class="social-list">
                                                <li class="hintT-top" data-hint="{{ 'lang.storefront.layout.social.facebook'|t }}"><a target="_blank" href="http://www.facebook.com/sharer.php?u={{ blog_post.url }}" aria-label="{{ 'lang.storefront.layout.social.facebook'|t }}">{{ icons('facebook-f') }}</a></li>
                                                <li class="hintT-top" data-hint="Messenger"><a target="_blank" href="http://www.facebook.com/dialog/send?app_id=229578494202981&link={{ blog_post.url }}&redirect_uri={{ blog_post.url }}" aria-label="{{ 'lang.storefront.layout.social.facebook'|t }}">{{ icons('facebook-messenger') }}</a></li>
                                                <li class="hintT-top" data-hint="Whatsapp"><a target="_blank" href="https://wa.me/?text={{ "#{blog_post.title}: #{blog_post.url}"|url_encode }}" aria-label="{{ 'lang.storefront.layout.social.whatsapp'|t }}">{{ icons('whatsapp') }}</a></li>
                                                <li class="hintT-top" data-hint="{{ 'lang.storefront.layout.social.twitter'|t }}"><a target="_blank" href="https://twitter.com/share?url={{ blog_post.url }}&text={{ character_limiter(description, 100)|url_encode }}" aria-label="{{ 'lang.storefront.layout.social.twitter'|t }}">{{ icons('twitter') }}</a></li>
                                                <li class="hintT-top" data-hint="{{ 'lang.storefront.layout.social.pinterest'|t }}"><a target="_blank" href="https://pinterest.com/pin/create/bookmarklet/?media={{ blog_post.image.full }}&url={{ blog_post.url }}&description={{ blog_post.title|url_encode }}" aria-label="{{ 'lang.storefront.layout.social.pinterest'|t }}">{{ icons('pinterest-p') }}</a></li>
                                            </ul>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                </div>
            </div>
        </div>

    </div>

{% endblock %}