Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.92.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796049408;
	b=pxnsT67vi6eComLEkChJ3pRtDiwMWLny2+RVfSQPHn0FR8IcCAoUjykN624tg3/2OAeh
	 8ieJ4lsMIyhGBzoNYwwgpJwQHqyxwZhDAKjxTTMktIsSnkp0RF0vYuMH6J4ATEuNmQPm0
	 8NljAJlovhLF1hAxZMUv282UbQUrabAKK3IkzQay+6lxDMJLgNWHwCP5XwZGyGvu2a20Y
	 J1odDL/kRu9u08qLoQsAC8zb1o/EPBgcPWigWbFXx5AAol13pkmzTG/VH1tAJo3HIzNgO
	 SY7rUrouncuA4y4TT4ktbyYhZrGs2Bi6oG8PHsPDwO+Rilk0KVaTCdCgEHT5APvovUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796049408;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Sender:X-SRS-Rewrite;
	bh=m0pG+zdvTMSDubomWdmvDkWfmOKXILHvEY7ZVCBOEg0=;
	b=wwaOaPoTo0cLn1lSfg8nr1n5cZAaVENGHj8MUDY5AHuZ7K7nJSu857HsNoelwJIjZn9J
	 elOVKZ8qx/K68BWJryJw42Q/cgakeSpMP+vi0ABRkfp74TFm4CQGvv8XdcAaMvain2Eke
	 s9Du5mcbO2CUC0X1vRsOQ7HweTvzZnJosBiwNn2atsukq3oxvyCBL1f98rmwXuMpfekqI
	 PYk6uZyfknUEBNx+2L1DYNBo0/R/Uaqit+mxgv+0zTXbVrt+2/JTVIStVcp0+RvvFl3A4
	 Fah42z9EGW1THPofPTfu1B7YUgIhnLjp7tofgic82/s7NjJwm5tyTI4sFLUga8Rw1/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=none smtp.mailfrom=desiato.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=PlKYEyTF;
	arc=none smtp.remote-ip=90.155.92.199
Received: from desiato.infradead.org (desiato.infradead.org [90.155.92.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02BBD606A33B
	for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 14:36:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02BBD606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=desiato.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=PlKYEyTF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Sender:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description;
	bh=m0pG+zdvTMSDubomWdmvDkWfmOKXILHvEY7ZVCBOEg0=; b=PlKYEyTFKPwRFKMTglOegL087T
	xZD1Z+9sVNncYLuqW9CDjhoave6KwvAGT3ET1FpsP88C60Efs932J+9aeXM4sldti/Wr3d/P7fEUU
	wL4gZpEGiCTYr7JefkCC07rnxag7lLt39Yg/BH9p+u1n81ESBHC+IX2wcxA4b/UoYg0IoSlFZLY0C
	3yIX7U5VGX5DJvD62+Z7U+fsNl9+qoVajgiUSr9OmXO07M5IzHiNtxhHD1URiSLzO+vasUU3HGs7/
	srJOL4d39XLwcayXn9/U/CH8VY5jLEGRy8y3XiM5uPvklqhPQX9lnkPXaHOS0Tvba6ePs2dlfc1wU
	2Ldu2uJA==;
Received: from [2001:8b0:10b:1::425] (helo=i7.infradead.org)
	by desiato.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2UQ-0000000A0xR-3RHY;
	Mon, 30 Nov 2026 14:36:41 +0000
Received: from dwoodhou by i7.infradead.org with local (Exim 4.99.5 #2 (Red Hat Linux))
	id 1xY2UO-00000000v6R-2AGE;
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
Subject: [PULL 19/21] hw/xen: Bound the rep count of PIO and MMIO ioreqs
Date: Mon, 30 Nov 2026 14:36:17 +0000
Message-ID: <20261130143619.219423-20-dwmw2@infradead.org>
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

cpu_ioreq_pio() and cpu_ioreq_move() iterated req->count times with no
upper bound, so a count of UINT32_MAX kept the vCPU handler thread
spinning through four billion iterations. Xen's instruction emulator
clips a rep batch to at most 4096 repetitions (hvmemul_virtual_to_linear()
and hvmemul_linear_to_phys() both apply that bound before an ioreq is
sent), so reject larger counts as malformed, and reject a zero size, as
the other framing checks here already do.

Fixes: 9ce94e7c8a99 ("xen: Initialize event channels and io rings")
Reported-by: Feifan Qian <bea1e@proton.me>
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/3756
Reviewed-by: Paul Durrant <paul@xen.org>
Signed-off-by: David Woodhouse <dwmw@amazon.co.uk>
---
 hw/xen/xen-hvm-common.c | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/hw/xen/xen-hvm-common.c b/hw/xen/xen-hvm-common.c
index 62d88804c4..48ce655448 100644
--- a/hw/xen/xen-hvm-common.c
+++ b/hw/xen/xen-hvm-common.c
@@ -321,10 +321,20 @@ void cpu_ioreq_pio(ioreq_t *req)
     trace_cpu_ioreq_pio(req, req->dir, req->df, req->data_is_ptr, req->addr,
                          req->data, req->count, req->size);
 
-    if (req->size > sizeof(uint32_t)) {
+    if (req->size == 0 || req->size > sizeof(uint32_t)) {
         hw_error("PIO: bad size (%u)", req->size);
     }
 
+    /*
+     * Xen's instruction emulator clips a rep batch to at most 4096
+     * repetitions (hvmemul_virtual_to_linear(), hvmemul_linear_to_phys()),
+     * so the count of a well-formed ioreq is bounded. Don't spin for
+     * 2^32 iterations on a corrupted one.
+     */
+    if (req->data_is_ptr && req->count > 4096) {
+        hw_error("PIO: bad count (%u)", req->count);
+    }
+
     if (req->dir == IOREQ_READ) {
         if (!req->data_is_ptr) {
             req->data = do_inp(req->addr, req->size);
@@ -361,10 +371,15 @@ static void cpu_ioreq_move(ioreq_t *req)
     trace_cpu_ioreq_move(req, req->dir, req->df, req->data_is_ptr, req->addr,
                          req->data, req->count, req->size);
 
-    if (req->size > sizeof(req->data)) {
+    if (req->size == 0 || req->size > sizeof(req->data)) {
         hw_error("MMIO: bad size (%u)", req->size);
     }
 
+    /* As for PIO: Xen clips a rep batch to at most 4096 repetitions. */
+    if (req->count > 4096) {
+        hw_error("MMIO: bad count (%u)", req->count);
+    }
+
     if (!req->data_is_ptr) {
         if (req->dir == IOREQ_READ) {
             for (i = 0; i < req->count; i++) {
-- 
2.55.0

