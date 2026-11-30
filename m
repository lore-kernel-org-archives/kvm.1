Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.92.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796049389;
	b=I+FA/pIq8zZqr8M6bnKbDbh0gSshJXe7XZZE89jq32RFYWSl9c7aKW8aPkx1+dKv+itT
	 8h3IWSjv1nsgY3d7AMKpuYvOHPWYpJAw2LMoyQn/AdZY91Fbixf+8GzUbr2gN2SlzAUBL
	 EAL5F7snKM4w955bM8ycX3nZtvG6pVZwmus/cSPYKhL/ahGSLOblH52AWfusNnBVM6U4O
	 87lu5Mjfpwyj60w4eTVrO3uWVwEgOQMngNF80d14dtETYpE1Np1UHTtUnD7O/8LU1asJQ
	 6z7m9inaCQPaqbEHMWEOiT5WtjiWmSwVL8yIGJ+FW9NDIKf3yrHmaotkMxr9HEUGGZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796049389;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Sender:X-SRS-Rewrite;
	bh=Xd0/mZ3wwfyWZ5GKaJRl35wSO9Bnq7Q/swCYHsUrWHg=;
	b=Ch6SSLmaaeBTD43c5I0rFAxQGSX08sBCZiuC6mIJZh7WvfMp9DNu5xscosBEEbZeI0GU
	 MNUyKhqu53apnHGEMP6V7Lj5sHDSB92UjYPVmCv4OoJDZGlw3xSKWR01PsAvkmMxOsB/Q
	 v/bWJNL0uedimGkYD6H2Fc7Wx+AuU8HrL51VnZGQhDnUNcIdkjL2E69G9wBapTA71cS/m
	 m/MoTgH9DsdQyeOth+mtHB99N4uzaQKgw9GRWFZ3uhqlDjpXgY8ENSOWs4J8XfRa2SKtm
	 8cqg7OkGzCYGcFoce/oV2plm37cqihyFOwUpa8k2BW6vj/QT/fMWiH9O/Y6bOKXGPDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=none smtp.mailfrom=desiato.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=qEECvWB8;
	arc=none smtp.remote-ip=90.155.92.199
Received: from desiato.infradead.org (desiato.infradead.org [90.155.92.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91B2E606A33F
	for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 14:36:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91B2E606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=desiato.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=qEECvWB8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Sender:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description;
	bh=Xd0/mZ3wwfyWZ5GKaJRl35wSO9Bnq7Q/swCYHsUrWHg=; b=qEECvWB8Il08zPVbrHZvFzc+Pa
	2EztYJtW2i9aWx2ATBqPuWyuTH5Ps9mmnYrjpkxfa7XB12c/qep4tAWrLIBc3kFzKRfXB9+Z9fOjO
	uqxWpCTqN6jg240es2KTRne3Z8pO0dfFJLe9FLKVTgQ0MGE9a256OB9uRSfb1NrFhI/qd8ABFJDYF
	KqKLQmJRQXh/hzywiuROlpzO/G3gKjunoRtHbK+anwz6j1tXTeaM6DJUx9PzreZz0wd527DpAlyet
	bIzrLvcOPpZ2EPLnFB5mA01UKYb7V1i2BW/+/k1pw8jYeCrhDwlBPYCe3u1YGBUeIsn4xgJU/OF8b
	KMJ4YBKg==;
Received: from [2001:8b0:10b:1::425] (helo=i7.infradead.org)
	by desiato.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2UQ-0000000A0xL-3R0N;
	Mon, 30 Nov 2026 14:36:23 +0000
Received: from dwoodhou by i7.infradead.org with local (Exim 4.99.5 #2 (Red Hat Linux))
	id 1xY2UO-00000000v5o-1D4M;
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
Subject: [PULL 10/21] hw/i386/kvm/xen_evtchn: Reuse existing backend port in find_be_port()
Date: Mon, 30 Nov 2026 14:36:08 +0000
Message-ID: <20261130143619.219423-11-dwmw2@infradead.org>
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
X-SRS-Rewrite: SMTP reverse-path rewritten from <dwmw2@infradead.org> by desiato.infradead.org. See http://www.infradead.org/rpr.html

From: David Woodhouse <dwmw@amazon.co.uk>

After a guest soft reset, close_port() clears only the guest side of an
interdomain port; the backend handle still owns its be_handles[] slot.
Binding again then allocated a fresh slot each time, leaking the old
one — and leaving a dangling entry if the handle is later closed. Reuse
the slot the handle already owns.

Fixes: 794fba23a53a ("hw/xen: Add backend implementation of interdomain event channel support")
Reported-by: Hui Peng <benquike@gmail.com>
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4525
Reviewed-by: Paul Durrant <paul@xen.org>
Signed-off-by: David Woodhouse <dwmw@amazon.co.uk>
---
 hw/i386/kvm/xen_evtchn.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/hw/i386/kvm/xen_evtchn.c b/hw/i386/kvm/xen_evtchn.c
index 7fd8c3f318..e2803cad0a 100644
--- a/hw/i386/kvm/xen_evtchn.c
+++ b/hw/i386/kvm/xen_evtchn.c
@@ -2052,6 +2052,16 @@ static int find_be_port(XenEvtchnState *s, struct xenevtchn_handle *xc)
 {
     int i;
 
+    /*
+     * A handle may still own a backend port from before a guest soft reset;
+     * close_port() clears only the guest side. Reuse it rather than leaking
+     * the old slot and allocating a second one.
+     */
+    if (xc->be_port && xc->be_port < EVTCHN_2L_NR_CHANNELS &&
+        s->be_handles[xc->be_port] == xc) {
+        return xc->be_port;
+    }
+
     for (i = 1; i < EVTCHN_2L_NR_CHANNELS; i++) {
         if (!s->be_handles[i]) {
             s->be_handles[i] = xc;
-- 
2.55.0

