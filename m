Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.207.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797221312;
	b=SKP2VFtaTALimubquwyX96j92pzSAY6Tlrkp95LcIr3ezV8v9rJt9pE5CpUllA8r3hUd
	 6xjBgKbeGkuVu95rx6NrmGVIjLfyY1vo+0hzNmmeS7swgRTLox/mCg0KEjk3OCZXgEulS
	 5TA6Ka6IZzzk22UZPxPGXt7RA3Yt6SNskRFQJktA4ynZCaG/iAE5PCGOfNP/AO25svewH
	 VgYwE+i8aU2/tMBx8OfOF93+RuXrI6+dMAB+rjFnnectIRFkSSZ9wbGwSFfH6vJqsLg1k
	 9QNmwoMT/g6E6uH6TfasKmdv2Bdy4G2VnidmrjPNfVfSWuomibYOTJj6nXCW8+xpisA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797221312;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=/hxfV7IW+6L2Y2Oh44ZSyMrYRbduWi7R0dsyKzIqLBw=;
	b=jjvrU2qHphj5Rl4lMwSNLkfBr8t3j03qstj7y/QbgtZN/uEunNn1YwxH42hDqx2Nfx0a
	 uqSj+oQ1cZbc8m/Wa7hrNeLmeT/PRfYVo1hhRM9sXeDGAYUrfWZ9QBQ1J4U/VFj2TofVm
	 YkLUvFJxcXNH2KEsXTKqwi1IZyuDrxIrMxBsXrdl5n6Sn5wi1vs2uWces3IMTTvtuxpTj
	 kXBSL8k1g04FNOAHcIIzyrIV1claltWUXLHuCQuWcFTsIzYb/UJVXJ0YpGtnklxf1oWxv
	 GZqVLmjqBbH34irJg5p71opZ/vmx+iEpvKA8SkSEekfSJTpEapZId+XTeunP8ciRe2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andreas-ziegler.de;
	spf=pass smtp.mailfrom=andreas-ziegler.de;
	dkim=pass header.d=andreas-ziegler.de header.i=@andreas-ziegler.de header.a=rsa-sha256 header.s=default header.b=k5Hr7jVQ;
	arc=none smtp.remote-ip=213.95.207.39
Received: from l5m.de (l5m.de [213.95.207.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8792B606A32C;
	Mon, 14 Dec 2026 04:08:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8792B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=andreas-ziegler.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andreas-ziegler.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=andreas-ziegler.de header.i=@andreas-ziegler.de header.a=rsa-sha256 header.s=default header.b=k5Hr7jVQ
Received: from localhost (localhost [127.0.0.1])
	by l5m.de (Postfix) with ESMTP id 68E4510F995;
	Mon, 14 Dec 2026 05:08:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=
	andreas-ziegler.de; h=content-transfer-encoding:mime-version
	:references:in-reply-to:x-mailer:message-id:date:date:subject
	:subject:from:from:received:received; s=default; t=1797221302;
	 bh=dvcb6EFPm+fr8sz5nyAgeqJSDJlKKEEU3UWZTt9g9PM=; b=k5Hr7jVQjQsH
	Hw6SQ66804UIlb4FciySkCf7MKjonHgOqCMYY1kcYAN2JT/1GSniyHyec7fEwsYc
	jyuD2g+9OpS11yB/CsVzmMC6kStr76q1fKF4QhjVWDQ3Fpch3VgOnbikgL86ub07
	0XYsgWh+Qfm3WFG/wYa3moi07AAXhVA=
X-Virus-Scanned: Debian amavis at l5m.de
Received: from l5m.de ([127.0.0.1])
 by localhost (l5m.de [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4B3mrqJTbqxa; Mon, 14 Dec 2026 05:08:22 +0100 (CET)
Received: from andreas-6a (unknown [IPv6:2001:9e8:3347:a800:fcb:4bf1:dc6c:67eb])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (secp384r1) server-digest SHA384)
	(No client certificate requested)
	by l5m.de (Postfix) with ESMTPSA id 93DCA10F940;
	Mon, 14 Dec 2026 05:08:22 +0100 (CET)
From: Andreas Ziegler <dev@andreas-ziegler.de>
To: stable@vger.kernel.org,
	kvm@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Vitaly Kuznetsov <vkuznets@redhat.com>,
	Maxim Levitsky <mlevitsk@redhat.com>,
	Jeremi Piotrowski <jpiotrowski@linux.microsoft.com>
Subject: [PATCH 6.6 2/5] KVM: x86: Introduce helper to check if auto-EOI is set in Hyper-V SynIC
Date: Mon, 14 Dec 2026 05:08:02 +0100
Message-ID: <b79d5da845619b5b6fd97f0a10cb66d03e3416d8.1797220776.git.dev@andreas-ziegler.de>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797220776.git.dev@andreas-ziegler.de>
References: <cover.1797220776.git.dev@andreas-ziegler.de>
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

From: Vitaly Kuznetsov <vkuznets@redhat.com>

commit 16e880bfa6377871da233c846ecdf23db2bf1d97 upstream.

As a preparation to making Hyper-V emulation optional, create a dedicated
kvm_hv_synic_auto_eoi_set() helper to avoid extra ifdefs in lapic.c

No functional change intended.

Reviewed-by: Maxim Levitsky <mlevitsk@redhat.com>
Tested-by: Jeremi Piotrowski <jpiotrowski@linux.microsoft.com>
Signed-off-by: Vitaly Kuznetsov <vkuznets@redhat.com>
Link: https://lore.kernel.org/r/20231205103630.1391318-5-vkuznets@redhat.com
Signed-off-by: Sean Christopherson <seanjc@google.com>
Signed-off-by: Andreas Ziegler <dev@andreas-ziegler.de>
---
 arch/x86/kvm/hyperv.h | 6 ++++++
 arch/x86/kvm/lapic.c  | 2 +-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/arch/x86/kvm/hyperv.h b/arch/x86/kvm/hyperv.h
index 5135fcd1b..bfc21afa7 100644
--- a/arch/x86/kvm/hyperv.h
+++ b/arch/x86/kvm/hyperv.h
@@ -107,6 +107,12 @@ int kvm_hv_synic_set_irq(struct kvm *kvm, u32 vcpu_id, u32 sint);
 void kvm_hv_synic_send_eoi(struct kvm_vcpu *vcpu, int vector);
 int kvm_hv_activate_synic(struct kvm_vcpu *vcpu, bool dont_zero_synic_pages);
 
+static inline bool kvm_hv_synic_auto_eoi_set(struct kvm_vcpu *vcpu, int vector)
+{
+	return to_hv_vcpu(vcpu) &&
+	       test_bit(vector, to_hv_synic(vcpu)->auto_eoi_bitmap);
+}
+
 void kvm_hv_vcpu_uninit(struct kvm_vcpu *vcpu);
 
 bool kvm_hv_assist_page_enabled(struct kvm_vcpu *vcpu);
diff --git a/arch/x86/kvm/lapic.c b/arch/x86/kvm/lapic.c
index a750ec805..7ada27bc7 100644
--- a/arch/x86/kvm/lapic.c
+++ b/arch/x86/kvm/lapic.c
@@ -2982,7 +2982,7 @@ int kvm_get_apic_interrupt(struct kvm_vcpu *vcpu)
 	 */
 
 	apic_clear_irr(vector, apic);
-	if (to_hv_vcpu(vcpu) && test_bit(vector, to_hv_synic(vcpu)->auto_eoi_bitmap)) {
+	if (kvm_hv_synic_auto_eoi_set(vcpu, vector)) {
 		/*
 		 * For auto-EOI interrupts, there might be another pending
 		 * interrupt above PPR, so check whether to raise another
-- 
2.56.1

