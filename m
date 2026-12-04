Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407426;
	b=aXhm4hvSh7tYk8XpqnvfXsaDN//whjgW17xMP6NZP2MU+Y6X2e6TWt5kmQAJAtx3ZjUl
	 sSGx7VMWC4A9pTUfVOV3c0bBMf2jl+3o0g8qczDMLrqMZXAvAcTkytmvx9CIKF77qCOIQ
	 MRryVjM0PrXhcTjMR+6s8Lni9ZLAXFMzmbWGp9qw5b9+9neyW+Nt/pvAGU/XtgwwMtuPf
	 RzKzcuHZ0B8/THGyx7xSZZTL2GywloyzUgqhT5RXp708zAFGhj363+ZD0a94MDsABvFT0
	 s1BLZRFafUXZvrtFDJZTV1Xx1zrJk47bU3jjn4tsghOb9Ij3pmxfem5nt+VmNME3fDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407426;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=JdQ9YuD4XNzwNAei10FJ50/JUmGP8UfrsOmU6dr838c=;
	b=yg/+5nfm3Ygb/8ZOMgoTpKRQpUTamYi20kr2+jHEaZazqLmsLbUD+buugAsdLviqMgWM
	 3LnCnnKazHD5cSLCUX2R70cumI4VCQzdK59UxAKQZI5wO4J4brNss3iWYogqzxPFmKmUr
	 uObQ1CGFxf27m66gP2XAlJbs79M6koPe3W3821Mbnf1gjximkxR4sEIex3JUI2YpL2s7R
	 Q/Js/qA2BIfRfzOxMxZGBGGd3fQTo4Ugwp+5jRyv/Ms6gV66ulIF0wr/GxHztmSv/gDPH
	 0CujJENnl6loI5Nv4jd8GFyjwqIujtKu+RCUbacsu6vUbJETYtPKDuppAQUorpTjB3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Ce1fLE79;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D19A60A380F
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 18:03:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D19A60A380F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Ce1fLE79
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796407425;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=JdQ9YuD4XNzwNAei10FJ50/JUmGP8UfrsOmU6dr838c=;
	b=Ce1fLE79pK9gK0/CUAXkk0KvLyQF7+Ju751Jcy58m7Zgh7rLNA8W7I1G7f3Z+pZBDBrP38
	6fzihqZgGV9hVqS/aXnYmqFpnFNQ1q1MOhd6sCMk9a4NLIn/vL8I+OH8O+S2CkWpJTVa7J
	FDLqtRd2JaQag710Cc2aTK4COPtZmJU=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-497-h65JPr2APbmx8PbaVY-rdA-1; Fri,
 4 Dec 2026 18:03:40 +0000
X-MC-Unique: h65JPr2APbmx8PbaVY-rdA-1
X-Mimecast-MFC-AGG-ID: h65JPr2APbmx8PbaVY-rdA_1796407419
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id AE28218F52D6;
	Fri,  4 Dec 2026 18:03:39 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id D135918019F1;
	Fri,  4 Dec 2026 18:03:38 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org
Subject: [PATCH 6.6.y 00/17] Fixes for various (mostly x86) KVM vulnerabilities
Date: Fri,  4 Dec 2026 19:03:20 +0100
Message-ID: <20261204180337.2168031-1-pbonzini@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93

Loongarch:
- Flush TLBs *before* dropping mmu_lock

RISC-V:
- Flush TLBs *before* dropping mmu_lock

x86:
- Flush TLB *before* dropping mmu_lock, and flush them entirely
- Flush TLBs if child SPTE is zapped when splitting a huge SPTE
- Pin kvm->mm prior to borrowing mm when setting event channel
- Disable hypervisor (VMX Preemption) timer if TSC deadline wraps
- Reset local APIC timer metadata on RESET, INIT, and KVM_SET_LAPIC
- Ensure guest FPU is resident in hardware when updating actual XFD MSR
- Ensure pCPU is valid before sending IPI to deliver posted IRQ

Generic:
- Invalidate all GFN=>PFN caches when VM and/or its process is dying

Paolo

Kyle Zeng (1):
  KVM: x86/mmu: Flush all TLB entries, not a precise range, when
    yielding

Sean Christopherson (16):
  KVM: x86: Grab lapic_timer in a local variable to cleanup periodic
    code
  KVM: x86/mmu: Flush TLBs if child SPTE is zapped when splitting a huge
    SPTE
  KVM: x86/mmu: Propagate the return from kvm_zap_all_rmap_sptes() out
    of __rmap_add()
  KVM: x86: Disable hypervisor (VMX Preemption) timer if TSC deadline
    wraps
  KVM: x86: Reset local APIC timer metadata on RESET, INIT, and
    KVM_SET_LAPIC
  KVM: x86/mmu: Flush TLBs in kvm_unmap_gfn_range() if the unmap may
    block/yield
  KVM: x86/xen: Pin kvm->mm prior to borrowing mm when setting event
    channel
  KVM: Fold kvm_flush_shadow_all() into kvm_mmu_notifier_release()
  KVM: WARN if there are dangling MMU invalidations at VM destruction
  KVM: WARN if there are in-flight memslot updates when a VM's process
    exits
  KVM: Set mn_active_invalidate_count when the VM's mm is released
  KVM: Invalidate all GFN=>PFN caches when VM and/or its process is
    dying
  x86/fpu: Bail early from guest XFD update if XFD isn't supported
  x86/fpu: Clear XSTATE_BV[i] in guest XSAVE state if guest FPU isn't
    in-use
  x86/fpu: Ensure guest FPU is resident in hardware when updating actual
    XFD MSR
  KVM: VMX: Ensure pCPU is valid before sending IPI to deliver posted
    IRQ

 arch/x86/kernel/fpu/core.c | 37 ++++++++++++------
 arch/x86/kvm/lapic.c       | 79 +++++++++++++++++++++++++-------------
 arch/x86/kvm/mmu/mmu.c     | 49 ++++++++++++++++++-----
 arch/x86/kvm/vmx/vmx.c     |  5 ++-
 arch/x86/kvm/x86.c         |  2 +-
 arch/x86/kvm/xen.c         |  7 +++-
 virt/kvm/kvm_main.c        | 48 +++++++++++++++++++----
 virt/kvm/kvm_mm.h          |  2 +
 virt/kvm/pfncache.c        | 12 ++++++
 9 files changed, 181 insertions(+), 60 deletions(-)

-- 
2.56.1

