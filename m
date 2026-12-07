Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796632076;
	b=mkYPrenGmftjnbGf99eg1xrhOI48BxZWQTJ694U2y0fZKEw45Jj1u/n4HjuvA2ySr38f
	 q/jnm9BPZ5dmJUsswQcbVjIV3DMNBH0dtyZ23LFr5hT2iKIL3LcbGPKtTahSPuB3RM9KK
	 xFzTyEg5bTD6wEs+PdYdl2G8eYMvTfQNz+j1uHJMzSdc1Tt8azO5IELCLJdJRyYilodPI
	 SW0Dib03HlIHTsj5oj2IqWlXJEfhAUwYnPBzbJlTtKsOrjz7c1RmlcudAxWHYwsOpY22q
	 y6uWN+uU/Fj4Mp7hQZxNuMuXCY7dutPX4e53IFpBqB8qgSN0VXo2O+/Dv/X8ne7o6tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632076;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Reinject:X-QCInternal:
	 X-QCInternal:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6MpnV+3xPiz1Hlr/aylmSqt1yi0gIyQkfTvkF5bm9Ns=;
	b=lLK0qkfdm1qj6OetfG1zf8OpXmP25CidW+5LGp+xWZlzmHmd/ITgwTKk+scde7DBiqzt
	 I8Cxa4KXaPQ5XDfStQdwitOCtD7E2HnNG7JXZaHUO+56mv0ODVh7A0snu4CS+x2hyFoZp
	 Ec8VVPyXUTlFu9+7dRkl82dQIiDe0Azj8vL/Qe1nw2rl6bQDxx03o5U5YufCA0k8eqIiE
	 VhwwpybtQR84RP+ZRDTxPLp+7DTZohFODq7rVFb8JyAjHRfU03cqMAvEobOXfwOQmGaZE
	 1Y2l6Kr+07rKYAxpl8qs18dbMOoLbdcGYm2omVgFBZLGEbe7ZKL3cR/8cptZQCFRKhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ReS0mI32;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A820606A31D;
	Mon,  7 Dec 2026 08:27:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A820606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ReS0mI32
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76k5EW3655929;
	Mon, 7 Dec 2026 08:27:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=6MpnV+3xPiz1Hlr/aylmSqt1yi0gIyQkfTv
	kF5bm9Ns=; b=ReS0mI32MYc0/LrCEew6uPT3gNipFhNXEVt7FGWP3k1ngLeV6JA
	sW3lSheGOO4zP7nqRoWj3/l8IS4DMqnyFQdsnMQzTohV6XKjI/640RBpmal6tG67
	sEQ4m7lfOH5Urz1cLXM0Du68B7sJyCSwJwJjFlFSnxOpXA3zFShnaf/ci9/UT0F+
	ox47KvgAtMEhR69LK0jKvpVdeFgRVkgxweO+ORcHtmlwDwehUNbG6YMrnhEfFvon
	nOhEAJb7AmIZ4My212oeHSjChr0bbric73CbmbEgzy1Q5eSU0/wI47Rw44G0XHot
	c9G/y/x7DteFzMjIqbomLis/33Gyh9XZAcg==
Received: from apblrppmta01.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbmwxmxu-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 08:27:44 +0000 (GMT)
Received: from pps.filterd (apblrppmta01.qualcomm.com [127.0.0.1])
	by APBLRPPMTA01.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B78PuSC3191628;
	Mon, 7 Dec 2026 08:27:41 GMT
Received: from hu-devc-blr-u24-a.qualcomm.com (hu-anuppate-blr.qualcomm.com [10.131.36.165])
	by APBLRPPMTA01.qualcomm.com (PPS) with ESMTPS id 6B78ReRq3193730
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 08:27:40 +0000 (GMT)
Received: by hu-devc-blr-u24-a.qualcomm.com (Postfix, from userid 486687)
	id 9C8F0248CE; Mon,  7 Dec 2026 13:57:40 +0530 (+0530)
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
Subject: [PATCH v2 1/2] RISC-V: KVM: Flush TLBs before dropping mmu_lock when yielding
Date: Mon,  7 Dec 2026 13:57:39 +0530
Message-ID: <20261207082740.2588686-1-anup.patel@oss.qualcomm.com>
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
X-Proofpoint-GUID: VbZKGT9PM2BeBgWxTwmWhskqbrBBMDW9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyMyBTYWx0ZWRfX+WxKIeQqMUKD
 yUvqNpOmz5ICY2ufPa0I+vKvOoqTSeHTGJdW7338bZ1iHm9tNN/AxMwfLzU+b7rEkNIidVTdMh/
 N376QaqU3rviuVGullbCuORPnenjvAo=
X-Authority-Analysis: v=2.4 cv=ToJzFzXh c=1 sm=1 tr=0 ts=6b166e00 cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=LG5T7v2SAAAA:8 a=VwQbUJbxAAAA:8 a=1XWaLZrsAAAA:8
 a=EUspDBNiAAAA:8 a=mCXxOTYbY-VTo37shZAA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyMyBTYWx0ZWRfXyQ+PlmfKq/kQ
 XEQexRT4ToVRv/D6NHcxovYO+2TMFq3w5sVE4dTINUaItFm6sgHJrbLYNw1+Ttgxv/kupc1s1gr
 cnKEyBWwt1pmvCPcMeDNAVfX2JhdZmH6Hb1mksfGz00+NojvQMHQ2ptIM6K5YBDim4FoIB2wu+a
 QYTAdO4HiE4NqVHFLirMQOC2MRRNEoHYW6vBo0yRSzVvVjw542j4CdFvPCZEDK6Thbbh5EYHY4B
 O+lnUmOsNih7Fn0E8k4xY6U7TAd0F2VIDgV0SB5JPruXMuAnA0HSUT/0qftYp0a+tjhWuaoJhsz
 RWBDYW7U0LKt1e8ymEN9UI7+Llal6UIzqnqfLOnYUUWaRt0YXa2h1uxhso2Ck51o5xwq6mKZI9F
 RxSdvGyCoqqqprPZuZOrXq5sezIcMD2aonol4dcZK8SIWjIivHL62wM87QFRPR6AJ3bF1XkdJLD
 /ZWXbKOcBNif85qjang==
X-Proofpoint-ORIG-GUID: VbZKGT9PM2BeBgWxTwmWhskqbrBBMDW9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 spamscore=0 suspectscore=0 impostorscore=0
 priorityscore=1501 adultscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070023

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

