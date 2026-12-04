serve:
    fish -c "sleep 1 && open http://localhost:8000"&
    python -m http.server -d ./public_html 8000
deploy:
    rsync --progress --delete --stats -a ./public_html/ cchai013@ocelot.aul.fiu.edu:~/public_html
