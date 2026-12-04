Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407445;
	b=lkZmMUgSGidK4J1mQT3BQ9vM7B3pUvrNiBIQEEAIY5xQchlayhZ+u13fTP2cyc6hUMwF
	 YUBQvGREPbQBtlrqGy7DcfxcSmOBNv1wRlgkbmhtxsrYYixwheth8m4zaUG53N0SjuQKX
	 xXxYrhjvoPTxPLwP4JL7h4CWSygmrOrDpblbohUbr25UGhMkKtJOilIEQSmFMS1mKo0O7
	 E2ARgu/zoUFC4BcbcuK0Wh3yjbJmNZNAUGJmZo9WFQ7bfBMvsOz8W5ipl+NXZPp8nfoA2
	 B5ww8okOgeAMVmKKfDiS0maw77AZ7bgAhWE/nh9ciBIIjf1sgcUWxH6puCqU6ej1xEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407445;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=x0o5ZTMgv9IRrJ3TsBP6ZGn1VXy2LNBCJkNcM9nFhSc=;
	b=XeWtt+EzNnkFdg4SlVw5s9tDCBcd/bDCfIS6zZ5UwjwUJMP6kkiLKF1EB3N8SDL5iHgg
	 oD2jVM40gvtPMZ3UuShcB6BbFVuF8WqRKENx3tFvCkIs787JpPtBW1VvAOKYwdwLqfRTt
	 /ZYAEnp0r78BacOCswqqHo8FTe8KlPS/UM7FS5DX8zNPTl5ufWrxZ+QEVmh735Mqv5XDu
	 uyrT3rXd6tm4/zf0wO5UoGNVm4qCeokeGQbCinNUueZ8v7cMbxgD32hVHUlBwdHGgXxdv
	 Z1KgZVwgjw7T1DoErN3PVAIOX69P+tNesjKn9o+q5A3D4mjdVcGXlDsDJYL/6o9P/Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Gd9s06PQ;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E3FA606D81B
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 18:04:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E3FA606D81B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Gd9s06PQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796407444;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=x0o5ZTMgv9IRrJ3TsBP6ZGn1VXy2LNBCJkNcM9nFhSc=;
	b=Gd9s06PQhKpdPub3zKnP/uUi7VVQxP2GV3VTtOmAN0LVLtS9bsAFU9WmEzXBeF7EBIDhPE
	MeRU+XskyQlas4XcFA+6rvS6xCwN6mAz9f9qa2YR7puAs39DuWxLEWHyxEP+jBSKOjFDA2
	CyDLIoIxQ0VksbXPgD7ISMWG5fdbFis=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-669-dnqM1K4pMU6WHAmIlQE4sw-1; Fri,
 4 Dec 2026 18:04:00 +0000
X-MC-Unique: dnqM1K4pMU6WHAmIlQE4sw-1
X-Mimecast-MFC-AGG-ID: dnqM1K4pMU6WHAmIlQE4sw_1796407439
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 4A35418A9C79;
	Fri,  4 Dec 2026 18:03:59 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 07C7A18019CD;
	Fri,  4 Dec 2026 18:03:57 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org
Cc: Sean Christopherson <seanjc@google.com>,
	Fuad Tabba <tabba@google.com>
Subject: [PATCH 6.6.y 10/17] KVM: WARN if there are dangling MMU invalidations at VM destruction
Date: Fri,  4 Dec 2026 19:03:30 +0100
Message-ID: <20261204180337.2168031-11-pbonzini@redhat.com>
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

From: Sean Christopherson <seanjc@google.com>

[ Upstream commit d497a0fab8b8457214fcc9b1a39530920ea7e95e ]

Add an assertion that there are no in-progress MMU invalidations when a
VM is being destroyed, with the exception of the scenario where KVM
unregisters its MMU notifier between an .invalidate_range_start() call and
the corresponding .invalidate_range_end().

KVM can't detect unpaired calls from the mmu_notifier due to the above
exception waiver, but the assertion can detect KVM bugs, e.g. such as the
bug that *almost* escaped initial guest_memfd development.

Link: https://lore.kernel.org/all/e397d30c-c6af-e68f-d18e-b4e3739c5389@linux.intel.com
Signed-off-by: Sean Christopherson <seanjc@google.com>
Reviewed-by: Paolo Bonzini <pbonzini@redhat.com>
Reviewed-by: Fuad Tabba <tabba@google.com>
Tested-by: Fuad Tabba <tabba@google.com>
Message-Id: <20231027182217.3615211-5-seanjc@google.com>
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
---
 virt/kvm/kvm_main.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/virt/kvm/kvm_main.c b/virt/kvm/kvm_main.c
index f8f530859eca..c726e6469bf5 100644
--- a/virt/kvm/kvm_main.c
+++ b/virt/kvm/kvm_main.c
@@ -1333,9 +1333,16 @@ static void kvm_destroy_vm(struct kvm *kvm)
 	 * No threads can be waiting in kvm_swap_active_memslots() as the
 	 * last reference on KVM has been dropped, but freeing
 	 * memslots would deadlock without this manual intervention.
+	 *
+	 * If the count isn't unbalanced, i.e. KVM did NOT unregister its MMU
+	 * notifier between a start() and end(), then there shouldn't be any
+	 * in-progress invalidations.
 	 */
 	WARN_ON(rcuwait_active(&kvm->mn_memslots_update_rcuwait));
-	kvm->mn_active_invalidate_count = 0;
+	if (kvm->mn_active_invalidate_count)
+		kvm->mn_active_invalidate_count = 0;
+	else
+		WARN_ON(kvm->mmu_invalidate_in_progress);
 #else
 	kvm_flush_shadow_all(kvm);
 #endif
-- 
2.56.1


