Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543492;
	b=G6FmmptobHpMlPeAWmCI7YI3ponC34GL+YiG9DqAWWeodpIJmNBeh9O3/z0J2pYHtcq7
	 IVdBAxoy8IJkHoBChtlIPbUv3c8VhrGa5tksiRSwNy7ELgmW4FvirusvOMDBGvVm82aXP
	 QE2kJPM9rrtQ0m56Z/GuU5qkDUxz264J+1irUKRIb4yu4igwG+ZUrwq0fbNdwi8N493wm
	 Z+onFCmeAPyLkbM46PvcAsTBWh19TDE2tLC0XzJHSWh4//V9zq3MaLIy9o5EV56BOypjt
	 KPVj0NtlioHHXFkviixWFXYn4XomOJ4HPLLGVnWJgFlkvZux6LuKXvDscGt0bJcFohA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sQYbIzhYybqZKpHEFkom106KOJMNZUoms04H7LpX2sA=;
	b=gLrbFL3XGBwzf+0c4miys25ZFBF3CGomTorEQLhsptgFzeMARbqzszi3L0Q+BWCeR+Sc
	 qfHN3GUYVgb9Q+8OCnheI2kxa7NTQkfqx1Oa2qzY3uvcp/aspcBo2Fqg2QZnCwLyWztnd
	 PWm9oOGOiu2WQomMpy0UzIbt1GTAQbzWFWIG0uN9uQ24nAE7/3Kbb5IZ5RHjCDo2EaZGe
	 WM0X3P1IjmQU+OhA7Oua+72SAeAjul8L3HIgYx076GJnrsINE4fLsETh1zhpyF19jziRd
	 Ru2AQIibUQx21A7YI/t6Z402kwxVjMW+EcQ+IuFsJFk3wYi2NAHtZcCsQ7q2dFhKINQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vIY6d8WE;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC365606A31D
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 21:38:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC365606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vIY6d8WE
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8d1aec63541so526514b3a.3
        for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 13:38:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797543491; x=1798148291; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sQYbIzhYybqZKpHEFkom106KOJMNZUoms04H7LpX2sA=;
        b=vIY6d8WEjZvUR6l3e01itt9uSqnaqZuovLV4elq4QhZx1Mt4xyhtQ0wQMrtC5tJhf+
         CHMEPVPR1LTXeXOdxSveJiBVM1039OkewbutX3PUieN1smwcfeeB1lqt22khPbE2auOI
         +eYJ79CN4yUxV6fB+wzxIR6htY3AW8h0PmMEmOr53rQXLWUyDvm9bi07A5D8u5piKyjZ
         5NfNgdSo7gdFdSQaP3AzNrM0KyNaRnaNLECSvn3kfukU/9OHUseaeu8cRnilOHzPUUFT
         dgzkIFB/5R8bsFSKZtlJuQHUon9FsukjAC/zJnd1jTpzPGNApPi609fv26Re5U2NOYqM
         6Myg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797543491; x=1798148291;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sQYbIzhYybqZKpHEFkom106KOJMNZUoms04H7LpX2sA=;
        b=jv2sRvUULAPSSzEeuQUwtO0GzgeHm64NCn4mtyq4V6xmK3Bfqb9frkeBwQUF8ecGEd
         NOMMgTX3e8tK2n0rAVSU83ntt+D9W3L3eA6n/1o2Y8WL89B2BRqp1riOKBRtr5hqbTti
         fTfu1lI4PVnlseUYggqQqEwiLGx3zlvKn9vMKmEp5Yw8ckcQPa2TEkF4RJ9bsAND5EWm
         MCJRfuoFprmncWGackswmtDfuM5sGW6HgvfAeMFzxNGP2tUrBVF9/zfmHE+BDHCmJSt2
         hNULWi3+YdXm6v6Ipk5G6CbhNRy1rW/jheubmZjFN8riKjMTRhLdT4jccXt7LA6eA8CA
         EKRw==
X-Forwarded-Encrypted: i=1; AL+hErGC1RA7Ll5lm/pi7ZN2AoQ3UcPuCICNaYmGuzZGIb3L0VfLW65M6ZSL1qCiZPY7pHC1oe4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGct7AD8vnR3o2EeA4ktw437fQmc/YhTg9h/RBRucNSbyoHSXdW
	5lhqT9xvfnoUecRPPAM5LdLDZALumdPhQ7JIzhECGpBzml+N6JAz+P3qaOCeClt7iMQ=
X-Gm-Gg: AZFdTZcrezNSL+uaoVCt50UXReI3RMpkq72DYQZNkIGCdPSYG6ONTr34IfY4hnazVdE
	cRMJH5B7lbzmmTzpp8UN7uThtWVq9dAwOlWS9QVnb94nZWzk9rz6WxVFSHvyPKG3+spDQnurekU
	Ph7mGeAB5xUI0+xQkx99vTVK5Ra/cxojt20C+fSIxPbWt2EM3njzFWgJTpjeCYKuZhDnkHKA9SF
	TrAncFEG+MS+R7fCXEu/bwFBA3DzTLI6iuyws3EZR41zZp9eX6DxgtZTsHRKNM67ua3/erCDZ4M
	piS7SUfopG9154YP0ltpPLs9uXl00GOk6DOVuDTgwcEOfUKcT+nMvPYXImrQ8YJm4u3JM4A1ABj
	iD5k3Q9Fj0lMjV4wEyo5kX/wJcPLgTDz33etrShXYWE7IjXIE7Q6FqvjRnRhTa+Y5jO5mydkiiW
	Eo3jSF4h4bBnmFyb/qlo3OmT7pSxNh6HIrbjG90Y2IsFaoS7DGQU/KiyJBkrSvNQtFu31QWCqBp
	a4QZYAnE1Gi/8S7aNFVV4SATSNVJhkjk+Jj7grMnvM5FYGXRFVYLBxAKyVA83DUOcpBW/pIS6NK
	uu69vEG2hjRqIJ0wXjQN1eao4P9Zj9pC8MYN9Y6aE5o7WNR4REfq2ynBq6IFAPwy5KmW4BjrOj9
	1
X-Received: by 2002:a17:90a:1648:b0:3b9:7576:354b with SMTP id 98e67ed59e1d1-3b975763cb2mr1713634a91.39.1797543491164;
        Thu, 17 Dec 2026 13:38:11 -0800 (PST)
Received: from p14s.cg.shawcable.net ([2604:3d09:148c:c800:7411:473e:e9cc:6c79])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98910b424sm609991a91.0.2026.12.17.13.38.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:38:10 -0800 (PST)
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
Subject: [PATCH v8 07/24] target/arm/kvm: Use kvm_vm_check_extension() where necessary
Date: Thu, 17 Dec 2026 15:37:40 -0600
Message-ID: <20261217213757.2945959-8-mathieu.poirier@linaro.org>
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

The Arm KVM code can return different values from KVM_CHECK_EXTENSION
depending on the VM type. Use kvm_vm_check_extension() where necessary
to ensure we get the right response from KVM.

Signed-off-by: Jean-Philippe Brucker <jean-philippe@linaro.org>
Signed-off-by: Lorenzo Pieralisi <lorenzo.pieralisi@linaro.org>
Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 target/arm/kvm.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/target/arm/kvm.c b/target/arm/kvm.c
index 63a3e78efd53..dc1004785cb0 100644
--- a/target/arm/kvm.c
+++ b/target/arm/kvm.c
@@ -384,7 +384,7 @@ static void kvm_arm_get_host_cpu_features(ARMHostCPUFeatures *ahcf, Error **errp
                              1 << KVM_ARM_VCPU_PTRAUTH_GENERIC);
     }
 
-    if (kvm_check_extension(kvm_state, KVM_CAP_ARM_PMU_V3)) {
+    if (kvm_vm_check_extension(kvm_state, KVM_CAP_ARM_PMU_V3)) {
         init.features[0] |= 1 << KVM_ARM_VCPU_PMU_V3;
         pmu_supported = true;
         features |= 1ULL << ARM_FEATURE_PMU;
@@ -695,7 +695,7 @@ int kvm_arch_init(MachineState *ms, KVMState *s)
         return -EINVAL;
     }
 
-    if (kvm_check_extension(s, KVM_CAP_ARM_NISV_TO_USER)) {
+    if (kvm_vm_check_extension(s, KVM_CAP_ARM_NISV_TO_USER)) {
         if (kvm_vm_enable_cap(s, KVM_CAP_ARM_NISV_TO_USER, 0)) {
             error_report("Failed to enable KVM_CAP_ARM_NISV_TO_USER cap");
         } else {
@@ -726,11 +726,11 @@ int kvm_arch_init(MachineState *ms, KVMState *s)
         }
     }
 
-    max_hw_wps = kvm_check_extension(s, KVM_CAP_GUEST_DEBUG_HW_WPS);
+    max_hw_wps = kvm_vm_check_extension(s, KVM_CAP_GUEST_DEBUG_HW_WPS);
     hw_watchpoints = g_array_sized_new(true, true,
                                        sizeof(HWWatchpoint), max_hw_wps);
 
-    max_hw_bps = kvm_check_extension(s, KVM_CAP_GUEST_DEBUG_HW_BPS);
+    max_hw_bps = kvm_vm_check_extension(s, KVM_CAP_GUEST_DEBUG_HW_BPS);
     hw_breakpoints = g_array_sized_new(true, true,
                                        sizeof(HWBreakpoint), max_hw_bps);
 
@@ -1978,7 +1978,7 @@ void kvm_arm_pvtime_init(ARMCPU *cpu, uint64_t ipa)
 
 void kvm_arm_steal_time_finalize(ARMCPU *cpu, Error **errp)
 {
-    bool has_steal_time = kvm_check_extension(kvm_state, KVM_CAP_STEAL_TIME);
+    bool has_steal_time = kvm_vm_check_extension(kvm_state, KVM_CAP_STEAL_TIME);
 
     if (cpu->kvm_steal_time == ON_OFF_AUTO_AUTO) {
         if (!has_steal_time || !arm_feature(&cpu->env, ARM_FEATURE_AARCH64)) {
-- 
2.53.0

