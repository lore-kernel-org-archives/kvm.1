Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796847397;
	b=LT+BUWF+GfEp8wRH0732CJwH7GT6CdHQDsIQAuAb18R/H//J1c1zVOahnerqPKxxxf2S
	 0T2HWpekOkmDI1Q4fv8OJnWc1wi2A1w5G+PeFKJiEsEuo7NbteMBZS9UI75Ffl2EcnZCr
	 Fa+u5YXXwXOeYmlQRkWap2qga54kFm9UKBmInC+gdI7lVgP3/k7ih859/jkMPVWfxaoiN
	 /AaEZ//svEm+BbMXiwmJz7SG9KBerkXVcLCUxfJJWtXx/QUo+rXobK+/nTVXAhVOVL1Ao
	 mG9nMaK/JopANx5nCosYXOoLpag42hOAV8Hqkm6eJj12Tp2OGUFnkP6pwR6mbVxz0bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R6shKTPJO2OMKOtP1Scv42yaR7N4lg4logstoB5OC0Q=;
	b=laWfsvZIy0OmWlbyyaoqRY/7d9t+DbHwL+gMOlenJLZsSnKfzA4VIawdoll/pLHPEnyw
	 WGOeHCZ2RtdCOOeikPyvrA9aUdsc8Z+NOmbfAtkKgGIDdtRK4vMh12zXHA3ME6/u+3R9g
	 nXeZ2aLF84sJqmS0X4+YuNccwy49Fa0MK59Tl0F+Rgj0eQodX8KabwYa7/+Z3VCezI3Wz
	 dEvv/pwhRYJzC+B9jL+MmtUtxG5J+3y2RphsD6D/wNaE080aODxIKxHbQrs/DCRScHIY8
	 DSPdT5y56cYXnuPr0YK1ReWDL+NeGBwl8G8kOsqXtGE4XlBCDFuu60ssQVHZkG9oLgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="tC/32pXc";
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1182606A32D
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 20:16:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1182606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=tC/32pXc
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f052ae3c86so7849315ad.1
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 12:16:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796847396; x=1797452196; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R6shKTPJO2OMKOtP1Scv42yaR7N4lg4logstoB5OC0Q=;
        b=tC/32pXc64PZU9qCitoH6C/IWf84zILkfuAVzs87CCsf2ZLgh8tRWQmairPFkNQkpQ
         GoCp0oW5QbY6/bHcAE6suydNs537uKSMbZmXm7lrzCBwUfWqazIp4FJkt5XmWWGUO86m
         w5C6FZUVta4s8J25tAU8BQvASxWJDTsjnN9DuWvv9u4KiFRXXw0Biqt61Cv/crE+SsVn
         r3N+rHBknfkZZEhIDSwM7jzHeWmb0D3Hy5nQ00Z3qbaFpFL5+tjE704WsEd+zyz0nnq2
         UNM+2wT/hovCMARkQbgy4XZ7OgsTdDDkX/NpfOE7nr9BVd+oN3s6V38yVUToNzn02xVI
         RORg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796847396; x=1797452196;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R6shKTPJO2OMKOtP1Scv42yaR7N4lg4logstoB5OC0Q=;
        b=HwU7d39LbDug7wOaoBnS7ThuaFjomG68HKGivmXcbQastCJQTCfjvJ3ZpFytmdx1Kj
         DxsWqcU4Q3s2z8UWje7WBGKf688mpMJldUKFyNBU7Cw52Rn9WETBd/Bncp9lot9c8nY1
         TAawTToY2NNKQZvefVUNR8f+bBX4bGu0aw//56jCFtRc8WYkCUkQ6Y/yd6ptKugaUbGB
         r81xkJhFjn+duA+wIwuvus0e1YUCzPrvbecTmLaB9IoL8/bzhudSxeomCqtioOIFAwsi
         7Ldn/+aJrJ52T6HwcqMKss4YY08RWAhEHgFKUFKJFrC2IBPLnQkojRhsMu+SkoUQHSm3
         Pgsg==
X-Forwarded-Encrypted: i=1; AL+hErEiIRJRBv+AJU8i6oIqoTg4GrROS7xFE0xd1yMhu3nlgDGwkQwOxn+q1sQrc3Gk+MzZhfY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWgaPQ8FBXePlamP4H2d6+VILKMrOGJejFMvLyiRZnrtHFgZCu
	je9qBoSpR3HpKW9pWuObwGfJiGg11iCVnE98UoA50J0JsZVcPVQ3LiZZktykY12CJBU=
X-Gm-Gg: AZFdTZeOWZ8IpciR+yZhgViuW2I6+J3vQP+2JuhAH1XKylf/h1XlH7uiWQMnlm97Oc6
	w3o8UybDm31yNtSpZC3EFEhnbG5xciFvXD1O34yExvg9JlPWSbs4y57XInN1I6dbC7TVpRLvB/t
	hNMCG74tCxcFAO7y+cit92C+OeECU7/1HNLLtR1y5R8yIxJWXEck1hk3cvCL1kfuR0rmZjyPnQz
	u4TxWmOhZ6JTD7vSQxUZaGCFJL9sBNWMGPPal96EtXslhlm3L3JhgdiH3neSDlAz8HmSAQoyCMo
	sdf0h8s1VP4OKQU/dwW8zSZQg3neKAYgQRWTHAwGYskn099WmGdyROLX98k7N0zk8/zRX2+T6I7
	IdcHDUVpg0Ua++5HjW1an0b/KRUTS5cyivaki3vZFHbsjOL6uiJ+VKjf4Hh/gv5EEH9s2GHT3VU
	CrBsn6PHH4zTjzIAK4xsWdgTzUQPW45WOWQC56OcRtzDmCcmb9D1EqYg4BtktGq6sUYYVZ9KSDR
	wn6whmlIxPDcTGdTzuqtvxrnMF3e/+NQcwOj0iEErAsURTMGfVx5gHkPaQYwkRtq6aEMCcb3xiR
	RdJjIMDRIl0WkUvS0z8lEtOlZkDeofckmT6+8c0CHhEXd5lKZiZPAWQw
X-Received: by 2002:a17:902:dacc:b0:2e9:5175:2eb with SMTP id d9443c01a7336-2f42c33e816mr40494795ad.1.1796847395578;
        Wed, 09 Dec 2026 12:16:35 -0800 (PST)
Received: from p14s.cg.shawcable.net ([2604:3d09:148c:c800:e9f1:78b2:5f84:ec43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c331a4dsm23896295ad.6.2026.12.09.12.16.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:16:35 -0800 (PST)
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
Subject: [PATCH v7 04/24] target/arm/kvm: Split kvm_arch_get/put_registers
Date: Wed,  9 Dec 2026 14:16:07 -0600
Message-ID: <20261209201627.358877-5-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209201627.358877-1-mathieu.poirier@linaro.org>
References: <20261209201627.358877-1-mathieu.poirier@linaro.org>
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

For a Realm, KVM is much more restrictive on the registers a VMM can
initialize.  To prepare for Realm VM initialization, split the get/put
register functions for a non-secure VM in their own function.

Signed-off-by: Jean-Philippe Brucker <jean-philippe@linaro.org>
Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 target/arm/kvm.c | 30 ++++++++++++++++++++++++++++--
 1 file changed, 28 insertions(+), 2 deletions(-)

diff --git a/target/arm/kvm.c b/target/arm/kvm.c
index 04dd85ee2776..5f40b665cb7d 100644
--- a/target/arm/kvm.c
+++ b/target/arm/kvm.c
@@ -2257,7 +2257,7 @@ static int kvm_arch_put_sve(CPUState *cs, uint32_t vq, bool have_ffr)
     return 0;
 }
 
-int kvm_arch_put_registers(CPUState *cs, KvmPutState level, Error **errp)
+static int kvm_arm_put_core_regs(CPUState *cs, Error **errp)
 {
     uint64_t val;
     uint32_t fpr;
@@ -2360,6 +2360,19 @@ int kvm_arch_put_registers(CPUState *cs, KvmPutState level, Error **errp)
         return ret;
     }
 
+    return 0;
+}
+
+int kvm_arch_put_registers(CPUState *cs, KvmPutState level, Error **errp)
+{
+    int ret;
+    ARMCPU *cpu = ARM_CPU(cs);
+
+    ret = kvm_arm_put_core_regs(cs, errp);
+    if (ret) {
+        return ret;
+    }
+
     write_cpustate_to_list(cpu, true);
 
     if (!write_list_to_kvmstate(cpu, level)) {
@@ -2442,7 +2455,7 @@ static int kvm_arch_get_sve(CPUState *cs, uint32_t vq, bool have_ffr)
     return 0;
 }
 
-int kvm_arch_get_registers(CPUState *cs, Error **errp)
+static int kvm_arm_get_core_regs(CPUState *cs, Error **errp)
 {
     uint64_t val;
     unsigned int el;
@@ -2545,6 +2558,19 @@ int kvm_arch_get_registers(CPUState *cs, Error **errp)
     }
     vfp_set_fpcr(env, fpr);
 
+    return 0;
+}
+
+int kvm_arch_get_registers(CPUState *cs, Error **errp)
+{
+    int ret;
+    ARMCPU *cpu = ARM_CPU(cs);
+
+    ret = kvm_arm_get_core_regs(cs, errp);
+    if (ret) {
+        return ret;
+    }
+
     ret = kvm_get_vcpu_events(cpu);
     if (ret) {
         return ret;
-- 
2.53.0

