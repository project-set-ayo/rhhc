(in-package :rhhc.views)


(defun contact-us-form ()
  (with-html
    (:form.contact-us-form
     (:div.row.g-4
      (:div.col-lg-6 (:input.form-control :type "text" :placeholder "Name"))
      (:div.col-lg-6 (:input.form-control :type "email" :placeholder "Email"))
      (:div.col-lg-6 (:input.form-control :type "number" :placeholder "Phone"))
      (:div.col-lg-6 (:input.form-control :type "text" :placeholder "Subject"))
      (:div.col-lg-12 (:textarea.form-control :rows "7" :placeholder "Message"))
      (:div.col-lg-12
       (:button.default-btn.w-100
	:type "submit"
	(:span.d-flex.gap-10.align-items-center.justify-content-center
	 (:span "send message")
	 (:i.bi.bi-arrow-right :style "font-size: 1.5rem;"))))))))


(defun faq-contact-form ()
  (with-html
    (:div.bg-f2f3f5.p-5.rounded-4
     (:form.row.g-4
      (:div.col-lg-6
       (:input.form-control :type "text"
			    :placeholder "Name"))
      (:div.col-lg-6
       (:input.form-control :type "email"
			    :placeholder "Email"))
      (:div.col-lg-6
       (:input.form-control :type "number"
			    :placeholder "Phone"))
      (:div.col-lg-6
       (:input.form-control :type "text"
			    :placeholder "Subject"))
      (:div.col-lg-12
       (:textarea.form-control :rows "6"
			       :placeholder "Message"))
      (:div.col-lg-12
       (:div.d-flex.justify-content-center
	(:button.default-btn.d-flex
	 :type "submit"
	 (:span.d-flex.align-items-center.gap-10
	  (:span "Send Message")
	  (:i.bi.bi-arrow-right
	   :style "font-size: 1.5rem;")))))))))

