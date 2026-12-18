Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612600;
	b=M7d6Y5+r1qNxYOlTuNk4Ae1qNOtyyG9x7gukh0N8/nML3p9irVwCw+MF96rZE0OIg9Pm
	 csagZNlDECq6EhI1CE3H7pzskxetHB5Uam4x35SAIRqjhMQrjfdg5XsaH4eiq4nzyhnr3
	 x6vkJ6mieL7d//YHk3C3rf8MGCj778r3+4CEYmo3FQc72/czVm0x91HDszPOZRX6h4kR3
	 A7CgKi5utLiE0wBVSsfVAUHhEMW6FlZnJM12SNMOe7fND8vpl/esS3l3M5gkRO2ifW0lg
	 eDuWAz4daG8LY9Trb0+ZwasUVvgYF56FiNrN0Wv0LMvOatgH7bopsse0XeSTitVwl+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612600;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=EDd3drPDZyDbWF7RccU6yM0xgMsQR2AsCEcotYmjbUQ=;
	b=lcx0773MWTtOJHw4HLwJAL7WRd3JFtL6FUZjJqiMVHvi1KkiDTwLMRFI0T4Go0WT9vPK
	 Bz7Dqp+XnpH1qecIozNevQGkK4yCrQq37I6EUEL5+ZA1E0RcUuA+xVS9UcETI+Drmf+26
	 lBjpH4yRn7RkMYCl1sDop7OfixOS99vaBez1wxCTrOFQU+UNwr51iTSvXEhCHDgHZt6k0
	 QBVFs1qPcwHgxSWJFq99LuF+AnR3dUoU1ox6w9DSMpej4jAp+DbjIIgMVEPFt2mfXWL6q
	 RBM22mLEvayzpRNgwxpAVcCp8WqX/CLnopvzJRp43f7bMd+l57arvQE9w9djmplUNdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hau13e9f;
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22BD0606A331
	for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 16:49:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22BD0606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hau13e9f
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b959e3574aso1745870a91.0
        for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 08:49:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797612591; x=1798217391; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EDd3drPDZyDbWF7RccU6yM0xgMsQR2AsCEcotYmjbUQ=;
        b=hau13e9fopLwCQnldOr95mjlQa7rHvU1+cG8z89uGmKkNEzBmGyMHzSLoCx8uOHeod
         XMThaMHcyzp5pt+Y0Fd9Jf4r/rj2/fWchRCVXNfsmIYosc/UXXPgkDVlo8J514y+mzfY
         Ry5J6Gv2HCBIDsiTD/CB1AIaeGESvf4THte4D/FeXTsg3nk5gDQnaZrc09bpN4/1PXbT
         gHEuJ58RadSSJo2jzavCyiZs03TzIS/djjpFGNuYOjZ9Hqohc/IQpftQibN54Y4hy9Vl
         i28JSbU0BJ8jDkZ3cX7psTtl51Om1ORNv6p+tlTQI10OLvVXs34N3/vhX2i6jUOGrM0w
         im1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612591; x=1798217391;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EDd3drPDZyDbWF7RccU6yM0xgMsQR2AsCEcotYmjbUQ=;
        b=Oj2ucbHb2Iet8Itob9NZTcj0dYNxa9b5GldRwI6PGtWh3lGOr31fRRzg1+8IIw6UGi
         tZSnjhmcnsmZxK1BWw7zy4kMsk8NAkPbBTK3d6/mPNNkuSzM45znUIGrOZzpfuB5UDBG
         3Qus9Gv66nHDtL+KvkX8ExVMb5t23g+piu/XYOAMnU5JxTeJeOfx7Jitn/5W6pOI2qHP
         jJZEppxQhNVK3ALlctowNPvJhsRtGEE7Id8pwxIVb/U9itE259UGPU4EN3vMNJYimnqj
         2F6jbCHdFrx60tWsEDls6g7wwhTlAwK4olmqypntNdN40fm+H4uzgToh/tJHuqFSIi5l
         HNTA==
X-Forwarded-Encrypted: i=1; AL+hErGobhA1hUW3ibJBWtTe8wnn1HmBl31ia/ufv4yJvF75VHZRIJUjsaRBaZpPlQDDhuir3A0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzn4b5ghZBgj//QeW41+PdFDvWsuSONZyeW5O81fcu6iHdGYDr
	pQH2glIpxTS7u8PhfuuLwDaKsWoW2xfoXZOE5p0ikH/AqfUIHnhnjkzOUpL8Sy76V4RBfEhZx3i
	GgVboZQ==
X-Received: from pjut1.prod.google.com ([2002:a17:90a:d501:b0:3b4:d6a5:d3c1])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:1fc8:b0:3b9:48dd:29b7
 with SMTP id 98e67ed59e1d1-3b96fad11f8mr5078905a91.5.1797612591359; Fri, 18
 Dec 2026 08:49:51 -0800 (PST)
Date: Fri, 18 Dec 2026 08:49:49 -0800
In-Reply-To: <sashiko-outbox-278201@kernel.org>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261218163505.93385-1-nanx95726@gmail.com> <sashiko-outbox-278201@kernel.org>
Message-ID: <ayVkLbGe0N3z7dFs@seanjc-mac.roam.internal>
Subject: Re: [PATCH] KVM: x86/mmu: Wait for lockless SPTE walkers before
 freeing shadow pages
From: Sean Christopherson <seanjc@google.com>
To: sashiko-reviews@lists.linux.dev
Cc: nanx95726@gmail.com, kvm@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"

On Fri, Dec 18, 2026, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] KVM: x86/mmu: kvm_mmu_commit_zap_page() kicks running vCPUs with IPI
> - [Low] KVM: x86/mmu: kvm_mmu_may_use_lockless_walk() is redundant and duplicated
> --

...

> [Severity: Low]
> Is kvm_mmu_may_use_lockless_walk() needed at all?  It duplicates
> kvm_memslots_have_rmaps() in arch/x86/kvm/mmu.h, and its predicate is
> already guaranteed true at its only call site in kvm_mmu_commit_zap_page().
> 
> Shadow MMU pages are only allocated when !tdp_mmu_enabled or after
> mmu_first_shadow_root_alloc() sets shadow_root_allocated, while TDP MMU
> pages are never placed on invalid_list.  Once kvm_mmu_commit_zap_page()
> gets past list_empty(invalid_list), the check is always true.
> 
> > @@ -2832,6 +2842,10 @@ static void kvm_mmu_commit_zap_page(struct kvm *kvm,
> >  	 */
> >  	kvm_flush_remote_tlbs(kvm);
> >  
> > +	/* Wait for lockless SPTE walkers, as arch TLB flushes don't. */
> > +	if (kvm_x86_ops.flush_remote_tlbs && kvm_mmu_may_use_lockless_walk(kvm))
> > +		kvm_make_all_cpus_request(kvm, KVM_REQ_OUTSIDE_GUEST_MODE);
> > +
> >  	list_for_each_entry_safe(sp, nsp, invalid_list, link) {
> >  		WARN_ON_ONCE(!sp->role.invalid || sp->root_count);
> >  		kvm_mmu_free_shadow_page(sp);
> 
> [Severity: Medium]
> Does KVM_REQ_OUTSIDE_GUEST_MODE kick every running IN_GUEST_MODE vCPU with
> a synchronous IPI here?
> 
> KVM_REQ_OUTSIDE_GUEST_MODE sets KVM_REQUEST_WAIT, so
> kvm_request_needs_ipi() transitions every IN_GUEST_MODE vCPU to
> EXITING_GUEST_MODE and sends a synchronous broadcast IPI while mmu_lock is
> held for write.
> 
> Lockless walkers only run in READING_SHADOW_PAGE_TABLES, while
> IN_GUEST_MODE vCPUs already had their TLBs flushed.  On Hyper-V L1 hosts
> (VMX and SVM), hot zap paths like kvm_mmu_track_write() now pay both the
> hypercall and a broadcast IPI, negating the enlightened TLB flush.
> 
> Also, checking kvm_x86_ops.flush_remote_tlbs does not show whether
> kvm_arch_flush_remote_tlbs() succeeded, contrary to the commit message.
> When kvm_flush_remote_tlbs() falls back to KVM_REQ_TLB_FLUSH, this still
> runs and can send a second IPI to vCPUs that re-entered guest mode.
> 
> Finally, the comment above kvm_flush_remote_tlbs() still says it waits for
> vCPUs to exit guest mode and lockless shadow page table walks, which
> contradicts the new comment below it.
> 
> Could this wait only on vCPUs in READING_SHADOW_PAGE_TABLES after a
> successful arch remote TLB flush, and skip the extra wait when
> kvm_flush_remote_tlbs() fell back to KVM_REQ_TLB_FLUSH?

Heh, Sashiko beat me to the punch.  +1 to everything Sashiko said.  And I would
much rather fix this in __hv_flush_remote_tlbs_range() anyways, e.g.

diff --git a/arch/x86/kvm/kvm_onhyperv.c b/arch/x86/kvm/kvm_onhyperv.c
index ee53e75a60cb..f906fea19b0c 100644
--- a/arch/x86/kvm/kvm_onhyperv.c
+++ b/arch/x86/kvm/kvm_onhyperv.c
@@ -9,6 +9,7 @@

 #include "hyperv.h"
 #include "kvm_onhyperv.h"
+#include "mmu.h"

 struct kvm_hv_tlb_range {
 	u64 start_gfn;
@@ -89,6 +90,10 @@ static int __hv_flush_remote_tlbs_range(struct kvm *kvm,
 	}

 	spin_unlock(&kvm_arch->hv_root_tdp_lock);
+
+	if (!ret && kvm_memslots_have_rmaps(kvm))
+		<do something here>
+
 	return ret;
 }
