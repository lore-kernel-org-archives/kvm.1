Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796563624;
	b=f81Q724eFC8USKt2zEa4SHjEU+jslAC27SVfJvQN5d6hjJT/WsEJRnl53VHtJ8KLVjDX
	 Pegbk11Wc2ShD2zy+D9ekMpWrUHeYzNwET6RJSsfma491mZtqhW7CjBo2E1rP1OM0qmcE
	 mcFqI49l1nSxHA6PdNI7EG5BsQfln01dRgPgtauxNoTybiLshiJ4menAraYv08WK6QRio
	 ON5sBynPc5FQ/fqEMsQHZsp7rAy9rura58knWJjqDWGNkrNXKc1gLAX6L0XTCEFNMP4fC
	 mldEIOnSUpbUZvHFhjtOh1HcyX9poQh3ZPBwxcE2JI46hG6SsMXt+ndsQNW28n2x4UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796563624;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Reinject:X-QCInternal:
	 X-QCInternal:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xJBZTqoOjG4OKzJXZafBpP+qHVmPr/d8hfjNXGREn9E=;
	b=XEno+gGTR464udy1yh0/kUzWjGNvaKcB7OKdR+sV2hSm8BtL0pJBGMrIYlfkpAa+ZYHm
	 ddVGeFNoqkCR+QHPSKMFlT4EYx1CR23eilNPMxDxjWs8I1oP8scctFZ1CZs6/Y7ZwRW6p
	 /3JBs3UdWOoP04wNAFr7Bva/bGj5vEQb853khRwUpU8d6V7S1TnsY07yyBVQLikAEWJhE
	 3LhC8DRznDs51PKG/cTdie2u58u3m4XF30t+fGUFpxDYntX65HpRJmHrpHXBlKhtgVaiR
	 CfbUkjZij0GsfMyYPPeS7doqf0a5BP6pNUS1rER3fxUkewGV7pTth1x49GfIXxg+FSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MzNrlcdq;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34603606A31F;
	Sun,  6 Dec 2026 13:27:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34603606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MzNrlcdq
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6ALTir347196;
	Sun, 6 Dec 2026 13:26:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=xJBZTqoOjG4OKzJXZafBpP+qHVmPr/d8hfj
	NXGREn9E=; b=MzNrlcdqLIkfjQYir2rTVTixOnj32PedcQhHZXssNpar0CgsYLD
	iCVHYqMJv9/kAhd7IsclKFzCK6IA7SlEx4r4hvbRxgdFNqXtqTwNtAEUvZA1+609
	cCIBfYwuzA8CgrMaZFV3M0UC6xFdx2+lLN+AdourTQc14NHPq4RxhQBRAa8kuu58
	qTqgP4bCBeiLtzV6MxEi6FvQ4kvVFqBqeDdRPmXzWnaK+saZG1KsYGTNTFXhXh2R
	W/+hn+r0nmlPGrHwNgstl9rkQ0zkcUx5ZPzbS0bBmejzpTRyEnvFyYTXpLnJzj5b
	AxXkIzcxaMYdDhiBsPgdLHvQ2jVJ8ENThow==
Received: from apblrppmta01.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpc3mj6-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 06 Dec 2026 13:26:48 +0000 (GMT)
Received: from pps.filterd (apblrppmta01.qualcomm.com [127.0.0.1])
	by APBLRPPMTA01.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6DQjHs1703824;
	Sun, 6 Dec 2026 13:26:45 GMT
Received: from hu-devc-blr-u24-a.qualcomm.com (hu-anuppate-blr.qualcomm.com [10.131.36.165])
	by APBLRPPMTA01.qualcomm.com (PPS) with ESMTPS id 6B6DQjIt1703818
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 06 Dec 2026 13:26:45 +0000 (GMT)
Received: by hu-devc-blr-u24-a.qualcomm.com (Postfix, from userid 486687)
	id 1041D248CE; Sun,  6 Dec 2026 18:56:45 +0530 (+0530)
From: Anup Patel <anup.patel@oss.qualcomm.com>
To: Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>,
        Atish Patra <atish.patra@linux.dev>,
        Andrew Jones <andrew.jones@linux.dev>
Cc: Paolo Bonzini <pbonzini@redhat.com>, Anup Patel <anup@brainfault.org>,
        kvm@vger.kernel.org, kvm-riscv@lists.infradead.org,
        linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
        Kyle Zeng <kylebot@openai.com>, stable@vger.kernel.org,
        Sean Christopherson <seanjc@google.com>,
        Anup Patel <anup.patel@oss.qualcomm.com>
Subject: [PATCH 1/2] RISC-V: KVM: Flush TLBs before dropping mmu_lock when yielding
Date: Sun,  6 Dec 2026 18:56:16 +0530
Message-ID: <20261206132617.1644596-1-anup.patel@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDA0MSBTYWx0ZWRfXwNf9idwY/5i1
 EBDRs3RC1KTBiixSRdZ9dcuU8RmbEKPaTBQtfRwi5MEre4AZCBymthWUq0piA3JH8Ry+ASoPR2U
 /Zz/JZUMeLBw8d+bnw7cWbWy7cepsO4=
X-Proofpoint-ORIG-GUID: vKOzmjdpidibEnnqh2TBQevUjVx0zCBi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDA0MSBTYWx0ZWRfX7QPgH4K2eC28
 dcx03wOYBEyRpZCchbuptkrSwKXu5uI+LYij5pLHQGSD4Xj4k93qiQoO8xvJPJozNiJx1kg8T24
 U3C7UMbcKdw7XtH3vTVZGt909kGxb8WRl+Ns9AXcsnurdBhkCOyQRL+bJH+Q3Vj16B00Fd+AcJD
 rCifmdkmTC/EL2L0ptQWnPX2gnkXXrTtA9kLrS6DKBGOtrh0vE6yc/YlEjru0YTa43ssFeqKkv4
 Gli2wecKmeYFVHiB9igu7XOvVUByl6PVxPksElvH53uOWR9LYC7Ugui15bTwIKTgq1prTdJj8lT
 ZRjwpptyL1hUHDACK6WC5gALttttQihTWAmSmfuzInvMUgIi0fpCfCrJ+5Mqa+a3qmmVjkKZkdo
 HTEuX4Q+y9lPHiG89sGVWvny7hH+/9dzJhrxxkcG1FCRC4fyad9fzhQjZjsGQE2QGW8OmsTAkRN
 6srHuQmOPpKoBGBDcSQ==
X-Proofpoint-GUID: vKOzmjdpidibEnnqh2TBQevUjVx0zCBi
X-Authority-Analysis: v=2.4 cv=BI8mP1QG c=1 sm=1 tr=0 ts=6b156298 cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=LG5T7v2SAAAA:8 a=VwQbUJbxAAAA:8 a=1XWaLZrsAAAA:8
 a=EUspDBNiAAAA:8 a=rQTk-zmjUJhGw42WgNsA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1011 phishscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060041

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
Signed-off-by: Kyle Zeng <kylebot@openai.com>
[sean: rewrite changelog and drop the comment]
Signed-off-by: Sean Christopherson <seanjc@google.com>
[anup: updated kvm_riscv_mmu_iounmap()]
Signed-off-by: Anup Patel <anup.patel@oss.qualcomm.com>
---
 arch/riscv/kvm/gstage.c | 9 ++++++++-
 arch/riscv/kvm/mmu.c    | 5 ++---
 2 files changed, 10 insertions(+), 4 deletions(-)

diff --git a/arch/riscv/kvm/gstage.c b/arch/riscv/kvm/gstage.c
index 241f4c19ca18..8e011fe74977 100644
--- a/arch/riscv/kvm/gstage.c
+++ b/arch/riscv/kvm/gstage.c
@@ -480,8 +480,15 @@ bool kvm_riscv_gstage_unmap_range(struct kvm_gstage *gstage,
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
index e92d564f9c77..aa42876ce487 100644
--- a/arch/riscv/kvm/mmu.c
+++ b/arch/riscv/kvm/mmu.c
@@ -94,11 +94,10 @@ void kvm_riscv_mmu_iounmap(struct kvm *kvm, gpa_t gpa, unsigned long size)
 
 	write_lock(&kvm->mmu_lock);
 	flush = kvm_riscv_gstage_unmap_range(&gstage, gpa, size, false);
-	write_unlock(&kvm->mmu_lock);
-
 	if (flush)
 		kvm_flush_remote_tlbs_range(kvm, gpa >> PAGE_SHIFT,
 					    size >> PAGE_SHIFT);
+	write_unlock(&kvm->mmu_lock);
 }
 
 static bool need_topup_split_caches_or_resched(struct kvm *kvm, int count)
@@ -211,10 +210,10 @@ void kvm_arch_flush_shadow_memslot(struct kvm *kvm,
 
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
2.43.0

