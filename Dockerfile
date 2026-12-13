FROM xhofe/alist:latest
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh
EXPOSE 5244
ENTRYPOINT ["/entrypoint.sh"]
