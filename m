Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407204;
	b=u3nYir+5I5sCYs3MGyh3++ImdJvZtmTT/WqxMBXSinEKoGZ4B1TflVUDVRxTwc8YlXZ+
	 ZT7FH7BQdFXJxu4zoks+9pAI6PXvyItHaAPF0OVu4qv0/SBMa+I9eekpOy5zwpmCT891h
	 kusX0T2w4u34KEpyHxSnPLvcB0amQ+MFqHhTqfs1L8cebN7a5BNT5nMKCtxQNv1GOrUj8
	 pQITeCQEb98mQLsApbdCHXsrTAdL56KRgZHZmcBZ7PbL4QnM3to3YE+q56iUKuqFSlbj2
	 epLmN0uNwlhkk2R7cud/oq4uxBmqcnOlyq5Y/I+zaQxt4+7/Dh7CAUiNQqv3nprqFlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407204;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=bJA5pkO/7SjZfE17447G15eQh7vt2eCicIv3qu2jiwM=;
	b=OkPfRJRkC1/mrsEWQXCx8hxDOSFm18168Z4ENv+Sj1nT81ThpUh/d1XuBPsydDCeojff
	 15Ht33rL5T0Bq1teNyZgpyU/kM6pwT0/ohHjxjEJMMvw7gikRqOJBCl/RlG7qLNnbxZyN
	 XKXHoZQcereB+v3KjdIU4w3qXxlJFOFe5s46SGO7jt/UQUsK976uZEkRUXmPuxHv/47kE
	 NoIlU+8Db9sNBbBmoHNn3sV/pNfX+6qwhDDitBGiMejF+FzOanzQmtVo3XwEFwEVhToNi
	 uPUl3Gsmz02AlM8GVMWGKUsN1UN1WynMDpm5CujvQg3FqcACuxDxL9A9w72hCBf+VCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KhmeCwQR;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20CBD606A6A3
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 18:00:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20CBD606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KhmeCwQR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796407204;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bJA5pkO/7SjZfE17447G15eQh7vt2eCicIv3qu2jiwM=;
	b=KhmeCwQRjSnh8L2Pi3q/gKwezfueX/z/5w+5z/1CEyzONKRjaBai01WtJrhnm+XzfPTyH3
	imgIhfW5U9nXKfGoNRjF2wTvANXd5QHOMw4w5GWBXfzZ5JoQf5H9v+3okno1ASrU0rOYBp
	hlV9j/Kr2lzE0BBuQTH+ArifEY68tCI=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-608-YwS8yZ0MMgC1w-3w_bpPiQ-1; Fri,
 4 Dec 2026 17:59:59 +0000
X-MC-Unique: YwS8yZ0MMgC1w-3w_bpPiQ-1
X-Mimecast-MFC-AGG-ID: YwS8yZ0MMgC1w-3w_bpPiQ_1796407196
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id CF8AF18C0D82;
	Fri,  4 Dec 2026 17:59:56 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 8ED5BBAC;
	Fri,  4 Dec 2026 17:59:55 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org
Cc: Sean Christopherson <seanjc@google.com>,
	stable@vger.kernel.org
Subject: [PATCH 12/17] KVM: Set mn_active_invalidate_count when the VM's mm is released
Date: Fri,  4 Dec 2026 18:59:25 +0100
Message-ID: <20261204175930.2154542-13-pbonzini@redhat.com>
In-Reply-To: <20261204175930.2154542-1-pbonzini@redhat.com>
References: <20261204175930.2154542-1-pbonzini@redhat.com>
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

From: Sean Christopherson <seanjc@google.com>

Set mn_active_invalidate_count permanently (until the VM is destroyed) when
the VM's mmu_notifier release() hook is called, i.e. when the VM and/or its
process is dying.  This will allow using gfn_to_pfn_cache_invalidate_start()
more or less verbatim to invalidate all GPCs on .release(), without having
to play games with the sequence count.  As pointed out by Sashiko, a racing
hva_to_pfn_retry() could set its GPC valid after re-acquiring gpc->lock if
it's not forced to retry.

Isolate the mn_active_invalidate_count change on the off chance it causes
problems.  Elevating mn_active_invalidate_count should be a-ok because it's
already possible for kvm_mmu_notifier_release() to run while the count is
elevated *and* cause it to remain elevated, as .release() can be called
between .invalidate_range_start() and .invalidate_range_end().  If that
happens, the matching end() will never occur, but kvm_destroy_vm() will
squash the count before freeing memslots.  Note, there can't be any
in-flight memslot updates when .release() runs, as KVM only does memslot
updates from process context (except for the kvm_destroy_vm() case).

Adjust the sanity check on in-progress invalidations to account for an
invalidate count of '1' now being the effective baseline when the VM is
being destroyed.

Opportunistically tweak the comment to call out that unregistering the MMU
notifier between start() and end() doesn't *guarantee* KVM should observe
an in-progress invalidation, because KVM tracks those invalidations if and
only if there is a relevant memslot.

Opportunistically add a TODO to call out that KVM can stop squashing the
invalidate count once x86 stops abusing internal memslot updates to unmap
VMAs for KVM-internal memslots[*].

Link: https://lore.kernel.org/all/20261030212112.2598640-7-seanjc@google.com [*]
Cc: stable@vger.kernel.org
Signed-off-by: Sean Christopherson <seanjc@google.com>
Link: https://patch.msgid.link/20261120195742.55768-5-seanjc@google.com
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
---
 virt/kvm/kvm_main.c | 42 ++++++++++++++++++++++++++++--------------
 1 file changed, 28 insertions(+), 14 deletions(-)

diff --git a/virt/kvm/kvm_main.c b/virt/kvm/kvm_main.c
index 4592d2f45758..9276ec8c64b9 100644
--- a/virt/kvm/kvm_main.c
+++ b/virt/kvm/kvm_main.c
@@ -890,6 +890,16 @@ static void kvm_mmu_notifier_release(struct mmu_notifier *mn,
 	 */
 	WARN_ON_ONCE(rcuwait_active(&kvm->mn_memslots_update_rcuwait));
 
+	/*
+	 * Elevate the invalidate count to prevent concurrent walks of the user
+	 * page tables from fully succeeding if they race with teardown of the
+	 * page tables.  The elevated count will force lookups to always retry,
+	 * until eventually the lookup fails outright after teardown completes.
+	 */
+	spin_lock(&kvm->mn_invalidate_lock);
+	kvm->mn_active_invalidate_count++;
+	spin_unlock(&kvm->mn_invalidate_lock);
+
 	idx = srcu_read_lock(&kvm->srcu);
 	kvm_arch_flush_shadow_all(kvm);
 	kvm_arch_guest_memory_reclaimed(kvm);
@@ -1295,22 +1305,26 @@ static void kvm_destroy_vm(struct kvm *kvm)
 	}
 	kvm_coalesced_mmio_free(kvm);
 	mmu_notifier_unregister(&kvm->mmu_notifier, kvm->mm);
+
 	/*
-	 * At this point, pending calls to invalidate_range_start()
-	 * have completed but no more MMU notifiers will run, so
-	 * mn_active_invalidate_count may remain unbalanced.
-	 * No threads can be waiting in kvm_swap_active_memslots() as the
-	 * last reference on KVM has been dropped, but freeing
-	 * memslots would deadlock without this manual intervention.
-	 *
-	 * If the count isn't unbalanced, i.e. KVM did NOT unregister its MMU
-	 * notifier between a start() and end(), then there shouldn't be any
-	 * in-progress invalidations.
+	 * Sanity check KVM's tracking and internal use of start()+end(), e.g.
+	 * to detect a unpaired start() or end().  KVM increments the count in
+	 * kvm_mmu_notifier_release(), so the count must be at least 1; and
+	 * if kvm->mmu_invalidate_in_progress is set, then KVM unregistered
+	 * its MMU notifier between kvm_mmu_invalidate_range_start() and
+	 * kvm_mmu_invalidate_range_end(), so kvm->mn_active_invalidate_count must
+	 * have been elevated further by kvm_mmu_notifier_invalidate_range_start().
 	 */
-	if (kvm->mn_active_invalidate_count)
-		kvm->mn_active_invalidate_count = 0;
-	else
-		WARN_ON(kvm->mmu_invalidate_in_progress);
+	WARN_ON_ONCE(kvm->mn_active_invalidate_count < 1 + !!kvm->mmu_invalidate_in_progress);
+
+	/*
+	 * Squash the invalidate count so that arch code can update memslots
+	 * as part of VM destruction.
+	 *
+	 * TODO: Drop this once KVM x86 no longer relies on setting internal
+	 *       memslots to munmap() the corresponding VMAs.
+	 */
+	kvm->mn_active_invalidate_count = 0;
 	kvm_arch_destroy_vm(kvm);
 	kvm_destroy_devices(kvm);
 	for (i = 0; i < kvm_arch_nr_memslot_as_ids(kvm); i++) {
-- 
2.56.1


