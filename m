Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797619105;
	b=QAVAQ5qPfFktXS0r3U3QaPyVwhNp5Nj0/ZZ7RkLuj3jTLHQa7xRWUDVkY8uTKm+NDgpe
	 Mc+gLbr70d3g59PFNG2eBKo9s6hI3TQdOAMhHfIQs6oeaMfDCjLfem+Be8k5oHeBIh5J1
	 KTkp/BW1mJadwnFw6LAIeJ6u96e68cicHDT56HiFmjkZpjonMElpd+nXtFfiipnt3CVRV
	 ckYacEzFHmujZPuRIHgN+KWUUy0h5d3OEztmCP93uLjKy2SH1JJTDpGRAcdqHC5RhbDbP
	 FM5VbjAVg4HhJKK/3gXYg/0Jmy8bIMf+4WffuK1KaVNRSfza2E1I57H4MM3wOJCPK1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619105;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=rwpV42L7o02ST9hSXIIQObHquFmk8kaLKmzKoVqJzIY=;
	b=Y1xW8hfNR+yJSdZ5FF5ARbKgK75ydR9GevSSFWBFNff2v4sFWCqPfnoVUMK1kW1xHUYk
	 +rzlX5g0z7E2S2Bkp1Sq+QfXMidVWSf7mITKNnCzxgDLUv/z/UVfGnqhSS0qEFUd7pT7z
	 m8WEJGHD+42+7O7xguNICQOJ95FpL5QvR3jNZer3gDnChrquKQkj3YEvGa/n3GlEW2/jY
	 K3dxLjmsMDuROQTHl/VQ/S3ytGHHgArEYax8BrtJ8hORaNaKtRZLhfXENwSfOL9lkpT9A
	 /qmiKbWrczAOXA14il8Pm1jpZ//oDQb0OoS9ViO+cDRRb52rpH27nyEn05jP0htKmfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AO9QhjYU;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F728606A32D
	for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 18:38:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F728606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AO9QhjYU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797619104;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=rwpV42L7o02ST9hSXIIQObHquFmk8kaLKmzKoVqJzIY=;
	b=AO9QhjYU+fv2w2aBhZP819HxSHVn9bNH5tw7gMp7tlEvCsv2oBxN3mYZ/DxhijfHp7cjOy
	e/o7nlwwbiz5qijIrbGu+LhtLuLjWB7MkLDv2GICZkzR5kQQKSV+/tyS4Wgg+qym7KIaLg
	+hiPlvie9anA7a/6BqIcM6PEB578HZ0=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-93-4t8lyLF4O4WudqdaalaRmQ-1; Fri,
 18 Dec 2026 18:38:22 +0000
X-MC-Unique: 4t8lyLF4O4WudqdaalaRmQ-1
X-Mimecast-MFC-AGG-ID: 4t8lyLF4O4WudqdaalaRmQ_1797619101
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 2F3A31800471;
	Fri, 18 Dec 2026 18:38:21 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id E9F21180047A;
	Fri, 18 Dec 2026 18:38:19 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org
Subject: [PATCH v3 0/6] KVM: remove the dummy allocation case from async page fault handling
Date: Fri, 18 Dec 2026 19:38:12 +0100
Message-ID: <20261218183818.345789-1-pbonzini@redhat.com>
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

Asynchronous page fault handling is supposedly able to detect page
ready notifications that are sent before the waiter is registered,
but this code is broken for PREEMPT_RT because it tries to allocate in
hardirq-disabled context.

Fortunately, this code has been almost dead since page ready notification
was moved to an interrupt!  The notification will be delivered to the same
vCPU as the waiter, and not until after the waiter enables interrupts;
outside guest mode, interrupts are only enabled once the waiter has
registered itself, which guarantees that an outstanding (non-spurious)
waiter will always be found.  This unfortunately is not the case for
asynchronous page faults that are delivered while in guest mode, but
that can be fixed and the dubious code removed.

Paolo


v2->v3:
- new patch 2, "KVM: x86: never reflect a vmexit that was handled via fastpath"
- split out "x86: KVM: split kvm_async_pf_queue_task from kvm_async_pf_task_wait_schedule"
- introduce EXIT_FASTPATH_APF to cover case where token is 0
- squash the two KVM patches together
- mark all KVM patches for stable to account for the squashing


Paolo Bonzini (6):
  KVM: x86: allow handle_exit_irqoff to return EXIT_FASTPATH_*
  KVM: x86: never reflect a vmexit that was handled via fastpath
  x86: KVM: take b->lock around wait
  x86: KVM: split kvm_async_pf_queue_task from
    kvm_async_pf_task_wait_schedule
  KVM: x86: register asynchronous page fault waits with interrupts
    disabled
  x86: KVM: remove the dummy allocation case from async page fault
    handling

 arch/x86/include/asm/kvm_host.h |   5 +-
 arch/x86/include/asm/kvm_para.h |  20 ++++++-
 arch/x86/kernel/kvm.c           | 103 ++++++++++----------------------
 arch/x86/kvm/mmu.h              |  16 +++++
 arch/x86/kvm/mmu/mmu.c          |  19 +-----
 arch/x86/kvm/svm/nested.c       |   4 --
 arch/x86/kvm/svm/svm.c          |  19 +++---
 arch/x86/kvm/vmx/main.c         |  24 ++++----
 arch/x86/kvm/vmx/nested.c       |   3 +-
 arch/x86/kvm/vmx/vmx.c          |   6 +-
 arch/x86/kvm/x86.c              |  20 ++++++-
 11 files changed, 116 insertions(+), 123 deletions(-)

-- 
2.56.1

