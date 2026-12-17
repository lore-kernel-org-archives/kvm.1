Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543488;
	b=RK9K2Q+Ur3B6bLIcKlPCfeK1VQ6kGGjeSh4ZEmXSWInnzM5afeW1AUKeDim0S1kCZGJa
	 inExBhuxyQV+ySzdp7RS/bTiTcD1SKzDLoCEUGHTyPlPpP0gdO8fljUVYxY96Mqzd0X/p
	 Yto5vMgiTe6U1nDSYhRn+1VbswHDeraD4wVHcmTz9w8NjM87K0DcnkvweN4d0Kq3QKqAA
	 kMRAGauyFFkIc1LOMHk/F+v4EdzlU8PWkMsK8U5657DFM34B2557tmsajif4NNac3SxJT
	 TGkaldhBQXIZQw3PFcoET3GUR34aRmVNT6VYKxvPekdZvnajThUpWcL6I+p4EZBTO7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QabwaZ3QztE12fUnRQUDmJLjH3Q7qN4pzyHF5b0I4hg=;
	b=e1W5kL/SmlMmYDDyf1VIQMfv4f/1x1oAqWGavEQ9N/hj3UgztdAjz+SQORpYiOgDswCG
	 gk55Ms0BEeTJL+tETBqyMoPpcCMKCYY8vZVN+xY2qUsQbgV0muyAzjz17xHYLHp/jl9kM
	 3u7f8lD780Q3VPyeGHp5OfGC2RgwppVIm6VYU4oNsChKfalm+mmpWzJFFb/cJ/AKQyhFi
	 DRkm9sVuS1yxdYpfTI8rOzlZ5eW8USd/pafvtt9apQkjXy1EudOSoVCVbLvMixUp03TzV
	 rhOtFhgUzM8Rfu0x0k1/V7LCKUalyaGR9BrGMA4dnHyy8rZEVJac3pfYXblagPkLbfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=DRj19Vek;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1ECC606A32E
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 21:38:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1ECC606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=DRj19Vek
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8f156ce1844so635213b3a.1
        for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 13:38:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797543487; x=1798148287; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QabwaZ3QztE12fUnRQUDmJLjH3Q7qN4pzyHF5b0I4hg=;
        b=DRj19Vek1x468wK3oMzxA4GLkAIQSMjYM/87Vroj58T15gHHFGS7WAYc56+VeJz8Fx
         3g2FbCZLmXUCS3braB1ehhcxCNCzoHlg5NRmtGqIF3qWnGk8iT3/WjmOobV6OYruZWpt
         XxfwI58HECgiAMBkUlUJACVle6RNfXWCB+Pjqv0sjsxQifmIk2QftjbNqgE93EoslRv8
         B2lxlVHx0AkaTqqWaa7bdDncAksJFG7iQc745i93zpOaHdZ7VjPRM7UuLTI24b8KQm4M
         P7ppQ1ZJPCzcjeHlL2+sBPIA6W8TphZtMS/E7t4IJ1lcHGWXRHCLkttRKm/VQxFdVhkN
         C2YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797543487; x=1798148287;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QabwaZ3QztE12fUnRQUDmJLjH3Q7qN4pzyHF5b0I4hg=;
        b=r/zaPQxaxaRaGvaWo53MsGu1C3b2f+iS1d+zJQE/uYKQMvc0PyBIrNeZQzhug/NH3I
         98K7RS2B/LsdkuXb1Jf5ugWOFNShuBg3sKXGdrJz9w7RK/pY4KgYvzCaSUw2LiJypxrs
         G8uReyCVzXjPGA0cH55ssXabLf+BlB7WdaZrdPPYmgXoD+FT793/YmZtk7xI6FbAEg9T
         /oermulBE7RHm6eN/YeElwbTgHEqJlTCVZcRz+IM8WfDria1zMKjXVa+mKgoXNqv9o6m
         HbUmWHIoaT7AjmqPj4J7g7cYnyuUTG6XECW8K69TZyBZ+KKdgaUy1c31uzY33HfWj+sC
         Ox5A==
X-Forwarded-Encrypted: i=1; AL+hErGRhdjV87UOzmXksTqe4zwQsr+6MymYBkauDMZf+rPElrUd00LD4MjlEtriXa5rZ9mhsrw=@vger.kernel.org
X-Gm-Message-State: AB4q+uERqRC1CMZ8m8cQw3fYeA5msQXUWTPLpNR7BzTnGrdcBRSi+z+J
	mSuXu8TgQ/NeosLyhJ9gae21d41kYGnVDO+GgD7uwF1Z4XhJHOqhPFWEZddcm1RWJWk=
X-Gm-Gg: AZFdTZelqX7RfvAeRxJgIEvOh8BuGMu4aN4oFnZE++Ak+dDq2EJphuP/TOjQYYbmFzy
	gttQuy85m6Kn1GvGIHrU19eQcaDy3KRZ2+VsOiLuhurwVplqvgauUA1S57lg/YSOzsoazXH7Jz1
	kHrGYxcRevem3X6O/Jn03dx7zlg4OVJ3zKcPLcbaskC23GUxZ3XALUut8XzOcAEj0nhJWfFYkYJ
	/3FHx0LNu07aRHp+Ytr6OENPeWdvrDOGgLPBKvdmC5K3jTAP6IxYMwZV8WOZbmX/Y7HSThpHK4q
	3uzGGKcEjdmBLKvkd81VAfQH8XObebCVZYxzLvyQGSRgbWe6fLVC1INZmZYYwVTopUCpnRagfs+
	+zzjcP3vVaQgHRJ9+TfvvzcW0OLKDvtDDPi46w7gHC2Or+Bcbiexfzt2MDcwfjv5Hs7RI4Z6nDm
	EmcZnmw1kMv7YSaHSQnN6MevFhEXJKXEyyp4ilhzWeEu5ENUPxTcOiDehsS2OsB44EQ4/cLQrgA
	sz63oNDm3oBeW0ylsHrraubWR++CVmQbXMfaunJKdlcBlVT7Ml6W5Zc19P3OzZprMQ/3zyzhaLS
	8VplxqnWuDys0qPmgPqEalCSmf+dX+dBYR32w/UIFBLfxt2NW5GgradZoojlPZObxOLnKcshXFB
	T2sPGMdBwrhal1toCbyx/fQ==
X-Received: by 2002:a17:90b:4a4a:b0:3b3:7759:d2da with SMTP id 98e67ed59e1d1-3b96fe84820mr2456234a91.5.1797543487199;
        Thu, 17 Dec 2026 13:38:07 -0800 (PST)
Received: from p14s.cg.shawcable.net ([2604:3d09:148c:c800:7411:473e:e9cc:6c79])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98910b424sm609991a91.0.2026.12.17.13.38.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:38:06 -0800 (PST)
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: berrange@redhat.com,
	kchamart@redhat.com,
	pierrick.bouvier@oss.qualcomm.com,
	peter.maydell@linaro.org,
	mst@redhat.com,
	cohuck@redhat.com,
	pbonzini@redhat.com,
	eblake@redhat.com,
	armbru@redhat.com,
	enju.kohei@fujitsu.com,
	lorenzo.pieralisi@linaro.org,
	gshan@redhat.com,
	michael.roth@amd.com
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v8 05/24] target/arm/kvm-rme: Initialize vCPU
Date: Thu, 17 Dec 2026 15:37:38 -0600
Message-ID: <20261217213757.2945959-6-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217213757.2945959-1-mathieu.poirier@linaro.org>
References: <20261217213757.2945959-1-mathieu.poirier@linaro.org>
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

From: Jean-Philippe Brucker <jean-philippe@linaro.org>

The target code calls kvm_arm_vcpu_init() to mark the vCPU as part of a
Realm. For a Realm vCPU, only x0-x7 can be set at runtime. Before boot,
the PC can also be set, and is ignored at runtime. KVM also accepts a
few system register changes during initial configuration, as returned by
KVM_GET_REG_LIST.

Signed-off-by: Jean-Philippe Brucker <jean-philippe@linaro.org>
Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 target/arm/kvm.c | 52 ++++++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 50 insertions(+), 2 deletions(-)

diff --git a/target/arm/kvm.c b/target/arm/kvm.c
index 5f40b665cb7d..941951a9bc05 100644
--- a/target/arm/kvm.c
+++ b/target/arm/kvm.c
@@ -2257,6 +2257,29 @@ static int kvm_arch_put_sve(CPUState *cs, uint32_t vq, bool have_ffr)
     return 0;
 }
 
+static int kvm_arm_rme_put_core_regs(CPUState *cs, Error **errp)
+{
+    int i, ret;
+    ARMCPU *cpu = ARM_CPU(cs);
+    CPUARMState *env = &cpu->env;
+
+    /* The RME ABI only allows us to set 8 GPRs and the PC */
+    for (i = 0; i < 8; i++) {
+        ret = kvm_set_one_reg(cs, AARCH64_CORE_REG(regs.regs[i]),
+                              &env->xregs[i]);
+        if (ret) {
+            return ret;
+        }
+    }
+
+    ret = kvm_set_one_reg(cs, AARCH64_CORE_REG(regs.pc), &env->pc);
+    if (ret) {
+        return ret;
+    }
+
+    return 0;
+}
+
 static int kvm_arm_put_core_regs(CPUState *cs, Error **errp)
 {
     uint64_t val;
@@ -2368,7 +2391,11 @@ int kvm_arch_put_registers(CPUState *cs, KvmPutState level, Error **errp)
     int ret;
     ARMCPU *cpu = ARM_CPU(cs);
 
-    ret = kvm_arm_put_core_regs(cs, errp);
+    if (MACHINE(qdev_get_machine())->cgs) {
+        ret = kvm_arm_rme_put_core_regs(cs, errp);
+    } else {
+        ret = kvm_arm_put_core_regs(cs, errp);
+    }
     if (ret) {
         return ret;
     }
@@ -2455,6 +2482,23 @@ static int kvm_arch_get_sve(CPUState *cs, uint32_t vq, bool have_ffr)
     return 0;
 }
 
+static int kvm_arm_rme_get_core_regs(CPUState *cs, Error **errp)
+{
+    int i, ret;
+    ARMCPU *cpu = ARM_CPU(cs);
+    CPUARMState *env = &cpu->env;
+
+    for (i = 0; i < 8; i++) {
+        ret = kvm_get_one_reg(cs, AARCH64_CORE_REG(regs.regs[i]),
+                              &env->xregs[i]);
+        if (ret) {
+            return ret;
+        }
+    }
+
+    return 0;
+}
+
 static int kvm_arm_get_core_regs(CPUState *cs, Error **errp)
 {
     uint64_t val;
@@ -2566,7 +2610,11 @@ int kvm_arch_get_registers(CPUState *cs, Error **errp)
     int ret;
     ARMCPU *cpu = ARM_CPU(cs);
 
-    ret = kvm_arm_get_core_regs(cs, errp);
+    if (MACHINE(qdev_get_machine())->cgs) {
+        ret = kvm_arm_rme_get_core_regs(cs, errp);
+    } else {
+        ret = kvm_arm_get_core_regs(cs, errp);
+    }
     if (ret) {
         return ret;
     }
-- 
2.53.0

