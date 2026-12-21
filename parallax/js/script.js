$(document).ready(function() {

	var lazyLoadInstance = new LazyLoad();

	var options = {
		format: "YYYY-MM-DD",
		locale: "pt",
		useCurrent: false,
		icons: {
			time: "fa fa-clock-o",
			date: "fa fa-calendar",
			up: "fa fa-arrow-up",
			down: "fa fa-arrow-down",
			previous: 'fa fa-chevron-left',
			next: 'fa fa-chevron-right',
		},
	};

	$('input[data-datepicker]').datetimepicker(options);

	//Run only on non-touch devices
	if (!Modernizr.touch && theme_options.show_animation_effect == 'show') {
		if (!bowser.msie) {
			$.stellar({
				horizontalScrolling: false,
				verticalScrolling: true,
				horizontalOffset: 0,
				verticalOffset: 0,
				responsive: true
			});
		}

		$('[data-animation]').waypoint({
			triggerOnce: true,
			offset: '85%',
			handler: function() {

				var ele = $(this);
				var fx = ele.data('animation');
				var delay = ele.data('delay');

				setTimeout(function() {
					ele.addClass('animated ' + fx);
				}, delay * 1000);
			}
		});

		$('.product[data-animation="fadeInUp"], .category[data-animation="fadeInUp"], .brand[data-animation="fadeInUp"]').on('mouseover', function(){
			if ($(this).hasClass('animated')) {
				$(this).removeClass('fadeInUp').css('opacity', '1');
			}
		});
	}

	$('.secondary-nav-inner.collapse').on('show.bs.collapse', function() {
		if ($(this).children().hasClass('priority-nav') == false) {
			priority_nav();
		}
	});

	if ($('body').hasClass('page-home') == false) {
		priority_nav();
	}

	if (!$('.site-nav').hasClass('fixed-header')) {
		priority_nav();
	}

	if (!Modernizr.input.placeholder) {
		$('input, textarea').placeholder();
	}

	$('[data-toggle=tooltip]').tooltip();
	//$('[data-toggle=modal]').modal();

	$('.image-link').magnificPopup({
		type: 'image',
		removalDelay: 300,
		mainClass: 'mfp-fade',
		gallery: {
			enabled: true
		},
		callbacks: {
			elementParse: function (item) {
				var $el = $(item.el);
				var video_url = $el.data('video-url');
				var video_alt = $el.data('video-alt');

				if (!video_url) {
					item.type = 'image';
					item.src  = $el.attr('href');
					return;
				}

				var is_video = /\.(mp4|mov|avi|wmv|flv|webm|mkv|ogv|ogg)(\?.*)?$/i.test(video_url);

				if (is_video) {
					item.type = 'inline';
					item.src  = `
						<div class="mfp-video-wrap">
							<video controls autoplay playsinline webkit-playsinline preload="auto" style="width:100%;height:auto" aria-label="${video_alt}">
								<source src="${video_url}">
								${video_alt}
							</video>
						</div>
					`;
				} else {
					item.type = 'image';
					item.src  = video_url;
				}
			},
			close: function () {
				$('.mfp-content video').each(function(){
					this.pause && this.pause();
					this.src = this.src;
				});
			},
			change: function () {
				$('.mfp-content video').each(function(){
					this.pause && this.pause();
				});
			}
		}
	});

	$('.slideshow-link').magnificPopup({
		type: 'image',
		removalDelay: 300,
		mainClass: 'mfp-fade',
		gallery: {
			enabled: true
		}
	});

	$('.video-link').magnificPopup({
		disableOn: 700,
		type: 'iframe',
		iframe: {
			patterns: {
				youtube: {
					index: 'youtu',
					id: function(url){
						var _regExp = /https?:\/\/(?:[0-9A-Z-]+\.)?(?:youtu\.be\/|youtube(?:-nocookie)?\.com\S*?[^\w\s-])([\w-]{11})(?=[^\w-]|$)(?![?=&+%\w.-]*(?:['"][^<>]*>|<\/a>))[?=&+%\w.-]*/ig;
						return url.replace(_regExp,'$1');
					},
					src: 'https://www.youtube.com/embed/%id%'
				}
			}
		},

		mainClass: 'mfp-fade',
		removalDelay: 300,
		preloader: false,
		fixedContentPos: false
	});

	$('.popup-link').magnificPopup({
		type: 'inline',
		preloader: false,
		removalDelay: 300,
		mainClass: 'mfp-fade',
		callbacks: {
			elementParse: function(item) {
				$('.fb-comments').attr('data-width', $(this).parent().width());
				FB.XFBML.parse();
			}
		}
	});

	$('#fb-comments-modal').on('shown.bs.modal', function(e) {
		$('.fb-comments').each(function() {
			$(this).attr('data-width', $(this).parent().width());
			FB.XFBML.parse(document.getElementById('fb-comments-modal'));
		});
	});

	var media_query = window.matchMedia('(max-width: 767px)');
	media_query.addEventListener('change', function(e) {
		handle_breakpoint_change(e, theme_options);
	});
	handle_breakpoint_change(media_query, theme_options);

	$('.page-home .slideshow-home, .page-home .slideshow-mobile').waypoint(function(direction) {

		if (direction == 'down') {
			$('.site-nav.fixed-header .secondary-nav .secondary-nav-inner').collapse('show');
		} else {
			$('.site-nav.fixed-header .secondary-nav .secondary-nav-inner').collapse('hide');
		}

	}, { offset: '-75%' });

	$('.btn-mobile-nav').click(function() {
		toggle_mobile_nav();
		return false;
	});

	$('.btn-cart, .btn-close-cart-nav, .btn-close-cart').click(function() {
		toggle_side_cart();
		return false;
	});

	$('.cart-nav').bind('clickoutside', function() {
		if ($('html').hasClass('cart-site-nav-opened')) {
			toggle_side_cart();
		}
	});

	$('.mobile-site-nav').bind('clickoutside', function() {
		if ($('html').hasClass('mobile-site-nav-opened')) {
			toggle_mobile_nav();
		}
	});

	$('.secondary-nav .dropdown-menu li.active').parents('li.dropdown').addClass('active');

	$('.subdropdown > a[href="#"]').on('click', function(e) {
		e.preventDefault();
		e.stopPropagation();
		var target = e.currentTarget.parentNode;
		if ($(target).hasClass('open')) {
			$(target).removeClass('open');
		} else {
			$('ul.navbar-nav > .dropdown:hover > .dropdown-menu').find('.subdropdown.open').removeClass('open');
			$(target).addClass('open');
		}
	});

	$('.mobile-site-nav').find('.dropdown-submenu.in').parent().closest('ul').addClass('in').attr('aria-expanded', 'true');

	$(document).on('click', '.secondary-nav .dropdown.active > a, .secondary-nav button.priority-nav__dropdown-toggle', function(e) {
		e.preventDefault();
		$('+ ul', this).find('.dropdown-submenu .active').parent().closest('.subdropdown').addClass('open');
	});

	// Align dropdown-menus
	(function () {
		var menus = $('.secondary-nav-inner > div > ul > li.dropdown');
		menus.each(function(index, el) {
			var _this = $(this);
			var dropdown = $('.dropdown-menu', this);
			var h_offset = _this.offset().left;
			var align_right = ($(document).width()-h_offset)<h_offset;
			align_right ? dropdown.addClass('dropdown-menu-right') : false;
		});
	})();

	if ($('.notification').length) {
		$('.notification').each(function(i) {
			var _this = $(this);

			setTimeout(function() {
				_this.removeClass('visible');
			}, 7500);

			setTimeout(function() {
				_this.addClass('visible');
			}, 1500);
		});
	}

	//Cart / Shopkit functions

	check_shipping($('input[name="pagamento"]:checked'));

	$('input[name="pagamento"]').change(function() {
		check_shipping($(this));
	});

	$('form').submit(function() {
		$('body').css({ 'cursor': 'wait' });
		$(this).find('input[type=submit], button').attr('disabled', 'true');
	});

	//Event on change
	$(document).on('change', '.select-product-options', function() {
		$(this).addClass('product-option-changed');
		product_options(product);
	});

	//price on request button
	$('a.price-on-request').on('click', function() {

		var options = " - ";

		$('select.select-product-options').each(function(index, el) {
			options = options + $(this).children('option:selected').data('title') + " / ";
		});

		$(this).prop('href', $(this).prop('href') + options.slice(0, -3) + '#contact-form');
	});

	//Billing / Delivery data
	$(document).on('change', '#billing_info_same_delivery', function(event) {
		var _this = $(this);
		var target = _this.data('target');
		$(target).toggleClass('hidden');
	});

	$(document).on('blur', 'input[name$=zip_code]', function(e) {
		set_country_by_postal_code($(this));
	});

	$('.payment-methods .list-radio-block.list-group-item-active').find('select#pick_up_location').prop('required', true);

	$('.shipping-methods .list-radio-block').on('click', function(e) {
		var _this = $(this);
		$('.shipping-methods .list-radio-block').removeClass('list-group-item-active').find('input').prop('checked', false);
		$('select', _this).length ? $('select', _this).prop('disabled', false) : $('.shipping-methods .list-radio-block:not(.list-group-item-active)').find('select').prop('disabled', true);
		_this.addClass('list-group-item-active').find('input').prop('checked', true).trigger('change');
	});

	$('.payment-methods .list-radio-block').on('click', function(e) {
		var _this = $(this);
		$('.payment-methods .list-radio-block').removeClass('list-group-item-active').find('input').prop('checked', false);
		_this.addClass('list-group-item-active').find('input').prop('checked', true).trigger('change');
		$('#pick_up_location', _this).length ? $('#pick_up_location', _this).prop('required', true) : $('.payment-methods').find('#pick_up_location').prop('required', false);
	});

	$('.intl-validate').intlTelInput({
		initialCountry: 'pt',
		preferredCountries: ['pt','es','fr','ch','br','gb','de','lu','be','it','us'],
		utilsScript: 'https://cdn-shopkit.com/js/intl-tel-input-17.0.8/build/js/utils.js'
	});

	$(document).on('keyup blur focus', '.intl-validate', function(event) {
		var _this = $(this);
		var e164 = event.type == 'focusout' ? true : false;
		validate_phone_intl_input(_this, e164);
	});

	$(document).on('change', '#delivery_country, #billing_country', function(event) {
		var _this = $(this);
		var type = _this.attr('id').split('_')[0];
		var phone_input = $('#'+ type +'_phone');
		var country = _this.find('option:selected').attr('value');

		if (country == 'PTA' || country == 'PTM') {
			country = 'PRT';
		}

		if (!phone_input.val()) {
			phone_input.intlTelInput('setCountry', getKeyByValue(countries_alpha_2, country));
		}
	});

	$('.product-description table, .product-tabs-content table, .product-tabs table').addClass('table').addClass('table-bordered').addClass('table-product-content');
	$('.product-description table, .product-tabs-content table, .product-tabs table').wrap('<div class="table-responsive"></div>');

	$('.panel-collapse.in').siblings('.panel-heading').addClass('active');

	$('.panel-collapse').on('show.bs.collapse', function () {
		$(this).siblings('.panel-heading').addClass('active');
	});

	$('.panel-collapse').on('hide.bs.collapse', function () {
		$(this).siblings('.panel-heading').removeClass('active');
	});

	$('.product').each(function(i, el) {
		$(el).one('webkitAnimationEnd mozAnimationEnd MSAnimationEnd oanimationend animationend', function(e) {
			$(el).addClass('animationend');
		});
	});

	$(document).on('init_app_shipping_info', function(){
		if (Modernizr.mq('only screen and (min-width: 768px) and (max-width: 991px)')) {
			$('body.page-cart .order-resume').insertAfter('.table-responsive').addClass('margin-bottom');
		} else if (Modernizr.mq('only screen and (max-width: 767px)')) {
			$('body.page-cart .order-resume').insertAfter('.mobile-cart');
		}
	});

	$(window).resize(function() {

			if (Modernizr.mq('only screen and (min-width: 768px) and (max-width: 991px)')) {
				if (typeof $('body.page-cart form .table-responsive').next('.order-resume')[0] === 'undefined') {
					$('body.page-cart .order-resume').insertAfter('.table-responsive').addClass('margin-bottom');
				}
			} else if (Modernizr.mq('only screen and (max-width: 767px)')) {
				if (typeof $('body.page-cart form .mobile-cart').next('.order-resume')[0] === 'undefined') {
					$('body.page-cart .order-resume').insertAfter('.mobile-cart');
				}
			} else {
				$('body.page-cart .order-resume').prependTo('.order-resume-container').removeClass('margin-bottom');
			}

		if ($('.table-responsive').length) {
			$('.table-responsive').each(function() {
				var _this = $(this);
				if (_this.hasScrollBar()) {
					_this.addClass('has-mask');
				} else {
					_this.removeClass('has-mask');
				}
			});
		}

	}).resize();

	$('.table-responsive.has-mask').scroll(function() {
		var _this = $(this);
		var scroll_position = _this.scrollLeft();
		if (scroll_position > 0) {
			_this.addClass('mask-hidden');
		} else {
			_this.removeClass('mask-hidden');
		}
	});

	if ($('[data-load="related-products"]').length) {
		$('[data-load="related-products"]').each(function() {
			var _this = $(this);
			var href = new URL(_this.attr('data-href'));

			href.searchParams.set('products', _this.attr('data-products'));
            href.searchParams.set('num_products', _this.attr('data-num-products'));
            href.searchParams.set('products_per_row', _this.attr('data-products-per-row'));
            href.searchParams.set('css_class_wrapper', _this.attr('data-css-class-wrapper'));
            href.searchParams.set('type', _this.attr('data-type'));

			$.ajax({
				method: 'GET',
				cache: true,
				url: href.toString(),
				dataType: 'html'
			}).done(function(data) {
				if (data) {
					_this.find('.related-products-placement').html(data);
					_this.removeClass('hidden');
					$('.related-products-placement [data-animation]').waypoint({
						triggerOnce: true,
						offset: '85%',
						handler: function() {

							var ele = $(this);
							var fx = ele.data('animation');
							var delay = ele.data('delay');

							setTimeout(function() {
								ele.addClass('animated ' + fx);
							}, delay * 1000);
						}
					});
					if ($('body').hasClass('feather')) {
                        feather.replace();
                    }
					lazyLoadInstance.update();
				}
			});
		});
	}

	$('#cupao').keypress(function (e) {
		if (e.which == 13) {
			e.preventDefault();
			$(this).parents('.coupon-code-input').find('button[type="submit"]').trigger('click');
			return false;
		}
	});

	if (typeof product !== 'undefined' && $('.extra-options:visible').length && theme_options.show_product_extra_options_price == 'show') {
		calc_extra_options_price();
	}

	$(document).on('change', '.extra-options [data-target]', function(event) {
		var _this = $(this);
		var target = _this.data('target');
		var is_checked = _this.is(':checked');
		var is_required = _this.is(':required');
		var toggle_color_option_label = !(is_checked && $('[name="' + target + '"]').find('input:checked').length);
		$('[name="' + target + '"]').toggleClass('hidden', !is_checked).prop('disabled', !is_checked).prop('required', is_required);

		if ($('[name="' + target + '"]').hasClass('list-colors')) {
			$('.extra-option-option-label', _this.parents('.extra-option')).toggleClass('hidden', toggle_color_option_label);
		}
	});

	if (theme_options.show_product_extra_options_price == 'show') {
		$(document).on('change', '.extra-options [type="checkbox"]', function(event) {
			calc_extra_options_price();
			update_tier_prices_with_extras();
		});
	}

	$('.testimonial-carousel').slick({
        infinite: true,
        slidesToShow: 3,
        slidesToScroll: 1,
        arrows: false,
		dots: true,
        responsive: [{
                breakpoint: 991,
                settings: {
                    slidesToShow: 2
                }
            },
            {
                breakpoint: 767,
                settings: {
                    slidesToShow: 1
                }
            }
        ]
    });

    var limit_birthday_date = new Date().toISOString().split('T')[0];
    $('.page-account-profile #birthday').attr('max', limit_birthday_date);

    // Video hover effect for product listings
    $(document).on({
        mouseenter: function() {
            var $this = $(this);
            var $video = $this.find('.product-hover-video');
            var $thumb = $this.find('.product-thumb');

            $thumb.css('visibility', 'hidden');
            $video.css('visibility', 'visible')[0].play();
        },
        mouseleave: function() {
            var $this = $(this);
            var $video = $this.find('.product-hover-video');
            var $thumb = $this.find('.product-thumb');
            var video = $video[0];

            video.pause();
            video.currentTime = 0;
            $video.css('visibility', 'hidden');
            $thumb.css('visibility', 'visible');
        }
    }, '.product.has-video, .category.has-video, .brand.has-video');

    var cart_mobile_query = window.matchMedia('(max-width: 767px)');

    function update_cart_view(is_mobile) {
        var $desktop = $('body.page-cart form .table-responsive');
        var $mobile = $('body.page-cart form .mobile-cart');
        var $from = is_mobile ? $desktop : $mobile;
        var $to = is_mobile ? $mobile : $desktop;

        $from.find('.input-qtd').each(function(index) {
            $to.find('.input-qtd').eq(index).val($(this).val());
        });

        $desktop.toggle(!is_mobile).find('.input-qtd').prop('disabled', is_mobile);
        $mobile.toggle(is_mobile).find('.input-qtd').prop('disabled', !is_mobile);
    }

    update_cart_view(cart_mobile_query.matches);

    cart_mobile_query.addEventListener('change', function(event) {
        update_cart_view(event.matches);
    });

	/*--
        Product Quantity
    -----------------------------------*/
    $('.qty-btn').on('click', function () {
        var $this = $(this);

        if ($this.prop('disabled')) return;
        $this.prop('disabled', true);

        var $input = $this.siblings('input');
        var oldValue = parseFloat($input.val());
        var minVal = parseInt($input.attr('data-min') || $input.attr('min')) || 1;
        var maxVal = parseInt($input.attr('data-max') || $input.attr('max')) || Infinity;
        var newVal;
        if ($this.hasClass('plus')) {
            newVal = oldValue + 1;
            if (newVal > maxVal) newVal = maxVal;
        } else {
            newVal = oldValue - 1;
            if (newVal < minVal) newVal = minVal;
        }
        $input.val(newVal).trigger('change');

		var form_button = $this.parents('.mobile-cart').find('button[formaction*="cart/post/update"]');
        form_button.trigger('click');
    });
});


// disable mobile cart product input
$('.mobile-cart .input-qtd').attr('readonly', 'readonly');


$(window).load(function() {
	$('.fb-page, .fb-comments').each(function() {
		$(this).attr('data-width', $(this).parent().width());
	});

	$('.secondary-nav .priority-nav__wrapper li.active').closest('.priority-nav__wrapper').children('button').addClass('active');

	//Trigger first set of options
	if (typeof product !== 'undefined' && product.option_groups.length > 0) {
		product_options(product, true);
	}

	$('.intl-validate').each(function(index) {
		var _this = $(this);
		var address_type = _this.attr('id').split('_')[0];
		setTimeout(function() {
			if (!_this.val() && user[address_type].country_code_alpha_2) {
				_this.intlTelInput('setCountry', user[address_type].country_code_alpha_2);
			}
			validate_phone_intl_input(_this, true);
			_this.blur();
		}, 1500);
	});

	if (theme_options.show_product_background != 'show') {
		$('.slideshow-product').flexslider({
			slideshow: false,
			slideshowSpeed: 7000,
			animationSpeed: 500,
			controlNav: true,
			directionNav: true,
			selector: ".slides > .slide",
			prevText: helper_icon_render('angle-left'),
			nextText: helper_icon_render('angle-right'),
			smoothHeight: true,
			start: function(slider) {
				$('.slideshow').addClass('loaded');
				$('.slideshow .flex-direction-nav li a.flex-disabled').parent('li').addClass('disabled');
				$('.slideshow .btn-zoom').removeClass('hidden');

				// Play video in first slide if it exists
				var $firstSlide = $(slider.slides[0]);
				var $video = $firstSlide.find('.slide-video-element');
				if ($video.length) {
					$('.slideshow .btn-zoom').addClass('hidden');
					$video[0].play();
				}

				var image_height = $('.flex-active-slide img, .flex-active-slide video').height();
				$('.slideshow-product').css('min-height',image_height);
			},
			before: function(slider){
				// Pause all videos
				$('.slide-video-element').each(function() {
					this.pause();
				});
				window.shopkit_pause_autoplay_videos(slider);
			},
			after: function(slider){
				// Play video in current slide if it exists
				$('.slideshow .btn-zoom').removeClass('hidden');
				var $currentSlide = $(slider.slides[slider.currentSlide]);
				var $video = $currentSlide.find('.slide-video-element');
				if ($video.length) {
					$('.slideshow .btn-zoom').addClass('hidden');
					$video[0].play();
				}

				var $sound_video = $currentSlide.find('video[data-autoplay-sound]');
				if ($sound_video.length) {
					window.shopkit_autoplay_video($sound_video[0]);
				}

				var image_height = $('.flex-active-slide img, .flex-active-slide video').height();
				$('.slideshow-product').css('min-height',image_height);
			}
		});
	}
});

function toggle_side_cart() {
	if ($('html').hasClass('mobile-site-nav-opened')) {
		$('.btn-mobile-nav').trigger("click");
	}

	$('html').toggleClass('cart-site-nav-opened');
	$('.btn-cart').toggleClass('active');
}

function toggle_mobile_nav() {
	if ($('html').hasClass('cart-site-nav-opened')) {
		$('.btn-cart').trigger("click");
	}

	$('html').toggleClass('mobile-site-nav-opened');
	$('.btn-mobile-nav').toggleClass('active');
}

function enable_shipping() {
	$('.shipping-methods').fadeTo('fast', 1).removeClass('disabled').find('input').prop('disabled', false);
}

function disable_shipping() {
	$('.shipping-methods').fadeTo('fast', 0.25).addClass('disabled').find('input').prop('disabled', 'disabled');
}

function check_shipping(el) {
	if (el.prop('value') == 'pick_up') {
		disable_shipping();
	} else {
		enable_shipping();
	}
}

function priority_nav() {
	var navigation = priorityNav.init({
		mainNavWrapper: ".trigger-priority-nav>div",
		mainNav: "ul",
		navDropdownLabel: (lang.storefront.script.header.more_categories + " <span class='caret'></span>"),
		navDropdownClassName: "custom-dropdown-menu",
		turnOffPoint: 991,
		offsetPixels: 20
	});
	setTimeout(function() {
		$('.trigger-priority-nav').removeAttr('aria-expanded');
	}, 500);
}

function product_options(product, onload) {
	onload = typeof onload !== 'undefined' ? onload : false;

	if ($('.select-product-options').length) {
		$('.add-cart').fadeTo('fast', 0.25).removeClass('form-enabled');

		var default_option = product_default_option(product);

		$('.select-product-options').each(function(i) {
			if (onload == true && !$('.select-product-options.product-option-changed').length) {
				$('option[value="' + default_option[i] + '"]', this).prop('selected', true);
			}
			var option = $('option:selected', this);
			window['id_variant_' + (i + 1)] = option.attr('value');
		});

		if ($('.select-product-options').length == 1 && onload == true) {
			$.each(product.options, function(key, option){
				var $option = $('.select-product-options option[value="'+ option.id_variant_1 +'"]'),
					$option_text = $option.text();
				if (option.price_on_request) {
					$option_text += (' - ' + lang.storefront.macros.product.price_on_request);
				} else {
					if (option.price !== null) {
						var option_display_price = option.promo ? option.price_promo_formatted : option.price_formatted;
						$option_text += ' - ' + option_display_price;
					}
				}
				$option.text($option_text);
			});
		}

		var data_product_options = { all: true, id_variant_1: window.id_variant_1, id_variant_2: window.id_variant_2, id_variant_3: window.id_variant_3 };
		var product_handle = product.handle;
		var disable_form_product;

		$.post('/product-options/' + product_handle, data_product_options, function(response) {

			var price_txt;
			var stock_qty;

			$('.add-cart').fadeTo('fast', 1);

			if (response && response.active) {
				if (response.price_on_request === true) {
					$('body').addClass('price-on-request');

					price_txt = lang.storefront.macros.product.price_on_request;
					disable_form_product = true;

					$('.quantity-tiers-table').addClass('hidden');
				} else {
					$('body').removeClass('price-on-request');

					if (product_is_vendible(product, response)) {

						$('.product-detail .data-price-non-wholesale').text(response.price_non_wholesale_formatted);

						if (response.promo === true) {
							$('.promo-price').text(response.price_formatted);
							price_txt = response.price_promo_formatted;
							$('.data-product-price').data('price', response.price_promo);

							if (response.price_promo_percentage) {
								$('.promo-percentage').removeClass('hidden');
								$('.data-promo-percentage').text(response.price_promo_percentage);
							} else {
								$('.promo-percentage').addClass('hidden');
							}
						} else {
							$('.promo-price').text('');
							price_txt = response.price_formatted;
							$('.data-product-price').data('price', response.price);
							$('.promo-percentage').addClass('hidden')
							$('.data-promo-percentage').text('');
						}

						if (response.rewards) {
							$('#message-points').text(response.rewards);
							$('#message-points').parents('.callout').removeClass('hidden');
						} else {
							$('#message-points').parents('.callout').addClass('hidden');
						}

						$('.extra-options').removeClass('hidden').find('input, select, textarea').prop('disabled', false);

						if (response.quantity_tiers) {
							var tiers_table = $('.quantity-tiers-table');
							tiers_table.removeClass('hidden');
							var wholesale_flag = parseInt(tiers_table.attr('data-wholesale-flag'), 10) || 0;

							tiers_table.find('.quantity-tier-row').each(function() {
								var row = $(this);
								var qty_from = parseInt(row.attr('data-qty-from'), 10);
								var qty_to_raw = row.attr('data-qty-to');
								var qty_to = qty_to_raw === '' || qty_to_raw == null ? null : parseInt(qty_to_raw, 10);
								var match = null;

								$.each(response.quantity_tiers, function(i, tier) {
									var tier_to = tier.qty_to === null ? null : parseInt(tier.qty_to, 10);
									if (parseInt(tier.wholesale, 10) === wholesale_flag && parseInt(tier.qty_from, 10) === qty_from && tier_to === qty_to) {
										match = tier;
										return false;
									}
								});

								if (match && typeof match.unit_price !== 'undefined') {
									row.removeClass('hidden').find('.tier-discount-percent').text(match.discount_percent + '%');
									row.attr('data-unit-price', match.unit_price);
								} else {
									row.addClass('hidden');
								}
							});

							update_tier_prices_with_extras();

							// Apply matching tier to the main price so it reflects what the cart will charge.
							var current_qty = parseInt($('input[name="qtd"]').val(), 10) || 1;
							$.each(response.quantity_tiers, function(i, tier) {
								if (parseInt(tier.wholesale, 10) !== wholesale_flag) {
									return;
								}
								var tier_to = tier.qty_to === null ? null : parseInt(tier.qty_to, 10);
								if (current_qty >= parseInt(tier.qty_from, 10) && (tier_to === null || current_qty <= tier_to)) {
									price_txt = tier.unit_price_formatted;
									return false;
								}
							});
						}

						disable_form_product = false;
					} else {
						price_txt = lang.storefront.script.product.not_available;
						disable_form_product = true;

						$('.quantity-tiers-table').addClass('hidden');
					}

					stock_qty = response.stock_qty;
				}

				if (response.image && response.image.full.indexOf('no-img') <= 0) {
					if (theme_options.show_product_background == 'show') {
						$('article').css('background-image', 'url("' + response.image.full + '")');
					} else {
						var image_index = $('.slideshow-product .flexslider .slides li a').find('img[src="' + response.image.full + '"], img[data-src="' + response.image.full + '"]').parents('li').index();
						if (image_index >= 0) {
							$('.slideshow-product').flexslider(image_index);
						}
					}
				}

				if (response.wishlist) {
					if (response.wishlist.status) {
						wishlist_html = helper_icon_render('heart') + ' ' + lang.storefront.product.wishlist.remove;
						wishlist_url = response.wishlist.remove_url;
						$('.wishlist').addClass('added');
					} else {
						wishlist_html = helper_icon_render('heart') + ' ' + lang.storefront.product.wishlist.add;
						wishlist_url = response.wishlist.add_url;
						$('.wishlist').removeClass('added');
					}
					$('.wishlist a').html(wishlist_html).attr('href', wishlist_url);

					if ($('body').hasClass('feather')) {
                        feather.replace();
                    }
				}

				reference = response.reference;
				barcode = response.barcode;
			} else {
				$('body').removeClass('price-on-request');
				price_txt = lang.storefront.script.product.not_available;
				stock_qty = 0;
				disable_form_product = true;
				reference = '';
				barcode = '';

				$('.quantity-tiers-table').addClass('hidden');

				if (response && response.image && response.image.full.indexOf('no-img') <= 0) {
					if (theme_options.show_product_background == 'show') {
						$('article').css('background-image', 'url("' + response.image.full + '")');
					} else {
						var image_index = $('.slideshow-product .flexslider .slides li a').find('img[src="' + response.image.full + '"], img[data-src="' + response.image.full + '"]').parents('li').index();
						if (image_index >= 0) {
							$('.slideshow-product').flexslider(image_index);
						}
					}
				}
			}

			$(document).trigger('trigger_product_options', response);

			if (disable_form_product === true) {
				$('.promo-price').text('');
				$('.data-promo-percentage').text('');
				$('.extra-options').addClass('hidden').find('input, select, textarea').prop('disabled', true);
			}

			animate_updated_value('.data-product-price', price_txt, 'flash');
			if ($('.extra-options:visible').length && theme_options.show_product_extra_options_price == 'show') {
				calc_extra_options_price();
			}
			animate_updated_value('.data-product-stock_qty', stock_qty, 'flash');
			animate_updated_value('span.sku', reference, 'flash');
			animate_updated_value('span.ean', barcode, 'flash');

			$('.add-cart input[name="qtd"], .add-cart button[type="submit"]').prop('disabled', disable_form_product);
			$('.add-cart').addClass('form-enabled');
			$('.extra-options').removeClass('hidden').find('input, select, textarea').prop('disabled', false);
			$('.qty-limits').toggleClass('hidden', disable_form_product);

			product_options_url();

		}, 'json');
	}
}

function product_options_url() {
	$('.select-product-options').on('change', function() {
		var pathname = window.location.pathname;
		var origin = window.location.origin;
		var selected_option = { 0: null, 1: null, 2: null };
		var k = 0;

		$('.select-product-options').each(function(index, el) {
			selected_option[k] = $('option:selected', this).prop('value');
			++k;
		});

		for (var i = 0; i < product.options.length; i++) {
			if (product.options[i].id_variant_1 == selected_option[0] && product.options[i].id_variant_2 == selected_option[1] && product.options[i].id_variant_3 == selected_option[2]) {
				var option = product.options[i].id;
			}
		}

		if (option) {
			var url = UpdateQueryString('option', option);

			if (url) {
				if (window.history.replaceState) {
					window.history.replaceState(null, null, url);
				}
			}
		}
	});

	return false;
}

function product_is_vendible(product, response) {
	//Check if there object is not null
	if (response) {
		//Check product stock
		if (product.stock.stock_enabled) {
			if (response.stock_qty > 0) {
				return true;
			} else {
				if (product.stock.stock_backorder) {
					return true;
				} else {
					return false;
				}
			}
		} else {
			return true;
		}
	} else {
		return false;
	}
}

//check product default option
function product_default_option(product) {
	var option = 'false';
	//get query string value
	var option_id = qs["option"];

	//set default option from query string
	if (typeof option_id !== 'undefined' && product.option_groups.length > 0) {
		for (var i = 0; i < product.options.length; i++) {
			if (product.options[i].id == option_id) {
				option = i;
			}
		}
	} else {
		//get default option
		for (var i = 0; i < product.options.length; i++) {
			if (product.options[i].active === true) {
				if (product.options[i].price_on_request === true) {
					option = i;
				} else {
					if (product.stock.stock_enabled) {
						if (product.stock.stock_backorder || product.options[i].stock > 0) {
							option = i;
						}
					} else {
						option = i;
					}
				}

				if ($.isNumeric(option)) {
					i = product.options.length;
				}
			}
		}
	}

	if (isNaN(option)) {
		option = 0;
	}

	return option = {
		0: product.options[option].id_variant_1,
		1: product.options[option].id_variant_2,
		2: product.options[option].id_variant_3
	};
}

function animate_updated_value(selector, value, fx) {
	$(selector).text(value);
	$(selector).removeClass(fx + ' animated').addClass('flash animated').one('webkitAnimationEnd mozAnimationEnd MSAnimationEnd oanimationend animationend', function() {
		$(this).removeClass(fx + ' animated');
	});
}

function handle_breakpoint_change(e, theme_options) {
    var gallery_type = e.matches ? 'mobile' : 'desktop';

    destroy_slideshow();

    if (gallery_type === 'mobile') {
        load_slideshow('mobile', (theme_options.gallery_type === 'products' ? theme_options.gallery : theme_options.mobile_gallery), theme_options);
    } else {
        load_slideshow('desktop', theme_options.gallery, theme_options);
    }
}

function load_slideshow(type, gallery, theme_options) {
    if (type == 'mobile') {
        $('.slideshow-gallery').addClass('slideshow-mobile');
    } else {
        $('.slideshow-gallery').addClass('slideshow-home');
    }

    if (gallery && gallery.length) {
        for (var i = 0; i < gallery.length; i++) {
            var has_slide_content = (gallery[i].title || gallery[i].button || gallery[i].description) ? 'has-slide-content' : '';
            var slideshow_content = has_slide_content ? ('<div class="'+(theme_options.layout_container == 'fluid' ? 'container-fluid' : 'container')+'"><div class="row"><div class="col-sm-9 col-sm-offset-3 col-md-8 col-md-offset-4 col-lg-6 col-lg-offset-5">' + (gallery[i].title ? (gallery[i].link ? '<h2 class="bold h1"><a href="'+gallery[i].link+'">'+gallery[i].title+'</a></h2>' : '<h2 class="bold h1">'+gallery[i].title+'</h2>') : '') + (gallery[i].description ? '<p class="lead opacity-75"><span>'+gallery[i].description+'</span></p>' : '') + (gallery[i].button ? '<a type="button" href="'+gallery[i].button_link+'" '+(gallery[i].target_blank == '1' ? 'target="_blank"' : '' )+ 'class="btn btn-default btn-lg">'+(gallery[i].button == lang.storefront.layout.button.buy ? helper_icon_render('shopping-cart') : helper_icon_render('plus-square'))+ ' ' + gallery[i].button +'</a>' : '') + '</div></div></div>') : '';
            var slideshow_slide;

            if (gallery[i].is_video === true || gallery[i].is_video === 'true' || gallery[i].is_video === '1' || gallery[i].is_video === 1 || (gallery[i].video_url && gallery[i].video_url !== '' && gallery[i].video_url !== 'undefined')) {
                // Create video slide with video element instead of background image
                var video_url = gallery[i].video_url || gallery[i].url;
                // Get poster URL - handle both URL strings and IDs
                var poster_url;
                if (gallery[i].poster_url) {
                    // Use poster_url if available (full URL)
                    poster_url = gallery[i].poster_url;
                } else if (gallery[i].poster && !isNaN(gallery[i].poster)) {
                    // If poster is numeric (ID), skip it and use fallbacks
                    poster_url = gallery[i].thumbnail || gallery[i].image.full;
                } else {
                    // Use poster if it's a string URL, or fallback to thumbnail/image
                    poster_url = gallery[i].poster || gallery[i].thumbnail || gallery[i].image.full;
                }
                slideshow_slide = '<article class="slide slide-video '+has_slide_content+'">' +
                    '<video class="slide-video-element" ' + (i == 0 ? 'autoplay ' : '') + 'muted playsinline webkit-playsinline '+(gallery.length == 1 ? 'loop ' : '')+'preload="auto" poster="'+poster_url+'" data-size="'+theme_options.slideshow_background_size+'" aria-label="'+(gallery[i].image.alt ? gallery[i].image.alt : gallery[i].title)+'">' +
                    '<source src="'+video_url+'" type="video/mp4">' +
                    (gallery[i].image.alt ? gallery[i].image.alt : gallery[i].title) +
                    '</video>' +
                    '<div class="product-home '+(gallery[i].id ? 'product-id-'+gallery[i].id : '')+'">' +
                    slideshow_content +
                    '</div>' +
                    '</article>';
            } else {
				slideshow_slide = '<article class="slide '+has_slide_content+'"><div class="product-home '+(gallery[i].id ? 'product-id-'+gallery[i].id : '')+'" style="background-image:url('+gallery[i].image.full+')" '+(gallery[i].id ? 'data-id="'+gallery[i].id+'"' : '')+'>' + slideshow_content + '</div></article>';
			}
            $('.slideshow-gallery .slides').append(slideshow_slide);
        }

		$('.slideshow-home, .slideshow-mobile').flexslider({
			slideshowSpeed: parseInt(theme_options.slideshow_slide_speed * 1000),
			animationSpeed: 1000,
			controlNav: true,
			directionNav: false,
			selector: ".slides > .slide",
			start: function(slider){
				// Play video in first slide if it exists
				play_slideshow_video(slider);
			},
			before: function(slider){
				// Pause all videos
				$('.slide-video-element').each(function() {
					this.pause();
				});
			},
			after: function(slider){
				// Play video in current slide if it exists
				play_slideshow_video(slider);
			}
		});

		function play_slideshow_video(slider) {
            var $currentSlide = $(slider.slides[slider.currentSlide]);
            var $video = $currentSlide.find('.slide-video-element');

            if (!$video.length) {
                return;
            }

            var vid = $video[0];
            slider.pause();
            vid.play();

            $video.off('ended.flexVideo').one('ended.flexVideo', function() {
                slider.flexAnimate(slider.getTarget("next"), true);
                slider.play();
            });
        }

		$('.slideshow-gallery').removeClass('hidden');

		if (theme_options.header_position == 'fixed-header') {
			$('.page-home .slideshow-home, .page-home .slideshow-mobile').waypoint(function(direction) {

				if (direction == 'down') {
					$('.site-nav').addClass('with-background');
				} else {
					$('.site-nav').removeClass('with-background');
				}

			}, { offset: '-50%' });
		}
    }
}

function destroy_slideshow() {
    var slideshow = $('.slideshow-gallery');
    if (slideshow.data('flexslider')) {
        // Pause and remove all videos before destroying
        $('.slide-video-element').each(function() {
            this.pause();
            this.src = '';
        });
        slideshow.removeData('flexslider');
        slideshow.off('.flexslider');
        slideshow.html('<div class="slides"></div>');
    }
    slideshow.removeClass('slideshow-mobile slideshow-home loaded').addClass('hidden');
}

function calc_extra_options_price() {
    var product_price = $('.data-product-price').data('price');
    var total_extras = 0;

    $('.extra-options .extra-option [type="checkbox"]:checked').each(function() {
        total_extras += $(this).data('price');
    });

    var final_price = total_extras == 0 ? parseFloat(product_price).toFixed(2) : parseFloat(product_price + total_extras).toFixed(4);

    $('.data-product-price').text(format_currency(final_price, store_currency, 2));
}

// Quantity tiers: highlight active tier row based on qty input
(function($) {
	var $tiers_table = $('.quantity-tiers-table');
	if ($tiers_table.length) {
		var $qty_input = $('input[name="qtd"]');
		var cart_product_qty = 0;
		if (typeof product !== 'undefined' && product.tier_sum_variants && typeof cart !== 'undefined' && cart.items) {
			$.each(cart.items, function(rowid, item) {
				if (item.product_id === product.id) {
					cart_product_qty += item.qty;
				}
			});
		}
		var highlight_tier = function() {
			var qty = (parseInt($qty_input.val(), 10) || 1) + cart_product_qty;
			$tiers_table.find('.quantity-tier-row').each(function() {
				var $row = $(this);
				var from = parseInt($row.data('qty-from'), 10);
				var to = $row.data('qty-to') ? parseInt($row.data('qty-to'), 10) : null;
				var match = to ? (qty >= from && qty <= to) : (qty >= from);
				$row.toggleClass('active', match);
			});
		};
		$qty_input.on('input change', highlight_tier);
		highlight_tier();
		update_tier_prices_with_extras();
	}
})(jQuery);

(function($) {
	$.fn.hasScrollBar = function() {
		return this.get(0).scrollWidth > this.get(0).clientWidth;
	};
})(jQuery);
