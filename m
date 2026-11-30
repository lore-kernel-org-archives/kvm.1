Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.92.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796049388;
	b=wGRcd7+OKGLgPsCmkgw+q1qUVW9BRhaA/7mxr8K+uxJvEKbqnzSePoJjTwumve9AJpO/
	 /iKHIb4VvApdvEdxCwUqRetzTfgb+8PEWdd7Rjcm4BUHZaRMhqzXat0eyMYh0gU2wJX7K
	 jJ4V9L4wD+RVDuc/BPCTkSLYRXXXyDMLCLJFLtP99aeWcrPCVtiChe85S2lJQAK1RVndM
	 wZyhkpyvtqeIJOKrEs2GB7AEbaBu9UGsrSTdvLyawAly88+9LBAH+Q43+fRv+I0/ABKDY
	 mg/l+ooRX7BeQnNZ+62O9Wh7KcArIPb4RedXkAXYo8BBQH4wlK5YfMOZCLbC5F8zANQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796049388;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Sender:X-SRS-Rewrite;
	bh=0RrKk3cMRkLM4a7lICfKpOEFlxAH0pdJ9npgkKxGnR0=;
	b=ivwdsKd6SkP4RIDW3yM9ILyUERkvZTZcH1gWlQsfe+mfU0YETe2+F6LeIvL3hZXpQd+w
	 l3+CMzhyjtZugcf4tJUKcDZlKo6MgIHaHTgxY3NSBnPSJZVSohylA9uCVDiE3XEbl2qtk
	 dhDcuQDupa/hrLzl2TkvHaR9eKCyxFVV+7y3AueWGlzEbjOyIagjwdqhSVdcK0o3zMqhY
	 EFQBi9rZkxDCREgqi+AMJK2N0Fiv2skyDCo0F3n1YWRhMxINMf2wekaOasLvdEY+pALfB
	 CXL5SELs8wbUx3t/RaXIKmFI/9UTvDO/+VS0HJPUZrIfE74L/tRSyA3wjAlFun2sPvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=none smtp.mailfrom=desiato.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=iyU19C+D;
	arc=none smtp.remote-ip=90.155.92.199
Received: from desiato.infradead.org (desiato.infradead.org [90.155.92.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91B7F606A684
	for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 14:36:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91B7F606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=desiato.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=iyU19C+D
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Sender:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description;
	bh=0RrKk3cMRkLM4a7lICfKpOEFlxAH0pdJ9npgkKxGnR0=; b=iyU19C+D6QeZ0kGMCUWrw1+j64
	p1XPEmBKH2vzOeBtCVUMIsAJCOr+t4BnU8/lnAfJ1UXbNgfTUBBihfrR3FmOGFZ1yyT/6klGim/0p
	Is9RciHCuhyJMcC7oAIwV702XhXEgpS9fBVi0/eM1/uGEsEqJCxkZSccFemo9DY0Uu6sdJLuejfuz
	ZNTy2pTUVHZVTV7XH/yKgYjHG4lZJKBRFTWnhSFCMcJUMnE8s7LdJAZsQNenG34daNtH7SkyB4oJp
	ct3LbWFsvFFR0wFtS907u24cpZeXdcoZ9jO+VdVRJL78n5/5wXhoC0zEHVByj/2mksJ59O4p+wgvt
	8y4BnVUg==;
Received: from [2001:8b0:10b:1::425] (helo=i7.infradead.org)
	by desiato.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2UQ-0000000A0xN-3QXA;
	Mon, 30 Nov 2026 14:36:23 +0000
Received: from dwoodhou by i7.infradead.org with local (Exim 4.99.5 #2 (Red Hat Linux))
	id 1xY2UO-00000000v6B-1mKn;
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
Subject: [PULL 15/21] hw/9pfs/xen-9p-backend: Validate the request header size field
Date: Mon, 30 Nov 2026 14:36:13 +0000
Message-ID: <20261130143619.219423-16-dwmw2@infradead.org>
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

A request whose header declares a size smaller than the header itself
was accepted, submitting a zero-length PDU and advancing nothing, to be
re-processed on every ring kick. Reject it instead. Set inprogress only
once a request is accepted, so returning early on a half-arrived or
malformed request no longer wedges the ring until disconnect.

Fixes: 40a2389207fb ("xen/9pfs: implement in/out_iov_from_pdu and vmarshal/vunmarshal")
Reported-by: Hui Peng <benquike@gmail.com>
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4523
Reviewed-by: Paul Durrant <paul@xen.org>
Signed-off-by: David Woodhouse <dwmw@amazon.co.uk>
---
 hw/9pfs/xen-9p-backend.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/hw/9pfs/xen-9p-backend.c b/hw/9pfs/xen-9p-backend.c
index 22b2190b1b..430de23fad 100644
--- a/hw/9pfs/xen-9p-backend.c
+++ b/hw/9pfs/xen-9p-backend.c
@@ -314,7 +314,6 @@ static int xen_9pfs_receive(Xen9pfsRing *ring)
     if (queued < sizeof(h)) {
         return 0;
     }
-    ring->inprogress = true;
 
     masked_prod = xen_9pfs_mask(prod, XEN_FLEX_RING_SIZE(ring->ring_order));
     masked_cons = xen_9pfs_mask(cons, XEN_FLEX_RING_SIZE(ring->ring_order));
@@ -322,9 +321,18 @@ static int xen_9pfs_receive(Xen9pfsRing *ring)
     xen_9pfs_read_packet((uint8_t *) &h, ring->ring.out, sizeof(h),
                          masked_prod, &masked_cons,
                          XEN_FLEX_RING_SIZE(ring->ring_order));
-    if (queued < le32_to_cpu(h.size_le)) {
+    /*
+     * A size smaller than the header itself is malformed; returning
+     * with inprogress still clear means it is simply ignored until the
+     * guest fixes up the ring contents. Do not set inprogress before
+     * the request is accepted, or a half-arrived request would wedge
+     * the ring forever.
+     */
+    if (le32_to_cpu(h.size_le) < sizeof(h) ||
+        queued < le32_to_cpu(h.size_le)) {
         return 0;
     }
+    ring->inprogress = true;
 
     /* cannot fail, because we only handle one request per ring at a time */
     pdu = pdu_alloc(&ring->priv->state);
-- 
2.55.0

