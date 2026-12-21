$(document).ready(function() {

	var products = $('.products');
	var categories = $('.categories-list');
	var brands = $('.brans-list');

	var lazyLoadInstance = new LazyLoad({
		callback_loaded: function(){
			products.masonry({ isAnimated: false });
			categories.masonry({ isAnimated: false });
		}
	});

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

	$('.products .product .img, .categories-list .category .img, .brands-list .brand .img').each(function() {

		var spin_el = $(this).parent();

		spin_el.spin({
			color: '#999',
			width: 3,
			top: '50%'
		});

		$(this).imagesLoaded(function() {
			spin_el.spin(false);
			$(this).animate({ 'opacity': 1 }, 500);
		});
	});

	$('.products .product img, .categories-list .category .img, .brands-list .brand .img').imagesLoaded(function() {
		products.masonry({ isAnimated: false });
		categories.masonry({ isAnimated: false });
		brands.masonry({ isAnimated: false });
	});

	var media_query = window.matchMedia('(max-width: 767px)');
	media_query.addEventListener('change', function(e) {
		handle_breakpoint_change(e, theme_options);
	});
	handle_breakpoint_change(media_query, theme_options);

	$('.cart-wrapper').hoverIntent({
		timeout: 500,
		over: function() {
			$('.cart-wrapper .popover').fadeIn('normal');
		},
		out: function() {
			$('.cart-wrapper .popover').fadeOut('normal');
		}
	});

	$('.cart-wrapper .popover').bind('clickoutside', function() {
		$('.cart-wrapper .popover').fadeOut('normal');
	});

	$('.cart-wrapper .popover a.close').click(function() {
		$('.cart-wrapper .popover').fadeOut('normal');
		return false;
	});

	var navigation = priorityNav.init({
		mainNavWrapper: ".trigger-priority-nav",
		mainNav: "ul.nav",
		navDropdownLabel: helper_icon_render('bars', 'fa-lg'),
		navDropdownClassName: "unstyled",
		turnOffPoint: 979,
		offsetPixels: 60
	});

	$('.fixed-header nav.navbar').waypoint('sticky', {
		handler: function() {
			var resizeEvent = window.document.createEvent('UIEvents');
			resizeEvent .initUIEvent('resize', true, false, window, 0);
			window.dispatchEvent(resizeEvent);
		}
	});
	document.documentElement.style.setProperty('--header-height', ($('header').outerHeight() + $('.sticky-wrapper').outerHeight()));

	//Detect older ie versions
	if (!navigator.userAgent.match(/msie/i)) {
		$(window).resize(function() {
			setTimeout(function() {
				//products.masonry('destroy').removeAttr('style'); /* fix chrome jump on resize */
				products.masonry({ isAnimated: true });
				categories.masonry({ isAnimated: true });
				brands.masonry({ isAnimated: true });
			}, 250);
		});
	}

	$('.categories > ul a[href="#"], .categories > a').click(function(e) {
		e.preventDefault();
	});

	$('.categories').find('.sub-subcategories.in').closest('.sub-categories').addClass('in');

	$('.modal-alert').modal('show');

	$('.btn-navbar').click(function() {
		$('body').toggleClass('mobile-nav');
	});

	$('.lightwindow').magnificPopup({
		type: 'image',
		removalDelay: 500,
		callbacks: {
			beforeOpen: function() {
				this.st.image.markup = this.st.image.markup.replace('mfp-figure', 'mfp-figure mfp-with-anim');
				this.st.mainClass = 'mfp-zoom-out';
			}
		},
		closeOnContentClick: true,
		midClick: true
	});

	$(document).off('click.mfpVideo', 'a.video-link').on('click.mfpVideo', 'a.video-link', function (e) {
		e.preventDefault();

		var video_url = $(this).data('video-url') || this.href;
		var video_alt = $(this).data('video-alt');
		var video_html =
			'<div class="mfp-figure mfp-with-anim" style="max-width:100%;">' +
			'<video controls autoplay playsinline webkit-playsinline preload="auto" style="width:100%;height:auto;" aria-label="' + video_alt + '">' +
				'<source src="' + video_url + '">' +
				video_alt +
			'</video>' +
			'</div>';

		$.magnificPopup.open({
			items: { src: video_html },
			type: 'inline',
			mainClass: 'mfp-zoom-out',
			removalDelay: 500,
			closeOnContentClick: false,
			callbacks: {
				open: function () {
					var v = $('.mfp-content video').get(0);
					if (v) { try { v.play(); } catch (e) {} }
				},
				close: function () {
					var v = $('.mfp-content video').get(0);
					if (v) {
						try { v.pause(); } catch (e) {}
						v.removeAttribute('src');
						while (v.firstChild) v.removeChild(v.firstChild);
					}
				}
			}
		});
	});

	//Cart / Shopkit functions

	check_shipping($('input[name="pagamento"]:checked'));

	$('input[name="pagamento"]').change(function() {
		check_shipping($(this));
	});

	$('[data-toggle=tooltip]').tooltip();

	$('form').submit(function() {
		$('body').css({ 'cursor': 'wait' });
		$(this).find('input[type=submit], button[type=submit]').attr('disabled', 'true').fadeTo('fast', 0.25);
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

	$(window).resize(function() {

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

			var products = _this.attr('data-products');
			var num_products = _this.attr('data-num-products');
			var products_per_row = _this.attr('data-products-per-row');
			var css_class_wrapper = _this.attr('data-css-class-wrapper');
			var type = _this.attr('data-type');

			$.ajax({
				method: 'GET',
				cache: true,
				url: '/related-products?products=' + products + '&num_products=' + num_products + '&products_per_row=' + products_per_row + '&css_class_wrapper=' + css_class_wrapper + '&type=' + type,
				dataType: 'html'
			}).done(function(data) {
				if (data) {
					_this.find('.related-products-placement').html(data);
					_this.removeClass('hidden');
					$('.related-products .product .img').imagesLoaded(function() {
						$(this).animate({ 'opacity': 1 }, 500);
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
        var is_required = _this.prop('required');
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

        $from.find('input[name^="qtd["]').each(function(index) {
            $to.find('input[name^="qtd["]').eq(index).val($(this).val());
        });

        $desktop.toggle(!is_mobile).find('input[name^="qtd["]').prop('disabled', is_mobile);
        $mobile.toggle(is_mobile).find('input[name^="qtd["]').prop('disabled', !is_mobile);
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

	//Trigger first set of options
	if (typeof product !== 'undefined' && product.option_groups.length > 0) {
		if (product.option_groups.length > 1) {
			$('.data-product-price, .price del').text('');
		}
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
});

function slideshow_calc() {
	//var slideshow_height = $('.slideshow-wrapper').height();
	//var css_top = (slideshow_height/2)-slideshow_text_height/2;
	var slideshow_text_height = $('.slideshow-wrapper .text').height();
	$('.slideshow-wrapper .text').css({ 'margin-top': -slideshow_text_height / 2 });
	$('.slideshow-wrapper').addClass('loaded');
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

						$('.data-price-non-wholesale').text(response.price_non_wholesale_formatted);

						if (response.promo === true) {
							$('.price del').text(response.price_formatted);
							price_txt = response.price_promo_formatted;
							$('.data-product-price').data('price', response.price_promo);

							if (response.price_promo_percentage) {
								$('.promo-percentage').removeClass('hidden');
								$('.data-promo-percentage').text(response.price_promo_percentage);
							} else {
								$('.promo-percentage').addClass('hidden');
							}
						} else {
							$('.price del').text('');
							price_txt = response.price_formatted;
							$('.data-product-price').data('price', response.price);
							$('.promo-percentage').addClass('hidden')
							$('.data-promo-percentage').text('');
						}

						if (response.rewards) {
							$('#message-points').text(response.rewards);
							$('#message-points').parents('.alert').removeClass('hidden');
						} else {
							$('#message-points').parents('.alert').addClass('hidden');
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
					$('.product-image img').prop('src', response.image.full);
					$('.product-image img').parent('a').prop('href', response.image.full);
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
					$('.product-image img').prop('src', response.image.full);
					$('.product-image img').parent('a').prop('href', response.image.full);
				}
			}

			$(document).trigger('trigger_product_options', response);

			if (disable_form_product === true) {
				$('.price del').text('');
				$('.data-promo-percentage').text('');
				$('.extra-options').addClass('hidden').find('input, select, textarea').prop('disabled', true);
			}

			$('.data-product-price').text(price_txt);
			if ($('.extra-options:visible').length && theme_options.show_product_extra_options_price == 'show') {
				calc_extra_options_price();
			}
			$('.data-product-stock_qty').text(stock_qty);
			$('span.sku').text(reference);
			$('span.ean').text(barcode);

			$('.add-cart input[name="qtd"], .add-cart button[type="submit"]').prop('disabled', disable_form_product);
			$('.add-cart').addClass('form-enabled');
			$('.qty-limits').toggleClass('hidden', disable_form_product);

			product_options_url();

		}, 'json');
	} else {
		$('.add-cart').addClass('form-enabled');
		$('.extra-options').removeClass('hidden').find('input, select, textarea').prop('disabled', false);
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
	var slideshow = $('.slideshow');

    if (type == 'mobile') {
        $('.slideshow').addClass('slideshow-gallery-mobile');
    } else {
        $('.slideshow').addClass('slideshow-gallery');
    }

    if (gallery && gallery.length) {
        for (var i = 0; i < gallery.length; i++) {
            var has_slide_content = (gallery[i].title || gallery[i].button || gallery[i].description) ? 'has-slide-content' : '';
            var slideshow_content = has_slide_content ? ('<div class="slide-content">' + (gallery[i].title ? (gallery[i].link ? '<h4 class="slide-title"><a href="'+gallery[i].link+'">'+gallery[i].title+'</a></h4>' : '<h4 class="slide-title">'+gallery[i].title+'</h4>') : '') + (gallery[i].description ? '<div class="slide-description">'+gallery[i].description+'</div>' : '') + (gallery[i].button ? '<div class="slide-button"><a href="'+gallery[i].button_link+'" '+(gallery[i].target_blank == '1' ? 'target="_blank"' : '' )+ 'class="button btn-primary">'+gallery[i].button+'</a></div>' : '') + '</div>') : '';

            // Check if this slide is a video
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
                slideshow_slide = '<li class="slide slide-video '+has_slide_content+'">' +
                    '<video class="slide-video-element" ' + (i == 0 ? 'autoplay ' : '') + 'muted playsinline webkit-playsinline '+(gallery.length == 1 ? 'loop ' : '')+'preload="auto" poster="'+poster_url+'" data-size="'+theme_options.slideshow_background_size+'" aria-label="'+(gallery[i].image.alt ? gallery[i].image.alt : gallery[i].title)+'">' +
                    '<source src="'+video_url+'" type="video/mp4">' +
                    (gallery[i].image.alt ? gallery[i].image.alt : gallery[i].title) +
                    '</video>' +
                    slideshow_content +
                    '</li>';
            } else {
                // Regular image slide with background
                slideshow_slide = '<li class="slide '+has_slide_content+'" style="background-image:url('+gallery[i].image.full+')">' + slideshow_content + '</li>';
            }

            $('.slideshow .slides').append(slideshow_slide);
        }

        $('.slideshow-gallery, .slideshow-gallery-mobile').flexslider({
            slideshowSpeed: parseInt(theme_options.slideshow_slide_speed * 1000),
            animationSpeed: 1000,
            controlNav: false,
            directionNav: true,
            selector: ".slides > .slide",
			prevText: "",
			nextText: "",
            start: function(slider){
                $('.slideshow').addClass('loaded');

                var main_slideshow = $(slider[0]);
                var has_navigation = $(main_slideshow).find('.flex-control-nav');
                has_navigation.length ? main_slideshow.addClass('has-navigation') : main_slideshow.removeClass('has-navigation');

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

        $('.slideshow').removeClass('hidden');
    }
}

function destroy_slideshow() {
    var slideshow = $('.slideshow');
    if (slideshow.data('flexslider')) {
        // Pause and remove all videos before destroying
        $('.slide-video-element').each(function() {
            this.pause();
            this.src = '';
        });
        slideshow.removeData('flexslider');
        slideshow.off('.flexslider');
        slideshow.html('<div class="flexslider"><ul class="slides"></ul></div>');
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
