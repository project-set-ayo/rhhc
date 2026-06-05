(in-package :rhhc.models)


(defparameter *system-source*
  (asdf:system-source-directory :rhhc))

(defparameter *db* nil
  "Database connection.")

;;;
;;; Attachments
;;;

(defun init-attachments ()
  (setf mito.attachment:*storage*
	(make-instance 'mito-attachment:s3-storage
		       :bucket (utils:config :bucket-name "ensure-bucket")
		       :region (utils:config :bucket-region "ensure-bucket-region")
		       :access-key (utils:config :bucket-access-key "ensure-access")
		       :secret-key (utils:config :bucket-secret-key "ensure-secret"))))

;;;
;;; DB connection, migrations.
;;;

(defparameter *tables*
  '()
  "List of the DB tables that need to be checked for migrations.")


(defun connect (&optional (db-name (utils:config :db-name "rhhc")))
  "Connect to the DB."
  ;; *db* could be mito:*connection*
  (log:debug "connecting to ~a~&" db-name)
  (setf *db* (mito:connect-toplevel :postgres
				    :database-name db-name
				    :username (utils:config :db-user "rhhc_user")
				    :password (utils:config :db-password "rhhc_user"))))

(defun disconnect ()
  (when *db*
    (mito:disconnect-toplevel)))

(defun ensure-role-exists (role password)
  (let ((*db* (mito:connect-toplevel :postgres
                                     :database-name "postgres"
                                     :username "postgres"
                                     :password "postgres")))
    (unwind-protect
         (mito:execute-sql
          (format nil
                  "DO $$
                   BEGIN
                     CREATE ROLE ~a WITH LOGIN PASSWORD '~a';
                   EXCEPTION
                     WHEN duplicate_object THEN NULL;
                   END
                   $$;"
                  role password))
      (mito:disconnect-toplevel))))

(defun ensure-db-exists (dbname owner)
  (let ((*db* (mito:connect-toplevel :postgres
                                     :database-name "postgres"
                                     :username "postgres"
                                     :password "postgres")))
    (unwind-protect
         (handler-case
             (mito:execute-sql
              (format nil "CREATE DATABASE ~a OWNER ~a;"
                      dbname owner))
           (error (e)
             ;; Ignore duplicate_database (42P04)
             (unless (search "already exists"
                             (princ-to-string e))
               (error e))))
      (mito:disconnect-toplevel))))

(defun ensure-tables-exist ()
  "Run SQL to create the missing tables."
  (unless mito::*connection*
    (connect))
  (mapcar #'mito:ensure-table-exists *tables*))

(defun migrate-all ()
  "Migrate the tables after we changed the class definition."
  (mapcar #'mito:migrate-table *tables*))

(defmacro with-db-connection (&body body)
  "Opens a fresh, thread-safe database connection, executes body, and safely closes it. Prevents timeouts and thread-corruption."
  `(let ((mito:*connection* (dbi:connect
			     :postgres
			     :database-name (utils:config :db-name "rhhc")
			     :username (utils:config :db-user "rhhc_user")
			     :password (utils:config :db-password "rhhc_user"))))
     (unwind-protect
          (progn ,@body)
       (dbi:disconnect mito:*connection*))))

;;
;; Entry points
;;


(defun init-db ()
  "Connect to the DB, run the required migrations and define a couple base user roles."
  (ensure-tables-exist)
  (init-attachments)
  *db*)

(defun migrate-db ()
  "Run this manually or via a deployment script to migrate the DB."
  (utils:load-config
   (asdf:system-relative-pathname :rhhc
				  "config.lisp"))
  (connect)
  (init-db)      
  (migrate-all)  
  (disconnect))
