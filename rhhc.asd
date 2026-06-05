(in-package :asdf-user)


(defsystem "rhhc"
  :version "0.0.1"
  :author "Ayo <mail@ayoonipe.com>"
  :license ""
  :description "Website for home care services."
  :depends-on (;; http client
	       :dexador
	       
	       ;; web stack
	       :hunchentoot
	       :easy-routes
	       :spinneret

	       ;; json
	       :cl-json
	       
	       ;; db
	       :mito
	       :mito-auth
	       :mito-attachment
	       :dbd-sqlite3
	       :dbd-postgres

	       ;; utilities
               :access
               :cl-ppcre
               :cl-slug
               :local-time
               :local-time-duration
               :log4cl
               :str
	       :uuid
	       :cl-dotenv
	       :decimals
	       :slynk

	       ;; scripting
	       :unix-opts

	       ;; dev
	       :closer-mop)
  :components ((:module "src"
		:serial t
                :components
                ((:file "packages")
		 (:file "utils")
		 (:file "database")
		 (:module "models"
		  :serial t
		  :components
		  ((:file "utils")
		   ;; (:file "search")
		   ;; (:file "pagination")
		   ))
		 (:module "services"
		  :serial t
		  :components
		  ((:file "notify")))
		 (:module "views"
		  :serial t			  
		  :components
		  ((:file "utils")
					;(:file "components")
					;(:file "layout")
					;(:file "actions")
					;(:file "forms")
					;(:file "emails")
					;(:file "pages")
		   ))
		 (:module "controllers"
		  :serial t			  
		  :components
		  ((:file "utils")
					;(:file "common")
		   ))
		 (:file "web")
		 (:file "main")))))
