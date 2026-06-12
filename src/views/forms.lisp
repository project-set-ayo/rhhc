(in-package :rhhc.views)

(defun contact-us-form (&key success)
  (with-html
    (when success
      (:div.alert.alert-success.mb-4
       "Thank you! Your message has been sent. We will be in touch shortly."))
    (:form.contact-us-form
     :method "POST"
     :action "/contact-us"
     (:div.row.g-4
      (:div.col-lg-6 (:input.form-control :type "text"
					  :name "name"
					  :placeholder "Name"
					  :required t))
      (:div.col-lg-6 (:input.form-control :type "email"
					  :name "email"
					  :placeholder "Email"
					  :required t))
      (:div.col-lg-6 (:input.form-control :type "text"
					  :name "phone"
					  :placeholder "Phone"
					  :required t))
      (:div.col-lg-6 (:input.form-control :type "text"
					  :name "subject"
					  :placeholder "Subject"
					  :required t))
      (:div.col-lg-12 (:textarea.form-control :name "message"
					      :rows "7"
					      :placeholder
					      "Message"
					      :required t))
      (:div.col-lg-12
       (:button.default-btn.w-100
	:type "submit"
	(:span.d-flex.gap-10.align-items-center.justify-content-center
	 (:span "send message")
	 (:i.bi.bi-arrow-right :style "font-size: 1.5rem;"))))))))

(defun faq-contact-form (&key success)
  (with-html
    (:div.bg-f2f3f5.p-5.rounded-4
     (when success
       (:div.alert.alert-success.mb-4
        "Thank you for your question! We will email you an answer shortly."))
     (:form.row.g-4
      :method "POST"
      :action "/faq"
      (:div.col-lg-6
       (:input.form-control :type "text"
			    :name "name"
			    :placeholder "Name"
			    :required t))
      (:div.col-lg-6 (:input.form-control :type "email"
					  :name "email"
					  :placeholder "Email"
					  :required t))
      (:div.col-lg-6 (:input.form-control :type "text"
					  :name "phone"
					  :placeholder "Phone"
					  :required t))
      (:div.col-lg-6 (:input.form-control :type "text"
					  :name "subject"
					  :placeholder "Subject"
					  :required t))
      (:div.col-lg-12 (:textarea.form-control :name "message"
					      :rows "6"
					      :placeholder "Message"
					      :required t))
      (:div.col-lg-12
       (:div.d-flex.justify-content-center
	(:button.default-btn.d-flex
	 :type "submit"
	 (:span.d-flex.align-items-center.gap-10
	  (:span "Send Message")
	  (:i.bi.bi-arrow-right
	   :style "font-size: 1.5rem;")))))))))

