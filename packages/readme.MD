# Packages

This is just a place for me to store all the packages I have installed on my system such that I need to generate an install script to mass install all the packages I had on one system, onto another

Packages are logged with the following alias

``alias logPackages="begin; pacman -Qet; pacman -Qemt; pacman -Qe; end | grep -o -P '.+?(?=\s)' | s
ort -u > packages"`` 
