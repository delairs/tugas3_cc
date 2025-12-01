docker rm -f logviewer

docker run -dit \
    --name logviewer \
    -p 9999:80 \
    logviewer:1.0