(in-package :rhhc.views)


(defun site-header ()
  "Generates the top bar and main navigation."
  (with-html
    (:div.fixed-top
     ;; Top Header Area
     (:div.header-area.bg-eef2da
      (:div.container.mw-1685
       (:div.row.align-items-center.gy-2
        (:div.col-lg-8.d-none.d-sm-inline-block
         (:ul.d-flex.flex-wrap.justify-content-center.justify-content-lg-start.flex-md-nowrap.align-items-center.p-0.m-0.list-unstyled.header-info
          (:li.d-flex.align-items-center.gap-10
           (:i.bi.bi-geo-alt)
	   (:span (format nil "Location: ~a"
			  (utils:config :business-address ""))))
          (:li.d-flex.align-items-center.gap-10
	   (:i.bi.bi-clock)
	   (:span
	    (format nil "Working Hours: ~a: ~a"
		    (utils:config :business-days)
		    (utils:config :business-hours)))))))))
     
     ;; Navbar Area
     (:nav.navbar.navbar-expand-lg#navbar
      (:div.container.mw-1685
       (:div.d-flex.align-items-center
        (:a.navbar-brand
	 :href "/"
	 (:img.main-logo
	  :src "/static/images/rhhc-logo.png"
	  :alt "logo"
	  :style "width: 3rem;")))
       
       (:div.collapse.navbar-collapse#navbarSupportedContent
        (:ul.navbar-nav.m-auto
	 (:li.nav-item
	  (:a.nav-link :href "/" "Home"))
	 (:li.nav-item
	  (:a.nav-link :href "/our-services" "Our Services"))
         (:li.nav-item
	  (:a.nav-link :href "/about-us" "About us"))
	 (:li.nav-item
	  (:a.nav-link :href "/faq" "FAQ"))
         (:li.nav-item
	  (:a.nav-link :href "/contact-us" "Contact us"))))
       
       (:div.d-flex.align-items-center.gap-3
        (:a.default-btn.active
	 :href "/contact-us"
	 (:div.d-flex.align-items-center.gap-10
	  (:span.d-none.d-sm-inline-block "Book appointment")
	  (:i.bi.bi-arrow-right
	   :style "font-size: 1.5rem;")))
	
        (:a.navbar-toggler
	 :data-bs-toggle "offcanvas"
	 :href "#offcanvasExample"
	 :role "button"
	 (:span.burger-menu
	  (:span.top-bar)
	  (:span.middle-bar)
	  (:span.bottom-bar)))))))))

(defun offcanvas-menus ()
  "Renders the mobile nav, right sidebar info, and search modal."
  (with-html
    ;; Mobile Navbar Offcanvas
    (:div.mobile-navbar.offcanvas.offcanvas-end.border-0
     :tabindex "-1"
     :id "offcanvasExample"
     (:div.offcanvas-header
      (:div
       (:a.logo.d-inline-block
	:href "/"
	(:img.main-logo
	 :src "/static/images/rhhc-alt-logo.png"
	 :alt "logo"
	 :style "width: 2.5rem;"))
       (:a.logo.d-none
	:href "/"
	(:img :src "/static/images/rhhc-alt-logo.png"
	      :alt "logo")))
      
      (:button.btn-close.opacity-1
       :type "button"
       :data-bs-dismiss "offcanvas"
       (:i.bi.bi-x
	:style "font-size: 2rem;")))
     
     (:div.offcanvas-body
      (:ul.mobile-menu
       (:li.mobile-menu-list.without-icon.border-bottom
	(:a.nav-link :href "/our-services" "Our Services"))
       (:li.mobile-menu-list.without-icon.border-bottom
	(:a.nav-link :href "/about-us" "About Us"))
       (:li.mobile-menu-list.without-icon.border-bottom
	(:a.nav-link :href "/faq" "FAQ"))
       (:li.mobile-menu-list.without-icon.border-bottom
	(:a.nav-link :href "/contact-us" "Contact Us")))))

    ;; Sidebar Info Offcanvas
    (:div.offcanvas.offcanvas-end.sidebar-info.bg-f2f3f5
     :tabindex "-1" :id "offcanvasRight"
     (:div.offcanvas-header.p-0
      (:button.btn-close
       :type "button" :data-bs-dismiss "offcanvas"
       (:i.bi.bi-x
	:style "font-size: 2rem;")))
     (:div.offcanvas-body
      (:div.mx-3.d-flex.flex-column.gap-2
       (:a.footer-logo.d-block
	:href "/"
	(:img.logo :src "/static/images/rhhc-logo.png"
		   :alt "logo"
		   :style "width: 4.5rem;")
	(:img.white-logo
	 :src "/static/images/rhhc-logo.png"
	 :alt "logo"
	 :style "width: 2.5rem;"))
       (:p "Providing companionship and support to ensure the well-being of the best of us."))))

    ;; Search Modal
    (:div.modal.fade.src-modal#staticBackdrop
     :tabindex "-1" :aria-hidden "true"
     (:div.modal-dialog.modal-fullscreen
      (:div.modal-content
       :style "background-color: rgba(0, 0, 0, 0.6);"
       (:div.modal-header.border-0
	(:div.modal-title)
	(:button.btn-close.bg-primary.text-white.opacity-100
	 :type "button"
	 :data-bs-dismiss "modal"))
       (:div.modal-body.d-flex.justify-content-center.align-items-center
	(:form.w-100
	 :style "max-width: 500px;"
	 (:div.position-relative
	  (:input#searchInput.form-control.bg-gray.border-0
	   :type "text" :placeholder "Search")
	  (:button.border-0.bg-primary.d-flex.justify-content-center.align-items-center.position-absolute.top-50.end-0.translate-middle-y.m-2.my-0.rounded-3
	   :type "button"
	   :style "width: 40px; height: 40px;"
	   (:i.ti.ti-search.text-white))))))))))

(defun site-footer ()
  "Generates the global footer."
  (with-html
    (:div.footer-area.bg-secondary.ptb-120
     (:div.container.mw-1685
      (:div.row.g-4
       :data-cues "slideInUp"
       :data-duration "900"
       
       (:div.col-lg-3.col-sm-6
	(info-widget))
       
       (:div.col-lg-3.col-sm-6
	(:div.footer-single-widget
	 (:h3 "Useful Links")
	 (:ul.import-link.p-0.m-0.list-unstyled
	  (:li (:a :href "/about-us" "Learn About us"))
	  (:li (:a :href "/our-services" "Our Services"))
	  (:li (:a :href "/contact-us" "Contact Us"))
	  (:li (:a :href "/faq" "FAQ")))))
       
       ;; Col 3: Our Services
       (:div.col-lg-3.col-sm-6
	(:div.footer-single-widget
	 (:h3 "Our Services")
	 (:ul.import-link.p-0.m-0.list-unstyled
	  (loop for s in (subseq *services* 0 (min 5 (length *services*)))
		do (with-html
		     (:li (:a :href "/our-services" (getf s :title))))))))
       
       ;; Col 4: Newsletter
       (:div.col-lg-3.col-sm-6
	(:div.footer-single-widget.newsletter-form
	 (:h3 "Subscribe Newsletter")
	 (:p "Stay connected with the latest news, helpful tips, and heartwarming stories from our blog")
	 (:form.position-relative.z-1.mb-3
	  (:input.form-control
	   :type "email"
	   :placeholder "Enter Your Email")
	  (:button.submit-btn.position-absolute.top-50.end-0.translate-middle-y
	   :type "submit"
	   (:i.bi.bi-send-fill
	    :style "font-size: 1.5rem; color: white;")))
	 (:div.form-check
	  (:input.form-check-input
	   :type "checkbox" :value "" :id "checkDefault")
	  (:label.form-check-label
	   :for "checkDefault"
	   "I understand and agree to the "
	   (:a :href "/terms-conditions" "Terms & Conditions"))))))))
    
    (:div.copy-right-area
     (:div.container.mw-1685
      (:div.d-flex.flex-wrap.gap-10.justify-content-center.justify-content-lg-between.align-items-center
       (:p.mb-0
	"© "
	(:span (utils:config :business-name))
	" All Rights Reserved"))))))

(defun info-widget ()
  (with-html
    (:div.footer-single-widget.d-flex.flex-column.gap-3
     (:div.text-center
      (:a.logo
       :href "/"
       (:img :src "/static/images/rhhc-logo.png"
	     :alt "logo"
	     :style "width: 4.5rem;")))
     (:ul.p-0.m-0.list-unstyled.info-list
      (:li.d-flex
       (:div.flex-shrink-0 (:i.bi.bi-geo-alt-fill :style "color: var(--primary-color); font-size: 1.5rem;"))
       (:div.flex-grow-1
	(:h6 "Location")
	(:p (utils:config :business-address ""))))
      (:li.d-flex
       (:div.flex-shrink-0 (:i.bi.bi-envelope-fill :style "color: var(--primary-color); font-size: 1.5rem;"))
       (:div.flex-grow-1
	(:h6 "Email")
	(:a :href (format nil "mailto:~A" (utils:config :business-email))
	    (utils:config :business-email))))
      (:li.d-flex
       (:div.flex-shrink-0 (:i.bi.bi-telephone-fill :style "color: var(--primary-color); font-size: 1.5rem;"))
       (:div.flex-grow-1
	(:h6 "Phone")
	(:a :href (format nil "tel:~A" (utils:config :business-phone))
	    (utils:config :business-phone))))))))

(defun work-item (icon title text)
  (with-html
    (:div.col-md-6
     (:div.work-single-item
      (:div.d-flex.align-items-center.mb-30
       (:div.flex-shrink-0
        (:div.icon.d-flex.justify-content-center.align-items-center
         (:img :src icon :alt "work")))
       (:div.flex-grow-1
        (:h3 title)))
      (:p.text_limit text)))))

(defun service-item (icon title)
  (with-html
    (:a.d-flex.align-items-center.services-single-item.text-decoration-none
     :href "/our-services"
     (:div.flex-shrink-0
      (:div.icon.rounded-circle.d-flex.justify-content-center.align-items-center
       (:img :src icon :alt "service")))
     (:div.flex-grow-1
      (:h3 title)))))

(defun fun-fact-item (count suffix title)
  (with-html
    (:div.col-lg-3.col-sm-6
     (:div.fun-fact-single-item.d-flex.justify-content-center.align-items-center
      (:div
       (:i.bi.bi-heart-pulse-fill
	:style "font-size: 3rem;")
       (:h2 (:span.counter count) suffix)
       (:p title))))))

(defun check-list-item (text &key (text-class "text-secondary"))
  (with-html
    (:li.d-flex.gap-12.align-items-center
     (:i.bi.bi-check-circle-fill.text-dark
      :style "font-size: 3rem;")
     (:span :class text-class text))))

(defun case-study-item (count title text img)
  (with-html
    (:a.case-study-single-item.d-flex.flex-wrap.gap-20.justify-content-between.align-items-center.text-decoration-none
     :href "/single-cause"
     (:div.d-sm-flex.align-items-center.gap-25
      (:div.flex-shrink-0.mb-2.mb-sm-0
       (:span.count count))
      (:div.flex-grow-1
       (:h3 title)))
     (:p text)
     (:div.case-study-img
      (:img.img :src img :alt "case-study")
      (:span.read
       (:i.bi.bi-arrow-right.text-white :style "font-size: 1.5rem;"))))))

(defun blog-list-item (img date comments title)
  (with-html
    (:a.blog-single-item.text-decoration-none.d-sm-flex.align-items-center.border-bottom
     :href "/single-blog"
     (:div.flex-shrink-0.mb-3.mb-sm-0
      (:img :src img :alt "blog"))
     (:div.flex-grow-1
      (:div.d-flex.info
       (:div.d-flex.align-items-center.gap-10
        (:i.bi.bi-calendar-week.text-primary)
        (:span.fs-15 date))
       (:div.d-flex.align-items-center.gap-10
        (:i.bi.bi-chat-left-text.text-primary)
        (:span.fs-15 comments)))
      (:h3 title)))))

(defun faq-item (target parent question answer &key show)
  (with-html
    (:div.accordion-item
     (:h2.accordion-header
      (:button :class (if show "accordion-button"
			  "accordion-button collapsed")
               :type "button"
               :data-bs-toggle "collapse"
               :data-bs-target (concatenate 'string "#" target)
               :aria-expanded (if show "true" "false")
               :aria-controls target
               question))
     (:div :id target
           :class (if show "accordion-collapse collapse show"
		      "accordion-collapse collapse")
           :data-bs-parent (concatenate 'string "#" parent)
	   (:div.accordion-body
	    (:p answer))))))

(defun page-banner (title bg-image breadcrumbs)
  "Generates the banner used on subpages (About Us, FAQ, etc)."
  (with-html
    (:div.page-banner-area.bg-img.ptb-120.position-relative
     :style (format nil "background-image: url(~A);" bg-image)
     (:div.container.mw-1685
      (:div.page-banner-content.text-center
       (:h2.main-title.mx-auto.text-white title)
       (:ul.p-0.m-0.list-unstyled.d-flex.align-items-center.justify-content-center
	(loop for (label . link) in breadcrumbs
	      do (if link
		     (with-html (:li (:a.text-decoration-none :href link label)))
		     (with-html (:li label))))))))))

(defun service-card (icon title desc)
  "Generates a full service card for the Services page grid."
  (with-html
    (:div.services-single-item.p-4.border.rounded.bg-white.d-flex.flex-column.gap-3
     (:img :src icon
	   :alt "service"
	   :style "width: 4rem;")
     (:div.d-flex.flex-column
      (:h3.mb-2 title)
      (:p.text-secondary desc)
      (:a.text-decoration-none.fw-bold.text-primary
       :href "/our-services" "Learn More "
       (:i.bi.bi-arrow-right))))))

(defun render-about-us-section (&key (container-class "about-us-area ptb-120")
				  bg-image
				  (btn-text "More About Us")
				  (btn-link "/about-us"))
  "Reusable About Us HTML component."
  (with-html
    (:div :class container-class
          :style (when bg-image (format nil "background-image: url(~A);" bg-image))
	  (:div.container.mw-1685
	   (:div.row.gy-2
	    :data-cues "slideInUp"
	    :data-duration "900"
	    (:div.col-lg-4
	     (:span.top-title.text-uppercase
	      (format nil "ABOUT ~A" (utils:config :business-short-name))))
	    (:div.col-lg-8
	     (:div.mb-60
	      (:h2.main-title.ms-auto.mw-975
	       "Compassionate Home Care Services for Everyday " (:span.word-mark "Healthy") " Living"))))
	   (:div.row.g-4
	    (:div.col-xl-4
	     :data-cues "slideInUp" :data-duration "900"
	     (:div.about-us-img (:img.ukiyo :src "/static/images/about.jpg" :alt "about")))
	    (:div.col-xl-8
	     (:div.about-content
	      :data-cues "slideInUp" :data-duration "900"
	      (:p "Our support services are dedicated to providing a nurturing, secure, and compassionate environment for older adults who may require assistance with daily activities, home care, or simply meaningful companionship.")
	      (:div.row.g-4.align-items-end
	       (:div.col-lg-8
		(:div.d-sm-flex.align-items-center.maintaining
		 (:div.flex-shrink-0.mb-3.mb-sm-0
		  (:div.d-flex.justify-content-center.align-items-center
		   (:img :src "/static/images/independent.png" :alt "independent")))
		 (:div.flex-grow-1
		  (:h3 "Maintaining Independence")
		  (:p "With dedicated personal support workers and tailored care plans, our goal is to help your loved ones thrive safely at home.")))
		(:ul.p-0.list-unstyled.about-list
		 (check-list-item "Keeping Them Safe and Comfortable" :text-class "")
		 (check-list-item "Support for Chronic Conditions and Mobility" :text-class "")
		 (check-list-item "Assistance with Medication Reminders" :text-class ""))
		(:div.about-btn.d-flex.flex-wrap.align-items-center
		 (:a.default-btn :href btn-link
				 (:div.d-flex.align-items-center.gap-10
				  (:span btn-text)
				  (:i.bi.bi-arrow-right :style "font-size: 1.5rem;")))
		 (:a.d-flex.align-items-center.mail-us.text-decoration-none
		  :href (format nil "mailto:~A" (utils:config :business-email))
		  (:div.flex-shrink-0 (:i.bi.bi-envelope-open :style "font-size: 1.5rem;"))
		  (:div.flex-grow-1
		   (:span.d-block "Mail Us")
		   (:span.mail (utils:config :business-email))))))))))))))

(defun render-contact-us-section (&key success include-spacer)
  "Reusable Contact Us HTML component."
  (with-html
    (:div.contact-us-area.bg-img.ptb-120
     :style "background-image: url(/static/images/banner-bg.png);"
     (:div.container.mw-1685
      (when include-spacer
        (:div.row :style "margin-top: 6rem;"))
      (:div.row.gy-2.mb-70
       :data-cues "slideInUp" :data-duration "900"
       (:div.col-lg-4 (:span.top-title.text-uppercase "Contact Us"))
       (:div.col-lg-8
        (:h2.main-title.ms-auto.mw-975
         "We Provide Quality Home Care & Personal Support " (:span.word-mark "Services​"))))
      (:div.row.g-4
       :data-cues "slideInUp" :data-duration "900"
       (:div.col-lg-8 (contact-us-form :success success))
       (:div.col-lg-4
        (:div.contact-us-img.h-100
         (:img.h-100.object-fit-cover.ukiyo :src "/static/images/contact-us.jpg" :alt "contact-us"))))))))
