Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796847398;
	b=BB+CvYjh1QCy5VWOJgcl9GVL0zetfkRqRpSHQ/oPaljt9gW6C7G/aC+VfWurPfkui86f
	 717wcoA1fsqOyJ9IWTESyvxlVS1AQ+YtC2C6iiA016T5K32d6V7i8ORFaO5is34fDBYDu
	 fzoQaidxVZI44Ykpe99CQLmJiOoUV7UCQRc69ukCDROX0doo1U+xncLqD+vDyUxjxbGhb
	 32Zb757D/Y7PJmkfiDoCMHB7DMDXMsBserNMiR1BDoJt1mXqz7pPMlDhJQ5Z9itEmPnc7
	 pVwgJ/SSLFIXNVQSLULZ2Jr536Pi7eN0sVg8C7GQ02MgktDw4x+Pes0gTleEBYmawuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QabwaZ3QztE12fUnRQUDmJLjH3Q7qN4pzyHF5b0I4hg=;
	b=zrZ3vuYXOJZ0vQYlz8A5Y97eK7vTc9r1nV6Y+NYmw2xXkBhcQtMARBYr6H8RcaGxNvc6
	 2lSg/3KQF2Cc0MXws5fxbRV17qzU7RuNxhVnHe+7oYgmQO6K/4A1TmCkdIqA/IwpM+obU
	 eGxaAT5+XG1rMkSXHhKQbuX/P5A9H/3MTiRoDZkL5SbJg6p8ZQgchIy9L808fZ/qcC8wP
	 B7x80YFeV7B+L4C5be7F6WVOrc89i/c5OY9kHY7WlgjFevYEiuhvk1L5iL2pymRzPgjL3
	 lGB+ccAEy2kQh4H2+X//5cg2qMLD2++6JnTEQOrlGVIoeWKrCeSjSBfJDWbhu+jtcgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=uIda9id0;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3CDF606A32F
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 20:16:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3CDF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=uIda9id0
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f02ee04378so12448695ad.1
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 12:16:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796847397; x=1797452197; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QabwaZ3QztE12fUnRQUDmJLjH3Q7qN4pzyHF5b0I4hg=;
        b=uIda9id06IybNJQ7jDuuuuRr1/l+dZyJQ1KyA7Ml5u5TsPC8mqhoLUZFgEGFFE1sxN
         EtWMoaIC6dVFi4iRgb19Gl9+raSX+qKQ2rg6yFNQeaI9Un/hQAhOuD2CtrKGRFf+8fBY
         Cp+wx3x8KgSwwG4QfAcwdQxAC9Dto8n+lqkpF4pTac+to78PQwCM28gaic9JpsfTBJ5o
         HigNdwhtC4KKDWUN07JarkKOlRZtkyQfo/6aKCxd6n0UzGb7r3YDEu4DnFGZhx4oAI8n
         IMIxATImGTHwjzFGaZAy0hG++VR2E8mlXETwf29ea9I7DEU9SoD56dfiKuTIaFczmbJw
         adPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796847397; x=1797452197;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QabwaZ3QztE12fUnRQUDmJLjH3Q7qN4pzyHF5b0I4hg=;
        b=a1FHo2uzDoEUOU9VLh6befDmeMi9wDR29MUhNpVqmqpEuVoMF8w45OGghz8sNuNNre
         mdk4b8O/EQa8c/RZ3k9tLwEY3bESiZZQWgFHf+xFWt6PIKCKbiRWeivWGMQiUjY7GtBb
         bBMVKDTduMvtJzi3qlsi9CUcPm5VWihUdAMEDQzRrOAcyX/Nt4BsSM9QGABYrE2k3zje
         59GqRtiZuwahKlo5Ck02QAlqqB4l/1fIVzoiS6swJA04dqXdFEprGuoYwR9dcnTHKFpF
         QneiiRrMHqvH4PnIdpDLr3mhADCCe87PvPIvSoywFqJUPLzxsPl8gxcBapOpq2hTmP7K
         qS7A==
X-Forwarded-Encrypted: i=1; AL+hErFcnCWN/6goJsq8JE4/WRB0CeKUv4T6V1OFVAwaD6VlhBmxXuG2IM1eP/YSl5NDsmJnzCc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPiToYhGzzm41RfiJxtPpMUcAisOA5Qvs50EPMGskBa4EYJq6n
	gF6T20ZFK9rWZ3EEFg6T3ukBG/tpCCTodXFgdP6tfgrbrxw09m9Zk2+rGo+ITWtfTXE=
X-Gm-Gg: AZFdTZcBSlaLQyKOEurYbbP5Kkl3iOm3gikLFMuocTGquyPT9BllU7gCS4PaJqq7WaE
	pOXkdTQZm7kXGkWxA4HP+QHorEMbZqvuCWvB+v1fn2/4N6EoyuubVDQRViyBQJpwbxHNZsqdDCj
	byxaaY8NMbQTAv4SPEjC3gh4w8ZY3xC7sPJ/X7vk1ybzxrINDap2az6PB5Ja3YZLLBSHLUOLape
	SEm8Z4d9+IqOgflMch9tVe0BpRwOIgBdcvuavs71i6n/n9cNDfPLIQ6UsUdoleOW9k6FsdMnNFP
	3HKvs66HZoQAnn8YU5GwlpbXACUKyp9Ue5TEaZcnx96I2WKbUUC5da8cgZcsd4+b+yVMjLhHaHT
	EtBGFiFvgxvURzkrbCu+tdWu863BoV1ZD1H/ynRpMWmCmwtHIpJRtJeRZQjPyg6i5Z+u2XHW3U+
	uQnwU5RDz/BE+KCwTPd4Gr1UR03ZApvu6ASIrOn+/eV0x+crTfdaG706zYPI5wZaDtQTFaD6Lif
	qsqYhAeLmX/kE2NZfkaZvZam6wAx5xRiHy5Ugkst8NFKDppo1H8zWW033kYyZybwU1pcLNrQ2tv
	iaAVOvxQRUqa+TsiDSdo3JtlRbCnD4jhVeJ+WGv3aEVxbzjMtroPeMGQ
X-Received: by 2002:a17:902:f550:b0:2dd:ad74:ac1d with SMTP id d9443c01a7336-2f42c41a878mr41256525ad.24.1796847397191;
        Wed, 09 Dec 2026 12:16:37 -0800 (PST)
Received: from p14s.cg.shawcable.net ([2604:3d09:148c:c800:e9f1:78b2:5f84:ec43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c331a4dsm23896295ad.6.2026.12.09.12.16.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:16:36 -0800 (PST)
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
Subject: [PATCH v7 05/24] target/arm/kvm-rme: Initialize vCPU
Date: Wed,  9 Dec 2026 14:16:08 -0600
Message-ID: <20261209201627.358877-6-mathieu.poirier@linaro.org>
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

