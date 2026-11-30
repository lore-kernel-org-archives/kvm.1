Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796049384;
	b=5KVXylF2AROXigfT3O6HEqiu0h9BztHIGCrk5AZ2A64KbOzGE0a/ppDh/B0Djl4uT2uM
	 hhzIPc5evKGpwHuiIuFomA9F6VUFcgjV9arXVAy16Nbwt72Kuidht8rliA1lFdFOV8gqc
	 4mYiRlBWAK7wql1dcXybivE+D3Bs/ZzXEDaAXzPlVgfBjpg/AZamBZvKK83Y0m5dzydmE
	 f47U294rreeOxhx1uf05bvdnKc21KveUzmK/+jHEvJ1Gq2d7cFFrlFEuFhL6xEZ1ETHYk
	 pokhhu9nqhEwfLNYjCnw+EaeUK56/6I33eUMDsrEpFk3pbIFYS/POWVwdSH9VGxnTfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796049384;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Sender:X-SRS-Rewrite;
	bh=DMgWi5nhxpWJkX79kt5o/JDMtDdSOmr8q3sqflyys5E=;
	b=FWT2PtdHFajElnNKIMmx+uZpduYP6Tkd77+YFjy+nZxmTPr9X73gRyn+F/gLvEOLkaKS
	 DZE0Uu5COzoqt3r3cqaqW4OgQIWpo4aM3ouXPzMWlIMmtFpnebs2bqKk3ACyC0asjNGXY
	 FYI0WeGz73+ab3NRsVsJjbp3y+XrZg1PLHETPEGhbsnMvEZjpP696xWbGyFCTu70QC53o
	 vRHo0KOLyHj/QakM7Kzh4FJbFuYSUkA7olRbenFd3+6Uk5I546fPuotySu0f7zn2DXrgz
	 uZx9JgYbJvmUX83DzlvSn6Z/LJ6RsEsW9efFX7Vfz0fcWK8vDuRlkukB1qZn4DGWgHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=none smtp.mailfrom=casper.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b="NoE4/V8U";
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D2A9606A31C
	for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 14:36:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D2A9606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=casper.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=NoE4/V8U
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Sender:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description;
	bh=DMgWi5nhxpWJkX79kt5o/JDMtDdSOmr8q3sqflyys5E=; b=NoE4/V8U0+GWNr71PFmAmXk+wb
	AGaklYCvy10lCDvLNn7z4EzsGGHZsdAD4yAl1F1Qg8j3HseoG4V6hRGqACo82Kcnw3ezfbdDusXG/
	urljV2Vpg9UP73pcK0sQZJrRfgwvx346ZNUzvVU9u5wRL0ziEdD2UDn2ss4KFK+6ZoqvsnpqGUNBV
	6ScdD6UPh61+Y17dRPgKUBqWJi+LLpcvqrNz3WoRxjXSIBZn26U223yMfHSu0VewiLdk2kVqSVZrE
	gk+vHnWJiDdBzVDQ+3zua1E5d1AWSwTPTG11fVCbzyt5fevnP2S9iQoT4apwahVLNoKp4Sp8QzMWx
	0NH6IrIw==;
Received: from [2001:8b0:10b:1::425] (helo=i7.infradead.org)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2UO-0000000EoJX-0ceJ;
	Mon, 30 Nov 2026 14:36:20 +0000
Received: from dwoodhou by i7.infradead.org with local (Exim 4.99.5 #2 (Red Hat Linux))
	id 1xY2UN-00000000v5I-3vzH;
	Mon, 30 Nov 2026 14:36:19 +0000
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
Subject: [PULL 02/21] i386/xen: Don't resample GSI when per-vCPU upcall vector is in use
Date: Mon, 30 Nov 2026 14:36:00 +0000
Message-ID: <20261130143619.219423-3-dwmw2@infradead.org>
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
X-SRS-Rewrite: SMTP reverse-path rewritten from <dwmw2@infradead.org> by casper.infradead.org. See http://www.infradead.org/rpr.html

From: David Woodhouse <dwmw@amazon.co.uk>

The callback_via GSI (or PCI INTx) and the per-vCPU upcall vector are
mutually exclusive delivery mechanisms for Xen event channel upcalls.
Xen itself will never assert the callback GSI for a vCPU which has a
per-vCPU upcall vector configured.

When the interrupt is acked, QEMU's resampling logic reasserts the
GSI if evtchn_upcall_pending is still set. If the guest has configured
a per-vCPU upcall vector, events are delivered through that vector and
the GSI is unexpected; a guest which receives both the vector upcall
and a spurious GSI interrupt for the same event can crash. This was
observed in production with Windows guests on a different VMM which
implements the same resampling logic.

If a per-vCPU upcall vector is configured, don't resample the GSI;
just deassert it.

Fixes: ddf0fd9ae1fd ("hw/xen: Support HVM_PARAM_CALLBACK_TYPE_GSI callback")
Reviewed-by: Paul Durrant <paul@xen.org>
Signed-off-by: David Woodhouse <dwmw@amazon.co.uk>
---
 target/i386/kvm/xen-emu.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/target/i386/kvm/xen-emu.c b/target/i386/kvm/xen-emu.c
index 29364a9279..7337561b15 100644
--- a/target/i386/kvm/xen-emu.c
+++ b/target/i386/kvm/xen-emu.c
@@ -435,6 +435,13 @@ void kvm_xen_maybe_deassert_callback(CPUState *cs)
         return;
     }
 
+    if (env->xen_vcpu_callback_vector) {
+        BQL_LOCK_GUARD();
+        env->xen_callback_asserted = false;
+        xen_evtchn_set_callback_level(0);
+        return;
+    }
+
     /* If the evtchn_upcall_pending flag is cleared, turn the GSI off. */
     if (!vi->evtchn_upcall_pending) {
         bql_lock();
-- 
2.55.0

