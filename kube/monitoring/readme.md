

helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
helm install prometheus prometheus-community/prometheus -f prometheus.values.yaml -n monitoring
helm upgrade prometheus prometheus-community/prometheus -f prometheus.values.yaml -n monitoring
helm uninstall prometheus -n monitoring

## Grafana charts
helm repo add grafana https://grafana.github.io/helm-charts
helm install loki grafana/loki --version 6.38.0 -f loki.values.yaml -n monitoring   
helm upgrade loki grafana/loki --version 6.38.0 -f loki.values.yaml -n monitoring
helm uninstall loki -n monitoring

helm install grafana grafana/grafana --version 9.4.3 -f grafana.values.yaml -n monitoring
helm upgrade grafana grafana/grafana --version 9.4.3 -f grafana.values.yaml -n monitoring
helm uninstall grafana -n monitoring

helm install traces grafana/tempo --version 1.23.3 -f tempo.values.yaml -n monitoring
helm upgrade traces grafana/tempo --version 1.23.3 -f tempo.values.yaml -n monitoring
helm uninstall traces -n monitoring

helm install optl grafana/alloy --version 1.2.1 -f alloy.values.yaml -n monitoring
helm upgrade optl grafana/alloy --version 1.2.1 -f alloy.values.yaml -n monitoring
helm uninstall optl -n monitoring

tool to test 
docker run --rm ghcr.io/open-telemetry/opentelemetry-collector-contrib/telemetrygen:latest metrics --otlp-endpoint=192.168.0.100:4317 --duration=100s --rate 0.5 --otlp-insecure