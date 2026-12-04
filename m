Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407289;
	b=I00r960tWX6usVlMEncN5sEX7fH2iuL+S+l28RMrLPw5UjFTBI3+Osr9ZBmgSstby7X4
	 MAaY9Phn1ffa7eT1MewcWTkyLvAPJzROCM3KMdbtf0rDR5Cvb2xSpZE58yvny4TsCsDlc
	 xVcz7OmEVeGftdakalNFDNpRuXIfcziNhbneDJXcUrOIbVYVZrkp6Jq8ZCBC+cT24fnAI
	 gAqU8NBq0DdHS0tV1sHm+F1HtAITg9cdVm2n6k2bdHdqv6PHYBXnhXsyzoOld0cfOcGJ7
	 e2TfORVAOQ43ZSIPsUN0X0ONkq6taaoxUXykeEmxoSGv8J6AmUsiDwsuNjjA9HHfeMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407289;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=KfprkEMEwFQPtu1BwfzBpJke6seSUORs5MvYf+TdZeQ=;
	b=oX/TaLasTwQKcFppPVmh3Y716oCygcYFAnJS1PxxO9/70L5foSIi0Nngli2QMvujdgcS
	 6OEvIQG7Vrbku//zFeqtb7nDmm6QDkr9Vb29wNwKJD1PE6GIGaHTJ5gNbpDFxv1KfCZzU
	 D224fePc9Ok3odgZsecH1RpWexRWskDlr+QX6BrnPlRqJDMfBd1fiXXQFQSug6UHsyfZI
	 dFtpe144/eR2myMI0AesJQHAfO/eRTmNpwOGKPEEr6oscg4N3EqzgPIcW8EyeVVtfgAYr
	 iYGNDpustqGxwn/Or8fBcX2Az7zG8ASNW0h+XARKJ1vKEMJNuSYPNcqNfA2QCGP+plA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aqTZSjjF;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5D6260A3818
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 18:01:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5D6260A3818
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aqTZSjjF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796407288;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=KfprkEMEwFQPtu1BwfzBpJke6seSUORs5MvYf+TdZeQ=;
	b=aqTZSjjFudtnCzigZ98Y8KWHnK4rpAUdwVN4GJfDVfxpUSGBJR7bspoZlpM+cTb0Nc8DPJ
	PcOwAAEigSvFCaekIWS2oJmQYQc2y2cR5kjBvvA9l7YPhtqziyg+s9TOnWmAmvZCVA4CKX
	HiCtXQvnhjLZ9fmSFfY+j1urO5Gq2h0=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-38-duECQQNRNU6C0cqvKkBf5w-1; Fri,
 4 Dec 2026 18:01:23 +0000
X-MC-Unique: duECQQNRNU6C0cqvKkBf5w-1
X-Mimecast-MFC-AGG-ID: duECQQNRNU6C0cqvKkBf5w_1796407281
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 59AEE18C0DAD;
	Fri,  4 Dec 2026 18:01:21 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 183B81955E83;
	Fri,  4 Dec 2026 18:01:19 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org
Cc: Sean Christopherson <seanjc@google.com>,
	stable@vger.kernel.org
Subject: [PATCH 6.18.y 10/17] KVM: Fold kvm_flush_shadow_all() into kvm_mmu_notifier_release()
Date: Fri,  4 Dec 2026 19:00:52 +0100
Message-ID: <20261204180059.2165490-11-pbonzini@redhat.com>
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

From: Sean Christopherson <seanjc@google.com>

[ Upstream commit c9c6a91ce0371a7f951c3d2f2bad7bcead6a4840 ]

Fold kvm_flush_shadow_all() into kvm_mmu_notifier_release() now that all
all architectures use the generic mmu_notifier, i.e. all flow through
.release() when the VM and/or process is dying.  This will allow setting
mn_active_invalidate_count and _leaving_ it set when all SPTEs are zapped,
without having to worry about hypothetical scenarios where future KVM could
invoke kvm_flush_shadow_all() prior to the VM/process dying.

No functional change intended.

Cc: stable@vger.kernel.org
Signed-off-by: Sean Christopherson <seanjc@google.com>
Link: https://patch.msgid.link/20261120195742.55768-3-seanjc@google.com
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
---
 virt/kvm/kvm_main.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/virt/kvm/kvm_main.c b/virt/kvm/kvm_main.c
index 723463fe6038..eadd20efad5f 100644
--- a/virt/kvm/kvm_main.c
+++ b/virt/kvm/kvm_main.c
@@ -338,11 +338,13 @@ void kvm_flush_remote_tlbs_memslot(struct kvm *kvm,
 	kvm_flush_remote_tlbs_range(kvm, memslot->base_gfn, memslot->npages);
 }
 
+#ifndef CONFIG_KVM_GENERIC_MMU_NOTIFIER
 static void kvm_flush_shadow_all(struct kvm *kvm)
 {
 	kvm_arch_flush_shadow_all(kvm);
 	kvm_arch_guest_memory_reclaimed(kvm);
 }
+#endif
 
 #ifdef KVM_ARCH_NR_OBJS_PER_MEMORY_CACHE
 static inline void *mmu_memory_cache_alloc_obj(struct kvm_mmu_memory_cache *mc,
@@ -881,7 +883,8 @@ static void kvm_mmu_notifier_release(struct mmu_notifier *mn,
 	int idx;
 
 	idx = srcu_read_lock(&kvm->srcu);
-	kvm_flush_shadow_all(kvm);
+	kvm_arch_flush_shadow_all(kvm);
+	kvm_arch_guest_memory_reclaimed(kvm);
 	srcu_read_unlock(&kvm->srcu, idx);
 }
 
-- 
2.56.1


