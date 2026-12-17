Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797475741;
	b=bVJC8df9Lr6fFsMayt2+zz7MypXwuoOUbh/hPNwuqPdHHMQI8rCBvyjznXVsv1b9xB3e
	 ueghWh8dFvWmrb4DUHDUGRGDjD6eWpsJyJFzWNIhPQsixrm65c3K/OVXBCFYMLGt8UQGv
	 ks2A1pmrqFgHjtuu2gI8it1NBgj/vix3oRvAQiaCPf+eszvi7GBjU+/w7b7DyQBG2s5K1
	 YP5ru+3iPonHyuIaxTFYfIBMREYy/R/2R9J+dAw/IF/C1Wj8dRXhzSEfuKhbJw/lyp84B
	 u8BB9AfkGSSYTRF+vq07KE/hBI5fLKqHq9N5NW5yvzYzoxxB7c4uiAv//ZpDuSQNrkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797475741;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:Content-Type:MIME-Version:Content-Transfer-Encoding:
	 X-Scanned-By;
	bh=4RnXV2lgCBj/H8sZWoc+XxMeHj541E4ew5exUQc5hFo=;
	b=smNqAPx6GXdBlMB92ssBDyKTlt3xtGj97FU9si178o5wtGfibL5xIPjScweuYs24WUes
	 k5WWqRAViHkkvl3aW4MgKaiTywFW7DVi5Ka2FZCuQgl0xsa/LFoRMT+YFTverTVLugood
	 SU0aqBmE5NOHDjAzWmux+AF0iVKLt2d75dbJSQ5rSIyaaisVOP7hSPogUkMuGcFbAqwMq
	 KcqDP/vpQuIHRh/+NcdVb0jE+3WpylxXymzaRPum1M1WEanK2sKJe7DdbsvQe+hJIcXz1
	 5N3x479BCb3vdjnTvgotOIu+awiMteeIhothFdeYyTW4VjEMwp79+HaMJzJNb/PpgIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NlHY1JlG;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9326606A31D
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 02:49:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9326606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NlHY1JlG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797475739;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=4RnXV2lgCBj/H8sZWoc+XxMeHj541E4ew5exUQc5hFo=;
	b=NlHY1JlGEAetxwYB1GF6m0fB+5dOta3yrq1paIb5Hg19mAWrIZnOQ09m8PVBqqLWtrtTqE
	GEhEFG8m4KjuEtltaXPut+/4i4IwiiekfPLz5LK442pvN1juwBWbGuxIOrP876dhe8aocs
	tFah/55wjkjQNmIX8O6tZ9f0Jzt078U=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-108-ErCPj1JkOXq27DvEP-l4Bw-1; Thu,
 17 Dec 2026 02:48:57 +0000
X-MC-Unique: ErCPj1JkOXq27DvEP-l4Bw-1
X-Mimecast-MFC-AGG-ID: ErCPj1JkOXq27DvEP-l4Bw_1797475736
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 20B2919560AF;
	Thu, 17 Dec 2026 02:48:56 +0000 (UTC)
Received: from mlevitsk-thinkpadt14gen3.ibmmarkh.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 1AF3118004F8;
	Thu, 17 Dec 2026 02:48:54 +0000 (UTC)
From: Maxim Levitsky <mlevitsk@redhat.com>
To: kvm@vger.kernel.org
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	x86@kernel.org,
	Sean Christopherson <seanjc@google.com>,
	Maxim Levitsky <mlevitsk@redhat.com>
Subject: [PATCH v6 0/5] KVM: nVMX: fix nested APICv emulation for windows guests
Date: Wed, 16 Dec 2026 21:48:49 -0500
Message-ID: <20261217024854.400060-1-mlevitsk@redhat.com>
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93

Fix two problems that were recently discovered that cause nested APICv=0D
to malfunction on windows with hyperv enabled.=0D
=0D
The first problem is that unlike KVM, windows doesn't set PIR.ON when=0D
sending posted interrupts. X86 spec actually allows this.=0D
=0D
The second problem is that unlilke KVM, which mostly ignores them,=0D
windows depends on accurate delivery of the posted notification=0D
interrupts, and currently it is possible for a posted notification=0D
to get lost it it arrives at the same time as the nested VM exit.=0D
=0D
V2: to avoid spurious notification in L1, process the posted=0D
notification in L2, just before VM exit.=0D
=0D
V3: rework the patch series following the pseudocode that Paolo suggested=0D
(Thanks!!)=0D
=0D
V4: random fixes, including sashiko feedback.=0D
V5: restore defered error handling on PID map failure.=0D
V6: plug the corner case regarding the VM exit, right after setting nested =
state.=0D
=0D
Best regards,=0D
	Maxim Levitsky=0D
=0D
Maxim Levitsky (5):=0D
  KVM: x86: nVMX: don't check PID.ON when processing nested posted=0D
    interrupts=0D
  KVM: x86: split vcpu->arch.hflags into nested_guest_state and smm_mode=0D
  KVM: x86: convert nested_guest_state into an atomic variable=0D
  KVM: x86: nVMX: move nested APICv state to nested_guest_state=0D
  KVM: x86: nVMX: fix races in delivery of nested posted interrupts=0D
=0D
 arch/x86/include/asm/kvm_host.h | 21 ++++---=0D
 arch/x86/kvm/regs.h             | 10 ++--=0D
 arch/x86/kvm/smm.c              |  8 +--=0D
 arch/x86/kvm/smm.h              |  2 +-=0D
 arch/x86/kvm/vmx/nested.c       | 99 ++++++++++++++++++++++-----------=0D
 arch/x86/kvm/vmx/vmx.c          | 61 ++++++++++----------=0D
 arch/x86/kvm/vmx/vmx.h          |  2 -=0D
 arch/x86/kvm/x86.c              | 13 +++--=0D
 8 files changed, 129 insertions(+), 87 deletions(-)=0D
=0D
-- =0D
2.56.1=0D
=0D

