Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407439;
	b=k4V8frFiNOhbD4UYtPVzPE2hscEl73BWBJoPoyCXgF06REPjlT41t7OU1efsZMpRKU07
	 LizB/0/r8Y/L4G+YXN8uj7GIOLeoMGHaumxmv9GJ5U/K4jkdelt7fqHxq2KoDTorPZhyF
	 HXEECAKYVdGtS4wS8UxAjMzHWrGL1AW8I7WeROWh7jPHS8XrfFOHAx/T6wLbwCNZ4HBEX
	 T+dIll/d4IoGz9QaHcoQyrPOcty05EP4cM5r4t9w+M49/p36Z75QAw/C/IXY9pwemwvs2
	 TIg8qhwuIgGyBrIeMCCDkKNItwTRioALRgUW5//QDGAR1hT6nWlwx2o1E90+VZD/wuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407439;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=33xNt30unXnfqNiO7atcd+BKBVQa5YGxE4r0647ljc8=;
	b=D9mE1bncIt8AZ3T64HC0m3lIakdnlhZbawUPRD5XHAYcCtLzoWGkTtTcNjGcLB+Pd8zA
	 4gu/RmorVfNxwmlBGrlnmmHZtI93deJKp4eCVKBMDqcmvknf7x3SOqDt0fqBDQyvRG0UA
	 TV5jPvpaAWEek75pOlOk8DL+HCmwjj5jjzZZs/O2lQiO6zVrBXC1SaX9Q66TD5ux8TTur
	 QvC2R1TY49a8Qo9favAvLQG1OX2AWIadK63YsfsK+tNSHSfyF+QrmacrBidzKus1Zk2AU
	 HIwor5o0b+CJ6KzUYtIhWAPPnV4GLgO/4VuPC0B1k4dv/jXrxIoqSGRDDmRP87lzPSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EhFgLsG6;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27143606CBDF
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 18:03:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27143606CBDF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EhFgLsG6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796407438;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=33xNt30unXnfqNiO7atcd+BKBVQa5YGxE4r0647ljc8=;
	b=EhFgLsG66PQLFSISHULA2bYB3x1i3UB5v0IBcBXSCX7vXpWG/pHbaWaVqWkOACJEeMEdkz
	zdIOQnCA3Gg0ZPgfenVe01DJ8zgVSTbpU8kXwhj1Ki4//kzSNr8d/AMpQvPUl2YRiMi+Wa
	qHU70z2ncQE1ZHZkhaXzMD0fj/GwiY0=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-597-4QrH5XErNruDQlmpDgbpqQ-1; Fri,
 4 Dec 2026 18:03:53 +0000
X-MC-Unique: 4QrH5XErNruDQlmpDgbpqQ-1
X-Mimecast-MFC-AGG-ID: 4QrH5XErNruDQlmpDgbpqQ_1796407431
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id CA870188C37A;
	Fri,  4 Dec 2026 18:03:51 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id B1ACF18019CD;
	Fri,  4 Dec 2026 18:03:49 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org
Cc: Kyle Zeng <kylebot@openai.com>,
	stable@vger.kernel.org,
	Kevin Liu <kevin.liu@openai.com>,
	Stefan Teodorescu <fane@google.com>,
	Ulfar Erlingsson <ulfar@google.com>,
	Sean Christopherson <seanjc@google.com>
Subject: [PATCH 6.6.y 06/17] KVM: x86/mmu: Flush all TLB entries, not a precise range, when yielding
Date: Fri,  4 Dec 2026 19:03:26 +0100
Message-ID: <20261204180337.2168031-7-pbonzini@redhat.com>
In-Reply-To: <20261204180337.2168031-1-pbonzini@redhat.com>
References: <20261204180337.2168031-1-pbonzini@redhat.com>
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

From: Kyle Zeng <kylebot@openai.com>

[ Upstream commit dc3709f44c9617c9fa6d5d0e71dc5b82f47a57b7 ]

Flush *all* TLB entries, not just the currently visible range of GFNs, when
yielding and dropping mmu_lock the shadow MMU, as a pending flush may cover
a bigger range than what is currently in scope, e.g. from a different
memslot or from a different page-table level.  Flushing only the range of
GFNs that are directly relevant to the current slot+level result in KVM
failing to TLB flush entries for previously-zapped SPTEs when running on
Hyper-V (the only time the range-based flushing is used).

Fixes: f285c633cb6d ("kvm: mmu: Used range based flushing in slot_handle_level_range")
Cc: stable@vger.kernel.org
Reported-by: Kevin Liu <kevin.liu@openai.com>
Reported-by: Stefan Teodorescu <fane@google.com>
Reported-by: Ulfar Erlingsson <ulfar@google.com>
Signed-off-by: Kyle Zeng <kylebot@openai.com>
[sean: split to separate patch, write changelog, rewrite comment, add more reporters]
Signed-off-by: Sean Christopherson <seanjc@google.com>
Link: https://patch.msgid.link/20261119172647.64295-4-seanjc@google.com
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
---
 arch/x86/kvm/mmu/mmu.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/arch/x86/kvm/mmu/mmu.c b/arch/x86/kvm/mmu/mmu.c
index b79f937dd59e..b0ed5c2f1086 100644
--- a/arch/x86/kvm/mmu/mmu.c
+++ b/arch/x86/kvm/mmu/mmu.c
@@ -5954,8 +5954,12 @@ static __always_inline bool __walk_slot_rmaps(struct kvm *kvm,
 
 		if (need_resched() || rwlock_needbreak(&kvm->mmu_lock)) {
 			if (flush && flush_on_yield) {
-				kvm_flush_remote_tlbs_range(kvm, start_gfn,
-							    iterator.gfn - start_gfn + 1);
+				/*
+				 * DO NOT do a range-based flush, as the caller
+				 * may be zapping a range greater than what is
+				 * visible here!
+				 */
+				kvm_flush_remote_tlbs(kvm);
 				flush = false;
 			}
 			cond_resched_rwlock_write(&kvm->mmu_lock);
-- 
2.56.1


