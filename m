Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795962219;
	b=oxhJaUdgZcWDepv7w5/k82qMAH1n3wRbSol6E+Zhbk+XRZ9oN7RERx90tTGZF6jJz1Vp
	 rEXwK0gPaHDkS62mPDhYmM3ilPX7Ly2IvMujmJsooryzPG7jpVX81JjgUMa8chrOnVDjW
	 IGEZ7th11AXQEaxVqRByylF14JihedEHVUD45+9wKyUsqTxILhMmJmC1h+QMEir5ydfIx
	 8AoUG+CEnz4u7WTo1vBwHTvEnuIXlWYYG9W6kP0bqX8xONSN9kxzLqea+OBf3UNbw8oa1
	 MVTj8AgydoypGFswTJifzTLJdpz8b7X6kxgf6uy+MbtHw6rosc6qRFpXm+57M2lJIFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795962219;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=DQ15AtfVKGQ9EJIzPUPNrPoz6SMo1xLhViplvhGfL6g=;
	b=ceB9olcIdELTF7U5C0IKoEUQChfCAH9yvCDMbl/37oLDhuQHMVDNlJ8oqwhzzkIWpYnw
	 78zMgibZ9dsA6GcqOJ8p95bf5nCCPS889rlhSrbmGrzKYgYAeEoR6gS7H71QiytjBA6DZ
	 9ZUcuhocz81E4iV4wgVOKwAm06owt/pKUdfWE7LEi8vkPliQPMGa56bLVZeYFPkOE/QGh
	 qbYpXkoFGbHkLwyqWaBQ1SeMrfqRnfcOIMJzs7bag3Br0vhH6mCPCyX5I1wrhSNkwPZdT
	 F7ii1wY2zYTSh953VHs+nlVGXIe8kQ0SIdW5sQqEpUoSiDbU1jDgOSkW0dLOuwpyXrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mails.ucas.ac.cn;
	spf=pass smtp.mailfrom=mails.ucas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.21
Received: from cstnet.cn (smtp21.cstnet.cn [159.226.251.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75FB4606A323
	for <kvm@vger.kernel.org>; Sun, 29 Nov 2026 14:23:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75FB4606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mails.ucas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.ucas.ac.cn
Received: from k3-03 (unknown [159.226.43.8])
	by APP-01 (Coremail) with SMTP id qwCowACnzvhNNQxromD3AQ--.42652S5;
	Sun, 29 Nov 2026 22:23:15 +0800 (CST)
From: Tan Chi <tanchi25@mails.ucas.ac.cn>
To: anup@brainfault.org
Cc: atish.patra@linux.dev,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	Tan Chi <tanchi25@mails.ucas.ac.cn>
Subject: [RFC PATCH 3/3] KVM: riscv: Selectively reclaim G-stage page tables on invalidation
Date: Sun, 29 Nov 2026 22:22:52 +0800
Message-ID: <20261129142252.171879-4-tanchi25@mails.ucas.ac.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129142252.171879-1-tanchi25@mails.ucas.ac.cn>
References: <20261129142252.171879-1-tanchi25@mails.ucas.ac.cn>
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
X-CM-TRANSID:qwCowACnzvhNNQxromD3AQ--.42652S5
X-Coremail-Antispam: 1UD129KBjvJXoWxCFykAF1UZw43Xr13tF4xZwb_yoW5tr18pF
	Z3Crnakr1rXrn3XF9rtF4kuFy8Cws8Gws8JrW5CFn5Aan0kw18Aw1v93s2kry5JFZ5Xay5
	uF45ur18ur4jyaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUHj14x267AKxVWrJVCq3wAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2048vs2IY020E87I2jVAFwI0_JrWl82xGYIkIc2
	x26xkF7I0E14v26ryj6s0DM28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8wA2z4x0
	Y4vE2Ix0cI8IcVAFwI0_Ar0_tr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Gr1j6F4UJw
	A2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwVC2z280aVCY1x0267AKxVW0oVCq3wAa
	c4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAKzV
	Aqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S
	6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8vx2IErcIFxw
	ACI402YVCY1x02628vn2kIc2xKxwCY1x0262kKe7AKxVWUtVW8ZwCY02Avz4vE14v_Xryl
	42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJV
	WUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAK
	I48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F
	4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY
	6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjfUYPETDUUUU
X-CM-SenderInfo: pwdquxrlsvqzpdlo2hpxfd2hldfou0/

Unlike memslot removal, MMU notifier invalidation may be followed by
accesses to the same guest physical addresses. Reclaiming page tables
whenever they become empty may therefore lead to repeated allocation
and freeing of page tables.

However, retaining empty page tables also requires subsequent
invalidations to traverse them even when there are no mappings left
to remove.

Introduce the EMPTY reclamation mode to reclaim fully covered page
table subtrees that contain no leaf mappings before unmapping, while
retaining page tables whose leaf mappings are removed by the current
walk.

Determine whether a page table can be reclaimed during the existing
walk without an additional scan.

A similar approach has been proposed for the x86 TDP MMU [1].

To compare EMPTY and ALL, create a 1 GiB sparse mapping with one
4 KiB mapping per 2 MiB of GPA space. Repeatedly invalidate the
entire range and access only the hot region after each invalidation.

The number of L0 page table allocations across six hot-region
remappings was:

    Hot region       EMPTY       ALL
    --------------------------------
    10%                  0       306
    50%                  0      1530
    90%                  0      2760

Both policies achieved the same page table memory usage after
hot-region remapping in these tests, but EMPTY avoided repeated
allocation of hot page tables.

[1] https://lore.kernel.org/kvm/apVOV56MX4p4anIM@192.168.1.215/

Signed-off-by: Tan Chi <tanchi25@mails.ucas.ac.cn>
---
 arch/riscv/include/asm/kvm_gstage.h | 2 ++
 arch/riscv/kvm/gstage.c             | 3 +++
 arch/riscv/kvm/mmu.c                | 2 +-
 3 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/arch/riscv/include/asm/kvm_gstage.h b/arch/riscv/include/asm/kvm_gstage.h
index 97fc376ecebe..ffc14b2842b0 100644
--- a/arch/riscv/include/asm/kvm_gstage.h
+++ b/arch/riscv/include/asm/kvm_gstage.h
@@ -11,10 +11,12 @@
 
 /*
  * NONE: Do not reclaim page tables.
+ * EMPTY: Reclaim fully covered tables that were already empty.
  * ALL: Reclaim fully covered tables that become empty after unmapping.
  */
 enum kvm_gstage_reclaim_mode {
 	KVM_GSTAGE_RECLAIM_NONE,
+	KVM_GSTAGE_RECLAIM_EMPTY,
 	KVM_GSTAGE_RECLAIM_ALL,
 };
 
diff --git a/arch/riscv/kvm/gstage.c b/arch/riscv/kvm/gstage.c
index c8b8297b6610..25f1bfae157f 100644
--- a/arch/riscv/kvm/gstage.c
+++ b/arch/riscv/kvm/gstage.c
@@ -500,6 +500,9 @@ static int gstage_unmap_walk(struct kvm_gstage *gstage,
 		if (!pte_val(pte)) {
 			*addr = ALIGN(*addr + 1, page_size);
 		} else if (gstage_pte_leaf(pte)) {
+			if (reclaim_mode == KVM_GSTAGE_RECLAIM_EMPTY)
+				reclaimable = false;
+
 			if (IS_ALIGNED(*addr, page_size) && end - *addr >= page_size) {
 				*flush |= kvm_riscv_gstage_op_pte(gstage, *addr, ptep,
 								level, GSTAGE_OP_CLEAR);
diff --git a/arch/riscv/kvm/mmu.c b/arch/riscv/kvm/mmu.c
index 9653a7c1e7cd..44ad0515e7b8 100644
--- a/arch/riscv/kvm/mmu.c
+++ b/arch/riscv/kvm/mmu.c
@@ -344,7 +344,7 @@ bool kvm_unmap_gfn_range(struct kvm *kvm, struct kvm_gfn_range *range)
 	kvm_riscv_gstage_init(&gstage, kvm);
 	flush = kvm_riscv_gstage_unmap_range(&gstage, range->start << PAGE_SHIFT,
 					     (range->end - range->start) << PAGE_SHIFT,
-					     range->may_block, KVM_GSTAGE_RECLAIM_NONE);
+					     range->may_block, KVM_GSTAGE_RECLAIM_EMPTY);
 	if (flush)
 		kvm_flush_remote_tlbs_range(kvm, range->start,
 					    range->end - range->start);
-- 
2.53.0

