


Get all contexts
~~~
kubectl config get-contexts
~~~

Check what is current context 
~~~
kubectl config current-context
~~~

Change context
~~~
kubectl config use-context default
~~~

Apply deployment configuration
~~~
kubectl apply -f kube\data-storage
~~~

Remove deployment configuration
~~~
kubectl delete -f ./kube/data-storage
~~~

Read last logs
~~~
kubectl get events -n monitoring --sort-by=.lastTimestamp | tail -n 30
~~~

Unbound PV
~~~
kubectl patch pv ms-sql-data-pv --type json -p '[{"op": "remove", "path": "/spec/claimRef"}]'
~~~