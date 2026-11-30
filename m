Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.92.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796049389;
	b=QwbQxO2QRsQYfdu2ZcUtdlIRKYo4wYfrbrTmR5Az6UivoCubCcIZvw3V8UWMv4ovx5qr
	 r4c3cx/wbFE3o9jl/bMXy0ATiZcQ5WmQ53Y0ZBgDeyUJ0sGoed864GGTLytjdisGIzzov
	 AmrFrfgkUHiun8i6U92+urNB+wxfBj3dQo9txZx0LhQAwFuFI85m/P7Z1/R+96s9ex8CP
	 0hyUg7s1mw3rAAAqvH3i1LjPuA8O6U3EBNDsQCMR75wscXVMis+46I84Czafb4M3J+Sde
	 6/VCCwfbKn+A+kIweWOS+ydWO8OgP+XUMHjxyA6bse1XJQfbBd0LNvuky35lCHIIiSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796049389;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Sender:X-SRS-Rewrite;
	bh=4XLc0XqtUkUPukNFX3T/CQrZQ99smaNBoYxivJIYJJQ=;
	b=yPN0Z7ZH0QLs8r102Bm/ajm4pZO5V8nOWM0Mv3seWlzjELgsX7rEg0TucoM+WDVp2Hao
	 vmIYQDIlDjs3rVM0Y8hZTZpxP2hupy7rXYo5hUwYqJLtPAUk229+kWr7VGrS2ZvKBQlg8
	 rqhTriA5uLZ7sgy1L/OTtI4Q25KIckgvaX8IYbEOcSw1GDFjhyDRWq6oG0O2DHEMulAsu
	 IhEnNux0DOebiYUMLwXRMNdpLm7oQwRZiisUM3jjsIqHPcm+Ord/kRpk0QdjLsn663IDj
	 897AKy9yJhC50QWDOmVxkrHDy//Bvp5iRYIOU34fxAG0WxPCMB6vtHFymhBTIp+mzvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=none smtp.mailfrom=desiato.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=iFvGdvhR;
	arc=none smtp.remote-ip=90.155.92.199
Received: from desiato.infradead.org (desiato.infradead.org [90.155.92.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91AD7606A32A
	for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 14:36:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91AD7606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=desiato.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=iFvGdvhR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Sender:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description;
	bh=4XLc0XqtUkUPukNFX3T/CQrZQ99smaNBoYxivJIYJJQ=; b=iFvGdvhRK9CC+gkyHtCuSC0NpY
	hq3mk/a8k9SN+eSZGJJZCZ/YwoSvbQwGDoNSUzz66xb1Jr1idM655jVN4vRM/KtLpfCuUFyP/cCN0
	63tj91yAMopgmxner+heXbAv+vKuT7rWiprqdZmWrp+iNDPgxVuzyKfmXFKpJMdNF6MO1u0LpQ6TE
	g+ins9GZ+JOv9GvMgETlFIR3YGFCbsY0qI+2cyCZNQ3KJrNC9IBz2jfn/HGK6wJYF/MT7vFZZxDhW
	xFxx1riJB4f8Vo1rq/tAOpeVcenAgkteqi+1cQwgfUZcVE4IyNIb3Np8+9q8Hn4Haf6SHmD509CQD
	BTafyq5A==;
Received: from [2001:8b0:10b:1::425] (helo=i7.infradead.org)
	by desiato.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2UQ-0000000A0xM-3QrB;
	Mon, 30 Nov 2026 14:36:23 +0000
Received: from dwoodhou by i7.infradead.org with local (Exim 4.99.5 #2 (Red Hat Linux))
	id 1xY2UO-00000000v5t-1JBS;
	Mon, 30 Nov 2026 14:36:20 +0000
From: David Woodhouse <dwmw2@infradead.org>
To: qemu-devel@nongnu.org
Cc: xen-devel@lists.xenproject.org,
	kvm@vger.kernel.org,
	Paolo Bonzini <pbonzini@redhat.com>,
	Peter Maydell <peter.maydell@linaro.org>,
	Paul Durrant <paul@xen.org>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Anthony PERARD <anthony@xenproject.org>,
	"Edgar E . Iglesias" <edgar.iglesias@gmail.com>,
	"Michael S . Tsirkin" <mst@redhat.com>,
	Richard Henderson <richard.henderson@linaro.org>,
	Marcelo Tosatti <mtosatti@redhat.com>,
	=?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
	=?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
	Hui Peng <benquike@gmail.com>,
	Mark Syms <mark.syms@citrix.com>,
	Feifan Qian <bea1e@proton.me>,
	David Woodhouse <dwmw@amazon.co.uk>
Subject: [PULL 11/21] hw/i386/kvm/xen: Don't leak gnttab handle on reset
Date: Mon, 30 Nov 2026 14:36:09 +0000
Message-ID: <20261130143619.219423-12-dwmw2@infradead.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130143619.219423-1-dwmw2@infradead.org>
References: <20261130143619.219423-1-dwmw2@infradead.org>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Sender: David Woodhouse <dwmw2@infradead.org>
X-SRS-Rewrite: SMTP reverse-path rewritten from <dwmw2@infradead.org> by desiato.infradead.org. See http://www.infradead.org/rpr.html

From: David Woodhouse <dwmw@amazon.co.uk>

xen_xenstore_reset() and xen_primary_console_reset() open a new gnttab
handle without closing the previous one, leaking it and its mappings on
each guest soft reset. Close the old handle first; closing unmaps any
remaining refs.

Fixes: d05864d23b1a ("hw/xen: Map guest XENSTORE_PFN grant in emulated Xenstore")
Fixes: a72ccc7fc449 ("hw/xen: add support for Xen primary console in emulated mode")
Reported-by: Hui Peng <benquike@gmail.com>
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4525
Reviewed-by: Paul Durrant <paul@xen.org>
Signed-off-by: David Woodhouse <dwmw@amazon.co.uk>
---
 hw/i386/kvm/xen_primary_console.c | 3 +++
 hw/i386/kvm/xen_xenstore.c        | 3 +++
 2 files changed, 6 insertions(+)

diff --git a/hw/i386/kvm/xen_primary_console.c b/hw/i386/kvm/xen_primary_console.c
index bf61f6235b..0a2a6de3ec 100644
--- a/hw/i386/kvm/xen_primary_console.c
+++ b/hw/i386/kvm/xen_primary_console.c
@@ -184,6 +184,9 @@ int xen_primary_console_reset(void)
 
     trace_xen_primary_console_reset(s->guest_port);
 
+    if (s->gt) {
+        qemu_xen_gnttab_close(s->gt);
+    }
     s->gt = qemu_xen_gnttab_open();
     uint32_t xs_gntref = GNTTAB_RESERVED_CONSOLE;
     s->granted_xs = qemu_xen_gnttab_map_refs(s->gt, 1, xen_domid, &xs_gntref,
diff --git a/hw/i386/kvm/xen_xenstore.c b/hw/i386/kvm/xen_xenstore.c
index 7d6d6d5cbb..ff0dfb1bff 100644
--- a/hw/i386/kvm/xen_xenstore.c
+++ b/hw/i386/kvm/xen_xenstore.c
@@ -1490,6 +1490,9 @@ int xen_xenstore_reset(void)
      * first place. Map the grant anyway, mostly for cosmetic purposes so
      * it *looks* like it's in use in the guest-visible grant table.
      */
+    if (s->gt) {
+        qemu_xen_gnttab_close(s->gt);
+    }
     s->gt = qemu_xen_gnttab_open();
     uint32_t xs_gntref = GNTTAB_RESERVED_XENSTORE;
     s->granted_xs = qemu_xen_gnttab_map_refs(s->gt, 1, xen_domid, &xs_gntref,
-- 
2.55.0

