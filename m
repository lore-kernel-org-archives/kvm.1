Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796632084;
	b=n1tAoa6aVl977cfKsnGrVLrdFB1Ph0pB564HXGCOgDml0rgji6tJ6DSJDFfY3drreYyG
	 4zvGLnpIAmheSlrp5JLTyo8XmKHsMZzLYW7jeBNxtUPd2qASgHWeYKD464ZtX5Rbqa+Sg
	 89HK+IR/4oujmXO4ItT9G8BxaObN8acib9AGN45K0NJal/WuUULHtjvhV8qBzdJFi3I3R
	 HS1miUvZtu/JO4NlvY6hLN0EbivDk6ruSiQznD/mwWzd7Up2yHdqdqR26TdohYfDL4kIO
	 hsT3ToUEiB+Q1iweFeFZlfUeBTX0m2PmGcuI4Okbw9b7xrR8BnAqCcrKaiGczZSzlYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632084;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-Reinject:X-QCInternal:X-QCInternal:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=EQy/j/1QARNIX5E+rFS03GawJ+S6Kpjc55JoDhflvzo=;
	b=ojJPXRkc2mhjglvwKlV7kxHYBzBtP+qzYccS7gAaCxLbZCoanLe7hcwVlMNFEgjdHQar
	 eixq3diWAgu/kn2iNV7yDmD9K9U4FcWri2yx7z/8tin1aa0rF8k06O7pTO3Jab/k0QOK5
	 EPi+wsNhRLQpUd5mS/0peRBjHigxe7zVyUWn43uQgItBgtyMpWLMZX5WpCLDFmeCCaN26
	 XLnAYrM7I/CkhJXm60lal5AmPdpY55d8XVba6hBWkgbPMvyl/dvSqsPthGh+wxMWopNPG
	 jccyXjJJpG33JJi+K5y8BtwI1n6z49G+R2QWxpeTk8RDH9umxPH1EiAsXDGGqqQ7eww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZOVz2iaV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8379606A31F;
	Mon,  7 Dec 2026 08:28:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8379606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZOVz2iaV
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76k2bE904351;
	Mon, 7 Dec 2026 08:27:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=EQy/j/1QARN
	IX5E+rFS03GawJ+S6Kpjc55JoDhflvzo=; b=ZOVz2iaVW+fu109cnY3S5DbTj4x
	9kjNnW070yGc7gEDSwiw0QUbZ7y/oAzCSDqQFjxpiHeq2BECtiL6TO9lSfmShzwF
	OuEWWCxfgnQ04uH00a+2x5UYgtTR0lRkHhbsdP7mf4NwTGGOfuJVw1qIqnsSyKIO
	DXoWIQGW1vH3V1aFeyrAD66RMQWF5dOWXzby+6cPWt5azETenusuC9L9Et19MRqA
	YCBmmZpjaiPAClnyHSqqJVOdZOLdipy745DWU/r40ulYXTcQCSVjjr6Me3i+i0KW
	sbZZbr+zfr2grp7QESmUzLWO8p9HJikqxUZReD1Qt5stehf8fG+1k/CZ5OQ==
Received: from apblrppmta01.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnvxj6v-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 08:27:44 +0000 (GMT)
Received: from pps.filterd (apblrppmta01.qualcomm.com [127.0.0.1])
	by APBLRPPMTA01.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B78RetN3193742;
	Mon, 7 Dec 2026 08:27:40 GMT
Received: from hu-devc-blr-u24-a.qualcomm.com (hu-anuppate-blr.qualcomm.com [10.131.36.165])
	by APBLRPPMTA01.qualcomm.com (PPS) with ESMTPS id 6B78Remf3193731
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 08:27:40 +0000 (GMT)
Received: by hu-devc-blr-u24-a.qualcomm.com (Postfix, from userid 486687)
	id 9E6F421098; Mon,  7 Dec 2026 13:57:40 +0530 (+0530)
From: Anup Patel <anup.patel@oss.qualcomm.com>
To: Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>,
        Atish Patra <atish.patra@linux.dev>,
        Andrew Jones <andrew.jones@linux.dev>
Cc: Paolo Bonzini <pbonzini@redhat.com>, Anup Patel <anup@brainfault.org>,
        kvm@vger.kernel.org, kvm-riscv@lists.infradead.org,
        linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
        Anup Patel <anup.patel@oss.qualcomm.com>,
        Clement Leger <clement.leger@linux.dev>, Can Qi <qican5708@163.com>
Subject: [PATCH v2 2/2] RISC-V: KVM: Use cond_resched_rwlock_write() in kvm_riscv_gstage_unmap_all()
Date: Mon,  7 Dec 2026 13:57:40 +0530
Message-ID: <20261207082740.2588686-2-anup.patel@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207082740.2588686-1-anup.patel@oss.qualcomm.com>
References: <20261207082740.2588686-1-anup.patel@oss.qualcomm.com>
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
X-Proofpoint-GUID: kTFv1fZdnqqGDj4J7zdQSgY8KQXixW75
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyMyBTYWx0ZWRfX18Qf9zMiwQck
 A8swQWqhllpuvFIBTRx16/MkAp9/h4KILSwe/eqeJgNbAgLBLAe8L6s/qBpUYWekLhzFU+/qw02
 gFDlAXxxtI4Bo5Rr7wK79fJsD9MmrihJ5LEFAMZpJKZlRxILK43p1ypRYYBrAT1JLgdFN+gd/Sz
 ydXAL7QKEcoIi530WovDv1fvz9nO7R1nK7glMtwzFZrOJbVKakUTjNqeZQDBn1iF/WfAhACBHnb
 Y028ckk9yHMxxAagHEoIwvibrWW0VdB3MegR4KiPe++JZybmQW8yEMlR2gtfimom7z1gyVLNdkr
 bB/qN7BDdkl7eLl59XZ+xVYR/n639pjTCj7KgHUUQEKK1oahuuWxyRroh+hKaWvcvLEkcnjhuUb
 FQjipbaJ0+slt5L6+6OX7raT5mhrAz/GyDvwsCVZAiLl7tmS1AsFmTeMFMrf8Yq6LoPUPEwL/Cf
 /Qahc3k1NU90K7UFBqg==
X-Authority-Analysis: v=2.4 cv=N5e8hG9B c=1 sm=1 tr=0 ts=6b166e00 cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=Byx-y9mGAAAA:8 a=EUspDBNiAAAA:8
 a=eLoBeGJmMObOw-sA1WEA:9
X-Proofpoint-ORIG-GUID: kTFv1fZdnqqGDj4J7zdQSgY8KQXixW75
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyMyBTYWx0ZWRfX9n8gPSrRY00t
 XnpSr/ohCAB12ftQcdlFIoLx8YZcfPhHye1LZgO12t3RTiBG6AulFkkIfJD96UZhaKvquLJL9ZG
 s/hamkneFcD4Bk5Wtcfbw117OP3IghY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1011
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070023

The kvm_riscv_gstage_unmap_all() may take longer time when clearing a
large G-stage page table so allow kvm_riscv_gstage_unmap_all() to drop
mmu_lock and yield (just like kvm_riscv_gstage_unmap_range()).

Fixes: e9bf49bbc422 ("RISC-V: KVM: Fix G-stage page table memory leak on VM destroy")
Reviewed-by: Clement Leger <clement.leger@linux.dev>
Co-developed-by: Can Qi <qican5708@163.com>
Signed-off-by: Can Qi <qican5708@163.com>
Signed-off-by: Anup Patel <anup.patel@oss.qualcomm.com>
---
Changes since v1:
 - Address sashiko's comment by doing call_rcu() in
   kvm_riscv_mmu_free_pgd() with MMU write lock held.
 - Address sachiko's comment by adding yield to
   kvm_riscv_gstage_unmap_all().
---
 arch/riscv/include/asm/kvm_gstage.h |  4 +++-
 arch/riscv/kvm/gstage.c             | 18 ++++++++++++++++--
 arch/riscv/kvm/mmu.c                | 11 ++++-------
 3 files changed, 23 insertions(+), 10 deletions(-)

diff --git a/arch/riscv/include/asm/kvm_gstage.h b/arch/riscv/include/asm/kvm_gstage.h
index 9a20bd795159..aa21c1f9ef9c 100644
--- a/arch/riscv/include/asm/kvm_gstage.h
+++ b/arch/riscv/include/asm/kvm_gstage.h
@@ -16,6 +16,7 @@ struct kvm_gstage {
 	unsigned long vmid;
 	pgd_t *pgd;
 	unsigned long pgd_levels;
+	void (*flush_tlbs)(struct kvm *kvm);
 	void (*flush_tlbs_range)(struct kvm *kvm, gfn_t gfn, u64 nr_pages);
 	void (*yield)(struct kvm *kvm);
 };
@@ -85,7 +86,7 @@ bool kvm_riscv_gstage_op_pte(struct kvm_gstage *gstage, gpa_t addr,
 bool kvm_riscv_gstage_unmap_range(struct kvm_gstage *gstage,
 				  gpa_t start, gpa_t size, bool may_block);
 
-bool kvm_riscv_gstage_unmap_all(struct kvm_gstage *gstage);
+bool kvm_riscv_gstage_unmap_all(struct kvm_gstage *gstage, bool may_block);
 
 bool kvm_riscv_gstage_wp_range(struct kvm_gstage *gstage, gpa_t start, gpa_t end);
 bool kvm_riscv_gstage_age_range(struct kvm_gstage *gstage, gpa_t start,
@@ -120,6 +121,7 @@ static inline void kvm_riscv_gstage_init(struct kvm_gstage *gstage, struct kvm *
 	gstage->vmid = READ_ONCE(kvm->arch.vmid.vmid);
 	gstage->pgd = READ_ONCE(kvm->arch.pgd);
 	gstage->pgd_levels = kvm->arch.pgd_levels;
+	gstage->flush_tlbs = NULL;
 	gstage->flush_tlbs_range = NULL;
 	gstage->yield = NULL;
 }
diff --git a/arch/riscv/kvm/gstage.c b/arch/riscv/kvm/gstage.c
index c9641cf5d62e..8aba426a3290 100644
--- a/arch/riscv/kvm/gstage.c
+++ b/arch/riscv/kvm/gstage.c
@@ -507,7 +507,7 @@ bool kvm_riscv_gstage_unmap_range(struct kvm_gstage *gstage,
  * kvm_riscv_gstage_unmap_range() only clears leaf PTEs and leaves the
  * page tables in place, so it cannot be used to tear down a G-stage.
  */
-bool kvm_riscv_gstage_unmap_all(struct kvm_gstage *gstage)
+bool kvm_riscv_gstage_unmap_all(struct kvm_gstage *gstage, bool may_block)
 {
 	u32 level = gstage->pgd_levels - 1;
 	pte_t *pgd = (pte_t *)gstage->pgd;
@@ -517,9 +517,23 @@ bool kvm_riscv_gstage_unmap_all(struct kvm_gstage *gstage)
 	if (gstage_level_to_page_size(gstage, level, &page_size))
 		return false;
 
-	for (i = 0; i < kvm_riscv_gstage_pgd_size / sizeof(pte_t); i++)
+	for (i = 0; i < kvm_riscv_gstage_pgd_size / sizeof(pte_t); i++) {
 		flush |= kvm_riscv_gstage_op_pte(gstage, i * page_size, &pgd[i],
 						 level, GSTAGE_OP_CLEAR);
+		if (gstage->flush_tlbs && gstage->yield && may_block &&
+		    (need_resched() || rwlock_needbreak(&gstage->kvm->mmu_lock))) {
+			if (flush) {
+				gstage->flush_tlbs(gstage->kvm);
+				flush = false;
+			}
+			gstage->yield(gstage->kvm);
+		}
+	}
+
+	if (flush && gstage->flush_tlbs) {
+		gstage->flush_tlbs(gstage->kvm);
+		flush = false;
+	}
 
 	return flush;
 }
diff --git a/arch/riscv/kvm/mmu.c b/arch/riscv/kvm/mmu.c
index 1f86f80dac9b..67817d8903aa 100644
--- a/arch/riscv/kvm/mmu.c
+++ b/arch/riscv/kvm/mmu.c
@@ -832,12 +832,13 @@ void kvm_riscv_mmu_free_pgd(struct kvm *kvm)
 {
 	struct kvm_gstage gstage;
 	void *pgd = NULL;
-	bool flush = false;
 
 	write_lock(&kvm->mmu_lock);
 	if (kvm->arch.pgd) {
 		kvm_riscv_gstage_init(&gstage, kvm);
-		flush = kvm_riscv_gstage_unmap_all(&gstage);
+		gstage.flush_tlbs = kvm_flush_remote_tlbs;
+		gstage.yield = riscv_mmu_resched_rwlock_write;
+		kvm_riscv_gstage_unmap_all(&gstage, true);
 		pgd = READ_ONCE(kvm->arch.pgd);
 		/*
 		 * Keep pgd_levels unchanged for lockless walkers that already
@@ -846,13 +847,9 @@ void kvm_riscv_mmu_free_pgd(struct kvm *kvm)
 		WRITE_ONCE(kvm->arch.pgd, NULL);
 		kvm->arch.pgd_phys = 0;
 	}
-	write_unlock(&kvm->mmu_lock);
-
-	if (flush)
-		kvm_flush_remote_tlbs(kvm);
-
 	if (pgd)
 		call_rcu(&virt_to_page(pgd)->rcu_head, kvm_riscv_mmu_free_pgd_rcu);
+	write_unlock(&kvm->mmu_lock);
 }
 
 void kvm_riscv_mmu_update_hgatp(struct kvm_vcpu *vcpu)
-- 
2.43.0

