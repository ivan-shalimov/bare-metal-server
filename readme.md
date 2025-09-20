### Convert config in butane fromat to ignition
~~~ 
butane --pretty --strict fcos.bu > fcos.ign 
~~~
### Run python http service to host config
~~~
python -m http.server 8080
~~~