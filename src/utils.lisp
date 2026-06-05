(in-package :rhhc.utils)


(defun format-date (timestamp)
  "Format the given date with the default date format (yyyy-mm-dd). Return a string."
  (when timestamp
    (local-time:format-timestring
     nil
     timestamp
     :format '(:short-month " " :day ", " :year " at " 
	       :hour12 ":" (:min 2) " " :ampm))))

(defun format-id (uuid)
  (subseq uuid 9 13))

(defun asciify (string)
  (str:downcase (slug:asciify string)))

(defun empty->nil (s)
  (if (or (null s) (string= s ""))
      nil
      s))

(defun parse-int (s)
  (let ((v (empty->nil s)))
    (and v (parse-integer v))))

(defun parse-decimal (s)
  (let ((v (empty->nil s)))
    (and v (decimals:parse-decimal-number v))))

(defun format-decimal (v)
  (and v (decimals:format-decimal-number v :round-magnitude -2
					   :show-trailing-zeros t)))

(defun format-price (v)
  (format nil "CA$~,2F" (format-decimal v)))

(defvar *config* nil)

(defun load-config (path)
  "Load configuration from a Lisp plist file."
  (when (probe-file path)
    (setf *config* (uiop:read-file-form path))))

(defun config (key &optional default)
  "Fetch a config value, falling back to default."
  (if *config*
      (getf *config* key default)
      default))

