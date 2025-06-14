
Overview
--------

acme-tinydns-client is a letsencrypt certbot client to work with
acme-tinydns-apitinyfile to support letsencrypt dns challenges using
tinydns.



Usage
-----

Example:

```bash
certbot certonly \
--agree-tos --no-eff-email --renew-by-default \
--preferred-challenges dns \
--email $EMAIL \
--manual \
--manual-auth-hook /usr/bin/acme-tinydns-client \
--manual-cleanup-hook /usr/bin/acme-tinydns-client-delete \
--domain $DOM \
--domain "*.$DOM"
```


Copyright and Licence
---------------------

Copyright 2023-2025 Gavin Carr.

This program is free software: you can redistribute it and/or modify
it under the terms of the GNU General Public License as published by
the Free Software Foundation, either version 3 of the License, or
(at your option) any later version.

See the LICENCE file for the full licence text.

