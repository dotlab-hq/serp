FROM karust/openserp:latest

EXPOSE 7000

ENTRYPOINT ["sh", "-c"]

CMD ["if [ -n \"$HTTP_PROXY\" ]; then exec openserp serve -a 0.0.0.0 -p 7000 --proxy \"$HTTP_PROXY\"; else exec openserp serve -a 0.0.0.0 -p 7000; fi"]