Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798809352;
	b=YxKUbt/NQ38qGLNWQ33ZJE5uQUvvd77g80W4z/AejH2ycBLUCG1NrqZH8ggb03fPRbR8
	 9vUTZSSRLRpC3D1OAe8nYicJCCVxU/gfQYx8ocDYYa7ch6EnNhipQliiCdaRxMPtic3PQ
	 VJ67OrqlmY9fFaLnyRIuYnU0IqnAtZ7VZKwGdq45kZlaBDFt9+mICpX5OBTPapTEXMDAi
	 YJ8sg+1C8PK9MysSBX6A9x7lGO6vXgf/rmJdh+qZAgaP38Q5DHAZxjBo+qovhbazyEl1Z
	 Pf97t3Ka52d1w88KGOG2/QGkWcaW34aBs3dwghllyVjEWQGnLr89z5e6OH+Ta9fimKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798809352;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Xmi1Dj6gPxQONOSKlEHXv+OMR+AnCftACR62zdF+lmQ=;
	b=IbIUxX5y1yPrK5Wrk3RXNWi0AlpgCMNeIvmN+21frDsEMTaRiWG9LAgJCIPnEACAuwdk
	 mSnnk6uOxWTa3kb2W2mH0mMZ9xfSQT23LtLOa9Cuf9xCPcmnvIwAhCBgDDFWYPPZ6+kBE
	 M9dX1LLb1aUprexAzKChQsTuV+vYyxSYk2eiOSs9XjwuLkW/VEdcU8v70NPAEdn6UkaRe
	 VgMDvUGka405ZWGf18wrbOz3+b6wa4nzyvKaK3BE2+Sat/ChVMkvfUDoh1QC/ZDWwJvJf
	 MyZ/vldLK03qLSDKw+Rmr//laaBsQFhhc2bBHdwX89Lp7FHhKVPAu+vmqoeQUYAqg2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=J0mUzQq6;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E68B8606A690;
	Fri,  1 Jan 2027 13:15:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E68B8606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=J0mUzQq6
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 701B0X3k2376477;
	Fri, 1 Jan 2027 13:15:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=Xmi1Dj6gPxQONOSKl
	EHXv+OMR+AnCftACR62zdF+lmQ=; b=J0mUzQq6PQqBUVARqxnqe/QVD2q+n6rfK
	RY4V4I/cFMSlaW+qkvRNV+YnINxZnJ4p6I21tIP0m09j88v3STF4ifPBR3SUZYbi
	2hPJrFJ2TASemGYcgWF8n/bZTPPbfsN2we9mVzbS09uodG+JLFhYMdR4oteBSkZk
	H1TI+KLPeaEjlq5ZN7cYfNmKeEKE22W/NB1i3N3A5s1GHEHqcjYy2Ll3/s0X0FWb
	nZabAS3wxkh44b59pASIT5H+J6hvruW4nIIt4Iu3NUc45SFnwjnZ9ZjVYcejtlIc
	Z2jvL610RlrlpEv7KrQFxDEan+UhWcAfPjdA5XIP0NeS7IKr9E1lQ==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt40ed05u-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 01 Jan 2027 13:15:40 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 701AnMmO143073;
	Fri, 1 Jan 2027 13:15:39 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jwqabkgkm-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 01 Jan 2027 13:15:39 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 701DFcm58389294
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 1 Jan 2027 13:15:38 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 226EA5808B;
	Fri,  1 Jan 2027 13:15:38 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 452BC5808C;
	Fri,  1 Jan 2027 13:15:33 +0000 (GMT)
Received: from li-fbf77acc-29ba-11b2-a85c-e8e934f50a46.damusercontent.com (unknown [9.39.27.61])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Fri,  1 Jan 2027 13:15:32 +0000 (GMT)
From: Gautam Menghani <gautam@linux.ibm.com>
To: maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com,
        chleroy@kernel.org, ritesh.list@gmail.com, atrajeev@linux.ibm.com,
        amachhiw@linux.ibm.com, sshegde@linux.ibm.com
Cc: linuxppc-dev@lists.ozlabs.org, kvm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH v4 2/4] Revert "powerpc/kvm: Add vpa latency counters to kvm_vcpu_arch"
Date: Fri,  1 Jan 2027 18:45:00 +0530
Message-ID: <20270101131508.215467-3-gautam@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20270101131508.215467-1-gautam@linux.ibm.com>
References: <20270101131508.215467-1-gautam@linux.ibm.com>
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
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAxMDA1MSBTYWx0ZWRfX1J5JUtGBO1IN
 SpqpGgPI2gZLztoGGyCT79sIrqmve61eMOm5d3bYe6CRYMip/XQnl9KFUr1CQ2Axx+7hJE10iD4
 s4fY3aB3yWtWOl0kDmjtsffPjHxGjGA=
X-Proofpoint-ORIG-GUID: N8yr-9WtAwqCwLIUBWdTQtImBO138T6K
X-Proofpoint-GUID: stBzWnI0Hjfulcn_8w01qhHqNjVXR0mF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAxMDA1MSBTYWx0ZWRfX6IEXLEtbc1BH
 mzYMTIbuc5BsIOEcka4uqduGAi2zb2pQ7/mg6qO3Bb3vVtGCwOB1eCFBQgWRxng6lvVY4iH7yEc
 nUFfI8ouzIiXQzaFRqoFHaKn+R9mGT2rF1//tnsGfyFnkorgeDrrIvdYcqDJE5baBog924HV8vc
 U1xRYe8qe69TmUXgCF3xsI7hG1iAkhlmWcK21+T2QTZ4jE3s2icE/Vwfe1i6yjER8XT1x3nYJbR
 E/nc8glyNMHxpRWcRNhHsZasQ0fvnS81g/ggiwjYioKkudAXWRcoRLA6jXUOxkPSU4FAXQjjjRB
 IQYv7R2UyMDNTe7cwlwHYkGM2fdE8ApQ+GbOM49kKky219bKEIwfERBQWr8E4YVoCTHidM1PyXu
 GdM97WzmRVEh5XTeK/Hfqpf7T1CbzCXrEXsA6DyAuSPJpqX/NWTCPF0dOZznpQzyXnxteuN40Zp
 swFNUFBkWyGiCreFv0w==
X-Authority-Analysis: v=2.4 cv=bufZl0ai c=1 sm=1 tr=0 ts=6b37a6fc cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=YY_-XKmoFe4A:10 a=6gVrcd9FczAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8
 a=qGOxo_TqJwSk4neTGhgA:9 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-01_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 adultscore=0
 bulkscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2701010051

This reverts commit 5f0b48c6a168994cc09d02888c2d939eba2af193.

The counters introduced for storing latency values in struct
kvm_vcpu_arch are no longer needed since the code using them has been
removed.

Signed-off-by: Gautam Menghani <gautam@linux.ibm.com>
---
 arch/powerpc/include/asm/kvm_host.h | 5 -----
 arch/powerpc/kvm/book3s_hv.c        | 3 ---
 2 files changed, 8 deletions(-)

diff --git a/arch/powerpc/include/asm/kvm_host.h b/arch/powerpc/include/asm/kvm_host.h
index de5fbf9f7337..0bb97b1135d5 100644
--- a/arch/powerpc/include/asm/kvm_host.h
+++ b/arch/powerpc/include/asm/kvm_host.h
@@ -880,11 +880,6 @@ struct kvm_vcpu_arch {
 	struct kvmhv_tb_accumulator cede_time;	/* time napping inside guest */
 #endif
 #endif /* CONFIG_KVM_BOOK3S_HV_EXIT_TIMING */
-#ifdef CONFIG_KVM_BOOK3S_HV_POSSIBLE
-	u64 l1_to_l2_cs;
-	u64 l2_to_l1_cs;
-	u64 l2_runtime_agg;
-#endif
 };
 
 #define VCPU_FPR(vcpu, i)	(vcpu)->arch.fp.fpr[i][TS_FPROFFSET]
diff --git a/arch/powerpc/kvm/book3s_hv.c b/arch/powerpc/kvm/book3s_hv.c
index 681f0e43b17f..42848ddefb56 100644
--- a/arch/powerpc/kvm/book3s_hv.c
+++ b/arch/powerpc/kvm/book3s_hv.c
@@ -4196,9 +4196,6 @@ static void do_trace_nested_cs_time(struct kvm_vcpu *vcpu)
 	*l1_to_l2_cs_ptr = l1_to_l2_ns;
 	*l2_to_l1_cs_ptr = l2_to_l1_ns;
 	*l2_runtime_agg_ptr = l2_runtime_ns;
-	vcpu->arch.l1_to_l2_cs = l1_to_l2_ns;
-	vcpu->arch.l2_to_l1_cs = l2_to_l1_ns;
-	vcpu->arch.l2_runtime_agg = l2_runtime_ns;
 }
 
 u64 kvmhv_get_l1_to_l2_cs_time(void)
-- 
2.56.0

