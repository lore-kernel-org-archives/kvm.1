Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798168762;
	b=L5S7J8PnVh8lMy+DqLe5qR/LmmX8Xkl75ISp+6kcmFn2lXx/tzAZNRFLTTrDgsOR5SDG
	 Ypup1wIrsZWONtkGe2KLl3/Fa5olBfQTEJigJ30GsfQKrpcBMSxpPHavrfnx5tYTqv/kP
	 jh8cNCme+QZWd3imy2o77koARyUcYTlJML5W4FSHQEjrZZGCpuo9EvM9z8hTZLac/sPzq
	 +id5goCXdAVv0ZrLGT0dQRtafG+Qc9Q+b54FIfodVpBRELeZy+GzEAJdsfkMeZtsjH0Bq
	 gZ+QM4biLzGgiabCBg3RyiP4TbvhDWY3xT9GkL/e6NCkLZy7j2lCInGdNxLySrIZhDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798168762;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=uu1VOTAdtevTYfyU8koVFDT7b5gGVJLlBY/U1Euk6fY=;
	b=AkXct1sYwPLeO3l6D9Qdclg1GQ9Xpx+ZNXMGQFnRTtQYM2l6Ae+fRn2XynHUi+S6WDkQ
	 vdKJi41YpTx9Li6T6vMalP4JvRwLu4v8XRm1lxtxcEx+6UWdrWQc/3IElpfFqqiNVKGgY
	 zBHX3S6nfijaKoaRkrIGdKMwfThiKJBXEGIfFpnyBfMvx2L+uAf1A0beV+gfnFZdNVgHz
	 ZMhP/ltzeQ4t2pgoFL8cXwDT3enb7jrm1p+dWodE/uCVzFlP+ecg4uP8W5aAUhl0PzpkN
	 FKnJVucplBHBg2Sl5dM/XOdT0m/7Zd83SbX/IXifYQXS91gRW3RBMgiZbQDvNlJJKww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=WRrloykx;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8556606A31A
	for <kvm@vger.kernel.org>; Fri, 25 Dec 2026 03:19:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8556606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=WRrloykx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=uu
	1VOTAdtevTYfyU8koVFDT7b5gGVJLlBY/U1Euk6fY=; b=WRrloykxpcZzyCPpwA
	orIIP1Ltb/pGFupo3TbLPiOcC8Vs8u9sN95fPQIB1hXBEoVpMlaK2fTo0vZYVEzk
	57P0zdQcUKJGf5m1d1ct5LeTCfpDsKHy7Yx+dXU9Itgcep5/8mTfAYGOJxtIz9a/
	yojHEodp5pk45Dtx5DFPe6Cek=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD3dwpp4C1rbbSPQw--.46304S2;
	Fri, 25 Dec 2026 11:18:12 +0800 (CST)
From: xin guo <m18700951735@163.com>
To: qemu-devel@nongnu.org
Cc: pbonzini@redhat.com,
	mtosatti@redhat.com,
	kvm@vger.kernel.org,
	m18700951735@163.com
Subject: [PATCH] target/i386/kvm: Set HV_PERF_MONITOR_AVAILABLE when vPMU is enabled
Date: Fri, 25 Dec 2026 11:17:58 +0800
Message-ID: <20261225031758.803703-1-m18700951735@163.com>
X-Mailer: git-send-email 2.43.7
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
X-CM-TRANSID:_____wD3dwpp4C1rbbSPQw--.46304S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrur15XF1fKr18Wr4fZry3twb_yoWfJwcEka
	y7Kr4rGrWYqrsrtay7Cw15Cr12vr1fCwn3ua1DKFs0k34kJa98X3yqg3Z7Xry8Za17Cwn8
	A3y7Wr93Kr43KjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sRR1895UUUUU==
X-CM-SenderInfo: jpryliyqzvilitv6il2tof0z/xtbC6hR7wWst4HS9qAAA3D

When vPMU is available, set HV_PERF_MONITOR_AVAILABLE (CPUID
0x40000003 EDX[2]) in the Hyper-V features leaf.
Windows HAL checks this bit to select the hardware PMU profile source
over DefaultProfileInterface.

Signed-off-by: xin guo <m18700951735@163.com>
---
 target/i386/kvm/kvm.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/target/i386/kvm/kvm.c b/target/i386/kvm/kvm.c
index 302621f30a..46a945d1e4 100644
--- a/target/i386/kvm/kvm.c
+++ b/target/i386/kvm/kvm.c
@@ -1614,6 +1614,9 @@ static int hyperv_fill_cpuids(CPUState *cs,
 
     /* Not exposed by KVM but needed to make CPU hotplug in Windows work */
     c->edx |= HV_CPU_DYNAMIC_PARTITIONING_AVAILABLE;
+    if (cpu->enable_pmu) {
+        c->edx |= HV_PERF_MONITOR_AVAILABLE;
+    }
 
     c = &cpuid_ent[cpuid_i++];
     c->function = HV_CPUID_ENLIGHTMENT_INFO;
-- 
2.43.7

