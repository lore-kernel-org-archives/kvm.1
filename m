Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666522;
	b=Rsauv/jFbbSyWHhy1a1+XasZtQNt7jF5OadaXfW+SUoSuD4yIUNFrRodbCAZ7MY+FIZX
	 4HG57SHGhMXCVZBZthOLvsX0GbN6xi9x+4uMHi5iNn7ppiPnYaRR7w5R7J8GOeFBztsr6
	 6wliSfd1mwLczBg2XG+BXXqJlYIulrO0CC/2KDxMoPBcJq7RxJ2V9Br/rYbHGrukGPl14
	 AEqzC4pEPQGPrkfWkLh/cwsYMBvAF47qjtaiBXcGpSpPnvBykFiBem5IqfwDdZlIxWQHg
	 z6bW2c3JMenIiv+XkLRxJO2Mj6qUUBayCYxsWvlBGAWfDuZ6IK4xfUclkeczbClqtzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Reply-To:Date:Mime-Version:X-Mailer:
	 Message-ID:Subject:From:To:Cc:Content-Type;
	bh=dfWjgpEjU3cXwW081o2V6ly/lNw+5YLcRRGpYP4vQ9M=;
	b=U68qPgRkyZYcnhWKsNMfT7bcEdxr//MN2ggcrcmN+lQx72OW9zv8ZKCCoWqmdxwAo4pV
	 dU0poBf6hTo+Ts8PhzuRw+b4ynIu4Atrm+kUgKvQqvwchNPL+AGeOvAAXrWA+jf+KqtQJ
	 QCeneB2OVo+fTpM3q0AkAh4aT77iUcaFWEXzVxcNi3dxnXwMSBbBQV0ZDrKm3JVu87dzd
	 JihXfLiC3JGcsDMKtQKCk5QPikKe+HrZgf20sT0mGT3HR2CyMfdi/hXx93VNdMaUumf4D
	 8jt9g5CpJ+MOiN/TX+M+uPsraskt7SNrz0wGVFxkIFTsf5HV08GtrherqQ4JjxbXGyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="L0/A/Q2F";
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E121606A32D
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 18:02:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E121606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=L0/A/Q2F
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b45655b428so5158853a91.0
        for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 10:02:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796666521; x=1797271321; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :reply-to:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dfWjgpEjU3cXwW081o2V6ly/lNw+5YLcRRGpYP4vQ9M=;
        b=L0/A/Q2FL1CGMm8yX2JWjNd7c91eCYAwa8lYG8TIfjELU2pS2Hc+L7bTRsrmAM3ybB
         pm2gobGyHTd2Ilcxo4czAn7tFoH9e3QP9NSmcw7zDIiTwreyF9/HIGG/SNZVrFn1KV9t
         IDDeljz7zhZToBwgJoJu8IkkGpAtDfNuT897SbTFoj7Rh/p6C+NUQQhih9wuWiDWUXE0
         Og8H0Sr1JWLUEO1nsyfqBGLacE/9bWQUG8o8sEhp55moL0xxT1WUeA3PO7Szq7kW03fL
         xLzMNNxqRK+geIBVwEVY/KoJ4JidWqoGHSBvKJdAj5Ha1xpFju2BMOskqNG7ZLl5/e0R
         6TuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796666521; x=1797271321;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :reply-to:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dfWjgpEjU3cXwW081o2V6ly/lNw+5YLcRRGpYP4vQ9M=;
        b=RLhhTWmbgtzxrrT+TJh4AYQ7pJJy2Z8wtriVx+7wCIAEJi8VpUscRR12htDI/W69rd
         1jYe2kuM59qv+zx3N+eoYk9Uummsbtb5GLzIizatmw/nxi9z0Xbstq8oYbQDSBaZb5jY
         eOwPiYDA4KkbeoNhJUO8+iPn89Tx9qKOEUpSqhrYqmJIKoUujwwJy2lpEjaWSveTCS3r
         A0VjQO2DTPuEDkltWV9O5zPAI9d+3+EZunq+pLiv9gPBYXsJnoXk4JIDhwb1d3i+eZeX
         /eZ94C9rw02+zDm0gFOnWUE1ug9YUiS9r2nLh8FdFpSSIJqabfPdzIdbIFUwOmqlXbZc
         kfag==
X-Gm-Message-State: AB4q+uFI+4KmCGCoQmVS2hTSOYjrHfSYFOqbSSfIG46nJWpTAPLhQnVQ
	UuEAdTxU/ZK8kdPHv+ZNcKnUB3q5EOW/tjFHWpF/8VX+1rgtXTIbdp4WYLV/9AJZnf6ZXNOZ8gI
	AMeFm5w==
X-Received: from pjyf11.prod.google.com ([2002:a17:90a:ec8b:b0:3b3:e838:829d])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:5868:b0:3b5:2cc8:23a0
 with SMTP id 98e67ed59e1d1-3b5e069471dmr10940905a91.41.1796666521108; Mon, 07
 Dec 2026 10:02:01 -0800 (PST)
Reply-To: Sean Christopherson <seanjc@google.com>
Date: Mon,  7 Dec 2026 10:01:59 -0800
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261207180159.28152-1-seanjc@google.com>
Subject: [PATCH] KVM: x86/mmu: Explicitly reject fast page faults if there's
 no memslot
From: Sean Christopherson <seanjc@google.com>
To: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ulfar Erlingsson <ulfar@google.com>, Stefan Teodorescu <fane@google.com>
Content-Type: text/plain; charset="UTF-8"

Attempt to handle page faults in the lockless "fast" path if and only if
the fault has a memslot, as restoring access tracked SPTEs (use when A/D
bits are disabled) can hit a NULL pointer dereference if the stars align.
KVM normally only attempts fast handling for PRESENT+!RESERVED+WRITE faults
and so implicitly requires the fault to have a backing memslot, but when
A/D bits are disabled, KVM attempts to handle any !PRESENT fault in the
fast path.

The fast page fault handler explicitly checks that the found SPTE is a leaf,
shadow-present SPTE, which prevents incorrectly fixing up an MMIO SPTE, but
that doesn't strictly guarantee the fault itself has an associated memslot.

If the fault races with userspace creating a new memslot, then it's a
different vCPU to see and use the new memslot to install a shadow-present
SPTE while the fast page fault is in-flight (because memslot updates are
guarded by SRCU).  If all of that happens, the fault is a write fault,
*and* the newly installed mapping is a huge SPTE, then KVM will hit a NULL
pointer dereference when trying to query if the slot has dirty logging
enabled.

Explicitly check for a memslots for all faults, even though super strictly
speaking the manual check is only needed for the !kvm_ad_enabled case, as
the cost of the check is a single uop (e.g. fused CMP+Jcc) and should be
well-predicted, i.e. it's cheap hardening for the fast page fault handler.

Note, fast page faults already rely on kvm_mmu_do_page_fault() pre-filling
fault->slot for direct MMUs (fast page faults aren't supported for indirect
MMUs).

Fixes: f160c7b7bb32 ("kvm: x86: mmu: Lockless access tracking for Intel CPUs without EPT A bits.")
Cc: stable@vger.kernel.org
Reported-by: Ulfar Erlingsson <ulfar@google.com>
Cc: Stefan Teodorescu <fane@google.com>
Signed-off-by: Sean Christopherson <seanjc@google.com>
---
 arch/x86/kvm/mmu/mmu.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/kvm/mmu/mmu.c b/arch/x86/kvm/mmu/mmu.c
index b122061b1fab..c5c1a2dd6c4e 100644
--- a/arch/x86/kvm/mmu/mmu.c
+++ b/arch/x86/kvm/mmu/mmu.c
@@ -3688,7 +3688,7 @@ static bool page_fault_can_be_fast(struct kvm *kvm, struct kvm_page_fault *fault
 	 * generation number.  Refreshing the MMIO generation needs to go down
 	 * the slow path.  Note, EPT Misconfigs do NOT set the PRESENT flag!
 	 */
-	if (fault->rsvd)
+	if (fault->rsvd || !fault->slot)
 		return false;
 
 	/*

base-commit: 73babb8397f9ace7df58c591966e11d176edb5d3
-- 
2.56.1.987.g2ec0ab4260-goog

