Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407374;
	b=hDpbJuwViYdQVEDSI2TN/koQh+bh8ftANLd/cD1F17fziPacDxD9d/QsNDTdryXQYiwl
	 El2FOjUcQiB+/TdbnTK5RnDtCRprQdfIbUYvwABNdMdYjI8IuRoTXk/8cCKS2ZAvIdyXd
	 e5K+pOaRNh8s/qEPkzfXVAQgv+zMETu7Fxs5LrQh/sAZaREj+dgZXzeoSKXe3x+v52L8u
	 gx5rPgAPfXf3T35jGX1Tqy4K7P25IjN4R1+mxsnIuakzEEzEcBY5Aordco1UJe6je7PpT
	 8oDEGxer8Ei78fY1W7RKUu+TKbLNET2tJ/0a+fPL9nbiD5+gBd9U1BcCZpWuojM/lbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407374;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=XtS5lpLuWQ4LEZF/HKQlE+7LHKsxJmfx+7V8uKMII3w=;
	b=GwW9tyx8QmWpSFagbNmBA4hjNimpkZ2t3aDIISL0nYzhWfFEi5/4tCzY9wZoWuJsmMo0
	 VFVWN4dXjc3TcxwIt2mC9xwLUvvIEUUcoZFT5jBgVXYBSkRHoARMr0q3mkMgECnfgLQ/j
	 UF4NJP2pwPfKa76cq++6bTt15OJIgQ8t1aBgKE0ys8vxKuRBqkYPcJF7tPSvdffogZSpq
	 mcDjLUl0BhBKAj7Sxo8SipmNdIMRikgzCL/4dKEp+hwlNr2/S8cZTourIOW9oPp6q2Guq
	 ryxE7fNUXzol/DNlY5G3hY4mLhaLVbKiDrgCLhK9N5dwu3MfqbGuCpbuQO0sFnR6Sxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=g3s+fJ07;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B1DE606A336
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 18:02:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B1DE606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=g3s+fJ07
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796407374;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=XtS5lpLuWQ4LEZF/HKQlE+7LHKsxJmfx+7V8uKMII3w=;
	b=g3s+fJ07uQfSo+a5ZfEoakFmbpQWoSBoEfEoN2ZNmlHPB0ZScCZ6TbqTCHA6OpZQezOJp4
	Z5hChfJKyQUYkxyVpkUDK18M1EcBFbZIo0vaQ0Fd3J7l1UnTGDs96qnKZn3V8qQeleGcqZ
	6sW0j5k27ztHEtXYKWtYO/pF0Kz9A6k=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-593-PCnCU8hkMcqzzcUwj26Naw-1; Fri,
 4 Dec 2026 18:02:48 +0000
X-MC-Unique: PCnCU8hkMcqzzcUwj26Naw-1
X-Mimecast-MFC-AGG-ID: PCnCU8hkMcqzzcUwj26Naw_1796407368
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id DFDFF18AE6E7;
	Fri,  4 Dec 2026 18:02:47 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 0DA5CBB9;
	Fri,  4 Dec 2026 18:02:46 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org
Subject: [PATCH 6.12.y 00/17] Fixes for various (mostly x86) KVM vulnerabilities
Date: Fri,  4 Dec 2026 19:02:28 +0100
Message-ID: <20261204180245.2166967-1-pbonzini@redhat.com>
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
 arch/x86/kvm/vmx/vmx.c     |  5 ++-
 arch/x86/kvm/x86.c         |  2 +-
 arch/x86/kvm/xen.c         |  7 +++-
 virt/kvm/kvm_main.c        | 57 +++++++++++++++++++--------
 virt/kvm/kvm_mm.h          |  2 +
 virt/kvm/pfncache.c        | 12 ++++++
 10 files changed, 187 insertions(+), 75 deletions(-)

-- 
2.56.1

