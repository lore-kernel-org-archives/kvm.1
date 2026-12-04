Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407284;
	b=WZarbDBZtN7ZjLPyBNlwYbNxY6Gdgn4s9sNEWJdT5sDseua5AvOfjN5kBzVYcQBKdhQi
	 H2aoZ7tzpZC8nEkE/dyxxqae5E5BwiYVOeZngvGvmI6Chk06kpFT06idSd0ZJFvnMY6c/
	 /UvGnnBDh3PHfn6icDpyb3WOs3aohplO3X0Lh4VMLyDXTXYii5oH04JO68oSyFpVMj6WN
	 o23HvP+Z7Zraaei0OnGSEYWgNvcggq62BZTFPthv5pOr54MztfduNe7E8WQPhMNAnBCI3
	 nf8gKELYVs3vITuegWFhtpkoPlqGa73TRsXfEyCT9xMlHT67mYeJDhtQy9o5YeD7IQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407284;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=T1+ojVbYNQSIO8wZshZ3uVpEC5ouTj6YLH8Y/z5Q7fI=;
	b=1OelHm/t+lMbbi5ctP0qxGDRbrwrTWoghC5hF6QV9MTJ0TsiSt0qq/9m/Yg4IP6lT6Vr
	 v0IOut7pmlNMJid+j63ktvCvdnp141sSNQoAot9B5d5iRM9cbiVIyHGuMM7p7QfTlK1ni
	 GEfX3d9r0TShzxwqgF2P4MRqwz4uLI8B/bkiYyFiHtfjlYC/aivdoA5RFlpKz4VDPzlMH
	 9pmvT+AUZ5oL9+4wLQ6lE8Gq0ERYd5UqSZirABRoZWilc1++xxG8m376h/DFzQcGLDTtr
	 gzpT1NwHToHrduFpxnbF9ulnkd80bw0Ru9a2pWO+uRcRrbqnJQL8GnR6wm8LLvgYJow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BxO+JWwJ;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FACE60A2626
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 18:01:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FACE60A2626
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BxO+JWwJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796407284;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=T1+ojVbYNQSIO8wZshZ3uVpEC5ouTj6YLH8Y/z5Q7fI=;
	b=BxO+JWwJyv3xhfo+qhg40p91WQA34R3Mpq4gHl7YUIPUS4MMitS9Xi5F5SS6BgYBEwWvNR
	XAHKg4ibyyR2qOLpIKwUJ/ADcTzdY2DGcggyjlSWIoJdTSEBq8+vAU9fwT5Nu2RwZCAZ9S
	OqQMwRsol5Pymzwubo2TtwacOadZ/uY=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-652-ghK1SywjOfmoZfydIaJjNQ-1; Fri,
 4 Dec 2026 18:01:19 +0000
X-MC-Unique: ghK1SywjOfmoZfydIaJjNQ-1
X-Mimecast-MFC-AGG-ID: ghK1SywjOfmoZfydIaJjNQ_1796407278
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 8CB8E18C37F3;
	Fri,  4 Dec 2026 18:01:15 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 735671955E98;
	Fri,  4 Dec 2026 18:01:13 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org
Cc: Kyle Zeng <kylebot@openai.com>,
	stable@vger.kernel.org,
	Kevin Liu <kevin.liu@openai.com>,
	Stefan Teodorescu <fane@google.com>,
	Ulfar Erlingsson <ulfar@google.com>,
	Sean Christopherson <seanjc@google.com>
Subject: [PATCH 6.18.y 07/17] KVM: x86/mmu: Flush all TLB entries, not a precise range, when yielding
Date: Fri,  4 Dec 2026 19:00:49 +0100
Message-ID: <20261204180059.2165490-8-pbonzini@redhat.com>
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
index 8c9285779eac..c976f44f7c46 100644
--- a/arch/x86/kvm/mmu/mmu.c
+++ b/arch/x86/kvm/mmu/mmu.c
@@ -1598,8 +1598,12 @@ static __always_inline bool __walk_slot_rmaps(struct kvm *kvm,
 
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


