Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407393;
	b=Z6Yt8kjQGtydSexu43nKR1yLCdzq6VolZ7UQpLc5Tv3w5T9pqKgL/YXrp/JIi/ELch74
	 FO8K0MDvcg2M5KDj7QlN56auhO+pI4KW5XM5lw3jKjuB+fIfE2uazqz6xY+E0gwUx9AZc
	 TAguivZXtg5TsS5UVdnkJlJR0/BTHVVuGnx5NEJtU8jWP3QY1N5HZEJQ0l348rnjJIoko
	 gZKszRjibIz7EhhAdvbd3ydf1/BBkhkODT6US7Ik9E/0f+ghX/E8ukV7nRLLz6zE5BWTT
	 7v2u4UwtDGk5u2Lc81ATpEtt8DnWoHkLP3h4xVxOmWEfzZwZa9dHkfJa5xJfS5akGDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407393;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=y9iWq83zJPAwVMtGR/v0Rxa9YrIwJ+vhrDJnMVyf9r4=;
	b=xDUAC0ggNNXAYOQtxm/f+5fuKJXtK9rWZFW+3HtgBnNQa/kpOUxUBofp8E5dQXOLhShY
	 veCqaz8A5SEbp4uul9UYywoMPI0KsaAU8Fqmk5DjtxeLa29RiaUXzG9R4cnR7+PtJdYPs
	 dNdF2+3mhUsVDa1wQsqkZOnbaKUdONLivWkK6y0lT/XWIbHaVMpO5f+YkMjI/6YRwYJVr
	 A5sEiFWXop28qS8Y8GHFaS9htiyGxQNNAbjD6uLV3IOVQKdjtWfpQZCu+eKYF1ycWXpA6
	 EpO/7diPqwxWhtaB/Olzo+XJnaMAtWL4AO///bYaeZhdAyBcnDNfdpOn/SUhIWcB99Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WKV379WA;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 434B660A3825
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 18:03:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 434B660A3825
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WKV379WA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796407393;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=y9iWq83zJPAwVMtGR/v0Rxa9YrIwJ+vhrDJnMVyf9r4=;
	b=WKV379WAdNw0ppmZouU3jEeeMx4drnjrzHkXxy6uxcOAqg79IkjP6CqQfvBKODlTmxSXqV
	zaEYxwfrSQS4//Qw5jQa1xxCSaqEo8cIUZjGTi2EadT51vqU3dVl2YpdQRm5LVMF0lM5DN
	jNHXmVuvzmiqH97cRdhX+YKx2fXi6HE=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-548-Xa8SOKJNPI6diZ6kEy1iDw-1; Fri,
 4 Dec 2026 18:03:10 +0000
X-MC-Unique: Xa8SOKJNPI6diZ6kEy1iDw-1
X-Mimecast-MFC-AGG-ID: Xa8SOKJNPI6diZ6kEy1iDw_1796407389
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id E230518BC7CB;
	Fri,  4 Dec 2026 18:03:08 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 9DBC4C03;
	Fri,  4 Dec 2026 18:03:07 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org
Cc: Sean Christopherson <seanjc@google.com>,
	stable@vger.kernel.org
Subject: [PATCH 6.12.y 11/17] KVM: WARN if there are in-flight memslot updates when a VM's process exits
Date: Fri,  4 Dec 2026 19:02:39 +0100
Message-ID: <20261204180245.2166967-12-pbonzini@redhat.com>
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

From: Sean Christopherson <seanjc@google.com>

[ Upstream commit fd00a80aa395b803832ebaf1c494d721e9483dbb ]

Move the sanity check on there being no outstanding memslot updates from VM
destruction to kvm_mmu_notifier_release(), i.e. WARN if there are
outstanding memslot updates when the VM is dying *or* the owning process is
exiting.  KVM subtly already guarantees (and relies on!) memslot updates to
be mutually exclusive with the mm dying.

If KVM unregistered its mmu_notifier between .invalidate_range_start() and
.invalidate_range_end(), then the invalidate count would be left elevated
until the VM is destroyed, but if there were an outstanding memslot update,
it would be impossible for the VM to be destroyed.

Opportunistically change the WARNs to WARN_ON_ONCE() so that a KVM bug
doesn't unintentionally DoS the host due to spamming dmesg (hanging a task
is bad enough).

Cc: stable@vger.kernel.org
Signed-off-by: Sean Christopherson <seanjc@google.com>
Link: https://patch.msgid.link/20261120195742.55768-4-seanjc@google.com
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
---
 virt/kvm/kvm_main.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/virt/kvm/kvm_main.c b/virt/kvm/kvm_main.c
index a83772ea4cf7..02290261e64b 100644
--- a/virt/kvm/kvm_main.c
+++ b/virt/kvm/kvm_main.c
@@ -911,6 +911,14 @@ static void kvm_mmu_notifier_release(struct mmu_notifier *mn,
 	struct kvm *kvm = mmu_notifier_to_kvm(mn);
 	int idx;
 
+	/*
+	 * No threads can be waiting in kvm_swap_active_memslots() as KVM only
+	 * allows KVM_SET_USER_MEMORY_REGION{,2} in process context, and only
+	 * from the process that created the VM, i.e. to @mm.  If @mm is dying,
+	 * then there can't possibly be outstanding memslot updates.
+	 */
+	WARN_ON_ONCE(rcuwait_active(&kvm->mn_memslots_update_rcuwait));
+
 	idx = srcu_read_lock(&kvm->srcu);
 	kvm_arch_flush_shadow_all(kvm);
 	kvm_arch_guest_memory_reclaimed(kvm);
@@ -1345,7 +1353,6 @@ static void kvm_destroy_vm(struct kvm *kvm)
 	 * notifier between a start() and end(), then there shouldn't be any
 	 * in-progress invalidations.
 	 */
-	WARN_ON(rcuwait_active(&kvm->mn_memslots_update_rcuwait));
 	if (kvm->mn_active_invalidate_count)
 		kvm->mn_active_invalidate_count = 0;
 	else
-- 
2.56.1


