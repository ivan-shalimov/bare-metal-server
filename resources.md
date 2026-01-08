#  Kube K3s server
There is only one main node which runs on Intel NUC7JY Mini(Intel NUC7JY Mini ( Intel Celeron J4005 2.7 GHz , 8 GB DDR4 , 128 ГБ SSD, bluetooth 5.1 , WiFi-6 , Fedora Core OS)

 ## Main node

* CPU: Intel Celeron J4025 (2 core 2.0 - 2.9 GHz)
* Memory: 7.3 GiB (Actualy 8GiB, but some is dedicated for video adapter)


### Services
* Monitoring namespace (limits 425 CPU & 4GiB)
  * Grafana (dashboards)
    * requested: 50m CPU & 312Mi memory
    * limit: 100m CPU & 512Mi memory
  * Grafana Alloy (OTEL collector)
    * requested: 25m CPU & 312Mi memory
    * limit: 75m CPU & 512Mi memory
  * Prometheus server
    * requested: 15 CPU & 312Mi memory
    * limit: 75m CPU & 512Mi memory
  * Grafana tempo (traces)
    * requested: 15m CPU & 256Mi memory
    * limit: 75m CPU & 512Mi memory
  * Grafana Loki Stack
    * Loki (1 replica)
      * requested: 50m CPU & 512Mi memory
      * limit: 150m CPU & 1GiB memory
    * Loki Canary (1 DaemonSet)
      * requested: 15m CPU & 312Mi memory
      * limit: 75m CPU & 512Mi memory
    * Loki Gateway (1 NGINX replica)
      * requested: 15m CPU & 256Mi memory
      * limit: 50m CPU & 512Mi memory
    * Minio
      * requested: 15m CPU & 512Mi memory
      * limit: 75m CPU & 1GiB memory
    * Loki Result Cache (1 StatefulSet)
      * requested: 15m CPU & 256Mi memory
      * limit: 70m CPU & 512Mi memory