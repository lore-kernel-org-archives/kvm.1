Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645645;
	b=iSEArKOTCZUAaIgLXKyZDCCYyG2jHt9SkafLkeVy7217m7sjrygCyWMGJihxkloXuP3b
	 c6NXVqMABCfSk1AbPoQiLtKHJQDZvOcabLs5UhgQOPmUTZhjXrv0LeWcT0zf5JFyzKJOP
	 skFPt/Q49YUbMwMjzFAHuYgJqSmNxBPtCfexbH99Ig/Exqv5/4uPW9U2n7UqFcocAMaa3
	 Z/w/OFIFp+WUvqdcoHj8LW/MPd3mLKJer34cT6HDjGnTcVry0cVgdNuidtyJW7rU0U0Z3
	 HySijENdsRIO3bNvJfsi2MFeIufqn+WvRN82b6wVXZyAxlKcL2gLIj+bTKUZMxQFyCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645645;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Reinject:X-QCInternal:
	 X-QCInternal:X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=YRO9ISwzRzaMVtaezhH5Ua5sCn6faZTkt+l137wiXLI=;
	b=g7mMihfoDz811uQzBQd9BwFGfHTBayarvohLex6vK5L8meJIMRmE3+5t6frDuoMR6HgO
	 zUYUroHUuEDfOj+ZVyodjJC1WydNDKb/C/kGz1DK1B4EUGNBQaPKTkLadvxpzbPQWich2
	 qg5OUcPWY+CWx8bm3QPunnCQu1r57a4KIjh8mZ2OgCqJ8laNqH47cVgY4qsTJ41VQpcO7
	 4XepToLJD6Wb+dgNzDeBsZ9FExq29+qm5csM3xpmtKPfdCnwy6WKVGsY3WZmns2m0/OSv
	 a9yqG4jbphSlJpWIYu3uHuz/dlt3fNzCYN7L4ASY1MXbrOMKWUky+DXdcyIqfM3Nbpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="d+epjR/U";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8CB0606A31D;
	Mon,  7 Dec 2026 12:14:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8CB0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d+epjR/U
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7APr4E069573;
	Mon, 7 Dec 2026 12:13:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=YRO9ISwzRzaMVtaezhH5Ua5sCn6faZTkt+l
	137wiXLI=; b=d+epjR/UOlzFbKE2IC9IcSdqDrRD/R/qkT6If3OOXcKUJQpbwWU
	ZYXNGnU1bkPUDJRB5EaBD2sFKkoBSTU/k/Sis2vO+8zv9ou/TU6CyKOxLtOpvGio
	OGVq99kD/QlUCO40LI0XnFFwaLqjyFnKfN1guSMFDmI1WuhxdAC1uia3JdAz9/Dh
	Mt2Z4smaOjfU/UwPdhF3jITMXwoPTBErL6bqTqAiKqqRl5nqXBq01eDl+DM59nEU
	kk+kjPPk1Qm8RuvPM7QK6wJ1CR6I+xkNArExq5e0a8kRl/1FYKC7JP3/UYhDVZn5
	LB3QGACtXmPniTzGjCdHqknp0Pe9ccLA0eQ==
Received: from apblrppmta02.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdst8gra8-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 12:13:47 +0000 (GMT)
Received: from pps.filterd (apblrppmta02.qualcomm.com [127.0.0.1])
	by APBLRPPMTA02.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7CAHgU872037;
	Mon, 7 Dec 2026 12:10:17 GMT
Received: from hu-devc-blr-u24-a.qualcomm.com (hu-anuppate-blr.qualcomm.com [10.131.36.165])
	by APBLRPPMTA02.qualcomm.com (PPS) with ESMTPS id 6B7CAH5p872015
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 12:10:17 +0000 (GMT)
Received: by hu-devc-blr-u24-a.qualcomm.com (Postfix, from userid 486687)
	id 7D765248EE; Mon,  7 Dec 2026 17:40:17 +0530 (+0530)
From: Anup Patel <anup.patel@oss.qualcomm.com>
To: Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>,
        Atish Patra <atish.patra@linux.dev>,
        Andrew Jones <andrew.jones@linux.dev>
Cc: Paolo Bonzini <pbonzini@redhat.com>, Anup Patel <anup@brainfault.org>,
        kvm@vger.kernel.org, kvm-riscv@lists.infradead.org,
        linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
        Kyle Zeng <kylebot@openai.com>, stable@vger.kernel.org,
        Clement Leger <clement.leger@linux.dev>,
        Sean Christopherson <seanjc@google.com>,
        Anup Patel <anup.patel@oss.qualcomm.com>
Subject: [PATCH v3 1/2] RISC-V: KVM: Flush TLBs before dropping mmu_lock when yielding
Date: Mon,  7 Dec 2026 17:40:16 +0530
Message-ID: <20261207121017.2781650-1-anup.patel@oss.qualcomm.com>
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
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzOCBTYWx0ZWRfX5C2PSRBnPIA4
 L9McXvCX/fWFk++dHLCITKevsqdXhOC2bsBdYQjYFe2rpRE9HJ7wFk9R4UzBciiMqT/8OYVyjM6
 6qFdY/R9rRCEq03ycK7oatvu9Zco188=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzOCBTYWx0ZWRfX9vC1SyEsV+rC
 BJ9Y42945PF4NFNv9B/xyLSYMClkFVztrx0GIrsrz6oEswEeg7RCF+1y6g8TLtGq/nmE3PdYDtn
 9OKagNW2UlaFhzz2A+np1A5stA2zuLkpYNNS0DroL40opO53ZXiJhZSsdXs7QIOfAgrcOzalt5j
 7/+poeEoiPiPyGqUNzM3DLtbnakmCyUqxy9URZCipwsHwnWDfXyKi9dwqjEr91wAQ59AsH5ncSa
 ITX9ZB8QkOJiIVE+18FSC2FIbbHmIBzdv/YZ6ZQC0/btAhdScY8fUwkzDHkO2Xn9vItT//9uS8M
 vgPIaMySPrXmAn6WZZH1dZbaIM7yZggfxEcqzcZ2y/w75rteh3BldmetdhRFdMLcZhccRb4LzSe
 XkGXFm7pMe30nOyrSbrJtgBY35P7GkM+Qo+lcPB1bF37zv3EkaD9r/8vPivmy2dSUzKOvtiL2F5
 8mFDf65Z33WUaY9clig==
X-Proofpoint-GUID: w7NeqcAvidrlMYXpRCcIS4i-9Hm6Y-v2
X-Authority-Analysis: v=2.4 cv=Mt/HeGae c=1 sm=1 tr=0 ts=6b16a2fc cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=LG5T7v2SAAAA:8 a=VwQbUJbxAAAA:8 a=1XWaLZrsAAAA:8
 a=EUspDBNiAAAA:8 a=mCXxOTYbY-VTo37shZAA:9
X-Proofpoint-ORIG-GUID: w7NeqcAvidrlMYXpRCcIS4i-9Hm6Y-v2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 bulkscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070038

From: Kyle Zeng <kylebot@openai.com>

When unmapping a GPA range, flush TLBs for the processed GPA range *before*
dropping mmu_lock. The ENTIRE point of holding mmu_lock is to ensure other
MMU operations will either see the present stage-2 PTEs, or can rely on any
references to the old PTEs being fully zapped.

E.g. if a MMU notifier invalidation event runs while the zapping task
has dropped mmu_lock and yielded, then the MMU notifier task observe
the missing PTE and return without issuing its own TLB flush, resulting
in a use-after-free (if the to-be-invalidated page was freed or moved).

Fixes: 60aa6734f542 ("RISC-V: KVM: Batch stage-2 TLB flushes")
Cc: stable@vger.kernel.org
Reviewed-by: Clement Leger <clement.leger@linux.dev>
Signed-off-by: Kyle Zeng <kylebot@openai.com>
[sean: rewrite changelog and drop the comment]
Signed-off-by: Sean Christopherson <seanjc@google.com>
[anup: updated kvm_riscv_mmu_iounmap()]
Signed-off-by: Anup Patel <anup.patel@oss.qualcomm.com>
---
Changes since v2:
 - No change.
Changes since v1:
 - Address sashiko's comment about TLB re-flushes by further extending
   kvm_riscv_gstage_unmap_range() and struct kvm_gstage to directly.
---
 arch/riscv/include/asm/kvm_gstage.h |  4 ++++
 arch/riscv/kvm/gstage.c             | 21 +++++++++++++++---
 arch/riscv/kvm/mmu.c                | 34 ++++++++++++++---------------
 3 files changed, 38 insertions(+), 21 deletions(-)

diff --git a/arch/riscv/include/asm/kvm_gstage.h b/arch/riscv/include/asm/kvm_gstage.h
index bff1c3812188..9a20bd795159 100644
--- a/arch/riscv/include/asm/kvm_gstage.h
+++ b/arch/riscv/include/asm/kvm_gstage.h
@@ -16,6 +16,8 @@ struct kvm_gstage {
 	unsigned long vmid;
 	pgd_t *pgd;
 	unsigned long pgd_levels;
+	void (*flush_tlbs_range)(struct kvm *kvm, gfn_t gfn, u64 nr_pages);
+	void (*yield)(struct kvm *kvm);
 };
 
 struct kvm_gstage_mapping {
@@ -118,6 +120,8 @@ static inline void kvm_riscv_gstage_init(struct kvm_gstage *gstage, struct kvm *
 	gstage->vmid = READ_ONCE(kvm->arch.vmid.vmid);
 	gstage->pgd = READ_ONCE(kvm->arch.pgd);
 	gstage->pgd_levels = kvm->arch.pgd_levels;
+	gstage->flush_tlbs_range = NULL;
+	gstage->yield = NULL;
 }
 
 #endif
diff --git a/arch/riscv/kvm/gstage.c b/arch/riscv/kvm/gstage.c
index 241f4c19ca18..c9641cf5d62e 100644
--- a/arch/riscv/kvm/gstage.c
+++ b/arch/riscv/kvm/gstage.c
@@ -453,7 +453,7 @@ bool kvm_riscv_gstage_unmap_range(struct kvm_gstage *gstage,
 	u32 ptep_level;
 	bool found_leaf;
 	unsigned long page_size;
-	gpa_t addr = start, end = start + size;
+	gpa_t fstart = start, addr = start, end = start + size;
 	bool flush = false;
 
 	while (addr < end) {
@@ -480,8 +480,23 @@ bool kvm_riscv_gstage_unmap_range(struct kvm_gstage *gstage,
 		 * If the range is too large, release the kvm->mmu_lock
 		 * to prevent starvation and lockup detector warnings.
 		 */
-		if (!(gstage->flags & KVM_GSTAGE_FLAGS_LOCAL) && may_block && addr < end)
-			cond_resched_rwlock_write(&gstage->kvm->mmu_lock);
+		if (gstage->flush_tlbs_range && gstage->yield && may_block &&
+		    addr < end && (need_resched() || rwlock_needbreak(&gstage->kvm->mmu_lock))) {
+			if (flush) {
+				gstage->flush_tlbs_range(gstage->kvm, fstart >> PAGE_SHIFT,
+							 (addr - fstart) >> PAGE_SHIFT);
+				fstart = addr;
+				flush = false;
+			}
+			gstage->yield(gstage->kvm);
+		}
+	}
+
+	if (flush && gstage->flush_tlbs_range) {
+		gstage->flush_tlbs_range(gstage->kvm, fstart >> PAGE_SHIFT,
+					 (addr - fstart) >> PAGE_SHIFT);
+		fstart = addr;
+		flush = false;
 	}
 
 	return flush;
diff --git a/arch/riscv/kvm/mmu.c b/arch/riscv/kvm/mmu.c
index e92d564f9c77..1f86f80dac9b 100644
--- a/arch/riscv/kvm/mmu.c
+++ b/arch/riscv/kvm/mmu.c
@@ -85,20 +85,22 @@ int kvm_riscv_mmu_ioremap(struct kvm *kvm, gpa_t gpa, phys_addr_t hpa,
 	return ret;
 }
 
+static void riscv_mmu_resched_rwlock_write(struct kvm *kvm)
+{
+	cond_resched_rwlock_write(&kvm->mmu_lock);
+}
+
 void kvm_riscv_mmu_iounmap(struct kvm *kvm, gpa_t gpa, unsigned long size)
 {
 	struct kvm_gstage gstage;
-	bool flush;
 
 	kvm_riscv_gstage_init(&gstage, kvm);
+	gstage.flush_tlbs_range = kvm_flush_remote_tlbs_range;
+	gstage.yield = riscv_mmu_resched_rwlock_write;
 
 	write_lock(&kvm->mmu_lock);
-	flush = kvm_riscv_gstage_unmap_range(&gstage, gpa, size, false);
+	kvm_riscv_gstage_unmap_range(&gstage, gpa, size, false);
 	write_unlock(&kvm->mmu_lock);
-
-	if (flush)
-		kvm_flush_remote_tlbs_range(kvm, gpa >> PAGE_SHIFT,
-					    size >> PAGE_SHIFT);
 }
 
 static bool need_topup_split_caches_or_resched(struct kvm *kvm, int count)
@@ -205,16 +207,14 @@ void kvm_arch_flush_shadow_memslot(struct kvm *kvm,
 	gpa_t gpa = slot->base_gfn << PAGE_SHIFT;
 	phys_addr_t size = slot->npages << PAGE_SHIFT;
 	struct kvm_gstage gstage;
-	bool flush;
 
 	kvm_riscv_gstage_init(&gstage, kvm);
+	gstage.flush_tlbs_range = kvm_flush_remote_tlbs_range;
+	gstage.yield = riscv_mmu_resched_rwlock_write;
 
 	write_lock(&kvm->mmu_lock);
-	flush = kvm_riscv_gstage_unmap_range(&gstage, gpa, size, false);
+	kvm_riscv_gstage_unmap_range(&gstage, gpa, size, false);
 	write_unlock(&kvm->mmu_lock);
-	if (flush)
-		kvm_flush_remote_tlbs_range(kvm, gpa >> PAGE_SHIFT,
-					    size >> PAGE_SHIFT);
 }
 
 static void mmu_split_memory_region(struct kvm *kvm, int slot)
@@ -332,7 +332,6 @@ int kvm_arch_prepare_memory_region(struct kvm *kvm,
 bool kvm_unmap_gfn_range(struct kvm *kvm, struct kvm_gfn_range *range)
 {
 	struct kvm_gstage gstage;
-	bool flush;
 
 	if (!kvm->arch.pgd)
 		return false;
@@ -340,12 +339,11 @@ bool kvm_unmap_gfn_range(struct kvm *kvm, struct kvm_gfn_range *range)
 	lockdep_assert_held_write(&kvm->mmu_lock);
 
 	kvm_riscv_gstage_init(&gstage, kvm);
-	flush = kvm_riscv_gstage_unmap_range(&gstage, range->start << PAGE_SHIFT,
-					     (range->end - range->start) << PAGE_SHIFT,
-					     range->may_block);
-	if (flush)
-		kvm_flush_remote_tlbs_range(kvm, range->start,
-					    range->end - range->start);
+	gstage.flush_tlbs_range = kvm_flush_remote_tlbs_range;
+	gstage.yield = riscv_mmu_resched_rwlock_write;
+	kvm_riscv_gstage_unmap_range(&gstage, range->start << PAGE_SHIFT,
+				     (range->end - range->start) << PAGE_SHIFT,
+				     range->may_block);
 	return false;
 }
 
-- 
2.43.0

