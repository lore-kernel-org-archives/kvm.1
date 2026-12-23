Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798053548;
	b=GIf4J/VFXZQhI8bjRNBsfguIczJnZSyuvsflP0ZtYyByI5QCf5zQRr28DQqkRbf9TwgG
	 Q2IvjAMjr0XezxAKjZv8mkhgnb7zeLoccZBSE3HK4MEUVEXs5FELaY1L8/csdeDmMenNS
	 /GppwLghfrRFzhM8p/XBxlW4j/9d6wWExpidoKizfLmnzSEn92h6DS9A/+tGczZbjUZet
	 efAr+NrIAn1F6e2PLlDdAZ6kuOHxvZSu0JrCb6YZOg1RHYbIw8/U6p3xhRNJw39KCDMyh
	 yd3LnOWcyHfcxDxx19kzTXbvGWMjXq4Hk2t9OHhT7O6VFyXbf1s4blYZ55zyIubK6Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798053548;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=tohVEaZn8w3a82TgycOKYzFqNo3Hv2sc8QozUo6DHWo=;
	b=D4UjEpQn+ZLqAPo2RDdBLOf30x9kJIYZSULkTv9OhfOtUxPaSXw0kF017EYHT5v0MoUM
	 rrZziLb5//6shT22wDD4X9JQ9lDwXSk+Wj403yQ3bySysQojETwpnahQ5pv9k/8hOQ/zw
	 Enh41PJBY1matzWRG/IvlPAaEOytvE5VysspETpd0lCBdZ/67YdDTFj2+So2Df+XX15ur
	 yAdNgn7jgzFkR8SzFVPxWMUKJVEuW3D/ROKBIAD/d9RdF/NiMjZoxQJGtKppT8PQAKOJq
	 JJvzuaGbLZ6CoD20oFNufZN9iiUM3T2HZOUUmZvWjSmBBEsy2a3AnEbSGdF9y3yBaYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=R5hqCeMf;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFDFC606A31A
	for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 19:19:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFDFC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=R5hqCeMf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798053546;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=tohVEaZn8w3a82TgycOKYzFqNo3Hv2sc8QozUo6DHWo=;
	b=R5hqCeMf84KwfdFHd1LI5fp7Ga5sntuz0MI+TiS0N1K15NXp8fIjVwieRfrFUHI8Y5VRhe
	8HLb6SkryA9PeKicc4H3xQJUpLmJaO9aILw+GKFvSDux9nC7yVzVltBEPQ6eDApcOQQOD0
	3+Xl/tQE/qbmZ72TvwwTLcNYf8gH6xI=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-312-lZw866_8MU6XC197II7X9Q-1; Wed,
 23 Dec 2026 19:19:02 +0000
X-MC-Unique: lZw866_8MU6XC197II7X9Q-1
X-Mimecast-MFC-AGG-ID: lZw866_8MU6XC197II7X9Q_1798053540
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id BFEE81956089;
	Wed, 23 Dec 2026 19:19:00 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 6EF9A18004F8;
	Wed, 23 Dec 2026 19:18:59 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org
Cc: Sashiko Bot <sashiko-bot@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH] x86/kvm: Preserve async #PF flags on kernel faults with IRQs disabled
Date: Wed, 23 Dec 2026 20:18:58 +0100
Message-ID: <20261223191858.578468-1-pbonzini@redhat.com>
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

When KVM runs as L1, the host can deliver an async #PF as a VM-Exit.
VMX traces the exit before reading and clearing the per-CPU async #PF
flags.  If perf collects a user call chain at the kvm_exit tracepoint,
reading the VMM's stack can fault while the flags are still set.

The fault occurs in kernel mode outside NMI context.  Even though perf
disables page faults, exc_page_fault() checks for an async #PF before
applying the exception table fixup.  As a result, __kvm_handle_async_pf()
panics instead of letting perf abort the stack walk.

Both the #PF entry path and the VM-Exit path keep interrupts disabled
until they consume the flags.  Extend the NMI check to leave the flags
alone if the faulting kernel code had interrupts disabled.  This also
covers SVM when it reads the flags in handle_exit_irqoff().

Reported-by: Sashiko Bot <sashiko-bot@kernel.org>
Fixes: dcf068da7eb2 ("KVM: VMX: Introduce generic fastpath handler")
Cc: stable@vger.kernel.org
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
---
 arch/x86/kernel/kvm.c | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/arch/x86/kernel/kvm.c b/arch/x86/kernel/kvm.c
index ad0b6a4ad097..53a71c9f15a7 100644
--- a/arch/x86/kernel/kvm.c
+++ b/arch/x86/kernel/kvm.c
@@ -244,15 +244,13 @@ noinstr bool __kvm_handle_async_pf(struct pt_regs *regs, u32 token)
 	/*
 	 * The guest does not enable KVM_ASYNC_PF_SEND_ALWAYS, so the host
 	 * delivers async #PF only to user mode (or as a #PF VM-exit, which KVM
-	 * reads itself). A #PF from kernel mode can still arrive between that
-	 * delivery and the read of the reason flags, inside an NMI that
-	 * interrupted it, for instance perf reading user memory for a call
-	 * chain. Such a fault is not async, so leave the async PF flags
-	 * untouched for the outer handler.  Outside NMI context, on the other
-	 * hand, async PF flags on a kernel-mode fault mean the host is broken.
+	 * reads itself). Both paths keep interrupts disabled until they read
+	 * the reason flags. In the meantime, perf can fault while reading a
+	 * user call chain, either in an NMI or at the kvm_exit tracepoint.
+	 * Leave the flags intact for the interrupted handler in either case.
 	 */
 	if (!user_mode(regs)) {
-		if (likely(in_nmi()))
+		if (likely(in_nmi() || regs_irqs_disabled(regs)))
 			return false;
 		state = irqentry_enter(regs);
 		instrumentation_begin();
-- 
2.56.1

