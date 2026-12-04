Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407190;
	b=N0+9/ta+vYS2F2UVD/w2CnW10gomSZWzFwNYlYHktD62/ACYgjev5LHskZwGGZL/Xobq
	 UMdA1BLnH1ZUAzf/itOhBYY/yJNN/cKTcZ7HfRjCkgz3zUvOAf2nhzaoB4bfJrSXirlh/
	 s1pjYzc/NUip715nys78jQUn4WnB/rq8aIio9bPidJZlh++jxXMZCMiOmPMz2WfveF9Zv
	 bbO4Vx7DMNXU1qHiuIdqKMjGbjNi4xSIlGF0OcQU5iX7haJcJOnSpvfSq63mwzz0x1ECL
	 4Of/TN54L1+Q/pupEnvR27HK2me+7H9CHkDHhqegddrK9jPqj4U/EPzZG7KZ3Ys6PKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407190;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=+5J2+Ea/SgBDnynTyWrCxvHb0HC5eVKQknyy5/Xl978=;
	b=EFj8E2qyZcKcX+/N88uqb14zAfjDr5fEwI1pThLWDtcmSCeV2kVcq41L+uTQoWLyhCtQ
	 LmweAlVeC+E6MGIRZXt/v+u1ytIWS9sKL1nrOKOH+MAvqjWDTypFIY60AOi2lxO7ELfo9
	 NA1KBZjjW7KiE/ypexXtImbKLOYN+GEagw1I/zoOo5IJDwzzS5c6u1UY3MBOdhrtG3t0I
	 oIVWtBk3xt1lNu+gpJafQYC6U28XFGJCV+uDH/CdH6pxrcyzH9cUwAmloT+R9RSp/sagU
	 0fDciK+TB1KujtklTFVDf5mxO1qcCEN67/MnyNqp3tt89qBNDOmuNmnKyIitSoWfG8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="E/+9rTfB";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 728D7606A33F
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 17:59:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 728D7606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=E/+9rTfB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796407189;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+5J2+Ea/SgBDnynTyWrCxvHb0HC5eVKQknyy5/Xl978=;
	b=E/+9rTfBqNX2LarV5xuhSvGu8XAi4GI35tdy2Uo7rmb5KxUJ0FUXegOLLw5nAoSdg5RXcF
	2QOqogIEQaRmXl8UNkPhrCH7pCS2fX9RH/aEr0jbo+HMFutt5ydt/RSEcfXBIg4Zo/vMLy
	L9/395K2E3auT9UCMANawIxlWc6Zd9g=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-597-xA8-UX2sOHq_qmOsjVTzig-1; Fri,
 4 Dec 2026 17:59:44 +0000
X-MC-Unique: xA8-UX2sOHq_qmOsjVTzig-1
X-Mimecast-MFC-AGG-ID: xA8-UX2sOHq_qmOsjVTzig_1796407183
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 44C9318799B5;
	Fri,  4 Dec 2026 17:59:43 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id C72A4BBD;
	Fri,  4 Dec 2026 17:59:41 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org
Cc: Kyle Zeng <kylebot@openai.com>,
	stable@vger.kernel.org,
	Sean Christopherson <seanjc@google.com>
Subject: [PATCH 05/17] RISC-V: KVM: Flush TLBs *before* dropping mmu_lock, e.g. when yielding
Date: Fri,  4 Dec 2026 18:59:18 +0100
Message-ID: <20261204175930.2154542-6-pbonzini@redhat.com>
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

From: Kyle Zeng <kylebot@openai.com>

When unmapping a GPA range, flush TLBs for the processed GPA range *before*
dropping mmu_lock.  The ENTIRE point of holding mmu_lock is to ensure other
MMU operations will either see the present stage-2 PTEs, or can rely on any
references to the old PTEs being fully zapped.

E.g. if a MMU notifier invalidation event runs while the zapping task has
dropped mmu_lock and yielded, then the MMU notifier task observe the
missing PTE and return without issuing its own TLB flush, resulting in a
use-after-free (if the to-be-invalidated page was freed or moved).

Fixes: 60aa6734f542 ("RISC-V: KVM: Batch stage-2 TLB flushes")
Cc: stable@vger.kernel.org
Signed-off-by: Kyle Zeng <kylebot@openai.com>
[sean: rewrite changelog and drop the comment]
Signed-off-by: Sean Christopherson <seanjc@google.com>
Link: https://patch.msgid.link/20261119172647.64295-2-seanjc@google.com
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
---
 arch/riscv/kvm/gstage.c | 9 ++++++++-
 arch/riscv/kvm/mmu.c    | 2 +-
 2 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/arch/riscv/kvm/gstage.c b/arch/riscv/kvm/gstage.c
index 0aace3215d3e..ee9bf5ff3ee8 100644
--- a/arch/riscv/kvm/gstage.c
+++ b/arch/riscv/kvm/gstage.c
@@ -449,8 +449,15 @@ bool kvm_riscv_gstage_unmap_range(struct kvm_gstage *gstage,
 		 * If the range is too large, release the kvm->mmu_lock
 		 * to prevent starvation and lockup detector warnings.
 		 */
-		if (!(gstage->flags & KVM_GSTAGE_FLAGS_LOCAL) && may_block && addr < end)
+		if (!(gstage->flags & KVM_GSTAGE_FLAGS_LOCAL) && may_block && addr < end &&
+		    (need_resched() || rwlock_needbreak(&gstage->kvm->mmu_lock))) {
+			if (flush) {
+				kvm_flush_remote_tlbs_range(gstage->kvm, start >> PAGE_SHIFT,
+							    (addr - start) >> PAGE_SHIFT);
+				flush = false;
+			}
 			cond_resched_rwlock_write(&gstage->kvm->mmu_lock);
+		}
 	}
 
 	return flush;
diff --git a/arch/riscv/kvm/mmu.c b/arch/riscv/kvm/mmu.c
index 6861c0e2728d..f8abd3281a75 100644
--- a/arch/riscv/kvm/mmu.c
+++ b/arch/riscv/kvm/mmu.c
@@ -211,10 +211,10 @@ void kvm_arch_flush_shadow_memslot(struct kvm *kvm,
 
 	write_lock(&kvm->mmu_lock);
 	flush = kvm_riscv_gstage_unmap_range(&gstage, gpa, size, false);
-	write_unlock(&kvm->mmu_lock);
 	if (flush)
 		kvm_flush_remote_tlbs_range(kvm, gpa >> PAGE_SHIFT,
 					    size >> PAGE_SHIFT);
+	write_unlock(&kvm->mmu_lock);
 }
 
 static void mmu_split_memory_region(struct kvm *kvm, int slot)
-- 
2.56.1


