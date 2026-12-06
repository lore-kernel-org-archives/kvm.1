Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796563631;
	b=staUksFsDh2KeoTndwTF0KgyOELKalxbrKxc5xi29cAnp1LCBpumgIZtSP/M3KbUhoCf
	 EpuELC320Vm3Gfj61IGrxYA32arRS2LYUF1Gn6lWVSLP/r7HVNZ+fnw3jDIEs/5vXU50E
	 8OO7oDZ4O1pKdgyOL+fgiQgU2M/OpidjO8baL7v1AugDwTI+lmxtMjT20KqlWJchUt5sk
	 wNkM3W668H8NmQxh95hFC/DKJWE7aY/33+LGl2tC8PfvzaIoeip903K9w+QtnBSIWXxh6
	 FYNg7zbD1yYWtoVKOVnOl9D7+qIeEpveRX2czsEwoops0S/p5HhXiLhAR9n+XilC92Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796563631;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-Reinject:X-QCInternal:X-QCInternal:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6jnpEfuUpR/YUW4jbc5liEhnH7EHR1xXLnlGMlKbrbs=;
	b=dps15Mbh95dd4pPOorbO7sd81q0XhcWoDin2gX2PywOIgq/J71LAePkEUfnHby0FTZ9X
	 DwkxqH0EMUhubtMVe3LXBt9BMpFcFGOp7CLEW3S9SyXnMQkiAavJ1pBRfbCnkxrht2CV2
	 rHXF0o2POBmpXhgI3XMu8vQK1OQn4NU/E7RiCehSZ4/3zRa5obtMXcsUDpZe+TN3rTAl/
	 XcH+MsjBpmVW+c/Qfl+DYyGnUfGfZC5J8yROU0zBCePQQxY2fwKMqFa3+iNtlLaC3cwqG
	 uWsOr6VM7qPN8GoTAFsZnef4fYFRZ4pu4bzhFBc6a4AG45mSlnRHbPJ0xtF0O+oKf5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G0wDznWl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B715606A324;
	Sun,  6 Dec 2026 13:27:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B715606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G0wDznWl
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6AL28F1936964;
	Sun, 6 Dec 2026 13:26:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=6jnpEfuUpR/
	YUW4jbc5liEhnH7EHR1xXLnlGMlKbrbs=; b=G0wDznWl5YHxv1DmfIg3CI8t3TX
	MIlAm2K8/hARVBoLvlx33VX/hA4CJREb77g3pfn/lcpNaAi1DXoE+SXyngoRCxnL
	ecKiWdqpVXVwB/VDXPuOenRJuKQ+afrc1WLArjVrKjNdQUyEGsr05jWG17Q6XkpW
	4EyAPB5jUx+LuHgeMqj+titwE8oKfGVHtyEqrRQpqpy8UbeYBssrHsxhUkVB+fHS
	7IVJsz0PLpVadney7smPgfVnVyGt163MWhEi1zWaFAm+lhrynGSj5yyKV3nehGrc
	9Zl1nMNiBUAA8ysQLTIgddSf+FRFLGk8yd9UmB+1iFJJSAFFUaKpnDtDB1A==
Received: from apblrppmta02.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpr3j9t-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 06 Dec 2026 13:26:48 +0000 (GMT)
Received: from pps.filterd (apblrppmta02.qualcomm.com [127.0.0.1])
	by APBLRPPMTA02.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6DQjZx3257321;
	Sun, 6 Dec 2026 13:26:45 GMT
Received: from hu-devc-blr-u24-a.qualcomm.com (hu-anuppate-blr.qualcomm.com [10.131.36.165])
	by APBLRPPMTA02.qualcomm.com (PPS) with ESMTPS id 6B6DQjNj3257315
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 06 Dec 2026 13:26:45 +0000 (GMT)
Received: by hu-devc-blr-u24-a.qualcomm.com (Postfix, from userid 486687)
	id 127A02168C; Sun,  6 Dec 2026 18:56:45 +0530 (+0530)
From: Anup Patel <anup.patel@oss.qualcomm.com>
To: Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>,
        Atish Patra <atish.patra@linux.dev>,
        Andrew Jones <andrew.jones@linux.dev>
Cc: Paolo Bonzini <pbonzini@redhat.com>, Anup Patel <anup@brainfault.org>,
        kvm@vger.kernel.org, kvm-riscv@lists.infradead.org,
        linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
        Anup Patel <anup.patel@oss.qualcomm.com>, Can Qi <qican5708@163.com>
Subject: [PATCH 2/2] RISC-V: KVM: Use cond_resched_rwlock_write() in kvm_riscv_gstage_unmap_all()
Date: Sun,  6 Dec 2026 18:56:17 +0530
Message-ID: <20261206132617.1644596-2-anup.patel@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261206132617.1644596-1-anup.patel@oss.qualcomm.com>
References: <20261206132617.1644596-1-anup.patel@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: SEqTeOnwfKln1l7kvB3tw4FBMPg2SEf2
X-Authority-Analysis: v=2.4 cv=Aup7T+9P c=1 sm=1 tr=0 ts=6b156298 cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=Byx-y9mGAAAA:8 a=EUspDBNiAAAA:8
 a=hNCGAFdONLS_U2NpIRwA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDA0MSBTYWx0ZWRfX4LMSFfDZ0cd+
 k7tOeavtln6nwCqRV5LN94mCXhWIyLVD2b+XZ+KWwhiCQ10Py1WUSISY43dQFM0C1xoBOddK06/
 lurdNtyQX05rns2BjA9I3CnL5f/I1pTjbfbHoo63sglPv+jwNLPv5hGI41S3j9cBPUUcmv8Igkd
 PnzLikd55yprAa3lwsRbCnhslExBu95SJr398CoeOi02bLiorn6AFOcJx7AdIB0EHkdsbFNLR/V
 U4K8Cnjx7k7JwgwGc7ig0OcVViyZpTRq2HiWalQHh+GwdYiFKgDQB0VZNwYpXs2c1zjIjKfiSGe
 pIBisbmheJzs7RfsrJkKNs1/g84304ZjnGYfY947sVXKmspOc6DS1spZSDV5WH2TQVnJdpE3gXy
 kkyOlfnebz30BytBZVmBo6U+dIFhVCyvuBenVa2iM7SBUz4JYg12zPJd25MKvXFMFOD7EiS4iXr
 bldSY7u4zuPMw1KPSeQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDA0MSBTYWx0ZWRfXy3BF3NcjS0Ca
 dpMv/BnJ24OCmJOVL+kI08BgUyZc00Jf8ktXJkRSZbsX2uTqlb4PUDeRbhaJ8USjxzwzdXQkdCy
 /0Rg9BJ/S2EoXw3eM9WxJ+Zs91z0v3A=
X-Proofpoint-GUID: SEqTeOnwfKln1l7kvB3tw4FBMPg2SEf2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 phishscore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 spamscore=0 bulkscore=0 malwarescore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060041

The kvm_riscv_gstage_unmap_all() may take longer time when clearing a
large G-stage page table so allow kvm_riscv_gstage_unmap_all() to drop
mmu_lock and yield (just like kvm_riscv_gstage_unmap_range()).

Fixes: e9bf49bbc422 ("RISC-V: KVM: Fix G-stage page table memory leak on VM destroy")
Co-developed-by: Can Qi <qican5708@163.com>
Signed-off-by: Can Qi <qican5708@163.com>
Signed-off-by: Anup Patel <anup.patel@oss.qualcomm.com>
---
 arch/riscv/include/asm/kvm_gstage.h |  2 +-
 arch/riscv/kvm/gstage.c             | 13 +++++++++++--
 arch/riscv/kvm/mmu.c                |  5 ++---
 3 files changed, 14 insertions(+), 6 deletions(-)

diff --git a/arch/riscv/include/asm/kvm_gstage.h b/arch/riscv/include/asm/kvm_gstage.h
index bff1c3812188..bbac2628993d 100644
--- a/arch/riscv/include/asm/kvm_gstage.h
+++ b/arch/riscv/include/asm/kvm_gstage.h
@@ -83,7 +83,7 @@ bool kvm_riscv_gstage_op_pte(struct kvm_gstage *gstage, gpa_t addr,
 bool kvm_riscv_gstage_unmap_range(struct kvm_gstage *gstage,
 				  gpa_t start, gpa_t size, bool may_block);
 
-bool kvm_riscv_gstage_unmap_all(struct kvm_gstage *gstage);
+bool kvm_riscv_gstage_unmap_all(struct kvm_gstage *gstage, bool may_block);
 
 bool kvm_riscv_gstage_wp_range(struct kvm_gstage *gstage, gpa_t start, gpa_t end);
 bool kvm_riscv_gstage_age_range(struct kvm_gstage *gstage, gpa_t start,
diff --git a/arch/riscv/kvm/gstage.c b/arch/riscv/kvm/gstage.c
index 8e011fe74977..bdba5e606eca 100644
--- a/arch/riscv/kvm/gstage.c
+++ b/arch/riscv/kvm/gstage.c
@@ -499,7 +499,7 @@ bool kvm_riscv_gstage_unmap_range(struct kvm_gstage *gstage,
  * kvm_riscv_gstage_unmap_range() only clears leaf PTEs and leaves the
  * page tables in place, so it cannot be used to tear down a G-stage.
  */
-bool kvm_riscv_gstage_unmap_all(struct kvm_gstage *gstage)
+bool kvm_riscv_gstage_unmap_all(struct kvm_gstage *gstage, bool may_block)
 {
 	u32 level = gstage->pgd_levels - 1;
 	pte_t *pgd = (pte_t *)gstage->pgd;
@@ -509,9 +509,18 @@ bool kvm_riscv_gstage_unmap_all(struct kvm_gstage *gstage)
 	if (gstage_level_to_page_size(gstage, level, &page_size))
 		return false;
 
-	for (i = 0; i < kvm_riscv_gstage_pgd_size / sizeof(pte_t); i++)
+	for (i = 0; i < kvm_riscv_gstage_pgd_size / sizeof(pte_t); i++) {
 		flush |= kvm_riscv_gstage_op_pte(gstage, i * page_size, &pgd[i],
 						 level, GSTAGE_OP_CLEAR);
+		if (!(gstage->flags & KVM_GSTAGE_FLAGS_LOCAL) && may_block &&
+		    (need_resched() || rwlock_needbreak(&gstage->kvm->mmu_lock))) {
+			if (flush) {
+				kvm_flush_remote_tlbs(gstage->kvm);
+				flush = false;
+			}
+			cond_resched_rwlock_write(&gstage->kvm->mmu_lock);
+		}
+	}
 
 	return flush;
 }
diff --git a/arch/riscv/kvm/mmu.c b/arch/riscv/kvm/mmu.c
index aa42876ce487..899ce33541b8 100644
--- a/arch/riscv/kvm/mmu.c
+++ b/arch/riscv/kvm/mmu.c
@@ -838,7 +838,7 @@ void kvm_riscv_mmu_free_pgd(struct kvm *kvm)
 	write_lock(&kvm->mmu_lock);
 	if (kvm->arch.pgd) {
 		kvm_riscv_gstage_init(&gstage, kvm);
-		flush = kvm_riscv_gstage_unmap_all(&gstage);
+		flush = kvm_riscv_gstage_unmap_all(&gstage, true);
 		pgd = READ_ONCE(kvm->arch.pgd);
 		/*
 		 * Keep pgd_levels unchanged for lockless walkers that already
@@ -847,10 +847,9 @@ void kvm_riscv_mmu_free_pgd(struct kvm *kvm)
 		WRITE_ONCE(kvm->arch.pgd, NULL);
 		kvm->arch.pgd_phys = 0;
 	}
-	write_unlock(&kvm->mmu_lock);
-
 	if (flush)
 		kvm_flush_remote_tlbs(kvm);
+	write_unlock(&kvm->mmu_lock);
 
 	if (pgd)
 		call_rcu(&virt_to_page(pgd)->rcu_head, kvm_riscv_mmu_free_pgd_rcu);
-- 
2.43.0

