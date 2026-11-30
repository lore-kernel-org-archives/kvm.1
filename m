Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048746;
	b=1zw9nN8lfv6nZdRJqvYxiyehaOOlkOSU2Bh0pdS3eCCk+q+V8vyFOEo+87EI/ThJBMBr
	 jFBESUE9A4XqrmNDgwuV4KTtYLwyu3rN/Cs9wlYqRTGbOmw8RDz7xrouQizUHaIvAa6F6
	 ZqQwU1iCoi7bpiqdi9zY/rGOyqEi6wChoNFbKEsArM38nmtmb66MTD84P1VPw0RPKP8JU
	 K1ECQ1HFIaSjQhT88GLr2fldM0NnjLRBzpl1yQVKjfXLUBJiedEjHBNHgPWyxW7fSM58K
	 KWGakQOfM+TWHi5czsQkrmh8fAFSn+iRsD4LqUrMrLCyWqt6Xnevfo28ax/DgJfoi1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048746;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=SyDkFWhM//9Z1j7nmQozaV9tJxQbGXNE5AqxuvjFYLA=;
	b=sRD7uNc7fKmYTLQhZDKTtqVk80zFhvOnldLSXpmlAEgs77ZwxZj413U7FaKaYA/E8Fb7
	 cHmvRA0DU46nvBmqQNDJgbluMMMjYECp0t+Tivkqi3JE2d7sh0oI0ugYSzzQ3+broEwft
	 Ui/BThRn2XwXvEA8RpNHXEUufSFshsiN0XXc07LAQ924GJVbkp6guXDZCe/OvKvlc6Dxn
	 W2oCG9SZIsaBs9AiuX4HXxBjXH8LOfECiSLbgKuFKHR/jN75pzqKOWT8AcvrFSsoHiVKD
	 Xm2VUzzBBmkescmCygZdSoPLApI1w6yvSI1ZGcNqpb7WIOt6RM013Ye/NBiPC6AKrvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=std.uestc.edu.cn;
	spf=pass smtp.mailfrom=std.uestc.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4F33B606A33A
	for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 14:25:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F33B606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=std.uestc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=std.uestc.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=std.uestc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:MIME-Version:Content-Transfer-Encoding; bh=SyDkFWhM//
	9Z1j7nmQozaV9tJxQbGXNE5AqxuvjFYLA=; b=d3e0IVw1P3+ZM3cbNxljdJBzN1
	rg9MkJYnGOgwm5zoTcFTV1EasKAslCaXVOUOznMr0Wnt8KpEPjLDgw0N3RnCNQms
	lPclrLofVGuP2dzuiGbIMWtDNAcmU895I58G2vyF67bXwMwp7web1z1GaRCNyJ04
	9syJCzOFzU0ZvX/oU=
Received: from DESKTOP-83GIB1G.localdomain (unknown [240c:c983:5:1c2:c9df:6f83:5d9:377d])
	by hzbj-edu-front-3.icoremail.net (Coremail) with UTF8SMTPA id BbQMCkCWmv22hg1raR9pAg--.24769S2;
	Mon, 30 Nov 2026 22:25:23 +0800 (CST)
From: Hongtan Zhang <zhanght@std.uestc.edu.cn>
To: kvm-riscv@lists.infradead.org
Cc: Hongtan Zhang <zhanght@std.uestc.edu.cn>,
	Anup Patel <anup@brainfault.org>,
	Atish Patra <atish.patra@linux.dev>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	kvm@vger.kernel.org,
	linux-riscv@lists.infradead.org
Subject: [RFC PATCH] RISC-V: KVM: Reuse the leaf table in masked G-stage write protection
Date: Mon, 30 Nov 2026 22:22:42 +0800
Message-ID: <20261130142243.36831-1-zhanght@std.uestc.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:BbQMCkCWmv22hg1raR9pAg--.24769S2
X-Coremail-Antispam: 1UD129KBjvJXoWxCFWDKw4ktrW3uw4UCF1Utrb_yoW5tFyDpr
	Wq9FyYkrZ3Xws5G3s7trW8Zr9I9rs3JanxJryDGF1Du3s8Xr9avFn7W3WjvFZ8JFn3Ja4j
	vr43Ar1UAr4jqaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9m14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26r4j6ryUM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j
	6F4UM28EF7xvwVC2z280aVAFwI0_Cr1j6rxdM28EF7xvwVC2z280aVCY1x0267AKxVW0oV
	Cq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0
	I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r
	4UM4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8vx2IErcIFxwACI402YVCY1x02628v
	n2kIc2xKxwCY1x0262kKe7AKxVWUtVW8ZwCY02Avz4vEYxyl42xK82IYc2Ij64vIr41l4I
	8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AK
	xVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcV
	AFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8I
	cIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r
	1j6r4UYxBIdaVFxhVjvjDU0xZFpf9x0JUeKZXUUUUU=
X-CM-SenderInfo: asqsljqsrqijitv6233goxv2lwfovvfxof0/1tbiAQURAmr3J9ed6AABsO

Masked write protection already skips clear bits in the dirty bitmap.
It still walks from the G-stage root for each selected base page,
even when several pages share a level-0 table.

Reuse the last level-0 PTE to find subsequent selected entries in the
same table. Check each selected entry for a leaf and restart the walk
when the GFN falls outside the cached table. The anchor is local to
one write-protection call under the MMU lock. For a single-bit mask,
do one lookup without entering the reuse loop. Preserve the existing
address alignment when write-protecting a huge leaf.

Tested with RISC-V QEMU TCG (virt, rv64 with H, 4 outer vCPUs, 2 GiB)
against Linux v7.4-rc5 (fe6ff8d5d675c). A one-vCPU KVM selftest used
64 pre-populated 2 MiB mappings with eager splitting enabled. It
cleared the initially set bitmap, let the guest dirty evenly spaced
pages in each word, then timed the next KVM_CLEAR_DIRTY_LOG. Each
value is the median of 10 samples per image and bitmap density.

  Bits per 64-bit word  Control (ms)  Patched (ms)  Time change
                    1        0.2647        0.2506        -5.3%
                    2        0.3266        0.2940       -10.0%
                    4        0.4398        0.3489       -20.7%
                    8        0.6762        0.4952       -26.8%
                   16        1.1766        0.6381       -45.8%
                   32        2.1394        1.0542       -50.7%
                   64        3.9704        1.7569       -55.7%

A separate run with boot order reversed reproduced the gains at 8
and 64 bits per word. The small single-bit difference changed sign
between runs. These measurements cover the clear ioctl under QEMU
TCG.

Both builds passed the exact bitmap checks after guest writes, after
clearing, and after rewriting the same pages. Both also passed a
test with an unaligned memslot whose bitmap word straddles two
level-0 tables. The final candidate passed the partial clear test
across a hugepage boundary.

Link: https://github.com/torvalds/linux/commit/1b5ea65ffde73fc74499ae22b3ea87d0dbf87fb6
Signed-off-by: Hongtan Zhang <zhanght@std.uestc.edu.cn>
---
diff --git a/arch/riscv/kvm/gstage.c b/arch/riscv/kvm/gstage.c
--- a/arch/riscv/kvm/gstage.c
+++ b/arch/riscv/kvm/gstage.c
@@ -530,6 +530,8 @@
 bool kvm_riscv_gstage_wp_pt_masked(struct kvm_gstage *gstage, gfn_t base_gfn,
 				   unsigned long mask)
 {
+	gfn_t leaf_anchor_gfn = 0;
+	pte_t *leaf_anchor = NULL;
 	unsigned long page_size;
 	bool flush = false;
 	bool found_leaf;
@@ -538,10 +540,44 @@
 	gpa_t addr = 0;
 	int ret;
 
+	/* A one-bit mask has no subsequent lookup to reuse. */
+	if (mask && !(mask & (mask - 1))) {
+		gpa_t gpa = (base_gfn + __ffs(mask)) << PAGE_SHIFT;
+		unsigned long leaf_size;
+		pte_t *entry;
+		u32 level;
+
+		if (!kvm_riscv_gstage_get_leaf(gstage, gpa, &entry, &level))
+			return false;
+		if (level) {
+			if (gstage_level_to_page_size(gstage, level, &leaf_size))
+				return false;
+			gpa = ALIGN_DOWN(gpa, leaf_size);
+		}
+		return kvm_riscv_gstage_op_pte(gstage, gpa, entry, level,
+					     GSTAGE_OP_WP);
+	}
+
 	while (mask) {
 		addr = (base_gfn + __ffs(mask)) << PAGE_SHIFT;
 
-		found_leaf = kvm_riscv_gstage_get_leaf(gstage, addr, &ptep, &ptep_level);
+		{
+			gfn_t gfn = addr >> PAGE_SHIFT;
+
+			if (leaf_anchor && gfn / PTRS_PER_PTE ==
+					   leaf_anchor_gfn / PTRS_PER_PTE) {
+				ptep = leaf_anchor + (gfn - leaf_anchor_gfn);
+				ptep_level = 0;
+				found_leaf = gstage_pte_leaf(ptep);
+			} else {
+				found_leaf = kvm_riscv_gstage_get_leaf(gstage, addr,
+								      &ptep, &ptep_level);
+				if (found_leaf && !ptep_level) {
+					leaf_anchor = ptep;
+					leaf_anchor_gfn = gfn;
+				}
+			}
+		}
 		ret = gstage_level_to_page_size(gstage, ptep_level, &page_size);
 		if (ret)
 			break;

