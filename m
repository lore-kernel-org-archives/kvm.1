Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407179;
	b=Y3NaE9f+dmTihJMvjm9JLuvbQ/ruo1aXU6pRZ+GODqyRsKLjDkdB4YHTeM3u37tSlHDZ
	 LhG6udyItY3duLGvdJEGDnl7z1H9gr+Or80tLAf7wo/SoGVVz2kqdoEddDaMeIPaR4hS1
	 r6z5IuWOXWsrfdGaSsicUmY1flH3ZOb8WwuTqVkxpVrsns2oPnDlYcsA01qzmu7zg/Fub
	 +ZaUaZFF5//zcZGzpO5dCTzJven54JtURIry/LRI14R3LCS1ChBzkEgxipwIJTDQtokBq
	 zEMuxtQF3rWH1UQf5v2Oxm9TZLZJSgqk6uVdE8f3K+p9NGw+ZpLhuStS+TUsAysT06g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407179;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=Ega1mAyiw7VityeDSjbea0yNAU1zTBHB9tFwMzmWN4g=;
	b=xbiwn/kyeXHweTuOdUnOZP5VUpIAZNTMrZj5F2CYtg1OUFGf7VmxWjnt0VQrNyq5ZJjY
	 6A0v9lMJjUX0ZXekDOtNEn37jFpnwNPVpl9Q9pcUC8ezEkIljEG2IEWLR49pJG8J0eE68
	 96qFTnxRCMZynJykC7T6W84clMsLnmfnVki1K50MFQ90Kh3+meCnmseW9OAujo+H/u3ZL
	 +kBRf9FdtNdMz2pV9O5dcweTtemD8RkGUu009THpc8RT4EsU+K6ZiOdzEVJFKrjgOs3Y/
	 UCIBG1fReLjMIiPvOA10cdfz5Rvq5kVuPrDh9596wCiB6vWggGzXcg1GA1tgwPmQgGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Lhp0GTcN;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 120C3606A322
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 17:59:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 120C3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Lhp0GTcN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796407179;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=Ega1mAyiw7VityeDSjbea0yNAU1zTBHB9tFwMzmWN4g=;
	b=Lhp0GTcN0hIDZHqau+7EF9fFn/aY7pSHvJiq5Dx5e1VvweDT8j/HM6A4twBidcYVoejes1
	4QiFOKhP5kUjMEMHr07P/ihqCl4n4nTOVa6X4WCe8NxOU/gCoaeYr59uTkyzF2wAOQUvNJ
	aaqyFDAGZLKif3MJGMO1aVHkyAqzLr4=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-1-UW8l_pOwP1SpiGuWtSaScw-1; Fri, 4
 Dec 2026 17:59:34 +0000
X-MC-Unique: UW8l_pOwP1SpiGuWtSaScw-1
X-Mimecast-MFC-AGG-ID: UW8l_pOwP1SpiGuWtSaScw_1796407173
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 56387196B7B0;
	Fri,  4 Dec 2026 17:59:33 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 7C578BBA;
	Fri,  4 Dec 2026 17:59:31 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org
Subject: [PATCH 00/17] Fixes for various (mostly x86) KVM vulnerabilities
Date: Fri,  4 Dec 2026 18:59:13 +0100
Message-ID: <20261204175930.2154542-1-pbonzini@redhat.com>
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
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95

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

Kyle Zeng (3):
  RISC-V: KVM: Flush TLBs *before* dropping mmu_lock, e.g. when yielding
  LoongArch: KVM: Flush TLBs *before* dropping mmu_lock
  KVM: x86/mmu: Flush all TLB entries, not a precise range, when
    yielding

Sean Christopherson (14):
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

 arch/loongarch/kvm/mmu.c   | 12 +++----
 arch/riscv/kvm/gstage.c    |  9 ++++-
 arch/riscv/kvm/mmu.c       |  2 +-
 arch/x86/kernel/fpu/core.c | 37 ++++++++++++++-------
 arch/x86/kvm/lapic.c       | 67 ++++++++++++++++++++++++++------------
 arch/x86/kvm/mmu/mmu.c     | 49 ++++++++++++++++++++++------
 arch/x86/kvm/vmx/common.h  |  5 +--
 arch/x86/kvm/vmx/tdx.c     |  4 +--
 arch/x86/kvm/x86.c         |  2 +-
 arch/x86/kvm/xen.c         |  7 +++-
 virt/kvm/kvm_main.c        | 61 +++++++++++++++++++++-------------
 virt/kvm/kvm_mm.h          |  2 ++
 virt/kvm/pfncache.c        | 12 +++++++
 13 files changed, 190 insertions(+), 79 deletions(-)

-- 
2.56.1

