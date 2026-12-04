Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407283;
	b=DuK5P20uNcVfUwZ8s2jT2Vz2GjXTiGFQJIqds0kDruU39TwGG7gmwLaK1r5gh63Xq7NV
	 iljgGLMKoL8s52wg7HqIIIaMd07qLoSszOd83AtGILPEZtKRgvdBt74D3YpvK838aoF6I
	 9x5W4QsIn9GYXk12p4QnJfH9BJElasbXZWwSLYFA1fOOmNP/neDPb5JewMZRMc9+46Fsn
	 O84VcIJMXmwQzVm1t/CEV+yaDa4bJLisyfq2QclkaWwu7TCt85SSuTIZkHdHyHPYHPUSe
	 26ymHtba76Dztlftt/2/ZadDM9/ZIO1GLsifDhpgOxyjm8cKbdCbMrwfCJCUsos7ydA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407283;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=nLR6FXB/58wfsTUFpPpZjBP1lfej/nLNv5fQum944x8=;
	b=CX592n5NoH5qL6r0CveNKygGU87bKZCGBy7hfTnaytRH5Qe8vtvm959EBdvuemKp8h/9
	 VoijIqLTfOBvjp5JtkqGiRzjYCe7gZqmf53E1dGkarJ6cbHvBw9V0NvIpzauG+NqabY+h
	 IUerg6W9piZjEawALm7p9UxHVloP+kNIOd6qIQZUXYPr7xDCq3xVETXZ9MKJiMPm8YeiO
	 vdLmf17xG5caHDQrZEXPj0SmIL/un1nW8Z3oWy6BaPgikRLC54f4zC5UfYzIEb32zHQgw
	 NcvRDUSmU2Fooswmp+FvDcYxmuwqV2ALIVGWH0CCCY7/rhZmfhsRgXfzXn2rvr5FwtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ajWcSpQX;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAA6F606A696
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 18:01:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAA6F606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ajWcSpQX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796407282;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=nLR6FXB/58wfsTUFpPpZjBP1lfej/nLNv5fQum944x8=;
	b=ajWcSpQXA4B26LYnjkpCs/3uC8SfXmLo4YJAWfueGMsXojDCswZvbJfcXBw7Rh54Y87oiK
	xC6nZ6QdGrOhrPvVUirHrzMjEeI78kfqcRJZyhWIyzYaAJ/aRZ2U7Ur1lpL9/ie1W6rjYD
	aAgRzB1o0qa/IH2hjlYeBxfyL602x1Q=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-279-x20inVdhPdSBt9IggSebgg-1; Fri,
 4 Dec 2026 18:01:15 +0000
X-MC-Unique: x20inVdhPdSBt9IggSebgg-1
X-Mimecast-MFC-AGG-ID: x20inVdhPdSBt9IggSebgg_1796407273
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 1CEC118C0D97;
	Fri,  4 Dec 2026 18:01:13 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 82C031955E80;
	Fri,  4 Dec 2026 18:01:11 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org
Cc: Kyle Zeng <kylebot@openai.com>,
	stable@vger.kernel.org,
	Sean Christopherson <seanjc@google.com>
Subject: [PATCH 6.18.y 06/17] LoongArch: KVM: Flush TLBs *before* dropping mmu_lock
Date: Fri,  4 Dec 2026 19:00:48 +0100
Message-ID: <20261204180059.2165490-7-pbonzini@redhat.com>
In-Reply-To: <20261204180059.2165490-1-pbonzini@redhat.com>
References: <20261204180059.2165490-1-pbonzini@redhat.com>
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
index 4ca7c6ea8f08..d2af576802a4 100644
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


