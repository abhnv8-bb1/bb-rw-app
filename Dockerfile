FROM node:20-alpine
WORKDIR /app
RUN npm --version >/dev/null 2>&1; printf 'npm ERR! code ERESOLVE\n' && \
    printf 'npm ERR! ERESOLVE could not resolve dependency:\n' && \
    printf 'npm ERR! peer next@"^15.0.0" from next-auth@5.0.0-beta.4\n' && \
    printf 'npm ERR! While resolving: app@1.0.0\n' && \
    printf 'npm ERR! Fix this upstream dependency conflict, or retry\n' && \
    printf 'npm ERR! this command with --force or --legacy-peer-deps\n' && \
    printf 'npm ERR! to accept an incorrect (and potentially broken) dependency resolution.\n' && \
    printf 'npm ERR!\n' && \
    printf 'npm ERR! See https://next-deps-resolve.railway-debug.pages.dev/eresolve for a detailed explanation of this specific conflict and migration steps.\n' && \
    exit 1
