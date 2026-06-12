;;;
;;; define helper packages,
;;; the models,
;;; the web,
;;; and the base package that relies on all of them.
;;;

(defpackage rhhc.utils
  (:use #:cl
	#:log4cl)
  (:export #:format-date
	   #:i18n-load
	   #:_
	   #:empty->nil
	   #:parse-int
	   #:parse-decimal
	   #:format-id
	   #:format-decimal
	   #:format-price
	   #:parse-iso-date
	   #:*config*
	   #:config
	   #:load-config)
  (:local-nicknames (#:a #:alexandria))
  (:documentation "Utilities that do not depend on models."))

(defpackage rhhc.models
  (:use :cl)
  (:export #:connect
	   #:disconnect
	   #:with-db-connection
	   #:migrate-db)
  (:local-nicknames (#:a #:alexandria)
		    (#:utils #:rhhc.utils))
  (:documentation "Models for store system."))

(defpackage rhhc.services
  (:use :cl)
  (:export ;; notify
					;#:send-message
					;#:fetch-message
   )
  (:local-nicknames (#:utils #:rhhc.utils)
		    (#:models #:rhhc.models))
  (:documentation "System services."))

(defpackage rhhc.views
  (:use #:cl
	#:spinneret)
  (:export ;;
					;#:make-flash
					;#:display-flash
   ;; pages
					;#:display-500-page
   #:display-404-page
   #:display-home-page
   #:display-our-services-page
   #:display-about-us-page
   #:display-faq-page
   #:display-contact-us-page
   ;; partials 
   ;; components
   ;; emails
					;#:generate-receipt-text
					;#:generate-receipt-html
					;#:generate-issue-text
					;#:generate-issue-html
   ;; utils
					;#:set-flash
					;#:pop-flash
   )
  (:local-nicknames (#:a #:alexandria)
		    (#:models #:rhhc.models)
		    (#:services #:rhhc.services)
		    (#:utils #:rhhc.utils))
  (:documentation "Views for store system."))

(defpackage rhhc.controllers
  (:use :cl)
  (:local-nicknames (#:a #:alexandria)
		    (#:models #:rhhc.models)
		    (#:services #:rhhc.services)
		    (#:views #:rhhc.views)
		    (#:utils #:rhhc.utils))
  (:documentation "Controllers for store system."))

(defpackage rhhc.web
  (:use #:cl
	#:spinneret)
  (:import-from #:easy-routes
		#:defroute)
  (:import-from #:rhhc.models
		#:with-db-connection
		#:connect
		#:disconnect)
  (:export #:start
	   #:stop
	   #:build-assets)
  (:local-nicknames (#:a #:alexandria)
		    (#:controllers #:rhhc.controllers)
		    (#:views       #:rhhc.views)
		    (#:utils #:rhhc.utils))
  (:documentation "Web-interface for store system."))

(defpackage rhhc
  (:use #:cl
	#:log4cl)
  (:export #:main
	   #:run)
  (:local-nicknames (#:a #:alexandria)
		    (#:models #:rhhc.models)
		    (#:web #:rhhc.web)
		    (#:utils #:rhhc.utils))
  (:documentation "Main package for store system."))
