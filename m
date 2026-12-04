Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407274;
	b=w4pfh42ZKAaG1WyVKtRTRUb2ZH3pTc2oZnhS+sZbRXhi816jmyY88g7tGwUbU/zacFZd
	 c6U3U73rh4K6Gx2C4s3TTDpup4DIpB8vtXJE+MTU0KxOq7oQEfPaBc6yRkUuAAzVsVy7q
	 4dqeCrFhXWuJFMn+Rups0NwmWB00yjWZVd9GJOJlJOEntOprze57LdwGL5D/68ULDcvnh
	 8PU6vEpukP0+SFwFP47JhrrlmQdcW35Y2TMELwNLrPvFDibPlKh2gV/dq0wBaS/do4vzf
	 3hgzSKzh822aNemoywFFzq/D6XdqbTlbuJGb2UiuBX2mhD43K3nO7LU7q9P0/NkIzIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407274;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=xyh/QchiTnbN4mI9fJ00y+G+HkCPot8nOlp9eMdmaXk=;
	b=r40dB0H7PJLxWXMRqI4xjnyLf693ZxKdDB8jJnpsTVEbLJs+yHS2Q27/6sYh2voetNUT
	 Z3IwoUFMWzFWr3z2yS+yIz2sEz2ZWzLeZrFEH499nCxqpggcLfMPGiYu5B0or/bfkKkh0
	 fnhsTwMT/qQGaEgXNa1RhiOg+8apSaa4hGrPNXThJ9GYiTFKuv12nNoyIQfW92XQIoMtL
	 e+LGhsOi9JQ1Xn5JXzWyg0I7apd+zJtLW3+63o5t8+EBniSLZ1zA1SMnwLZCBTRgqUxGd
	 6+feS28AmhpXoyQ218GKwDkOsc6yxLKpdFuXmNUcHKZ/F/d8qVgdk1YJxzT9yWnuPlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NVTl+vsM;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E93D2606A33E
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 18:01:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E93D2606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NVTl+vsM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796407274;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=xyh/QchiTnbN4mI9fJ00y+G+HkCPot8nOlp9eMdmaXk=;
	b=NVTl+vsM6T42c6vhvSwS4Z0zzXW9/BwownZjj6V0ugou2QjYQ8wItEU99HU2sF92NPVAEF
	5y6cheoxIAnvzMKdX9cLtiwxUIOEqNVwf1FxbvYE7gbHxz+t8vspbm0+VwBIfai38o+aBX
	ibc8cJnMSymSgfcgr5DxzgzID0JZ8k4=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-348-Yf97l262Pre7P7IbS8f6CQ-1; Fri,
 4 Dec 2026 18:01:07 +0000
X-MC-Unique: Yf97l262Pre7P7IbS8f6CQ-1
X-Mimecast-MFC-AGG-ID: Yf97l262Pre7P7IbS8f6CQ_1796407267
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 0599D18C02E9;
	Fri,  4 Dec 2026 18:01:02 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 21B111955E83;
	Fri,  4 Dec 2026 18:01:00 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org
Subject: [PATCH 6.18.y 00/17] Fixes for various (mostly x86) KVM vulnerabilities
Date: Fri,  4 Dec 2026 19:00:42 +0100
Message-ID: <20261204180059.2165490-1-pbonzini@redhat.com>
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
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12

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

Kyle Zeng (2):
  LoongArch: KVM: Flush TLBs *before* dropping mmu_lock
  KVM: x86/mmu: Flush all TLB entries, not a precise range, when
    yielding

Sean Christopherson (15):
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

 arch/loongarch/kvm/mmu.c   | 12 +++---
 arch/x86/kernel/fpu/core.c | 37 ++++++++++++------
 arch/x86/kvm/lapic.c       | 79 +++++++++++++++++++++++++-------------
 arch/x86/kvm/mmu/mmu.c     | 49 ++++++++++++++++++-----
 arch/x86/kvm/vmx/common.h  |  5 ++-
 arch/x86/kvm/vmx/tdx.c     |  4 +-
 arch/x86/kvm/x86.c         |  2 +-
 arch/x86/kvm/xen.c         |  7 +++-
 virt/kvm/kvm_main.c        | 57 +++++++++++++++++++--------
 virt/kvm/kvm_mm.h          |  2 +
 virt/kvm/pfncache.c        | 12 ++++++
 11 files changed, 189 insertions(+), 77 deletions(-)

-- 
2.56.1

