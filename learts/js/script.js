function get_select2_dropdown_parent(el) {
    // Dentro de um modal, o dropdown vai para o .modal-content e não para o .modal:
    // se o dropdown abrir por cima do toque, o click cai no .modal e o Bootstrap fecha-o
    var $modal_content = $(el).closest('.modal').find('.modal-content').first();
    return $modal_content.length ? $modal_content : $(el).parent();
}

$(document).ready(function(){

    var lazyLoadInstance = new LazyLoad();

    /*--
        Commons Variables
    -----------------------------------*/
    var $window = $(window),
        $body = $('body');

    /*--
        Custom script to call Background
        Image & Color from html data attribute
    -----------------------------------*/
    $('[data-bg-image]').each(function () {
        var $this = $(this),
            $image = $this.data('bg-image');
        $this.css('background-image', 'url(' + $image + ')');
    });
    $('[data-bg-color]').each(function () {
        var $this = $(this),
            $color = $this.data('bg-color');
        $this.css('background-color', $color);
    });

    /*--
        Header Sticky
    -----------------------------------*/
    $window.on('scroll', function () {
        if ($window.scrollTop() > 250) {
            $('body.fixed-header .sticky-header').addClass('is-sticky');
        } else {
            $('body.fixed-header .sticky-header').removeClass('is-sticky');
        }
    });

    /*--
        Off Canvas Function
    -----------------------------------*/
    (function () {
        var $offCanvasToggle = $('.offcanvas-toggle'),
            $offCanvas = $('.offcanvas, .offcanvas-mobile'),
            $offCanvasOverlay = $('.offcanvas-overlay'),
            $mobileMenuToggle = $('.mobile-menu-toggle');
        $offCanvasToggle.on('click', function (e) {
            e.preventDefault();
            $('body').find('.offcanvas-open').removeClass('offcanvas-open');
            var $this = $(this),
                $target = $this.attr('href');
                $($target).addClass('offcanvas-open');
            if ($target != '#product-filter' || ($target == '#product-filter' && Modernizr.mq('(max-width: 991px)')) ) {
                $body.addClass('offcanvas-open');
                $offCanvasOverlay.fadeIn();
            }
            if ($this.parent().hasClass('mobile-menu-toggle')) {
                $this.addClass('close');
            }
        });
        $('.offcanvas-close, .offcanvas-overlay').on('click', function (e) {
            e.preventDefault();
            $body.removeClass('offcanvas-open');
            $offCanvas.removeClass('offcanvas-open');
            $offCanvasOverlay.fadeOut();
            $mobileMenuToggle.find('a').removeClass('close');
        });
    })();

    /*--
        Off Canvas Menu
    -----------------------------------*/
    function mobileOffCanvasMenu() {
        var $offCanvasNav = $('.offcanvas-menu, .overlay-menu'),
            $offCanvasNavSubMenu = $offCanvasNav.find('.sub-menu');

        /*Add Toggle Button With Off Canvas Sub Menu*/
        $offCanvasNavSubMenu.parent().prepend('<span class="menu-expand"></span>');

        /*Category Sub Menu Toggle*/
        $offCanvasNav.on('click', 'li a, .menu-expand', function (e) {
            var $this = $(this);
            if ($this.attr('data-href') === '#' || $this.hasClass('menu-expand')) {
                e.preventDefault();
                if ($this.siblings('ul:visible').length) {
                    $this.parent('li').removeClass('active');
                    $this.siblings('ul').slideUp();
                    $this.parent('li').find('li').removeClass('active');
                    $this.parent('li').find('ul:visible').slideUp();
                } else {
                    $this.parent('li').addClass('active');
                    $this.closest('li').siblings('li').removeClass('active').find('li').removeClass('active');
                    $this.closest('li').siblings('li').find('ul:visible').slideUp();
                    $this.siblings('ul').slideDown();
                }
            }
        });
    }
    mobileOffCanvasMenu();

    $('.site-menu-section .sub-menu.mega-menu .sub-menu-categories').each(function(){
        var _this = $(this);
        var _this_parent = _this.parent();
        var total_columns = _this.attr('data-columns');
        _this.prependTo(_this_parent);
        _this.css({'-webkit-columns':total_columns,'column-count':total_columns});
    });

    $('.site-menu-section .sub-menu.mega-menu .sub-menu-categories > li').each(function(){
        var _this = $(this);
        var _this_parent = _this.parent();
        if (_this.is(':hidden') == true) {
            _this_parent.addClass('overflow-mask');
        }
    });

    $('.site-menu-section .sub-menu.mega-menu > li.menu-category-brands > ul > li').each(function(){
        var _this = $(this);
        var _this_parent = _this.parent().parent();
        if (_this.is(':hidden') == true) {
            _this_parent.addClass('overflow-mask');
        }
    });

    /*--
        Shop Toolbar
    -----------------------------------*/

    // Filter Toggle
    $('.product-filter-toggle').on('click', function (e) {
        e.preventDefault();
        var $this = $(this),
            $target = $this.attr('href');
        $this.toggleClass('active');
        $($target).toggleClass('visible');

        $('.customScroll').perfectScrollbar('update');
        check_filter_column_visible();
    });

    check_filter_column_visible();

    // Column Toggle
    setTimeout(function() {
        check_product_columns();
    }, 5);

    $('.product-column-toggle').on('click', '.toggle', function (e) {
        e.preventDefault();
        var $this = $(this),
            $column = $this.data('column'),
            $prevColumn = $this.siblings('.active').data('column');
        $this.toggleClass('active').siblings().removeClass('active');
        $('.products:not(.no-products)').removeClass('row-cols-xl-' + $prevColumn +' row-cols-lg-' + $prevColumn).addClass('row-cols-xl-' + $column +' row-cols-lg-' + $column);

        if (e.originalEvent !== undefined) {
            localStorage.setItem('product-column-toggle', $this.data('column'));
        }
    });

    check_product_columns_view();

    $('.clean-filter').on('click', function(e) {
        e.preventDefault();
        var params = get_url_params();
        var params_keys = Object.keys(params).filter(function(index) {
            return index.indexOf('filter_') > -1 || index.indexOf('filter_price_') > -1 ? index : null;
        });
        for (var i = 0; i < params_keys.length; i++) {
            delete params[params_keys[i]];

            if (i == params_keys.length - 1) {
                location.href = generate_url(params);
            }
        }
    });

    (function () {
        var url_params_keys = Object.keys(get_url_params());
        var active_filters_count = $('.active-filters-count').val();
        if (active_filters_count > 0) {
            $('.product-filter-toggle .count').text('(' + active_filters_count + ')');
        }
        if (Modernizr.mq('(min-width: 992px)')) {
            if (url_params_keys.indexOf('filter_price_min') > -1 || url_params_keys.indexOf('filter_price_max') > -1) {
                $('.single-widget [data-target="#widget-price-range"]').trigger('click');
            }
            for (var i = 0; i < url_params_keys.length; i++) {
                if (url_params_keys[i].indexOf('filter_') > -1 || url_params_keys[i] == 'order_by') {
                    $('body').addClass('has-active-filters');
                    $('.product-filter-toggle').trigger('click');
                    break;
                }
            }
        }
    })();

    $('.filters-view-more').each(function() {
        var $this = $(this);
        var $parent = $this.parent();
        var $items_list = $parent.find('.widget-list');
        var $items = $items_list.find('li');
        var $button = $parent.find('.filters-view-more');
        var items_count = $items.length;
        var items_count_collapsed = parseInt(items_count - 10);
        var items_height = 0;

        if (items_count > 10) {
            $([$('.product-filter'), $parent]).each(function(index, el) {
                $(el).css({
                    position: 'absolute',
                    visibility: 'hidden',
                    display: 'block'
                });
            });

            $items.each(function(index, el) {
                items_height += $(el).outerHeight();

                if (index < 10) {
                    $items_list.data('collapseHeight', items_height);
                }
                if (index == (items_count - 1)) {
                    $items_list.data('expandHeight', items_height);
                }
            });

            $([$('.product-filter'),$parent]).each(function(index, el){
                $(el).removeAttr('style');
            });
            $items_list.css({height: $items_list.data('collapseHeight'), overflow: 'hidden'});
            $button.text(lang.storefront.script.filter.see_all + ' (+'+ items_count_collapsed +')');
            $button.removeClass('hidden');

        }

        $this.on('click', function(e) {
            e.preventDefault();
            $items_list.data('style', $items_list.attr('style'));
            if ($this.attr('data-action') == 'expand') {
                $items_list.removeAttr('style').css('height', $items_list.data('expandHeight'));
                $button.text(lang.storefront.script.filter.see_less);
                $this.attr('data-action', 'collapse');
            } else {
                $items_list.css({height: $items_list.data('collapseHeight'), overflow: 'hidden'});
                $button.text(lang.storefront.script.filter.see_all + ' (+'+ items_count_collapsed +')');
                $this.attr('data-action', 'expand');
            }
        });
    });

    if (Modernizr.mq('(min-width: 992px)')) {
        $('.single-widget').each(function() {
            var _this = $(this);
            var toggle = $('.widget-title', _this);
            var list = $('.widget-list', _this);
            var active_count = list.find('.active').length;

            if (active_count) {
                toggle.trigger('click');
                return;
            }
        });
    }

    function check_filter_column_visible() {
        var is_visible = $('#product-filter').hasClass('visible');
        if (is_visible) {
            $('#product-filter').siblings('div').addClass('col-lg-9');
        } else {
            $('#product-filter').siblings('div').removeClass('col-lg-9');
        }
        check_product_columns();
    }

    function check_product_columns() {
        if(localStorage.getItem('product-column-toggle')) {
            var columns = localStorage.getItem('product-column-toggle');
            $('.product-column-toggle button[data-column="'+ columns +'"]').trigger('click');
        }
    }

    function check_product_columns_view() {
        if (Modernizr.mq('(max-width: 1199px)')) {
            if(localStorage.getItem('product-column-toggle')) {
                var columns = localStorage.getItem('product-column-toggle');
                if (columns < 5) {
                    $('.product-column-toggle button[data-column="'+ columns +'"]').trigger('click');
                }
            }
        }

    }

    /*--
    ion Range Slider
    -----------------------------------*/
    $(".range-slider").ionRangeSlider({
        skin: "learts",
        hide_min_max: true,
        type: 'double',
        prettify: function(data) {
            return format_currency(data, store_currency);
        },
        onFinish: function(data)
        {
            var params = get_url_params();
            params.filter_price_min = data.from;
            params.filter_price_max = data.to;
            //params['_js'] = 'filter';

            location.href = generate_url(params);
        }
    });

    /*--
        Swipper Slider Activation
    -----------------------------------*/

    if (theme_options.gallery_location.includes(current_page)) {
        var media_query = window.matchMedia('(max-width: 767px)');
        media_query.addEventListener('change', function(e) {
            handle_breakpoint_change(e, theme_options);
        });
        handle_breakpoint_change(media_query, theme_options);
    }

    /*--
        Slick Slider Activation
    -----------------------------------*/

    // Blog Carousel
    $('.blog-carousel').slick({
        infinite: true,
        slidesToShow: 3,
        slidesToScroll: 1,
        focusOnSelect: false,
        prevArrow: '<button class="slick-prev">'+helper_icon_render('angle-left')+'</button>',
        nextArrow: '<button class="slick-next">'+helper_icon_render('angle-right')+'</button>',
        responsive: [{
                breakpoint: 991,
                settings: {
                    slidesToShow: 2
                }
            },
            {
                breakpoint: 767,
                settings: {
                    slidesToShow: 1,
                    adaptiveHeight: true
                }
            }
        ]
    });

    // Brand Carousel
    $('.brand-carousel').slick({
        infinite: true,
        slidesToShow: 5,
        slidesToScroll: 1,
        focusOnSelect: false,
        prevArrow: '<button class="slick-prev">'+helper_icon_render('angle-left')+'</button>',
        nextArrow: '<button class="slick-next">'+helper_icon_render('angle-right')+'</button>',
        responsive: [{
            breakpoint: 1199,
            settings: {
                slidesToShow: 4
            }
        }, {
            breakpoint: 991,
            settings: {
                slidesToShow: 3
            }
        }, {
            breakpoint: 767,
            settings: {
                slidesToShow: 2
            }
        }, {
            breakpoint: 575,
            settings: {
                slidesToShow: 1
            }
        }]
    });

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

    /*--
        Single Product Gallery Popup
    -----------------------------------*/
    (function() {
        var $productPopupGalleryBtn = $('.product-gallery-popup-container');
        var rawItems = $('.product-gallery-images').data('images') || [];

        function buildItems(list) {
            return list.map(function(it) {
                var t = (it.type || 'image').toLowerCase();

                if (t === 'video') {
                    var posterAttr = it.poster ? ' poster="'+ it.poster +'"' : '';
                    var typeHint = it.typeHint || 'video/mp4';
                    return {
                        w: it.w || 1280,
                        h: it.h || 720,
                        isVideo: true,
                        html:
                            '<div class="pswp__video">' +
                                '<video controls autoplay playsinline webkit-playsinline preload="auto"'+ posterAttr +'>' +
                                    '<source src="'+ it.src +'" type="'+ typeHint +'">' +
                                '</video>' +
                            '</div>'
                    };
                }

                return {
                    src: it.src,
                    w: it.w || 0,
                    h: it.h || 0
                };
            });
        }

        var items = buildItems(rawItems);

        function pauseAllVideos(pswpRoot) {
            $(pswpRoot).find('video').each(function(_, v) {
                try { v.pause(); v.currentTime = 0; } catch(e) {}
            });
        }

        $productPopupGalleryBtn.on('click', function(e) {
            e.preventDefault();

            var pswpElement = $('.pswp')[0],
                options = {
                    index: $(this).closest('.product-zoom').data('index'),
                    history: false,
                    focus: false,
                    closeOnScroll: false,
                    showAnimationDuration: 0,
                    hideAnimationDuration: 0,
                    shareEl: false,
                    zoomEl: true
                };
            var $gallery = new PhotoSwipe(pswpElement, PhotoSwipeUI_Default, items, options);
            $gallery.listen('gettingData', function(index, item) {
                if (!item.isVideo && (item.w < 1 || item.h < 1) && item.src) { // unknown size
                    var img = new Image();
                    img.onload = function() { // will get size after load
                        item.w = this.width; // set image width
                        item.h = this.height; // set image height
                        $gallery.invalidateCurrItems(); // reinit Items
                        $gallery.updateSize(true); // reinit Items
                    };
                    img.src = item.src; // let's download image
                }
            });

            $gallery.listen('beforeChange', function() { pauseAllVideos(pswpElement); });
            $gallery.listen('close', function() { pauseAllVideos(pswpElement); });

            $gallery.listen('afterChange', function() {
                var isVideo = !!($gallery.currItem && $gallery.currItem.isVideo);
                $(pswpElement).toggleClass('pswp--is-video', isVideo);
            });

            $gallery.init();
        });
    }());

    if (Modernizr.mq('(max-width:991px)')) {
        var $mobile_gallery = $('.product-detail .product-gallery-images-container');
        $mobile_gallery.on('beforeChange', function() {
            window.shopkit_pause_autoplay_videos($mobile_gallery);
        });
        $mobile_gallery.on('afterChange', function() {
            var $sound_video = $mobile_gallery.find('.slick-current video[data-autoplay-sound]');
            if ($sound_video.length) {
                window.shopkit_autoplay_video($sound_video[0]);
            }
        });
        $mobile_gallery.slick({
            dots: true,
            infinite: true,
            slidesToShow: 1,
            slidesToScroll: 1,
            adaptiveHeight: true,
            prevArrow: '<button class="slick-prev">'+helper_icon_render('angle-left')+'</button>',
            nextArrow: '<button class="slick-next">'+helper_icon_render('angle-right')+'</button>',
            mobileFirst: true,
            responsive: [
                {
                    breakpoint: 992,
                    settings: 'unslick'
                }
            ]
        });
    }

    var cart_mobile_query = window.matchMedia('(max-width: 767px)');

    function update_cart_view(is_mobile) {
        var $desktop = $('body.page-cart form .table-cart-products');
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
        var form_button = $this.parents('.mobile-cart').find('button[formaction*="cart/post/update"]');

        // The mobile-cart stepper auto-submits and reloads the page (which
        // re-enables the button), so guard it against a double-submit from rapid
        // taps. The product-page stepper has no submit/reload, so it must never
        // be disabled here — otherwise it locks after the first tap.
        if (form_button.length) {
            if ($this.prop('disabled')) return;
            $this.prop('disabled', true);
        }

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

        form_button.trigger('click');
    });
    // disable mobile cart product input
    $('.mobile-cart .input-qtd').attr('readonly', 'readonly');

    /*--
        Custom Scrollbar (Perfect Scrollbar)
    -----------------------------------*/
    $('.customScroll').perfectScrollbar({
        suppressScrollX: !0,
        wheelPropagation: true
    });

    /*--
        Select2
    -----------------------------------*/

    // Basic
    $('.select2-basic').each(function() {
        $(this).select2({
            dropdownParent: get_select2_dropdown_parent(this)
        });
    });
    // No Search Field
    $('.select2-noSearch').each(function() {
        var _this = $(this);
        var parent = _this.parent();
        var select2_options = {
            dropdownParent: get_select2_dropdown_parent(this),
            minimumResultsForSearch: Infinity,
        };
        if (_this.hasClass('select-product-options')) {
            select2_options.dropdownAutoWidth = true;
            select2_options.width = 'auto';
        }
        if (parent.hasClass('product-sorting')) {
            select2_options.templateSelection = function(state) {
                var selection = $("<span class='order_by_prefix d-none d-md-inline-block'>" + lang.storefront.layout.order_options.label + ": </span><span> " + state.text + "</span>");
                return selection;
            };
        }
        _this.select2(select2_options);
        $(document).on('mouseenter', '.select2-selection__rendered',  function () {
            $(this).removeAttr("title");
        });
    });

    $(window).on('scroll resize',  function () {
        $('.select-product-options').each(function() {
            $(this).select2('close');
        });
    });

    $('.product-sorting .select2-noSearch').on('select2:select', function(e) {
        var data = e.params.data;
        var order = data.id;
        var params = get_url_params();
        params['order_by'] = order;

        location.href = generate_url(params);
    });

    $('.has-float-label select').each(function() {
        select2_mobile_width($(this));
    });

    $('[data-toggle="tooltip"]').tooltip();

    /*--
        Isotpe
    -----------------------------------*/
    var $isotopeGrid = $('.isotope-grid');

    $isotopeGrid.imagesLoaded(function () {
        $isotopeGrid.masonry({
            itemSelector: '.grid-item',
            columnWidth: '.grid-sizer',
            horizontalOrder: true
        });
    });

    /*--
        Instagram Feed
    -----------------------------------*/
    if (typeof instagram_url !== 'undefined' && instagram_url) {
        var ig_username = instagram_url.replace(/^https?:\/\/[^\/]+\//, '').replace('/','');

        $.ajax({
            method: 'GET',
            cache: true,
            url: 'https://'+ location.host +'/instagram_feed/?store_alias=' + instagram_url,
            dataType: 'json'
        }).done(function( data ) {
            if(typeof data.ig_data !== 'undefined') {
                var ig_posts_to_show = data.ig_data.media.length >= 10 ? 10 : 5;
                $('.instagram-block').append('<ul></ul>');
                var $html = '<ul class="instagram_gallery">';

                $.each( data.ig_data.media, function( key, val ) {
                    if (key < ig_posts_to_show) {
                        var thumbnail = val.media_type == 'VIDEO' ? val.thumbnail_url : val.media_url;
                        $html += '<li class="col"><a href="'+val.permalink+'" target="_blank"><div><div style="background-image:url('+thumbnail+');"></div></div><span class="intagram-hover"><span class="instagram-logo">'+helper_icon_render('instagram')+'</span><span class="instagram-likes">'+helper_icon_render('heart')+' '+val.like_count+'</span><span class="instagram-comments">'+helper_icon_render('comment')+' '+val.comments_count+'</span></span></a></li>';
                    }
                });

                $html += '</ul>';

                $('.instagram-block-title').text('@' + data.ig_data.username);
                $('.instagram-block-title').html('<a href="https://instagram.com/'+ data.ig_data.username +'" class="link-inherit">@' + data.ig_data.username +'</a>');
                $('.instagram-block').html($html);
            }
        });
    }

    function initializeCarousel(target) {
        if (target.className == 'instagram_gallery') {
            $('.instagram-carousel1 .' + target.className).slick({
                infinite: true,
                slidesToShow: 5,
                slidesToScroll: 1,
                prevArrow: '<button class="slick-prev">'+helper_icon_render('angle-left')+'</button>',
                nextArrow: '<button class="slick-next">'+helper_icon_render('angle-right')+'</button>',
                responsive: [{
                    breakpoint: 119,
                    settings: {
                        slidesToShow: 4
                    }
                }, {
                    breakpoint: 991,
                    settings: {
                        slidesToShow: 3
                    }
                }, {
                    breakpoint: 767,
                    settings: {
                        slidesToShow: 2
                    }
                }, {
                    breakpoint: 575,
                    settings: {
                        slidesToShow: 1
                    }
                }]
            });
        }
    }

    const observerConfig = {
        childList: true,
        subtree: true
    };

    const observerCallback = function (mutationsList, observer) {
        for (let mutation of mutationsList) {
            if (mutation.type === 'childList' && mutation.addedNodes.length > 0) {
                mutation.addedNodes.forEach(node => {
                    if (node.nodeType === 1) {
                        initializeCarousel(node);
                    }
                });
            }
        }
    };

    const observer = new MutationObserver(observerCallback);
    const targetNode = document.querySelector('.instagram-block');
    if (targetNode) {
        observer.observe(targetNode, observerConfig);
    }

    /*--
        Post Share
    -----------------------------------*/
    $('.post-share').on('click', ".toggle", function () {
        var $this = $(this),
            $target = $this.parent();
        $target.hasClass('active') ? $target.removeClass('active') : $target.addClass('active');
    });

    /*--
    Magnific Popup
    -----------------------------------*/
    $('.video-popup').magnificPopup({
        type: 'iframe'
    });

    /*--
        Bootstrap
    -----------------------------------*/

    /* Accordion/Collapse */
    $('.collapse').on('show.bs.collapse', function (e) {
        $(this).closest('.card').addClass('active').siblings().removeClass('active');
    });
    $('.collapse').on('hide.bs.collapse', function (e) {
        $(this).closest('.card').removeClass('active');
    });

    (function (){
        var params = get_url_params();
        if (window.location.pathname == '/' && params['option']) {
            delete params["option"];
            var url = generate_url(params);
            window.history.replaceState(null, null, url);
        }
    })();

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

    $(document).on('click', 'a[data-toggle="quickview"]', function(e) {
        e.preventDefault();

        var $this = $(this),
            $quick_view_modal = $('#quickViewModal');
            $product_id = $this.data('product-id'),
            url = '//' + location.host + '/products.json?';

        // Reset modal
        var $quick_view_modal = $('#quickViewModal');

        if ($quick_view_modal.find('[data-product-images]').hasClass('slick-initialized')) {
            $quick_view_modal.find('[data-product-images]').slick('unslick');
        }
        $('[class*="app-shopkit-"]').each(function(index, el) {
            $(el).remove();
        });
        $quick_view_modal.find('.extra-options').remove();
        $quick_view_modal.find('[data-product-options] tbody').children().not('.quantity').remove();
        $quick_view_modal.find('[data-product-meta] tbody').html('');
        $quick_view_modal.find('[name="qtd"]').val('1').removeAttr('data-min data-max');

        $.getJSON(url, {'id': $product_id}, function(data) {
            // build modal
            if (data !== undefined) {

                var product = window.product = data.data;

                $quick_view_modal.attr('data-product', JSON.stringify(product));

                var product_is_vendible = product.status == 1 || (product.status == 3 && product.stock.stock_backorder);

                if (product.price_on_request) {
                    $('body').addClass('price-on-request');
                } else {
                    $('body').removeClass('price-on-request');
                }

                $quick_view_modal.find('[name="id_produto"]').val(product.id);

                // Quantity limits. A product with extra options starts at 1 unless the minimum is enforced for extras.
                var min_qty = product.stock.min_quantity;
                var max_qty = product.stock.max_quantity;

                if (user.wholesale === true) {
                    min_qty = product.stock.min_quantity_wholesale || (product.wholesale ? null : min_qty);
                    max_qty = product.stock.max_quantity_wholesale || (product.wholesale ? null : max_qty);
                }

                if (product.extra_options && !product.stock.min_quantity_enforce_extras) {
                    min_qty = null;
                }

                var $qty_input = $quick_view_modal.find('[name="qtd"]');
                $qty_input.val(min_qty || 1).attr('data-min', min_qty || 1);
                if (max_qty) {
                    $qty_input.attr('data-max', max_qty);
                }

                // Product images
                if (product.image.video_url) {
                    var $product_images_markup = '<div class="product-zoom" data-image="'+ product.image.full +'" data-video-url="'+ product.image.video_url +'"><video controls muted playsinline webkit-playsinline data-autoplay-sound="true" preload="auto" style="width:100%;height:auto" aria-label="' + (product.image.alt ? product.image.alt : product.title) + '"><source src="'+product.image.video_url+'">'+ (product.image.alt ? product.image.alt : product.title) +'</video></div>';
                } else {
                    var $product_images_markup = '<div class="product-zoom" data-image="'+ product.image.full +'"><img src="'+ product.image.full +'" title="'+ product.title +'" alt="'+ product.title +'"></div>';
                }

                if (product.images) {
                    for (var i = 0; i < product.images.length; i++) {
                        if (product.images[i].video_url) {
                            $product_images_markup += '<div class="product-zoom" data-image="'+ product.images[i].full +'" data-video-url="'+ product.images[i].video_url +'"><video controls muted playsinline webkit-playsinline data-autoplay-sound="true" preload="auto" style="width:100%;height:auto" aria-label="' + (product.images[i].alt ? product.images[i].alt : product.title) + '"><source src="'+product.images[i].video_url+'">' + (product.images[i].alt ? product.images[i].alt : product.title) + '</video></div>';
                        } else {
                            $product_images_markup += '<div class="product-zoom" data-image="'+ product.images[i].full +'"><img src="'+ product.images[i].full +'" title="'+ product.title +'" alt="'+ product.title +'"></div>';
                        }
                    }
                }
                $quick_view_modal.find('[data-product-images]').html($product_images_markup);
                $quick_view_modal.find('[data-product-title]').html(product.title);

                // Product price
                var $product_price_markup = '';
                if (product.price_on_request) {
                    $product_price_markup = '<span class="data-product-price price">' + lang.storefront.macros.product.price_on_request + '</span> &nbsp; <del class="product-price-promo promo-price"></del>';
                } else {
                    if (product.promo == true) {
                        $product_price_markup = '<span class="data-product-price price" data-price="' + product.price_promo + '">'+ product.price_promo_formatted +'</span> &nbsp; <del class="product-price-promo promo-price">'+ product.price_formatted +'</del>';
                    } else {
                        $product_price_markup = '<span class="data-product-price price" data-price="' + product.price + '">'+ product.price_formatted +'</span> &nbsp; <del class="product-price-promo promo-price"></del>';
                    }
                }

                $product_price_markup += '<div class="data-product-info margin-top-xs text-muted"><div>';

                if (user.wholesale && product.wholesale && store_settings.wholesale.show_regular_price) {
                    $product_price_markup += '<div class="small">';
                    $product_price_markup += lang.storefront.product.wholesale.regular_price + ' <span class="data-price-non-wholesale">'+ product.price_non_wholesale_formatted +'</span>';
                    $product_price_markup += '</div>';
                } else if (product.price_promo_percentage) {
                    $product_price_markup += '<div class="small promo-percentage">';
                    $product_price_markup += lang.storefront.script.product.discount_of + ' <strong><span class="data-promo-percentage">'+ product.price_promo_percentage +'</span>%</strong>.';
                    $product_price_markup += '</div>';
                }
                if (product.tax > 0) {
                    if (!store_settings.taxes.included) {
                        var tax_text = lang.storefront.script.product.tax.percentage_info;
                        var user_var_regex = /user\.l10n\.tax_name/g;
                        var product_var_regex = /product\.tax/g;
                        tax_text = tax_text.replace(user_var_regex, user.l10n.tax_name);
                        tax_text = tax_text.replace(product_var_regex, product.tax);
                        $product_price_markup += '<div class="small">'+ tax_text + '</div>';
                    } else {
                        $product_price_markup += '<div class="small">' + user.l10n.tax_name + ' ' + lang.storefront.script.product.tax_included_info + '</div>';
                    }
                }
                $product_price_markup += '</div></div>';
                if (product.stock.stock_show) {
                    $product_price_markup += '<div class="data-product-stock-info text-muted">';
                    $product_price_markup += '<small><strong class="data-product-stock_qty">'+ product.stock.stock_qty +'</strong> ' + lang.storefront.script.product.stock_info + '</small>';
                    $product_price_markup += '</div>';
                }

                $quick_view_modal.find('[data-product-price]').html($product_price_markup);

                if (product.campaign && product.campaign.campaign_layout == 'minimal_layout') {
                    var campaign_text = lang.storefront.product.script.campaign.description;
                    var start_date_var_regex = /product\.campaign\.start_date/g;
                    var end_date_var_regex = /product\.campaign\.end_date/g;

                    campaign_text = campaign_text.replace(start_date_var_regex, product.campaign.start_date_formatted);
                    campaign_text = campaign_text.replace(end_date_var_regex, product.campaign.start_date_formatted);

                    var campaign_description = '<p>'+product.campaign.title+'. '+campaign_text+'.</p><hr>';

                    $quick_view_modal.find('[data-product-description]').html(campaign_description + product.description);
                } else {
                    $quick_view_modal.find('[data-product-description]').html(product.description);
                }

                if (product.campaign && product.campaign.campaign_layout != 'minimal_layout') {
                    var price_original = product.price_vendible / (1 - (product.campaign.value / 100));
                    var discount_value = format_currency((price_original - product.price_vendible), store_currency);

                    var campaign_text = lang.storefront.product.script.campaign.full_description;
                    var discount_value_var_regex = /discount_value/g;
                    var campaign_value_var_regex = /campaign\.value/g;
                    var start_date_var_regex = /product\.campaign\.start_date/g;
                    var end_date_var_regex = /product\.campaign\.end_date/g;

                    campaign_text = campaign_text.replace(discount_value_var_regex, discount_value);
                    campaign_text = campaign_text.replace(campaign_value_var_regex, product.campaign.value);
                    campaign_text = campaign_text.replace(start_date_var_regex, product.campaign.start_date_formatted);
                    campaign_text = campaign_text.replace(end_date_var_regex, product.campaign.start_date_formatted);

                    var campaign_description = '<div class="callout callout-warning callout-campaign">' +
                    '<h4>'+helper_icon_render('bullhorn')+product.campaign.title+'</h4>'+
                    '<p>'+campaign_text+'</p>';

                    if (product.campaign.campaign_layout == 'show_countdown') {
                        campaign_description += '<div class="campaign-countdown simply-countdown hidden" data-start-date="'+product.campaign.start_date+'" data-end-date="'+product.campaign.end_date+'"></div>';
                    }

                    campaign_description += '</div>';
                    $quick_view_modal.find('[data-product-campaign]').html(campaign_description);
                }

                // Product options
                var $product_options_markup = '';
                var $product_extra_options_markup = '';

                if (product_is_vendible) {
                    if (product.option_groups) {
                        for (var i = 0; i < product.option_groups.length; i++) {
                            $product_options_markup += '<tr>';
                            $product_options_markup += '<td class="label">'+ product.option_groups[i].title +'</td>';
                            $product_options_markup += '<td class="value has-float-label"><select class="search-select select2-noSearch select-product-options" name="option[]" id="'+ str_slug(product.option_groups[i].title) +'">';
                            for (var j = 0; j < product.option_groups[i].options.length; j++) {
                                $product_options_markup += '<option value="'+ product.option_groups[i].options[j].id +'" data-title="'+ product.option_groups[i].options[j].title +'">'+ product.option_groups[i].options[j].title +'</option>';
                            }
                            $product_options_markup += '</select></td>';
                            $product_options_markup += '</tr>';
                        }
                    }

                    if(product.extra_options) {
                        $product_extra_options_markup += '<div class="extra-options margin-bottom ' + (product.option_groups || product_is_vendible == false  ? 'hidden' : '') + '">';
                        for (var i = 0; i < Object.keys(product.extra_options).length; i++) {
                            var extra_option = product.extra_options[Object.keys(product.extra_options)[i]];
                            var field_disabled = extra_option.required ? '' : 'disabled';
                            var field_required = extra_option.required ? 'required' : '';
                            var field_checked = extra_option.required ? 'checked' : '';
                            var field_hidden = extra_option.required ? '' : 'hidden';
                            var field_size = extra_option.size ? 'maxlength="'+ extra_option.size +'"' : 'maxlength="255"';
                            var field_tip = extra_option.description ? '<span data-toggle="tooltip" data-placement="top" title="'+ extra_option.description +'">'+helper_icon_render('question-circle')+'</span>' : '' ;
                            var field_description = extra_option.description ? extra_option.description : lang.storefront.product.extra_options.type_value;

                            $product_extra_options_markup += '<div class="extra-option margin-top-xs well well-sm" data-id="'+ extra_option.alias +'">';
                            if (extra_option.type == 'input') {
                                $product_extra_options_markup += '<div class="checkbox margin-0"><label><input type="checkbox" data-target="extra_options['+extra_option.alias+']" data-price="' + extra_option.price + '" '+ field_required + ' ' + field_checked + '> ' + extra_option.title + (extra_option.price ? ' - ' + extra_option.price_formatted : '' ) + '</label> ' +  field_tip + '</div><input type="text" class="margin-top-xs form-control ' + field_hidden + '" name="extra_options['+extra_option.alias+']" id="extra_options['+extra_option.alias+']" placeholder="'+ field_description +'" ' + field_required + ' ' + field_disabled + ' ' + field_size + '>';
                            } else if (extra_option.type == 'textarea') {
                                $product_extra_options_markup += '<div class="checkbox margin-0"><label><input type="checkbox" data-target="extra_options['+extra_option.alias+']" data-price="' + extra_option.price + '" '+ field_required + ' ' + field_checked + '> ' + extra_option.title + (extra_option.price ? ' - ' + extra_option.price_formatted : '' ) + '</label> ' + field_tip + '</div><textarea class="form-control ' + field_hidden + ' margin-top-xs" name="extra_options['+extra_option.alias+']" id="extra_options['+extra_option.alias+']" placeholder="'+ field_description +'" ' + field_required + ' ' + field_disabled + ' ' + field_size +'></textarea>';
                            } else if (extra_option.type == 'select') {
                                $product_extra_options_markup += '<div class="checkbox margin-0"><label><input type="checkbox" data-target="extra_options['+extra_option.alias+']" data-price="' + extra_option.price + '" '+ field_required + ' ' + field_checked + '> ' + extra_option.title + (extra_option.price ? ' - ' + extra_option.price_formatted : '' ) + '</label> ' + field_tip + '</div><select class="form-control ' + field_hidden + ' margin-top-xs" name="extra_options['+extra_option.alias+']" id="extra_options['+extra_option.alias+']" ' + field_required + ' ' + field_disabled + '><option value="" selected disabled>' + lang.storefront.product.extra_options.select_option + '</option>';
                                for (var j = 0; j < extra_option.options.length; j++) {
                                    $product_extra_options_markup += '<option value="' + extra_option.options[j] + '">' + extra_option.options[j] + '</option>';
                                }
                                $product_extra_options_markup += '</select>';
                            } else if (extra_option.type == 'checkbox') {
                                $product_extra_options_markup += '<div class="checkbox margin-0"><label><input type="checkbox" name="extra_options['+extra_option.alias+']" data-price="' + extra_option.price + '" id="extra_options['+extra_option.alias+']" value="1" ' + field_required + '> ' + extra_option.title + (extra_option.price ? ' - ' + extra_option.price_formatted : '') + '</label> '+ field_tip + '</div>';
                            } else if (extra_option.type == 'date') {
                                $product_extra_options_markup += '<div class="checkbox margin-0"><label><input type="checkbox" data-target="extra_options['+extra_option.alias+']" data-price="' + extra_option.price + '" ' + field_required + ' ' + field_checked + '> ' +  extra_option.title + (extra_option.price ? ' - ' + extra_option.price_formatted : '') + '</label> '+ field_tip + '</div><input type="text" data-datepicker class="form-control ' + field_hidden + ' margin-top-xs" name="extra_options['+extra_option.alias+']" id="extra_options['+extra_option.alias+']" placeholder="' + field_description + '" ' + field_required + ' ' + field_disabled + ' ' + field_size + '>';
                            } else if (extra_option.type == 'color') {
                                $product_extra_options_markup += '<div class="checkbox margin-0"><label><input type="checkbox" data-target="extra_options['+extra_option.alias+']" data-price="' + extra_option.price + '" ' + field_required + ' ' + field_checked  + '> ' + extra_option.title + (extra_option.price ? ' - ' + extra_option.price_formatted : '') + '<span class="extra-option-option-label hidden">- <span></span></span></label> ' + field_tip + '</div><div class="list-colors ' + field_hidden + ' margin-top-xs" name="extra_options['+extra_option.alias+']">';
                                for (var k = 0; k < extra_option.options.length; k++) {
                                    var option_background = extra_option.options[k].type == 'color' ? 'background:'+ extra_option.options[k].color +';' : 'background:url('+ extra_option.options[k].file.images.square +') center / contain no-repeat;';
                                    $product_extra_options_markup += '<label for="' + extra_option.alias + '_' + k + '" class="relative badge badge-md extra-option-badge margin-bottom-xs margin-right-xxs" data-toggle="tooltip" title="' + extra_option.options[k].title + '"><div class="badge-color" style="'+  option_background + '"></div><input type="radio" name="extra_options['+extra_option.alias+']" id="' + extra_option.alias + '_' + k + '" value="' + extra_option.options[k].title + '" ' + field_required + ' ' + field_disabled + ' ' + field_size + '></label>';
                                }
                                $product_extra_options_markup += '</div>';
                            }
                            $product_extra_options_markup += '</div>';
                        }
                        $product_extra_options_markup += '</div>';
                    }

                    $quick_view_modal.find('[data-product-options]').removeClass('d-none');
                } else {
                    $quick_view_modal.find('[data-product-options]').addClass('d-none');
                }

                $quick_view_modal.find('[data-product-options]').after($product_extra_options_markup);
                if ($quick_view_modal.find('input[data-datepicker]').length > 0) {
                    $('input[data-datepicker]').datetimepicker(options);
                }
                $quick_view_modal.find('[data-toggle="tooltip"]').tooltip();
                $quick_view_modal.find('[data-product-options] tbody').prepend($product_options_markup);

                $('.select-product-options', $quick_view_modal).each(function() {
                    if ($(this).hasClass("select2-hidden-accessible")) {
                        $(this).select2('destroy');
                    }
                    $(this).select2({
                        dropdownParent: get_select2_dropdown_parent(this),
                        minimumResultsForSearch: Infinity,
                        dropdownAutoWidth : true,
                        width: 'auto'
                    });
                });

                var wishlist_data = {};

                if (store_settings !== undefined) {
                    if (store_settings.cart.users_registration != 'disabled') {
                        if (!product.wishlist.status) {
                            wishlist_data['action'] = 'add';
                            wishlist_data['url'] = product.wishlist.add_url;
                            wishlist_data['html'] = helper_icon_render('heart');
                        } else {
                            wishlist_data['action'] = 'remove';
                            wishlist_data['url'] = product.wishlist.remove_url;
                            wishlist_data['html'] = helper_icon_render('heart', 'fill');
                        }
                    } else {
                        wishlist_data = null;
                    }
                }

                var $product_buttons_markup_margin = product_is_vendible ? "" : "margin-top";
                var $product_buttons_markup = '<div class="col-12 d-flex flex-row align-items-center '+ $product_buttons_markup_margin +' ">';

                if (product_is_vendible) {
                    $product_buttons_markup += '<div class="data-product-info">';
                    $product_buttons_markup += '<button type="submit" class="btn btn-primary" data-product-button-cart>'+helper_icon_render('cart-plus', 'fa-lg')+' ' + lang.storefront.layout.button.add_to_cart + '</button>';
                    if (wishlist_data) {
                        $product_buttons_markup += '<a href="'+ wishlist_data['url'] +'" class="btn btn-icon btn-wishlist" data-product-button-wishlist>'+ wishlist_data['html'] +'</a>';
                    }
                    $product_buttons_markup += '</div><div class="data-product-on-request">';
                    $product_buttons_markup += '<a href="'+ generate_url({'p':encodeURI(product.title)}, 'contact') +'" class="btn btn-primary price-on-request">'+helper_icon_render('envelope', 'fa-lg')+' ' + lang.storefront.product.contact.button + '</a>';
                    if (wishlist_data) {
                        $product_buttons_markup += '<a href="'+ wishlist_data['url'] +'" class="btn btn-icon btn-wishlist" data-product-button-wishlist>'+ wishlist_data['html'] +'</a>';
                    }
                    $product_buttons_markup += '</div>';
                } else if (product.status == 3) {
                    $product_buttons_markup += '<div class="well">' + lang.storefront.product.status.out_of_stock + '</div>';
                    if (wishlist_data) {
                        $product_buttons_markup += '<a href="'+ wishlist_data['url'] +'" class="btn btn-icon btn-wishlist" data-product-button-wishlist>'+ wishlist_data['html'] +'</a>';
                    }
                } else if (product.status == 4) {
                    $product_buttons_markup += '<div class="well">' + lang.storefront.product.status.soon + '</div>';
                    if (wishlist_data) {
                        $product_buttons_markup += '<a href="'+ wishlist_data['url'] +'" class="btn btn-icon btn-wishlist" data-product-button-wishlist>'+ wishlist_data['html'] +'</a>';
                    }
                }

                $product_buttons_markup += '</div>';

                $quick_view_modal.find('.product-buttons').html($product_buttons_markup);

                var $product_meta_markup = '';

                if (product.brand) {
                    $product_meta_markup += '<tr>';
                    $product_meta_markup += '<td class="label"><span title="' + lang.storefront.product.brand.label + '">' + lang.storefront.product.brand.label + '</span></td>';
                    $product_meta_markup += '<td class="value"><ul class="brand">';
                    $product_meta_markup += '<li><a href="'+ product.brand.url +'" rel="tag" title="'+ product.brand.title +'">'+ product.brand.title +'</a></li>';
                    $product_meta_markup += '</ul></td>';
                    $product_meta_markup += '</tr>';
                }

                if (product.reference && theme_options.show_product_sku) {
                    $product_meta_markup += '<tr>';
                    $product_meta_markup += '<td class="label"><span title="' + lang.storefront.product.sku.label + '">' + lang.storefront.product.sku.label + '</span></td>';
                    $product_meta_markup += '<td class="value"><span class="sku" title="'+ product.reference +'">'+ product.reference +'</span></td>';
                    $product_meta_markup += '</tr>';
                }

                if (product.barcode && theme_options.show_product_barcode) {
                    $product_meta_markup += '<tr>';
                    $product_meta_markup += '<td class="label"><span title="' + lang.storefront.product.ean.label + '">' + lang.storefront.product.ean.label + '</span></td>';
                    $product_meta_markup += '<td class="value"><span class="ean" title="'+ product.barcode +'">'+ product.barcode +'</span></td>';
                    $product_meta_markup += '</tr>';
                }

                var active_categories = product.categories ? $.grep(product.categories, function(category){return category.active;}) : null;

                if (active_categories.length) {
                    $product_meta_markup += '<tr>';
                    $product_meta_markup += '<td class="label"><span title="' + lang.storefront.layout.categories.title + '">' + lang.storefront.layout.categories.title + '</span></td>';
                    $product_meta_markup += '<td class="value"><ul class="product-category">';
                    for (var i = 0; i < active_categories.length; i++) {
                        $product_meta_markup += '<li><a href="'+ active_categories[i].url +'" rel="tag" title="'+ active_categories[i].title +'">'+ active_categories[i].title +'</a></li>';
                    }
                    $product_meta_markup += '</ul></td>';
                    $product_meta_markup += '</tr>';
                }

                if (product.tags.length) {
                    $product_meta_markup += '<tr>';
                    $product_meta_markup += '<td class="label"><span title="' + lang.storefront.product.tags.label + '">' + lang.storefront.product.tags.label + '</span></td>';
                    $product_meta_markup += '<td class="value"><ul class="product-tags">';
                    for (var i = 0; i < product.tags.length; i++) {
                        $product_meta_markup += '<li><a href="'+ product.tags[i].url +'" rel="tag" title="'+ product.tags[i].title +'">'+ product.tags[i].title +'</a></li>';
                    }
                    $product_meta_markup += '</ul></td>';
                    $product_meta_markup += '</tr>';
                }

                if (product.custom_fields) {
                    for (var i = 0; i < Object.keys(product.custom_fields).length; i++) {
                        var p_custom_field = product.custom_fields[Object.keys(product.custom_fields)[i]];
                        $product_meta_markup += '<tr>';
                        $product_meta_markup += '<td class="label"><span title="'+ p_custom_field.title +'">'+ p_custom_field.title +'</span></td>';
                        $product_meta_markup += '<td class="value"><ul>';
                        for (var j = 0; j < p_custom_field.values.length; j++) {
                            if (p_custom_field.type == 'select' && p_custom_field.filter) {
                                $product_meta_markup += '<li><a href="'+ generate_url({'filter_custom_fields':encodeURI(p_custom_field.custom_field_id + '[' + p_custom_field.values[j].id_value + ']')}, 'catalog') +'" title="'+ p_custom_field.values[j].value +'">'+ p_custom_field.values[j].value +'</a></li>';
                            } else {
                                $product_meta_markup += '<li><span rel="tag" title="'+ p_custom_field.values[j].value +'">'+ p_custom_field.values[j].value +'</span></li>';
                            }
                        }
                        $product_meta_markup += '</ul></td></tr>';
                    }
                }

                if (product.file) {
                    $product_meta_markup += '<tr>';
                    $product_meta_markup += '<td class="label"><span>' + lang.storefront.product.download_file.label + '</span></td>';
                    $product_meta_markup += '<td class="value"><ul class="product-file">';
                    $product_meta_markup += '<li><a target="_blank" href="'+ product.file +'">'+helper_icon_render('download')+' ' + lang.storefront.product.download_file.button + '</a></a></li>';
                    $product_meta_markup += '</ul></td>';
                    $product_meta_markup += '</tr>';
                }

                $product_meta_markup += '<tr>';
                $product_meta_markup += '<td class="label"><span>' + lang.storefront.product.share.label + '</span></td>';
                $product_meta_markup += '<td class="va">';
                $product_meta_markup += '<div class="product-share">';
                $product_meta_markup += '<a href="http://www.facebook.com/sharer.php?u='+ product.url +'">'+helper_icon_render('facebook-f')+'</a>';
                $product_meta_markup += '<a href="http://www.facebook.com/dialog/send?app_id=229578494202981&link='+ product.url +'&redirect_uri='+ product.url +'">'+helper_icon_render('facebook-messenger')+'</a>';
                $product_meta_markup += '<a href="https://wa.me/?text='+ encodeURI(product.title + ': ' + product.url) +'">'+helper_icon_render('whatsapp')+'</a>';
                $product_meta_markup += '<a href="https://twitter.com/share?url='+ product.url +'&text='+ product.excerpt +'">'+helper_icon_render('twitter')+'</a>';
                $product_meta_markup += '<a href="https://pinterest.com/pin/create/bookmarklet/?media='+ product.image.full +'&url='+ product.url +'&description='+ product.title +'">'+helper_icon_render('pinterest')+'</a>';
                $product_meta_markup += '</div>';
                $product_meta_markup += '</td>';
                $product_meta_markup += '</tr>';

                $quick_view_modal.find('[data-product-meta] tbody').html($product_meta_markup);

                $(document).trigger('render_app_product_reviews');
                $(document).trigger('render_app_price_history');
                $(document).trigger('render_app_upload_file');
                if (product.type != 'digital') {
                    $(document).trigger('render_app_shipping_info');
                }
                $(document).trigger('render_app_stock_alert');

                var $quickview_gallery = $('.product-gallery-slider-quickview');
                $quickview_gallery.on('beforeChange', function() {
                    window.shopkit_pause_autoplay_videos($quickview_gallery);
                });
                $quickview_gallery.on('afterChange', function() {
                    var $sound_video = $quickview_gallery.find('.slick-current video[data-autoplay-sound]');
                    if ($sound_video.length) {
                        window.shopkit_autoplay_video($sound_video[0]);
                    }
                });
                $quickview_gallery.slick({
                    dots: true,
                    infinite: true,
                    slidesToShow: 1,
                    slidesToScroll: 1,
                    adaptiveHeight: true,
                    fade: true,
                    prevArrow: '<button class="slick-prev">'+helper_icon_render('angle-left')+'</button>',
                    nextArrow: '<button class="slick-next">'+helper_icon_render('angle-right')+'</button>'
                });
                $('.customScroll').perfectScrollbar('update');

                if ($('body').hasClass('feather')) {
                    feather.replace();
                }

                $quick_view_modal.modal('show');
            }
        });

        if ($('.extra-options:visible').length && theme_options.show_product_extra_options_price == 'show') {
            calc_extra_options_price();
        }
    });

    $('body').on('shown.bs.modal', '#quickViewModal', function (e) {
        product_options(product, true);
        $('.select-product-options').each(function() {
            $(this).select2('destroy');
            $(this).select2({
                dropdownParent: get_select2_dropdown_parent(this),
                minimumResultsForSearch: Infinity,
                dropdownAutoWidth : true,
                width: 'auto'
            });

        });
        $('.product-gallery-slider-quickview').slick('setPosition');
        if (Modernizr.mq('(min-width:992px)')) {
            $('.product-images').parent().css('min-height', calc_quickview_min_height());
        }
    });

    $('body').on('shown.bs.modal', '#return-modal', function (e) {
        $('#reason').select2('destroy');
        $('#reason').select2({
            dropdownParent: get_select2_dropdown_parent($('#reason')),
            minimumResultsForSearch: Infinity,
            dropdownAutoWidth : true,
            width: 'auto'
        });
    });

    $(document).on('select2:opening select2:open', '.modal select', function (e) {
        var modal_body = $(this).closest('.modal').find('.modal-body');

        if (!modal_body.length) {
            return;
        }

        modal_body.css('overflow', 'visible');

        setTimeout(function () {
            modal_body.css('overflow', 'auto');
        }, 0);
    });

    (function () {
        var restored = home_load_more_restore(lazyLoadInstance);

        $('.home-load-more:not(.ignore-on-load)').each(function(index, el) {
            var _this = $(this);

            if ($.inArray(el, restored) !== -1) {
                return;
            }

            home_load_more(_this, lazyLoadInstance, false);
            if (_this.is(':visible')) {
            }
        });
    })();

    $(window).on('pagehide', home_load_more_save_scroll);

    $(document).on('click', '.home-load-more', function(event) {
        event.preventDefault();

        var $this = $(this);
        $this.html(helper_icon_render('plus', 'fa-spin')+' ' + lang.storefront.script.loading.text).addClass('loaded');

        home_load_more($this, lazyLoadInstance);
    });

    /*--
    Scroll Up
    -----------------------------------*/
    $.scrollUp({
        scrollText: helper_icon_render('arrow-up'),
    });

    var scroll_up = document.getElementById("scrollUp");

    if ($('body').hasClass('feather')) {
        var scroll_up_observer = new MutationObserver(mutations => {
            mutations.forEach(mutation => {
                if (getComputedStyle(scroll_up).display !== "none") {
                    feather.replace();
                    scroll_up_observer.disconnect();
                }
            });
        });

        scroll_up_observer.observe(scroll_up, { attributes: true, attributeFilter: ["style"] });
    }

	update_scroll_up_position(scroll_up);

    if ($('.products').length > 0){
        $('body .products-list > .container').jscroll({
            nextSelector: '.pagination .active+li a',
            contentSelector: '.products-list',
            pagingSelector: '.products-list .pagination',
            loadingHtml: '<small>'+helper_icon_render('circle-notch')+' ' + lang.storefront.script.loading.text +'</small>'
        });
    }

    $('.product-tab-list li').hover(function() {
        $(this).addClass('hovered');
        $(this).parent().find('a.active').addClass('temp-not-active');
        $('a', this).addClass('temp-active');
    }, function(){
        $(this).removeClass('hovered');
        $(this).parent().find('a').removeClass('temp-not-active');
        $('a', this).removeClass('temp-active');
    });

    $('form').submit(function() {
        $('body').css({ 'cursor': 'wait' });
        $(this).find('input[type=submit], button').prop('disabled', true);
    });

    $(document).on('click', '.page-signup .shopkit-auth-link-recover', function() {
        location.href = $(this).attr('href');
    });

    if (qs.recover && $('body').hasClass('page-signin')) {
        setTimeout(function() {
            $('.page-signin .shopkit-auth-link-recover').trigger('click');
        }, 5);
    }

    //Event on change
    $(document).on('change', '.select-product-options', function() {
        if (typeof product === 'undefined') {
            var product_data = $('.select-product-options').parents().find('[data-product]').attr('data-product');
            if (product_data) {
                product = JSON.parse(product_data);
            } else {
                return false;
            }
        }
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

    $(document).on('click', '.product-tab-list li a', function(e) {
        var _this = $(this);
        var target = _this.attr('href');
        var target_container = _this.parents('.home-products').find(target).children('.products');

        if(!$(target_container).hasClass('loaded')){
            home_load_more(target_container, lazyLoadInstance);
        }
    });

    $('.product-description table, .product-infor-tab-content table, .page-page table').addClass('table').addClass('table-bordered').addClass('table-product-content');
    $('.product-description table, .product-infor-tab-content table, .page-page table').wrap('<div class="table-responsive"></div>');

    $('.product-info-tab-list li:first-child a').trigger('click');
    $('.product-info-tab-list li:first-child a').on('click', function() {
        $('.fb-comments').each(function() {
            $(this).attr('data-width', $(this).parent().width());
        });
    });

    //Billing / Delivery data
    $(document).on('change', '#billing_info_same_delivery', function(event) {
        var _this = $(this);
        var target = _this.data('target');
        $(target).toggleClass('d-none');
    });

    $(document).on('focusout blur', 'input[name$=zip_code]', function(e) {
        set_country_by_postal_code($(this));
    });

    $('.payment-methods .list-radio-block.list-group-item-active').find('select#pick_up_location').prop('required', true);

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

    $('[id^="app_shopkit"] input:not([type="checkbox"]):not([type="hidden"]), [id^="app_shopkit"] textarea, select[name="pickup"]').each(function() {
        var $this = $(this);
        var $this_parent = $this.parent();
        if (!$this_parent.hasClass('has-float-label')) {
            $this_parent.addClass('has-float-label');
            $this.insertBefore($this.siblings('label')).addClass('form-control');
            $this.attr('placeholder', $this.attr('placeholder') ? $this.attr('placeholder') : ' ' );
        }
    });

    //Cart / Shopkit functions
    check_shipping($('input[name="pagamento"]:checked'));

    $(document).on('change', 'input[name="pagamento"]', function() {
        check_shipping($(this));
    });

    $(window).resize(function() {
        check_table_responsive();
        check_product_columns_view();

        if (Modernizr.mq('only screen and (min-width: 768px) and (max-width: 991px)')) {
            if (typeof $('body.page-cart form table.cart-wishlist-table + .table-footer').next('.order-resume')[0] === 'undefined') {
                $('body.page-cart .order-resume').insertAfter('table.cart-wishlist-table + .table-footer');
            }
        } else {
            $('body.page-cart .order-resume').prependTo($('.order-resume-container'));
        }

        if (!Modernizr.touch) {
            $('.product-zoom').each(function () {
                var $this = $(this),
                    $image = $this.data('image'),
                    $video = $this.data('video-url');
                if (!$video) {
                    $this.zoom({
                        url: $image
                    });
                }
            });
        } else {
            $('.product-zoom').each(function () {
                var $this = $(this);
                $this.trigger('zoom.destroy');
            });
        }

        if (Modernizr.mq('(max-width:767px)')) {
            $('.has-float-label select').each(function() {
                select2_mobile_width($(this));
            });
        }

    }).resize();

    $('a[data-toggle="tab"]').on('shown.bs.tab', function (e) {
        check_table_responsive();
        check_table_has_mask();
    });

    check_table_has_mask();

    $('[data-svg]').each(function() {
        $(this).css({
            'mask-image': 'url("'+ $(this).attr('data-svg') +'")',
            '-webkit-mask-image': 'url("'+ $(this).attr('data-svg') +'")'
        });
    });

    $.scrollTo($('.callout:not(.hidden):not(#withdrawal):visible'), 500, {offset: -($('.sticky-header').height() + 30)});

    //Related products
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
                    _this.find('.product-related-products, .cart-related-products').html(data);
                    _this.removeClass('hidden');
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

    if (theme_options.show_product_extra_options_price == 'show') {
        $(document).on('change', '.extra-options [type="checkbox"]', function(event) {
            calc_extra_options_price();
            update_tier_prices_with_extras();
        });
    }
});

$(window).load(function() {

    if ($('.section .product-tab-list li').length > 0) {
        $('.section .product-tab-list li:visible:first a').trigger('click');
    }

    $('.fb-page').each(function() {
        $(this).attr('data-width', $(this).parent().width());
    });

    //Force first option to be triggered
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

    //Fix whatsapp widget z-index
    if (typeof $('[id^="gb-widget"]')[0] != 'undefined') {
        $('[id^="gb-widget"]')[0].style.setProperty( 'z-index', '10', 'important' );
    }

    var limit_birthday_date = new Date().toISOString().split('T')[0];
    $('.page-account-profile #birthday').attr('max', limit_birthday_date);
});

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

function enable_shipping() {
    $('.shipping-methods').removeClass('disabled').find('input').prop('disabled', false);
}

function disable_shipping() {
    $('.shipping-methods').addClass('disabled').find('input').prop('disabled', true);
}

function check_shipping(el) {
    if (el.prop('value') == 'pick_up') {
        disable_shipping();
    } else {
        enable_shipping();
    }
}

function home_load_more(el, lazy, show_output=true) {
    if (!el.length || el.data('loading')) {
        return false;
    }

    var _this = el;
    var params = _this.data();
    params['page'] = params['page'] ? params['page'] : 2;
    params['total_count'] = false;
    var url = params['href'];
    var type = el[0].nodeName;

    $.get(url, params, function(data) {
        if (data) {
            if (show_output) {
                params['page']++;

                var output = $(data);
                var is_last_page = output.filter('.col').length < parseInt(params['limit']);

                if (type == 'A') {
                    _this.html(helper_icon_render('plus')+' ' + lang.storefront.script.loading.text);
                }

                _this.parent().find('.home-load-more').attr('data-page', params['page']);

                output.data(params);

                if (type == 'A') {
                    var products = $(_this).parent().siblings('.products');

                    products.append(output).addClass('loaded');

                    home_load_more_save(_this, products.children('.col').length, is_last_page);
                } else {
                    $(_this).empty();
                    $(_this).append(output);
                    $(_this).addClass('loaded');
                }

                $(document).trigger('refresh_product_reviews_on_product_list');

                if ($('body').hasClass('feather')) {
                    feather.replace();
                }
                lazy.update();

                if (is_last_page && type == 'A') {
                    _this.addClass('hidden');
                    return;
                }
            }

            _this.removeClass('hidden');
        } else {
            _this.addClass('hidden');
        }
    }).always(function() {
        _this.removeData('loading');
    });

    _this.data('loading', true);
    _this.removeData('total_count');
}

function home_load_more_save(el, loaded, is_last_page) {
    var state = $.extend({}, window.history.state);

    state.loaded_more = $.extend({}, state.loaded_more);
    state.loaded_more[$('.home-load-more').index(el)] = {loaded: loaded, last: is_last_page};

    window.history.replaceState(state, document.title);
}

function home_load_more_save_scroll() {
    var state = window.history.state;

    if (!state || !state.loaded_more) {
        return;
    }

    state.scroll = window.pageYOffset;

    window.history.replaceState(state, document.title);
}

var home_load_more_max_request = 50;

function home_load_more_restore(lazy) {
    var state = window.history.state;
    var targets = [];
    var restored = [];

    if (!state || !state.loaded_more) {
        return restored;
    }

    $('.home-load-more').each(function(index) {
        var limit = parseInt($(this).data('limit'));
        var entry = state.loaded_more[index];

        if (entry && limit && entry.loaded > limit) {
            targets.push({el: $(this), limit: limit, loaded: entry.loaded, last: entry.last});
            restored.push(this);
        }
    });

    if (!targets.length) {
        return restored;
    }

    var pending = targets.length;
    var restored_all = true;

    if ('scrollRestoration' in window.history) {
        window.history.scrollRestoration = 'manual';
    }

    $.each(targets, function(index, target) {
        var _this = target.el;
        // The products endpoint serves at most home_load_more_max_request products per request.
        var requests = Math.ceil(target.loaded / home_load_more_max_request);
        var output = new Array(requests);
        var received = 0;

        $.each(output, function(request) {
            var offset = request * home_load_more_max_request;
            var params = $.extend({}, _this.data());

            delete params['page'];
            params['offset'] = offset;
            params['limit'] = Math.min(home_load_more_max_request, target.loaded - offset);
            params['total_count'] = false;

            $.get(params['href'], params, function(data) {
                output[request] = $(data);
            }).always(function() {
                received++;

                if (received < requests) {
                    return;
                }

                var complete = true;

                $.each(output, function(key, value) {
                    if (!value || !value.filter('.col').length) {
                        complete = false;
                    }
                });

                if (complete) {
                    var products = _this.parent().siblings('.products').empty().addClass('loaded');

                    $.each(output, function(key, value) {
                        products.append(value);
                    });

                    var count = products.children('.col').length;

                    _this.attr('data-page', Math.floor(count / target.limit) + 1);
                    _this.data('page', Math.floor(count / target.limit) + 1);

                    if (target.last || count < target.loaded) {
                        _this.addClass('hidden');
                    } else {
                        _this.removeClass('hidden');
                    }

                    $(document).trigger('refresh_product_reviews_on_product_list');

                    if ($('body').hasClass('feather')) {
                        feather.replace();
                    }

                    lazy.update();
                } else {
                    restored_all = false;

                    home_load_more(_this, lazy, false);
                }

                pending--;

                if (pending) {
                    return;
                }

                if (restored_all && state.scroll) {
                    window.scrollTo(0, state.scroll);
                }

                if ('scrollRestoration' in window.history) {
                    window.history.scrollRestoration = 'auto';
                }
            });
        });
    });

    return restored;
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

        if ($('.select-product-options').length == 1 && onload == true && !$('.select-product-options').hasClass('product-option-text-loaded')) {
            $('.select-product-options').addClass('product-option-text-loaded');
            $.each(product.options, function(key, option){
                var $option = $('.select-product-options option[value="'+ option.id_variant_1 +'"]'),
                    $option_text = $option.text();
                if (option.price_on_request) {
                    $option_text += (' - ' + lang.storefront.macros.product.price_on_request);
                } else {
                    if (option.price !== null) {
                        var option_display_price = option.promo ? option.price_promo_formatted : option.price_formatted;
                        option_display_price += product.stock.stock_enabled && !product.stock.stock_backorder && !option.stock ? ' (' + lang.storefront.script.product.not_available + ')' : '';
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

                        $('.product-summery .data-price-non-wholesale').text(response.price_non_wholesale_formatted);

                        if (response.promo === true) {
                            $('.promo-price').text(response.price_formatted);
                            price_txt = response.price_promo_formatted;
                            $('.data-product-price').data('price', response.price_promo);

                            if (response.price_promo_percentage) {
                                $('.product-summery .promo-percentage').removeClass('hidden');
                                $('.product-summery .data-promo-percentage').text(response.price_promo_percentage);
                            }
                        } else {
                            $('.promo-price').text('');
                            price_txt = response.price_formatted;
                            $('.data-product-price').data('price', response.price);
                            $('.product-summery .promo-percentage').addClass('hidden');
                            $('.product-summery .data-promo-percentage').text('');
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

                if (Modernizr.mq('(max-width: 991px)') && response.image && response.image.full.indexOf('no-img') <= 0) {
                    var image_selected = $('.product-zoom[data-image="' + response.image.full + '"]').attr('data-index');
                    $('.product-gallery-images-container').slick('slickGoTo', image_selected);
                } else {
                    if (!onload) {
                        var image_selected = $('.product-zoom[data-image="' + response.image.full + '"]');
                        $.scrollTo(image_selected, 500, {offset: -($('.sticky-header').height())});
                    }
                }

                if (response.wishlist) {
                    if (response.wishlist.status) {
                        wishlist_html = helper_icon_render('heart', 'fill');
                        wishlist_url = response.wishlist.remove_url;
                    } else {
                        wishlist_html = helper_icon_render('heart');
                        wishlist_url = response.wishlist.add_url;
                    }
                    $('.btn-wishlist').html(wishlist_html).attr('href', wishlist_url);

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
                    if (Modernizr.mq('(max-width: 991px)')) {
                        var image_selected = $('.product-zoom[data-image="' + response.image.full + '"]').attr('data-index');
                        $('.product-gallery-images-container').slick('slickGoTo', image_selected);
                    } else {
                        if (!onload) {
                            var image_selected = $('.product-zoom[data-image="' + response.image.full + '"]');
                            $.scrollTo(image_selected, 500, {offset: -($('.sticky-header').height())});
                        }
                    }
                }
            }

            $(document).trigger('trigger_product_options', response);

            if (disable_form_product === true) {
                $('.promo-price').text('');
                $('.product-summery .promo-percentage').addClass('hidden');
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
            $('.qty-limits').toggleClass('hidden', disable_form_product);

            product_options_url();

            $('.select-product-options').each(function() {
                $(this).select2('destroy');
                $(this).select2({
                    dropdownParent: get_select2_dropdown_parent(this),
                    minimumResultsForSearch: Infinity,
                    dropdownAutoWidth : true,
                    width: 'auto'
                });
            });

        }, 'json');
    } else {
        $('.add-cart').addClass('form-enabled');
        $('.extra-options').removeClass('hidden').find('input, select, textarea').prop('disabled', false);
    }
}

function product_options_url() {

    if (typeof product === 'undefined') {
        var product_data = $('.select-product-options').parents().find('[data-product]').attr('data-product');
        if (product_data) {
            product = JSON.parse(product_data);
        }
    }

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

function get_url_params() {
    var query_strings = {};
    location.search.substr(1).split("&").forEach(function(item) {if(item){query_strings[item.split("=")[0]] = item.split("=")[1];}});
    return query_strings;
}

function generate_url(params, pathname='', remove_pagination=true) {
    var i = 0, key,
        url = '//' + location.host + location.pathname;
    var segments = location.pathname.split('/');

    if (!isNaN(segments[segments.length - 1]) && segments[segments.length - 1] == parseFloat(segments[segments.length - 1])) {
        segments.pop();
        url = '//' + location.host + segments.join('/');
    }

    if (pathname) {
        segments.push(pathname);
        url = '//' + location.host + segments.join('/');
    }

    for (key in params) {
        if (i === 0) {
            url += "?";
        } else {
            url += "&";
        }
        url += key;
        url += '=';
        url += params[key];
        i++;
    }
    return url;
}

function check_table_responsive() {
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
}

function check_table_has_mask() {
    $('.table-responsive.has-mask').scroll(function() {
        var _this = $(this);
        var scroll_position = _this.scrollLeft();

        if (scroll_position > 0) {
            _this.addClass('mask-hidden');
        } else {
            _this.removeClass('mask-hidden');
        }
    });
}

function select2_mobile_width(el) {
    var _this = el;
    var _this_select2 = _this.parent().find('.select2-dropdown');
    _this_select2.css({
        'width': '100vw',
        'transform': 'translate(-'+ _this.offset().left +'px)'
    });
    return false;
}

function in_quickview(target) {
    var _this = typeof target === 'string' ? $(target) : target;
    var _this_parent_quickview = _this.parents('#quickViewModal');

    if (_this_parent_quickview.length) {
        return true;
    } else {
        return false;
    }
}

function calc_quickview_min_height() {
    var height = 0;
    $('.product-summery-quickview .product-title, .product-summery-quickview .product-price, .product-summery-quickview .product-description, .product-summery-quickview .add-cart').each(function() {
        height += $(this).outerHeight(true);
    });

    return height;
}

function str_slug (str) {
    str = str.replace(/^\s+|\s+$/g, '');
    str = str.toLowerCase();
      var from = "àáäâèéëêìíïîòóöôùúüûñç·/_,:;";
    var to   = "aaaaeeeeiiiioooouuuunc------";
    for (var i=0, l=from.length ; i<l ; i++) {
        str = str.replace(new RegExp(from.charAt(i), 'g'), to.charAt(i));
    }

    str = str.replace(/[^a-z0-9 -]/g, '')
        .replace(/\s+/g, '-')
        .replace(/-+/g, '-');
    return str;
}

function reset_brands_slide (){
    $('.brand-carousel').slick('setPosition');
}

function handle_breakpoint_change(e, theme_options) {
    var gallery_type = e.matches ? 'mobile' : 'desktop';

    destroy_slideshow();

    if (gallery_type === 'mobile') {
        load_slideshow('mobile', (theme_options.gallery_type === 'products' ? theme_options.gallery : theme_options.mobile_gallery), theme_options);
        document.documentElement.style.setProperty('--header-height', ($('.mobile-header').outerHeight() + $('.topbar-section').outerHeight()));
    } else {
        load_slideshow('desktop', theme_options.gallery, theme_options);
        document.documentElement.style.setProperty('--header-height', ($('.header-section').outerHeight() + $('.topbar-section').outerHeight()));
    }
}

function load_slideshow(type, gallery, theme_options) {
    var slideshow = $('.home3-slider');

    if (type == 'mobile') {
        $('.home3-slider').addClass('slideshow-gallery-mobile');
    } else {
        $('.home3-slider').addClass('slideshow-gallery');
    }

    if (gallery && gallery.length) {
        var normal_delay = parseInt(theme_options.slideshow_slide_speed * 1000);
        var hold_delay = 3600 * 1000;
        $('.home3-slider').attr('data-slides_count', gallery.length);

        for (var i = 0; i < gallery.length; i++) {
            var has_slide_content = (gallery[i].title || gallery[i].button || gallery[i].description) ? 'has-slide-content' : '';
            var slideshow_content = has_slide_content ? ('<div class="home3-slide-content-wrapper"><div class="home3-slide-content">' + (gallery[i].title ? (gallery[i].link ? '<h2 class="sub-title"><a href="'+gallery[i].link+'">'+gallery[i].title+'</a></h2>' : '<h2 class="sub-title">'+gallery[i].title+'</h2>') : '') + (gallery[i].description ? '<h3 class="title">'+gallery[i].description+'</h3>' : '') + (gallery[i].button ? '<div class="link"><a href="'+gallery[i].button_link+'" '+(gallery[i].target_blank == '1' ? 'target="_blank"' : '' )+ 'class="btn btn-default '+theme_options.button_default_shadow+'">'+gallery[i].button+'</a></div>' : '') + '</div></div>') : '';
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
                slideshow_slide = '<div class="home3-slide-item swiper-slide slide-video '+has_slide_content+'"'+(i == 0 ? 'data-swiper-autoplay="3600000"' : '')+'>' +
                    '<video class="slide-video-element" ' + (i == 0 ? 'autoplay ' : '') + 'muted playsinline webkit-playsinline '+(gallery.length == 1 ? 'loop ' : '')+'preload="auto" poster="'+poster_url+'" data-size="'+theme_options.slideshow_background_size+'" aria-label="'+(gallery[i].image.alt ? gallery[i].image.alt : gallery[i].title)+'">' +
                    '<source src="'+video_url+'" type="video/mp4">' +
                    (gallery[i].image.alt ? gallery[i].image.alt : gallery[i].title) +
                    '</video>' +
                    slideshow_content +
                    '</div>';
            } else {
                slideshow_slide = '<div class="home3-slide-item swiper-slide '+has_slide_content+'" data-bg-image="'+gallery[i].image.full+'" style="background-image:url('+gallery[i].image.full+')">' + slideshow_content + '</div>';
            }
            $('.home3-slider .swiper-wrapper').append(slideshow_slide);
        }

        function is_slide_video(item) {
            return item.is_video === true || item.is_video === 'true' || item.is_video === '1' || item.is_video === 1 || (item.video_url && item.video_url !== '' && item.video_url !== 'undefined');
        }

        var first_slide_video = is_slide_video(gallery[0]);
        var initial_delay = first_slide_video ? hold_delay : normal_delay;

        function set_autoplay_delay(swiper, ms) {
            if (swiper.params.autoplay) {
                swiper.params.autoplay.delay = ms;
                swiper.autoplay.stop();
                swiper.autoplay.start();
            }
        }

        function handle_current_slide(swiper) {
            $('.slide-video-element').each(function () {
                this.pause();
                $(this).off('ended._swiperVideoOnce loadedmetadata._swiperVideoOnce');
            });

            var $current = swiper.slides.eq(swiper.activeIndex);
            if ($current.hasClass('slide-video')) {
                var video = $current.find('video')[0];
                if (video) {
                    set_autoplay_delay(swiper, hold_delay);

                    if (video.readyState < 2) {
                        $(video).one('loadedmetadata._swiperVideoOnce', function () {
                            video.currentTime = 0;
                            video.play().catch(() => {});
                        });
                    }
                    video.currentTime = 0;
                    video.play().catch(() => {});

                    $(video).one('ended._swiperVideoOnce', function () {
                        set_autoplay_delay(swiper, normal_delay);
                        if (swiper.slides.eq(swiper.activeIndex).is($current)) {
                            swiper.slideNext();
                        }
                    });
                } else {
                    set_autoplay_delay(swiper, normal_delay);
                }
            } else {
                set_autoplay_delay(swiper, normal_delay);
            }
        }

        var swiper_inst = new Swiper(slideshow[0], {
            loop: $('.home3-slider').data('slides_count') > 1 ? true : false,
            initialSlide: 0,
            speed: 5000,
            effect: 'fade',
            watchOverflow: true,
            navigation: {
                nextEl: '.home3-slider-next',
                prevEl: '.home3-slider-prev',
            },
            autoplay: {
                delay: initial_delay,
                disableOnInteraction: false,
                pauseOnMouseEnter: false
            },
            observer: true,
            observeParents: true,
            on: {
                init: function() {
                    if (gallery.length != 1) {
                        this.autoplay.stop();
                        this.slideToLoop(0, 0, false);
                        handle_current_slide(this);
                        if ($('.slide-video').attr('data-swiper-slide-index') == 0) {
                            var video = $('.slide-video[data-swiper-slide-index=0]').find('video')[0];
                            video.play().catch(() => {});
                            video.onended = function() {
                                swiper_inst.slideNext();
                            };
                        }
                        this.autoplay.start();
                    }
                },
            }
        });

        if (gallery.length != 1) {
            swiper_inst.on('slideChangeTransitionStart', function () {
                $('.slide-video-element').each(function () { this.pause(); });
            });

            swiper_inst.on('slideChangeTransitionEnd', function () {
                handle_current_slide(this);
            });
        }

        slideshow.data('swiperInstance', swiper_inst);
        slideshow.removeClass('hidden');
    }
}

function destroy_slideshow() {
    var slideshow = $('.home3-slider');
    var slideshow_data = slideshow.data('swiperInstance');
    if (slideshow_data) {
        slideshow_data.destroy(true, true);
        slideshow.removeData('swiperInstance');
    }
    slideshow.find('.swiper-wrapper').empty();
    slideshow.removeClass('slideshow-gallery-mobile slideshow-gallery loaded').addClass('hidden');
}

function update_scroll_up_position(scroll_up) {
	var iframe_observer = (iframe) => {
		var observer = new IntersectionObserver(
			(entries) => {
				entries.forEach((entry) => {
					if (entry.isIntersecting) {
						if (!$('#scrollUp').hasClass('margin')) {
							$('#scrollUp').addClass('margin');
						}
					}
				});
			},
			{
				root: null,
				threshold: 0,
				rootMargin: '0px',
			}
		);
		observer.observe(iframe);
	};

	var check_iframes = () => {
		$('iframe').each(function () {
			iframe_observer(this);
		});
	};

	var iframe_mutation_observer = new MutationObserver((mutationsList) => {
		for (const mutation of mutationsList) {
			if (mutation.type === 'childList') {
				$(mutation.addedNodes).each(function () {
					if (this.tagName === 'IFRAME') {
						iframe_observer(this);
					}

					$(this).find('iframe').each(function () {
						iframe_observer(this);
					});
				});
			}
		}
	});

	iframe_mutation_observer.observe(document.body, {
		childList: true,
		subtree: true,
	});

	var scroll_up_intersection = new IntersectionObserver(
		(entries, observer) => {
			entries.forEach((entry) => {
				if (entry.isIntersecting) {
					check_iframes();
					observer.unobserve(entry.target);
				}
			});
		},
		{
			root: null,
			threshold: 0
		}
	);
	scroll_up_intersection.observe(scroll_up);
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
