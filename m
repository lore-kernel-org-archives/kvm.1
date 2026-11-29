Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795962219;
	b=aCmBanzH+AqD/Yy++P8gShiSmSJ3vqWZmmiN2IgSWgd1uZPJ71n/uDfzkNvMad3qaWV3
	 RsYJk8J2qQdtuNCSWzArs1n3yL5prurA7/2K/CCd1f8rxuB2D1h2XfDjrmjfQStTITg+K
	 SAIqBBLYApXj7zd2kJ5crwst3YIs7UXpbHdIXbjGQg9nb7VegwmdfRyULBgZYuR7gQqVK
	 rg7/wH7FqBCNKN8Yp+8OQGYxsyXSnbXmt8UoIjrxxdi26aObOXUjnppV7Fq0h6VAShuS6
	 CjHQCURlTgFlAf64hf562MC2W7AxUKbpK4ox4tGJpvwhywu3YjyEVSd4WpKkSevAhhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795962219;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=0sCgYy+dlWNvWXa82ptHEsNXsKnrWRSg/fgGwRlDpEg=;
	b=uhV0ToOsgXGaOALRum7reJEhWSYgTQnRsisV7uMfBEMfsgGXYqwfcfKhiHLMgE41i23w
	 GLcw34wYkSCTorYHKcrjqLVZDqKYauNscBOPDnPyX0kB1TFSaMHUjM5mAphWCsMQMrFwH
	 cMU1fYNgdAfzA04MP001HAmvw/xVg5jIDtII/Lg+bnrFdI7H7S2ZDsijLyVIpizK5+v47
	 n2EhDVD+2zmD15RDACNo/me0mlNicBhlRSh/QJOrHmtpUEyug2Gqtr3Ul5Loay4Ns55Qs
	 LnVJvWDAzLZ3qfen5p4s6LxMHev/FTyIdfKaBGlrTxwAZla4Nk7Hg6gymT5v/7i8dvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mails.ucas.ac.cn;
	spf=pass smtp.mailfrom=mails.ucas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.21
Received: from cstnet.cn (smtp21.cstnet.cn [159.226.251.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8DDC606A327
	for <kvm@vger.kernel.org>; Sun, 29 Nov 2026 14:23:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8DDC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mails.ucas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.ucas.ac.cn
Received: from k3-03 (unknown [159.226.43.8])
	by APP-01 (Coremail) with SMTP id qwCowACnzvhNNQxromD3AQ--.42652S3;
	Sun, 29 Nov 2026 22:23:13 +0800 (CST)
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
Subject: [RFC PATCH 1/3] KVM: riscv: Introduce a recursive G-stage unmap walker
Date: Sun, 29 Nov 2026 22:22:50 +0800
Message-ID: <20261129142252.171879-2-tanchi25@mails.ucas.ac.cn>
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
X-CM-TRANSID:qwCowACnzvhNNQxromD3AQ--.42652S3
X-Coremail-Antispam: 1UD129KBjvJXoWxKryrXry7uw13CF1xCr4UArb_yoW7Wr1Upr
	Z8GrWfCrs5Xws3G3ZxtF4DZwnxKws3KF45JryrAr1kZF98Xr4agr1DWrZIvF45Jr93X3y3
	uFs8JF4rGr4xtr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUHj14x267AKxVW5JVWrJwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2048vs2IY020E87I2jVAFwI0_Jr4l82xGYIkIc2
	x26xkF7I0E14v26r1I6r4UM28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8wA2z4x0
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
	6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjfUe0eHDUUUU
X-CM-SenderInfo: pwdquxrlsvqzpdlo2hpxfd2hldfou0/

To support subsequent page table reclamation, introduce a recursive
G-stage page table walker, similar to the arm64 stage-2 page table
walker. Walk adjacent PTEs directly within each page table instead
of repeatedly walking from the root.

Initial tests with memslot_perf_test under QEMU TCG showed a 6-10%
increase in single-page unmap time with the recursive walker.
Retaining the existing leaf lookup path in preliminary tests brought
the unmap time close to the baseline. Since single-page unmapping
does not benefit from walking adjacent PTEs, handle it separately
and move the recursive walk into a separate function.

Unwind the recursive walk before dropping mmu_lock for rescheduling,
as page table pointers may become invalid while the lock is released.
Resume the walk from the updated address after reacquiring the lock.

Signed-off-by: Tan Chi <tanchi25@mails.ucas.ac.cn>
---
 arch/riscv/kvm/gstage.c | 119 ++++++++++++++++++++++++++++++++--------
 1 file changed, 95 insertions(+), 24 deletions(-)

diff --git a/arch/riscv/kvm/gstage.c b/arch/riscv/kvm/gstage.c
index f4ed659b11e9..dca3cd1c35e4 100644
--- a/arch/riscv/kvm/gstage.c
+++ b/arch/riscv/kvm/gstage.c
@@ -437,48 +437,119 @@ bool kvm_riscv_gstage_op_pte(struct kvm_gstage *gstage, gpa_t addr,
 	return flush;
 }
 
-bool kvm_riscv_gstage_unmap_range(struct kvm_gstage *gstage,
-				  gpa_t start, gpa_t size, bool may_block)
+/*
+ * Walk the G-stage page tables recursively to unmap the given range.
+ * Walk adjacent PTEs directly within each table to avoid repeated
+ * lookups from the root page table.
+ *
+ * Return:
+ * 0 - The walk completed.
+ * -EAGAIN - Rescheduling is needed.
+ * Other negative values indicate errors.
+ */
+static int gstage_unmap_walk(struct kvm_gstage *gstage,
+			     pte_t *table, u32 level,
+			     gpa_t *addr, gpa_t end,
+			     bool may_block, bool *flush)
 {
-	int ret;
-	pte_t *ptep;
-	u32 ptep_level;
-	bool found_leaf;
 	unsigned long page_size;
-	gpa_t addr = start, end = start + size;
-	bool flush = false;
+	pte_t *ptep, *child;
+	gpa_t child_end;
+	pte_t pte;
+	int ret;
 
-	while (addr < end) {
-		found_leaf = kvm_riscv_gstage_get_leaf(gstage, addr, &ptep, &ptep_level);
-		ret = gstage_level_to_page_size(gstage, ptep_level, &page_size);
-		if (ret)
-			break;
+	ret = gstage_level_to_page_size(gstage, level, &page_size);
+	if (ret)
+		return ret;
 
-		if (!found_leaf) {
-			addr = ALIGN(addr + 1, page_size);
-		} else {
-			if (!(addr & (page_size - 1)) && ((end - addr) >= page_size))
-				flush |= kvm_riscv_gstage_op_pte(gstage, addr, ptep,
-								 ptep_level, GSTAGE_OP_CLEAR);
-			else {
+	ptep = &table[gstage_pte_index(gstage, *addr, level)];
+
+	for (; *addr < end; ptep++) {
+		pte = ptep_get(ptep);
+
+		if (!pte_val(pte)) {
+			*addr = ALIGN(*addr + 1, page_size);
+		} else if (gstage_pte_leaf(pte)) {
+			if (IS_ALIGNED(*addr, page_size) && end - *addr >= page_size) {
+				*flush |= kvm_riscv_gstage_op_pte(gstage, *addr, ptep,
+								level, GSTAGE_OP_CLEAR);
+			} else {
 				WARN_ONCE(1, "Skip unmap range addr: %#llx, end: %#llx, page_size: %#lx\n",
-						addr, end, page_size);
+					  *addr, end, page_size);
 			}
 
-			addr += page_size;
+			*addr = ALIGN(*addr + 1, page_size);
+		} else if (level) {
+			child = (pte_t *)gstage_pte_page_vaddr(pte);
+			child_end = min(end, ALIGN(*addr + 1, page_size));
+			ret = gstage_unmap_walk(gstage, child, level - 1,
+						addr, child_end, may_block, flush);
+			if (ret < 0)
+				return ret;
+		} else {
+			*addr = ALIGN(*addr + 1, page_size);
 		}
 
+		/*
+		 * Unwind the walk before dropping mmu_lock, as the
+		 * page table pointers may become invalid while the lock is released.
+		 */
+		if (*addr < end && may_block &&
+		    (need_resched() ||
+		     rwlock_needbreak(&gstage->kvm->mmu_lock)))
+			return -EAGAIN;
+	}
+
+	return 0;
+}
+
+static noinline bool gstage_unmap_range_recursive(struct kvm_gstage *gstage,
+				  gpa_t start, gpa_t size, bool may_block)
+{
+	int ret;
+	gpa_t addr = start, end = start + size;
+	bool flush = false;
+
+	if (gstage->flags & KVM_GSTAGE_FLAGS_LOCAL)
+		may_block = false;
+
+	while (addr < end) {
+		ret = gstage_unmap_walk(gstage, (pte_t *)gstage->pgd,
+					gstage->pgd_levels - 1,
+					&addr, end, may_block, &flush);
+
+		if (ret != -EAGAIN || addr >= end)
+			break;
+
 		/*
 		 * If the range is too large, release the kvm->mmu_lock
 		 * to prevent starvation and lockup detector warnings.
 		 */
-		if (!(gstage->flags & KVM_GSTAGE_FLAGS_LOCAL) && may_block && addr < end)
-			cond_resched_rwlock_write(&gstage->kvm->mmu_lock);
+		cond_resched_rwlock_write(&gstage->kvm->mmu_lock);
 	}
 
 	return flush;
 }
 
+bool kvm_riscv_gstage_unmap_range(struct kvm_gstage *gstage,
+				  gpa_t start, gpa_t size, bool may_block)
+{
+	pte_t *ptep;
+	u32 level;
+
+	if (size == PAGE_SIZE && IS_ALIGNED(start, PAGE_SIZE)) {
+		if (!kvm_riscv_gstage_get_leaf(gstage, start, &ptep, &level))
+			return false;
+
+		if (!level)
+			return kvm_riscv_gstage_op_pte(gstage, start, ptep,
+						      level, GSTAGE_OP_CLEAR);
+	}
+
+	return gstage_unmap_range_recursive(gstage, start, size,
+					    may_block);
+}
+
 /*
  * Clear every G-stage mapping and free all page tables below the PGD.
  * kvm_riscv_gstage_unmap_range() only clears leaf PTEs and leaves the
-- 
2.53.0

