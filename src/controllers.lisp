(in-package :rhhc.controllers)


(easy-routes:defroute home-page ("/" :method :get)
    ()
  (views:display-home-page))

(easy-routes:defroute our-services-page ("/our-services" :method :get)
    ()
  (views:display-our-services-page))

(easy-routes:defroute about-us-page ("/about-us" :method :get)
    ()
  (views:display-about-us-page))

(easy-routes:defroute contact-us-page ("/contact-us" :method :get)
    ()
  (views:display-contact-us-page))

(easy-routes:defroute faq-page ("/faq" :method :get)
    ()
  (views:display-faq-page))

(easy-routes:defroute ping-route ("/ping" :method (:get :head :options))
    ()
  "Health check endpoint for monitoring services like UptimeRobot."
  (setf (hunchentoot:content-type*) "text/plain")
  "PONG")
