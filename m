Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407385;
	b=G5Ja+BZbphO6HGWFcgnCgLEhSPCwoXn72MzdpvJmxltwpC9GDU9LJygo8KlXFsiVqS1a
	 Sc7wixgYxHrZNy8hrGpaSRfclIjB4cV16+88vGvzaRL9cUlzqkyp8uBqSICdDdyCXPSBa
	 ve24i6SjUv5VM+yl9lAwiI3wp+J22BMKEshHbAfSa2Gt+SIo/30Ltcel31rCsJ0TokVNS
	 oFbJm7aA3ozNVEnu8e2PC5N+PqqORZsz96aaDXvMWgx20GDcmgReX0aG4zl1wVXmgcYti
	 yVvyV+t0iw7AknhvNiZTIgmLezmS5pPuspvpfkIwUHtEYI2p8weyYM9FIoxdXFREzkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407385;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=3ox+ODZOgrk/sKPJJB10Wb7F50C8ub5mensTgyzatok=;
	b=ZvuzH0/ALLCJV3YheAm9SZF5Ic0EU3YhJzZ+Iracin52WIawa7/Tr6GtZ9M//jootnFj
	 LTfh7Nc3ILD25mcsamgZTwMHitr5rX9X9ouL+1k7n2zZ9jAAZktdMdDgeYJ4Y6Hlmj3KE
	 To9oArjE5D77clEijX7/9BIf/ZO0nUw52VNO0duu8jyRjPkHkoKy8t6tfLANQysV1P0ik
	 Da/wMAzR5v8UQwLWmn95j96NeYUFzCRNk8pPaT9UV/lsBD+oy7eKuGRLg6va1Qt6Yc7BU
	 XhswgItqkeoXgXDWO6q6xsZ0UxbRcP0D2sQspaoa8ucoB2cggCqYKtK8focRWW30foQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=P9PvCZ0T;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BD3660A2624
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 18:03:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BD3660A2624
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=P9PvCZ0T
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796407385;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3ox+ODZOgrk/sKPJJB10Wb7F50C8ub5mensTgyzatok=;
	b=P9PvCZ0TYw6SFXcVoigl6u+8EXcoKIVBLovvxfqJilaW+UAqfDmABh/axKDipYq5dH9USf
	iZyKh4RlBIGrvTJpbkzw8f/UcuFuv9xPoqRHE//LF6kUm3pvGl4HNagUrdXAYAYGYAYn6Y
	NGiMlA9k6XR46ipcqbbcEOGVqbgJzi0=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-547-NWsBVYDBNumz-j7JszejfQ-1; Fri,
 4 Dec 2026 18:03:00 +0000
X-MC-Unique: NWsBVYDBNumz-j7JszejfQ-1
X-Mimecast-MFC-AGG-ID: NWsBVYDBNumz-j7JszejfQ_1796407379
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id EB19618F52E5;
	Fri,  4 Dec 2026 18:02:58 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 74041BBA;
	Fri,  4 Dec 2026 18:02:57 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org
Cc: Kyle Zeng <kylebot@openai.com>,
	stable@vger.kernel.org,
	Sean Christopherson <seanjc@google.com>
Subject: [PATCH 6.12.y 06/17] LoongArch: KVM: Flush TLBs *before* dropping mmu_lock
Date: Fri,  4 Dec 2026 19:02:34 +0100
Message-ID: <20261204180245.2166967-7-pbonzini@redhat.com>
In-Reply-To: <20261204180245.2166967-1-pbonzini@redhat.com>
References: <20261204180245.2166967-1-pbonzini@redhat.com>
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

From: Kyle Zeng <kylebot@openai.com>

[ Upstream commit 42c613825bf235a07d112e50255c14f479814c98 ]

When flushing/unmapping stage-2 mappings in response to a memslot updates
(including the "flush everything" when a VM is being destroyed), flush TLBs
*before* dropping mmu_lock, as KVM relies on the stage-2 mappings being
completely unreachable prior to dropping mmu_lock.

E.g. if a MMU notifier invalidation event runs after mmu_lock is dropped,
but before TLBs are flushed, then the MMU notifier task can observe the
missing PTE and return without issuing its own TLB flush, resulting in a
use-after-free (if the to-be-invalidated page was freed or moved).

Fixes: 752e2cd7b4fb ("LoongArch: KVM: Implement kvm mmu operations")
Cc: stable@vger.kernel.org
Signed-off-by: Kyle Zeng <kylebot@openai.com>
[sean: rewrite changelog]
Signed-off-by: Sean Christopherson <seanjc@google.com>
Link: https://patch.msgid.link/20261119172647.64295-3-seanjc@google.com
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
---
 arch/loongarch/kvm/mmu.c | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/arch/loongarch/kvm/mmu.c b/arch/loongarch/kvm/mmu.c
index d316cbc6e5e9..1012d392b292 100644
--- a/arch/loongarch/kvm/mmu.c
+++ b/arch/loongarch/kvm/mmu.c
@@ -300,18 +300,16 @@ static void kvm_flush_range(struct kvm *kvm, gfn_t start_gfn, gfn_t end_gfn, int
 	kvm_ptw_prepare(kvm, &ctx);
 	INIT_LIST_HEAD(&ctx.list);
 
-	if (lock) {
+	if (lock)
 		spin_lock(&kvm->mmu_lock);
-		ret = kvm_ptw_top(kvm->arch.pgd, start_gfn << PAGE_SHIFT,
-					end_gfn << PAGE_SHIFT, &ctx);
-		spin_unlock(&kvm->mmu_lock);
-	} else
-		ret = kvm_ptw_top(kvm->arch.pgd, start_gfn << PAGE_SHIFT,
-					end_gfn << PAGE_SHIFT, &ctx);
+	ret = kvm_ptw_top(kvm->arch.pgd, start_gfn << PAGE_SHIFT,
+			  end_gfn << PAGE_SHIFT, &ctx);
 
 	/* Flush vpid for each vCPU individually */
 	if (ret)
 		kvm_flush_remote_tlbs(kvm);
+	if (lock)
+		spin_unlock(&kvm->mmu_lock);
 
 	/*
 	 * free pte table page after mmu_lock
-- 
2.56.1


