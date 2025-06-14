ifeq ($(PREFIX),)
	PREFIX := /usr/local
endif

install: 
	install -d $(DESTDIR)$(PREFIX)/bin/ $(DESTDIR)/etc/
	install acme-tinydns-client acme-tinydns-client-delete $(DESTDIR)$(PREFIX)/bin/
	install -m 644 acme-tinydns-client-dist.conf $(DESTDIR)/etc/acme-tinydns-client.conf

clean:
