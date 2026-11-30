Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796049384;
	b=jT8ZDWDZLb2LlMYHc/SQ5YpL/TdgQFmDEIDYa+Ji4M4A4eXC41fR3AC3E8bM2KIKoQcG
	 nYSKlwv0EgWDV2a5tkhDCLXCtRex9z+Bpv/HBoztYJwYX71wyUnt7jYmVuz+4jHA9j1xp
	 Pi3H/PXcDB4COIS7VosmjUZVS7eRglFaz1UZvfnhhugpsbXYqULw7dTWDyGzvONKk0bkt
	 N65xKjQpZA7LA5xkdm6zXnefJ+o3srhc6i7P7GHwNMfnlUp7usik/BLIDvtNKMsvj7nhA
	 dlLLnBeuwMNHwaJ7kZuxJsk+e2M8E6DJmWGhsnub35d0y7qNkuJptx70+qzgpo7pqNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796049384;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Sender:X-SRS-Rewrite;
	bh=IsxrRgOlgenLPiIJYs0vRdN0KrsvpGB6lPqdtSTbm0s=;
	b=LtO49pg7TFgQhvYtg+qN4qBGFvIKTZMaUuKHcuS3IJf2Kvzix8OvswPeU6jgYrDwfCF+
	 FrqqeURxhZGaWnXjDXB0nLPN/3INbFfgb9macQHscJ+WTI29IQLq4FESEyTtj+PTzb/UK
	 fciIZGPOKUulJzlxZNZlgcQ7jFGg3WYfTp4jY5ak6p3jIQZjdLG4eRNZByNZKizpc7ts6
	 J45fVDBIHdjiX4v3ya48Odc5K3oqpt+YFRE4q0MantAzx+ua82sLh4d3TAr5ooHZhX8c4
	 VwHzPrMB8Y1aJvv/uRFHylvVsvOhPKj9a082bM+QM4t3X1mPpFqYpfwkEWizjlA8D3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=none smtp.mailfrom=casper.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=gdJ5XDYD;
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D3F5606A329
	for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 14:36:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D3F5606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=casper.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=gdJ5XDYD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Sender:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description;
	bh=IsxrRgOlgenLPiIJYs0vRdN0KrsvpGB6lPqdtSTbm0s=; b=gdJ5XDYDFvwPhJ8B4S8AF1FOtq
	FVPNPfvPT07Fj3Y3KfBgNJElZSNDERmoq5X+07zwC8Wvli4hh8ZPJpk/eIVyEgrYuD0Q136XQn02m
	+C6x3SfCpJ/wZJEuxNvQr5VVisqhxowKNB24yA8Jpcy4wnFCpYUpmrjuhvvY3ZKVzEC/1WAGmhgN0
	meqHP7+Znsipz5svWEWbADGFETS36NhWq9I4ks75xD5lhXeuDtV8sepd4weqo5Ji1QQen9A2eAN8r
	6yQUjOf06RHkzc9gCsWhIMdhA29Hg+kfMz6/VONqEOvZekNND+S18/pEHR9AX24ddp9D07zyt8DGC
	JNk2x3zg==;
Received: from [2001:8b0:10b:1::425] (helo=i7.infradead.org)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2UO-0000000EoLf-3Eah;
	Mon, 30 Nov 2026 14:36:20 +0000
Received: from dwoodhou by i7.infradead.org with local (Exim 4.99.5 #2 (Red Hat Linux))
	id 1xY2UO-00000000v6W-2LTZ;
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
Subject: [PULL 20/21] hw/i386/kvm/xen_evtchn: Hold port_lock for whole of bind_pirq_op
Date: Mon, 30 Nov 2026 14:36:18 +0000
Message-ID: <20261130143619.219423-21-dwmw2@infradead.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Sender: David Woodhouse <dwmw2@infradead.org>
X-SRS-Rewrite: SMTP reverse-path rewritten from <dwmw2@infradead.org> by casper.infradead.org. See http://www.infradead.org/rpr.html

From: David Woodhouse <dwmw@amazon.co.uk>

The check for an existing binding read s->pirq[].port before taking
port_lock, and the allocation wrote it after. The BQL serialises the
writers in practice, but holding port_lock across the check and the
allocation is clearly correct and lets Coverity see it too.

The region now under the lock is pure port_table/pirq bookkeeping.
The MSI unmask and kvm_update_msi_routes_all() calls must remain
outside port_lock: they can re-enter via the MSI translate function,
which takes port_lock itself. The PIRQ→evtchn→GSI delivery paths have
further BQL/port_lock ordering constraints — see the comments in
xen_evtchn_set_callback_level() and xen_evtchn_set_gsi().

Resolves: Coverity CID 1527403
Fixes: 6096cf7877bc ("hw/xen: Support MSI mapping to PIRQ")
Reported-by: Peter Maydell <peter.maydell@linaro.org>
Reviewed-by: Paul Durrant <paul@xen.org>
Signed-off-by: David Woodhouse <dwmw@amazon.co.uk>
---
 hw/i386/kvm/xen_evtchn.c | 25 +++++++++++--------------
 1 file changed, 11 insertions(+), 14 deletions(-)

diff --git a/hw/i386/kvm/xen_evtchn.c b/hw/i386/kvm/xen_evtchn.c
index e2803cad0a..cfe735219b 100644
--- a/hw/i386/kvm/xen_evtchn.c
+++ b/hw/i386/kvm/xen_evtchn.c
@@ -1289,24 +1289,21 @@ int xen_evtchn_bind_pirq_op(struct evtchn_bind_pirq *pirq)
 
     BQL_LOCK_GUARD();
 
-    if (s->pirq[pirq->pirq].port) {
-        return -EBUSY;
-    }
+    WITH_QEMU_LOCK_GUARD(&s->port_lock) {
+        if (s->pirq[pirq->pirq].port) {
+            return -EBUSY;
+        }
 
-    qemu_mutex_lock(&s->port_lock);
+        ret = allocate_port(s, 0, EVTCHNSTAT_pirq, pirq->pirq,
+                            &pirq->port);
+        if (ret) {
+            return ret;
+        }
 
-    ret = allocate_port(s, 0, EVTCHNSTAT_pirq, pirq->pirq,
-                        &pirq->port);
-    if (ret) {
-        qemu_mutex_unlock(&s->port_lock);
-        return ret;
+        s->pirq[pirq->pirq].port = pirq->port;
+        trace_kvm_xen_bind_pirq(pirq->pirq, pirq->port);
     }
 
-    s->pirq[pirq->pirq].port = pirq->port;
-    trace_kvm_xen_bind_pirq(pirq->pirq, pirq->port);
-
-    qemu_mutex_unlock(&s->port_lock);
-
     /*
      * Need to do the unmask outside port_lock because it may call
      * back into the MSI translate function.
-- 
2.55.0

