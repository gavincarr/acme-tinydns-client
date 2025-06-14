install: 
	install -d $(DESTDIR)/usr/bin/ $(DESTDIR)/etc/
	install acme-tinydns-client acme-tinydns-client-delete $(DESTDIR)/usr/bin/
	install -m 644 acme-tinydns-client-dist.conf $(DESTDIR)/etc/acme-tinydns-client.conf

clean:
