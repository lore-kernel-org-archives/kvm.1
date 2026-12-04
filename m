Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407452;
	b=gM6ZFWWns15dvqiw8wAgFuOwt4SEtyXXtBG3hWZk/P/gR33RLKJS0RwCjU4URXhJJNPU
	 FD+AWRg41wI5LsuZX5EhACplye9QbSwYXiE+XzQuFSx1OnIVYusI5d5w0xXdpmTLPWH3N
	 p8AljIISSb0Uzurn8Ohd9HWtBxXaRnE+F0NnD8cmN0zfyCzHUbCp/WIanhwoeBFPt8PM0
	 eVIx5a3GLEcFRdxmZK+CEwsIlmDg+kgGvhheZgIkrOGExhTqN2FjIIjn0SUMZfWvim5sj
	 0IY4/ozd1rYjUssq8LHDTDRCaRCdYjem0zy5CH7LAR2ryCvU/BtUqjUN6RhznI8qnVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407452;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=R//ibmoZOcZSRtYfK+sYShujDuPOeUQJ/7CBQhEzzoE=;
	b=KNnkUkNG1zd0AM4cXIQQay0h5wWVXtYKM4r8Ak+huSG5jqO9zqcCacvXgP9fgB5lWfIK
	 PFJg7wlJi3XmKs7IRLWqPtqZS5BhC4Yu6NQiQBAGJV2dRg9zHgTyvTG9Gz2+grJVC0pE7
	 PTSqXTQndf7+7hTSu8YCKuyPgKQ9N4o+4V84JzbavN1/1WmWA2ooptO/17yrb8l17Qcq+
	 4p9qSfnI/iTpfSjzDgr+MZ++oYt//1J/XUhlCv/IMpQDIsrkxqYqCTVdjlMkoRuclQX7R
	 MXwM6bJ0QTQHoJ4O2Es2vYLkQMLz7AMmdjwh65pRllz8wSjSmSaqha0sEvrKR+BkCPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=e9cnsevk;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7316B606B03C
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 18:04:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7316B606B03C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=e9cnsevk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796407451;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=R//ibmoZOcZSRtYfK+sYShujDuPOeUQJ/7CBQhEzzoE=;
	b=e9cnsevkXFoB4KKccUfrhGlhXVShSS5FgJuAjmBNs62ovuE0A+rLUjYszNDclbSk3yln7N
	Ke5q+fTitd40XJLvicD/LX6deZch0JGdS9I9ZnknlRmJmFL2gphvFC+ZcJdbIgcK7cE/yF
	fRox8Xqs5bvdgUuTG0iwAvyAXkyVH/k=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-7-aSw_voxYNcuatR-cEz-Wlg-1; Fri, 4
 Dec 2026 18:04:06 +0000
X-MC-Unique: aSw_voxYNcuatR-cEz-Wlg-1
X-Mimecast-MFC-AGG-ID: aSw_voxYNcuatR-cEz-Wlg_1796407445
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id DB49118BC7C6;
	Fri,  4 Dec 2026 18:04:04 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 05AF418019CB;
	Fri,  4 Dec 2026 18:04:02 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org
Cc: Sean Christopherson <seanjc@google.com>,
	stable@vger.kernel.org,
	Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>,
	Chris Mason <mason@kernel.org>
Subject: [PATCH 6.6.y 13/17] KVM: Invalidate all GFN=>PFN caches when VM and/or its process is dying
Date: Fri,  4 Dec 2026 19:03:33 +0100
Message-ID: <20261204180337.2168031-14-pbonzini@redhat.com>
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

[ Upstream commit c4424cbaaf04f3d3113d838ef836529a533b390a ]

Invalidate all GPCs in kvm_flush_shadow_all(), i.e. when a VM or its owning
process is dying, to ensure a GPC can't be used after the associated mm has
exited, e.g. via a timer callback.  Take care to invalidate the caches
before notifying arch code that memory has been reclaimed, as all in-flight
accesses must complete before KVM SEV performs cache maintenance on the
affected memory.

  BUG: KASAN: use-after-free in kvm_xen_set_evtchn_fast+0x3fe/0xfd0 [kvm]
  Write of size 8 at addr ffff88852702c800 by task swapper/4/0
  CPU: 4 UID: 0 PID: 0 Comm: swapper/4 Not tainted 7.3.0-rc3-master-g587858367581-dirty-kasan #1 PREEMPT(lazy)
  Hardware name: LENOVO 21HMCTO1WW/21HMCTO1WW, BIOS N3XET48W (1.23 ) 11/01/2023
  Call Trace:
   <IRQ>
   dump_stack_lvl+0x91/0xf0
   print_report+0xd1/0x630
   kasan_report+0xf3/0x130
   kasan_check_range+0x11c/0x200
   __kasan_check_write+0x14/0x30
   kvm_xen_set_evtchn_fast+0x3fe/0xfd0 [kvm]
   xen_timer_callback+0x1eb/0x2b0 [kvm]
   __hrtimer_run_queues+0x43e/0x8b0
   hrtimer_interrupt+0x3aa/0xa00
   __sysvec_apic_timer_interrupt+0xc1/0x3a0
   sysvec_apic_timer_interrupt+0x8d/0xd0
   </IRQ>
   <TASK>
   asm_sysvec_apic_timer_interrupt+0x1b/0x20
  The buggy address belongs to the physical page:
  page: refcount:0 mapcount:0 mapping:0000000000000000 index:0x7965608db pfn:0x52702c
  flags: 0x17ffffc0000000(node=0|zone=2|lastcpupid=0x1fffff)
  raw: 0017ffffc0000000 ffffea0014864108 ffffea001c118e48 0000000000000000
  raw: 00000007965608db 0000000000000000 00000000ffffffff 0000000000000000
  page dumped because: kasan: bad access detected

Alternatively, invalidate_all() could reuse invalidate_start(), but that'd
require tweaking invalidate_start() to special case "all", as simply
in 0=>ULONG_MAX is subtly misleading/wrong.  Because invalidate_start()
takes an exclusive @end, using ULONG_MAX wouldn't strictly guarantee that
all GPCs are invalidated.  That's somewhat of a moot point since GPCs only
ever deal with user addresses and CONFIG_HAVE_KVM_PFNCACHE is only selected
by x86, which guarantees ULONG_MAX is a kernel address.  But getting the
logic "right" the first time is easy enough.

Reusing invalidate_start() would also be suboptimal, as it requires taking
the per-GPC lock twice.  That's extremely unlikely to matter in practice,
but again, open coding invalidate_all() isn't complex, and avoids making
invalidate_start() itself (slightly) more complex.

Fixes: 982ed0de4753 ("KVM: Reinstate gfn_to_pfn_cache with invalidation support")
Cc: stable@vger.kernel.org
Reported-by: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
Closes: https://lore.kernel.org/all/20261017193911.40182-1-amirmohammad.eftekhar@cispa.de
Suggested-by: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
Reported-by: Chris Mason <mason@kernel.org>
Suggested-by: Chris Mason <mason@kernel.org>
Signed-off-by: Sean Christopherson <seanjc@google.com>
Link: https://patch.msgid.link/20261120195742.55768-6-seanjc@google.com
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
---
 virt/kvm/kvm_main.c |  1 +
 virt/kvm/kvm_mm.h   |  2 ++
 virt/kvm/pfncache.c | 12 ++++++++++++
 3 files changed, 15 insertions(+)

diff --git a/virt/kvm/kvm_main.c b/virt/kvm/kvm_main.c
index 193c0dfea928..b8ec5dbf5882 100644
--- a/virt/kvm/kvm_main.c
+++ b/virt/kvm/kvm_main.c
@@ -935,6 +935,7 @@ static void kvm_mmu_notifier_release(struct mmu_notifier *mn,
 
 	idx = srcu_read_lock(&kvm->srcu);
 	kvm_arch_flush_shadow_all(kvm);
+	gfn_to_pfn_cache_invalidate_all(kvm);
 	kvm_arch_guest_memory_reclaimed(kvm);
 	srcu_read_unlock(&kvm->srcu, idx);
 }
diff --git a/virt/kvm/kvm_mm.h b/virt/kvm/kvm_mm.h
index 180f1a09e6ba..fee29e7e20ae 100644
--- a/virt/kvm/kvm_mm.h
+++ b/virt/kvm/kvm_mm.h
@@ -28,6 +28,7 @@ void gfn_to_pfn_cache_invalidate_start(struct kvm *kvm,
 				       unsigned long start,
 				       unsigned long end,
 				       bool may_block);
+void gfn_to_pfn_cache_invalidate_all(struct kvm *kvm);
 #else
 static inline void gfn_to_pfn_cache_invalidate_start(struct kvm *kvm,
 						     unsigned long start,
@@ -35,6 +36,7 @@ static inline void gfn_to_pfn_cache_invalidate_start(struct kvm *kvm,
 						     bool may_block)
 {
 }
+static inline void gfn_to_pfn_cache_invalidate_all(struct kvm *kvm) { }
 #endif /* HAVE_KVM_PFNCACHE */
 
 #endif /* __KVM_MM_H__ */
diff --git a/virt/kvm/pfncache.c b/virt/kvm/pfncache.c
index 2d6aba677830..de2c33ee7b8b 100644
--- a/virt/kvm/pfncache.c
+++ b/virt/kvm/pfncache.c
@@ -19,6 +19,18 @@
 
 #include "kvm_mm.h"
 
+void gfn_to_pfn_cache_invalidate_all(struct kvm *kvm)
+{
+	struct gfn_to_pfn_cache *gpc;
+
+	guard(spinlock)(&kvm->gpc_lock);
+
+	list_for_each_entry(gpc, &kvm->gpc_list, list) {
+		guard(write_lock_irq)(&gpc->lock);
+		gpc->valid = false;
+	}
+}
+
 /*
  * MMU notifier 'invalidate_range_start' hook.
  */
-- 
2.56.1


