FROM alpine:3.25

# passlib: the role hashes passwords with password_hash('sha512'), and Python
# has no crypt module of its own since 3.13. The last line proves that it works.
RUN apk upgrade --no-cache \
 && apk add --no-cache ansible git openssh-client py3-passlib sshpass \
 && ansible localhost -m ansible.builtin.debug -a "msg={{ 'test' | password_hash('sha512') }}"

WORKDIR /ansible_role_client_base

COPY ./ /ansible_role_client_base/

RUN adduser -D ansible
USER ansible
