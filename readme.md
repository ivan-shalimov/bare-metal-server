## Core os instalation

### Convert config in butane fromat to ignition
~~~ 
butane --pretty --strict fcos.bu > fcos.ign 
~~~
### Run python http service to host config
~~~
python -m http.server 8080
~~~
I don't know why but I had to install the server in three stage
* core os with wipe table and filesystem
* only core os
* coreos with k3s staff