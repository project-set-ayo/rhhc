(in-package :rhhc.views)


(defun display-home-page ()
  (with-page (:title (utils:config :business-name))
    ;; Start Banner Area
    (:div.banner-area.bg-img
     :style "background-image: url(/static/images/banner-bg.png);"
     (:div.container.mw-1685
      (:div.d-flex.justify-content-between.align-items-end
       (:div.banner-content
	:data-group "images" :data-cues "slideInUp" :data-duration "900"
	(:span.top-title.text-uppercase (format nil "Welcome to ~A" (utils:config :business-name)))
	(:h1 "We Provide Quality Home Care For " (:span.word-mark "Your") " Loved Ones")
	(:p "Our Personal Support and Senior Care services provide a safe, comfortable, and compassionate environment for seniors who need assistance with daily living.")
	(:div.d-flex.align-items-center.flex-wrap.banner-btn
	 (:a.default-btn :href "/contact-us"
			 (:div.d-flex.gap-10.align-content-center.align-items-center
			  (:span "Get In Touch")
			  (:i.bi.bi-arrow-right :style "font-size: 1.5rem;")))
	 (:a.d-flex.align-items-center.gap-20.call-us
	  :href (format nil "tel:~A" (utils:config :business-phone))
	  (:i.bi.bi-telephone-fill :style "font-size: 1.5rem;")
	  (:div
	   (:span.d-block "Need Help")
	   (:span.d-block.number (utils:config :business-phone))))))
       (:div.banner-img
	:data-group "images" :data-cues "slideInUp" :data-duration "900"
	(:img :src "/static/images/rhhc-logo.png" :alt "logo" :style "font-size: 10rem;")))))
    
    ;; Start Work Area
    (:div.work-area.pt-120
     (:div.container.mw-1685
      (:div.row.gy-2 :data-cues "slideInUp" :data-duration "900"
		     (:div.col-lg-4 (:span.top-title.text-uppercase "How We Work"))
		     (:div.col-lg-8
		      (:h2.main-title.mb-4.ms-auto.mw-975
		       "Delivering Holistic Senior Care That Honors Each Individual's " (:span.word-mark "Lifestyle"))))
      (:div.row.g-4
       (:div.col-lg-4
        (:div.work-content :data-cues "slideInUp" :data-duration "900"
			   (:h3 "We believe in fostering an environment that promotes independence and respect")
			   (:div.text-center (:img :src "/static/images/work.png" :alt "work"))))
       (:div.col-lg-8
        (:div.work-content-wrap
         (:div.row.g-0 :data-cues "slideInUp" :data-duration "900"
		       (work-item "/static/images/home-care.png" "Home Care" "Our Home Care services are designed to bring comfort, support, and peace of mind right to your doorstep")
		       (work-item "/static/images/personal-care.png" "Personalized Care" "We believe that every individual is unique and their care should be too, through a highly personalized approach")
		       (work-item "/static/images/low-cost.png" "Accessible Services" "Quality care shouldn’t be out of reach; our services are designed to provide reliable, compassionate help you can depend on")))))))

    ;; Start Marquee Area
    (:div.marquee-wrapper.monogram-wrap.ptb-120
     (:div.marquee.speed-300
      (loop repeat 4 do
        (:span.monogram "Flexible scheduling")
        (:span.monogram (:img :src "/static/images/star.png" :alt "star"))
        (:span.monogram "Health monitoring")
	(:span.monogram (:img :src "/static/images/star.png" :alt "star"))
        (:span.monogram "Comfort and familiarity")
	(:span.monogram (:img :src "/static/images/star.png" :alt "star")))))

    ;; Start Services Area
    (:div.services-area.bg-img.ptb-120
     :style "background-image: url(/static/images/banner-bg.png);"
     (:div.container.mw-1685
      (:div.row.gy-2.mb-80 :data-cues "slideInUp" :data-duration "900"
			   (:div.col-lg-4 (:span.top-title "OUR SERVICES"))
			   (:div.col-lg-8
			    (:h2.main-title.mb-70.ms-auto.mw-975
			     "Dedicated To Quality Elderly Care With Compassion And " (:span.word-mark "Respect") " Always")))
      (:div.row.g-4
       (:div.col-xl-4 :data-cues "slideInUp" :data-duration "900"
		      (loop for s in (subseq *services* 0 4)
			    do (service-item (getf s :icon) (getf s :title))))
       (:div.col-xl-8
        (:div.row.align-items-center.align-items-xxl-center.g-4 :data-cues "slideInUp" :data-duration "900"
								(:div.col-lg-7
								 (:div.services-img.h-100 (:img.h-100.ukiyo :src "/static/images/service-img.jpg" :alt "service-img")))
								(:div.col-lg-5
								 (:div.services-content
								  (:h3 "Our personalized approach ensures that seniors receive the care they need")
								  (:p "Our services are made-to-measure and support the social well-being of older adults through personalized care plans")
								  (:ul.p-0.list-unstyled.services-list
								   (check-list-item "Nutritious meal planning")
								   (check-list-item "Companionship and social activities")
								   (check-list-item "Transportation assistance"))
								  (:a.default-btn :href "/our-services"
										  (:div.d-flex.align-items-center.gap-10
										   (:span "learn more")
										   (:i.bi.bi-arrow-right :style "font-size: 1.5rem;"))))))))))

    ;; Start Fun Fact Area
    (:div.fun-fact-area.ptb-120
     (:div.container.mw-1685
      (:div.row.g-4 :data-cues "slideInUp" :data-duration "900"
		    (fun-fact-item "24" "/7" "Support")
		    (fun-fact-item "5" "" "Years Of Experience")
		    (fun-fact-item "98" "%" "Positive Reviews")
		    (fun-fact-item "100" "+" "Happy Clients"))))

    (render-about-us-section :container-class "about-us-area pb-120"
                             :bg-image "/static/images/banner-bg.png"
                             :btn-text "More About Us"
                             :btn-link "/about-us")

    ;; Call To Action Area
    (:div.oldero-information-area.bg-img.ptb-100
     (:div.container.mw-1685
      (:div.row.align-items-center.g-4 :data-cues "slideInUp" :data-duration "900"
				       (:div.col-lg-8
					(:div.d-flex.flex-wrap.align-items-center.oldero-information-content
					 (:div.flex-shrink-0 (:img :src "/static/images/rhhc-logo.png" :alt "logo" :style "width: 8rem;"))
					 (:div.flex-grow-1 (:h3 "Let Us Help You Care for Your Loved Ones!"))))
				       (:div.col-lg-4
					(:div.d-flex.flex-wrap.oldero-information-content.justify-content-lg-end
					 (:a.d-flex.align-items-center.text-decoration-none.call :href (format nil "tel:~A" (utils:config :business-phone))
												 (:i.bi.bi-headset :style "font-size: 1.5rem;")
												 (:span (utils:config :business-phone)))
					 (:a.default-btn.active :href "/contact-us"
								(:div.d-flex.align-items-center.gap-10
								 (:span "Let’s get started")
								 (:i.bi.bi-arrow-right :style "font-size: 1.5rem;"))))))))

    ;; Start Contact Us Area (Refactored)
    (render-contact-us-section)))

(defun display-about-us-page ()
  (with-page (:title "About Us")
    (:div :style "margin-top: 9.5brem;")
    (page-banner "about us" "/static/images/banner-bg.png" 
		 '(("Home" . "/") ("About Us" . nil)))
    
    (render-about-us-section :container-class "about-us-area ptb-120"
                             :btn-text "Contact Us Today"
                             :btn-link "/contact-us")))

(defun display-faq-page (&key success)
  ;; Split the list in half for the 2 columns
  (let* ((half (ceiling (length *faqs*) 2))
         (left-faqs (subseq *faqs* 0 half))
         (right-faqs (subseq *faqs* half)))
    (with-page (:title "FAQ")
      (:div :style "margin-top: 9.5rem;")
      (page-banner "frequently asked questions" 
		   "/static/images/banner-bg.png"
		   '(("Home" . "/") ("FAQs" . nil)))
      
      (:div.faq-area-four.ptb-120
       (:div.container.mw-1685
        (:div.row.g-4
         (:div.col-lg-6
          (:div.accordion.faq-wrapper#accordionExample
           :data-cues "slideInUp" :data-duration "900"
           (loop for faq in left-faqs
                 for i from 1
                 do (faq-item (format nil "collapseLeft~A" i)
                              "accordionExample"
                              (getf faq :question)
                              (getf faq :answer)
                              :show (= i 1)))))
         (:div.col-lg-6
          (:div.accordion.faq-wrapper#accordionExample2
           :data-cues "slideInUp" :data-duration "900"
           (loop for faq in right-faqs
                 for i from 1
                 do (faq-item (format nil "collapseRight~A" i)
                              "accordionExample2"
                              (getf faq :question)
                              (getf faq :answer))))))))
      
      (:div.faq-contact-from-area.pb-120
       (:div.container
        (:div.mb-70.text-center
         :data-cues "slideInUp" :data-duration "900"
         (:span.top-title.mb-3.mt-0 "ASK A QUESTION")
         (:h2.main-title.mw-975.mx-auto "Didn’t Find Your Answer? " (:span.word-mark "Ask Here")))
        (faq-contact-form :success success))))))

(defun display-our-services-page ()
  (with-page (:title "Our Services")
    (:div.row :style "margin-top: 9.5rem;")
    
    (page-banner "our services" "/static/images/banner-bg.png" 
		 '(("Home" . "/") ("Our Services" . nil)))
    
    (:div.services-area.ptb-120
     (:div.container.mw-1685
      (:div.row.g-4
       (loop for s in *services*
             do (:div.col-lg-4.col-md-6
		 (service-card (getf s :icon)
			       (getf s :title)
			       (getf s :desc)))))))))

(defun display-contact-us-page (&key success)
  (with-page (:title "Contact Us")
    ;; Refactored
    (render-contact-us-section :success success :include-spacer t)))

(defun display-404-page ()
  (with-page (:title "404 - Page Not Found")
    (:div.error-area.ptb-120.text-center
     (:div.container.mw-1685
      (:div.row.justify-content-center
       (:div.col-lg-6
	;; You can replace this with an actual 404 image if the template has one
	(:h1.main-title :style "font-size: 8rem; color: var(--primary-color);" "404")
	(:h2.mb-4 "Page Not Found")
	(:p.mb-5 "The page you are looking for might have been removed, had its name changed, or is temporarily unavailable.")
	
	(:a.default-btn.active
	 :href "/"
	 (:div.d-flex.align-items-center.justify-content-center.gap-10
	  (:i.bi.bi-house-door-fill :style "font-size: 1.5rem;")
	  (:span "Back to Home")))))))))
