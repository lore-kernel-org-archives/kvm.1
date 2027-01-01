Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798809366;
	b=3mNQQXG0RzrZCmT80y0zTRL61MXKIooqQePzUMMFTahqGJNdGbI1e7JhkweUVfS2STZf
	 Xd2t+WuDCrY+bNP3CDfQvLN4AwOw6hx1bfqNzdlDqI5LmL7MlTTOA2uHUupLlWP5SCGdh
	 FqxyA/1C42LJ0OTOkZS2190YpZw+IUwk2jFI/EB6+q3/afV8ka8Snv8TOHS0q+w6fXwj2
	 qS6U13j0yzuRgIPrqS2XTrLG9sKEx9OT7feUNlOAvNTkKt2pZq1fWN4go14VT7SfL7Er+
	 cQAoHfZzpBZV+LsyvQNXVrqUYs8xLRuJCmtTbfWNHziEbhasPXs6bnz/w6KfKutDCNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798809366;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=VjOBbHWkSlJhBU9Cwmi1qI0FP9JzbK47uoJHfWMc7nE=;
	b=GMIUcP/TUqUxbqxPFyf5fBqTuFyde+nHXYK5qi3gyVk+gHFa0BHKLuZc0SUc3HazaBKC
	 v1p+UJX2svN0PxxhIR9NfDetSDFYDp5fiKTAYfYXRlaaShOESJZ8f7kRLEDkOaOa4Ooi0
	 FqC+Q+F20fOFg4C+yQoJd0kHAnZz+k7wOcvttOj1u1arEoxtbN05QRNJsZ1o1EUJxSJJK
	 ouE5AXPner0kW7EOOsLwZGpv0p1Vpp7849rv5Zo4+aFxqEszU6wbPxnsjdwCgPKEDsYzV
	 /oD2L8AwQSPHnBWtkD9C43iB/Zd8Z1MvF2uHGOw350Eop14CH/l8/hbhNwsn7AzlqWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=K8IDArhM;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ACED606A31F;
	Fri,  1 Jan 2027 13:16:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ACED606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=K8IDArhM
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 701B0wvw2377192;
	Fri, 1 Jan 2027 13:15:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=VjOBbHWkSlJhBU9Cw
	mi1qI0FP9JzbK47uoJHfWMc7nE=; b=K8IDArhMBgtbxp4699NwyUymeB1kZ7/m9
	fZvjwTT7MetmXnB4bY0aZBvz4aQo7NRX+N5PrAb1HV/bG7Jbqjxaz794/dFiF5mP
	+BeYEQ3aT9g1q+rOVhrEpWiTTR5H9A1zfZBgNUrM+Rc6NBAF8ooe8ipT+lafAAiK
	ynLPvdWhw7yVzRNeJuZoaK7xlfj48ScE/XCczzmiEzNp4XdHNzQjR49yso+L2RZ5
	kKq7/jz2TVjN3+Iwbuy7JQZV/ZiGi6zfe1bkNQhEx6neESyyZl8rMX2u4JZXB8oe
	rxXrp8ioV/yEMpg+RJnFFm/WqJabhW1sz1Rxx4EbNWd62aYMGZuJg==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt40ed06f-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 01 Jan 2027 13:15:53 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 701AnHt53175629;
	Fri, 1 Jan 2027 13:15:52 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jx7g9ruwm-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 01 Jan 2027 13:15:52 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 701DFpS552298174
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 1 Jan 2027 13:15:52 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9ACB85808F;
	Fri,  1 Jan 2027 13:15:51 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id AA48958086;
	Fri,  1 Jan 2027 13:15:46 +0000 (GMT)
Received: from li-fbf77acc-29ba-11b2-a85c-e8e934f50a46.damusercontent.com (unknown [9.39.27.61])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Fri,  1 Jan 2027 13:15:46 +0000 (GMT)
From: Gautam Menghani <gautam@linux.ibm.com>
To: maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com,
        chleroy@kernel.org, ritesh.list@gmail.com, atrajeev@linux.ibm.com,
        amachhiw@linux.ibm.com, sshegde@linux.ibm.com
Cc: linuxppc-dev@lists.ozlabs.org, kvm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v4 4/4] KVM: PPC: Book3S HV: Refcount VPA L2 latency counter enablement
Date: Fri,  1 Jan 2027 18:45:02 +0530
Message-ID: <20270101131508.215467-5-gautam@linux.ibm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAxMDA1MSBTYWx0ZWRfX59TzN2Sa2qEb
 r4EZwYkeY7mKx/6vwQyBw6g2WbXiTx2oW2YtZAxIH2MgaeADHX2R0VIvoCcKV6WF/t/5rfdz01s
 B5eQ1tL3XjJNr8GdWPWZfaM4FGz7PQc=
X-Proofpoint-ORIG-GUID: u8tdW5XWK6J0auLE8QfsJs0n58f5ERVp
X-Proofpoint-GUID: mbERhidv_jMxRaiwqsS81oH75JdF5ykH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAxMDA1MSBTYWx0ZWRfXw9nWj1TOhm+W
 gH9NqPQxYDO1gRcfqCXv8wzsPlHWFL/YgNLox2WLpFsQQjPhxN7aWQW/jICR5pU0pjF8VUqVV9P
 DOaPBtE0xgIc1IOMDq515gbZhPBIJApTUtQeX2cJHIoc7PyK/NoW/TcJK8GDAhjcXqfZYbeSDLP
 0h/D7pykZrzMdxBPSYJikWbOb5IotrQZD8ucoNqSBJF4DZmWCarDVqWi7b3lcu/OAfvEZdW5V+7
 xZR68CsvwE8bp5nfhkAmNGQ8/rEbFF2gy3g8YGAU+SjWlr3DZRx3cU46Tzw7wdD9iQCHGvnTkRI
 IU7my+/FYYYe17cKCjgE193dqO1he/jiPDnbYytdCZdqnr+mNZ1hXmDhmhSQgobSlcnB86CZZTC
 FVQG4A6pcDJyMTOIvrkQ7NyZz3hkEN9ZgEU0rRiJQnOhEzvrHX3rSoQt0hly8LfieUEAwbcvjn0
 N8QTocmxUu6vyHq4cIg==
X-Authority-Analysis: v=2.4 cv=bufZl0ai c=1 sm=1 tr=0 ts=6b37a70a cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=YY_-XKmoFe4A:10 a=6gVrcd9FczAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=f4v6RthTjv56RzkSuCIA:9 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-01_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 adultscore=0
 bulkscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2701010051

The kvmppc_vcpu_stats tracepoint and the vpa-pmu driver can independently
enable and disable the VPA L2 latency counters via
kvmhv_set_l2_counters_status(). Currently, any caller disabling the
counters unconditionally clears lppaca->l2_counters_enable, prematurely
stopping counter accumulation for other active users.

Maintain a per-CPU reference count protected by a per-CPU raw spinlock,
and only toggle lppaca_of(cpu).l2_counters_enable between 0 and 1 on
0 <-> 1 transitions. Using a per-CPU lock avoids cross-CPU contention on
task context switches, and keeping the refcount in kernel memory avoids
u8 overflow when more than 255 users enable the counters concurrently.

Fixes: 176cda0619b6 ("powerpc/perf: Add perf interface to expose vpa counters")
Cc: stable@vger.kernel.org
Signed-off-by: Gautam Menghani <gautam@linux.ibm.com>
---
 arch/powerpc/kvm/book3s_hv.c | 29 ++++++++++++++++++++++++-----
 1 file changed, 24 insertions(+), 5 deletions(-)

diff --git a/arch/powerpc/kvm/book3s_hv.c b/arch/powerpc/kvm/book3s_hv.c
index 42848ddefb56..fbda3434b3cd 100644
--- a/arch/powerpc/kvm/book3s_hv.c
+++ b/arch/powerpc/kvm/book3s_hv.c
@@ -4143,20 +4143,39 @@ static DEFINE_PER_CPU(u64, l1_to_l2_cs);
 static DEFINE_PER_CPU(u64, l2_to_l1_cs);
 static DEFINE_PER_CPU(u64, l2_runtime_agg);
 
+struct l2_counters_ctrl {
+	raw_spinlock_t lock;
+	unsigned int refcnt;
+};
+
+static DEFINE_PER_CPU(struct l2_counters_ctrl, l2_counters_ctrl) = {
+	.lock = __RAW_SPIN_LOCK_UNLOCKED(l2_counters_ctrl.lock),
+};
+
 int kvmhv_get_l2_counters_status(void)
 {
 	return firmware_has_feature(FW_FEATURE_LPAR) &&
-		get_lppaca()->l2_counters_enable;
+		READ_ONCE(get_lppaca()->l2_counters_enable);
 }
 
 void kvmhv_set_l2_counters_status(int cpu, bool status)
 {
+	struct l2_counters_ctrl *ctrl;
+	unsigned long flags;
+
 	if (!firmware_has_feature(FW_FEATURE_LPAR))
 		return;
-	if (status)
-		lppaca_of(cpu).l2_counters_enable = 1;
-	else
-		lppaca_of(cpu).l2_counters_enable = 0;
+
+	ctrl = per_cpu_ptr(&l2_counters_ctrl, cpu);
+	raw_spin_lock_irqsave(&ctrl->lock, flags);
+	if (status) {
+		if (ctrl->refcnt++ == 0)
+			WRITE_ONCE(lppaca_of(cpu).l2_counters_enable, 1);
+	} else {
+		if (ctrl->refcnt > 0 && --ctrl->refcnt == 0)
+			WRITE_ONCE(lppaca_of(cpu).l2_counters_enable, 0);
+	}
+	raw_spin_unlock_irqrestore(&ctrl->lock, flags);
 }
 EXPORT_SYMBOL(kvmhv_set_l2_counters_status);
 
-- 
2.56.0

