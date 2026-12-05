# agentmemory's own image (Docker Hub ghumarerohit/agentmemory, built by upstream's release
# workflow), pinned to a release. The wrapper puts Caddy in front: one Railway domain serves
# the REST API and the viewer, every data route needs the bearer secret, and a bad variable
# or a missing volume shows a page that says why instead of a crash loop.
FROM caddy:2.11.9 AS caddy

# upgrade: github rohitg00/agentmemory
FROM ghumarerohit/agentmemory:0.9.34
COPY --from=caddy /usr/bin/caddy /usr/local/bin/caddy
COPY Caddyfile notice.Caddyfile /etc/caddy/
COPY --chmod=0755 railway-start /usr/local/bin/railway-start
ENV PORT=8080
EXPOSE 8080
HEALTHCHECK NONE
ENTRYPOINT ["/usr/bin/tini", "--", "/usr/local/bin/railway-start"]
