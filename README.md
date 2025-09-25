
Overview
--------

`acme-tinydns-client` is a letsencrypt certbot client that works with
[acme-tinydns-apitinyfile](https://github.com/gavincarr/acme-tinydns-apitinyfile)
to support letsencrypt DNS-01 challenges using tinydns.



Installation
------------

1. Copy `acme-tinydns-client` and `acme-tinydns-client-delete` to
   somewhere in your PATH e.g.

```bash
sudo cp acme-tinydns-client{,-delete} /usr/local/bin
```


2. Copy the `acme-tinydns-client-dist.conf` config file to
   `/etc/acme-tinydns-client.conf`, and update for your environment.

```bash
sudo cp acme-tinydns-client-dist.conf /etc/acme-tinydns-client.conf
sudo $EDITOR /etc/acme-tinydns-client.conf
```


3. Use the scripts as manual hooks with letsencrypt e.g.

```bash
EMAIL=me@example.com
DOM=$(hostname)
sudo certbot certonly --agree-tos --no-eff-email --renew-by-default \
  -m $EMAIL \
  -d "$DOM" \
  --preferred-challenges dns \
  --manual \
  --manual-auth-hook /usr/bin/acme-tinydns-client \
  --manual-cleanup-hook /usr/bin/acme-tinydns-client-delete
```


Author
------

Copyright 2023-2025 Gavin Carr <gavin@openfusion.net>.


Licence
--------

`acme-tinydns-client` is available under the terms of the MIT Licence.

