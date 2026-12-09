Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796847401;
	b=MLB6cWIuycUlXnzBp0nIHz9xDw7eYnxkLryQ/ZrSlO7LTj0zpgS2YWAn1tGuJ3CVHsGd
	 mszl7Y+qcXH5dpE472tqa/18DZ89CfUlGjotvawCoNoXx0XBhB02T4YXaX7r0xesnPglL
	 1QJaqQY1BpJMvUvEXtA3YcxULNDkDIyOhQVX6Cp+VySb3pfrygQAUuDPyoq9onw3UaSGa
	 Y0X+Uh6ei19YaAiOlWJq1cnyrFOwbGGjJg9bowEkwsgRc/LfWG4N/NnRhYBm+ilmvuNB2
	 ias9Q5/FOFoWlv4mIuedT24dYWJsRq/eg7Eizja3ibpRQLGSuNiZkcQx9NUfNZoyRZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sQYbIzhYybqZKpHEFkom106KOJMNZUoms04H7LpX2sA=;
	b=fPq9iB/X8XjvjqCHnfi9AzAqMCpgYzV+7DuTAY5q3hj5Wi9f+1hISiM6mXcoDsDKVn5Y
	 MS4tAj5L5+xO1FQAhvWTzG1UKJTKdPk+bdVHEYUb0DS1lexjPmOjQQK15TziyjArZfUcj
	 5dQ2VdumpG1d2OCXcFUHGMBjS00k8tbOIrcAmjToerzbqRv5IF/aYkMFVQ3AjQs5BlLav
	 35kt4Wuhn49q8oPQweKg18mCKGJ/TAGCzZ9gcDSRkwQGZGzPjyCaRz+K06mcxWMLG+xjZ
	 l+ZlyTnlw2ceufgli/cqSlmkmtlyKGiUHAuRdpeGTqZZWmaN/ZfGlRS1hk9FdhzFVBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=tbVhplVX;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FA04606A327
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 20:16:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FA04606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=tbVhplVX
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f04b676219so9497565ad.0
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 12:16:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796847400; x=1797452200; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sQYbIzhYybqZKpHEFkom106KOJMNZUoms04H7LpX2sA=;
        b=tbVhplVX9xI0pFttQ2YYU3g0ljbyzwN3lHj4sOPZzrOpvVx6+P/WQuVgNe54RJb7eA
         eiEbGbwgZofCqfeoK5t+PWZZOluVRzvry/c7g9n3kHM8Jm888bWb1ayiWafk14vH1/c0
         nwDmK7Nt/AyfI2uLdhYEENeeTvr7vVq00YEqbQJ8UXH8eFNm3vDD5ZZZEj0Uy1jppePJ
         mhGUGBltCJrJh2xy0l+YplSvGtaU0W5LxzJiGj4LZzxYUiX+kfk6rNwjfds6k4iRxyQw
         ylonMzeQXx0TNAxuPpF5im3kDaXW6HKHs0sw/9DfCqWZ3wVj472EegLI8cGUfHvDnMmW
         6/Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796847400; x=1797452200;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sQYbIzhYybqZKpHEFkom106KOJMNZUoms04H7LpX2sA=;
        b=D2vZyU9KtrTI6tQOvEho298pzYEP20cOVytKH2CJ1lFn9N0FFs/l8tM9OE6GRtAMT8
         8Bvwtdulplo+Dkpg+q8LNJkroAz2+NHCeXyYJmMKNXxbnWJvSFJMU3AznVNgn6y9SVlY
         Ue2diQQkAQkzt+1ME1IMBZVxtQVwjkkEmWLBOfi3dSSxoBitBW4Dt1LxNeKmAdFD2QSF
         VGax+iaXkPzoYHmJ2dvO8kbFj5f6uoIizh4df2ZbHMqvJ7+fO7K9/u0TXo5KwkGZF4Tr
         ovzqKHdpac87iG4kMH09wQpVbdvGQMs/K7w3VRm+vEJfWYB6HswJtPqvZ1SYH1JqYHGW
         Tjgg==
X-Forwarded-Encrypted: i=1; AL+hErG6/3ds+2JaxqpRwhEcBO0jhN2uM357HU5zsTZmbu+nESQ+kp4f2pHhvKA8YgPXt2H+u7I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmHfLo7RLMgNgE1H7zKiUV04RyeZepcf5/iLhLml0Nxh3q+Bc0
	fD3u1PuanT0vR8dhE4VEPwGk4ZGn9Zj6ncrBpmHBGovuoa60QkNU9vuNImFsFlpesQE=
X-Gm-Gg: AZFdTZeALy+yxf4yYVUD3ObvuWx73MwMVuhHeS73EcxKvmOpBkAAriASYAZ95k6obxu
	IJSDQseegvBuTGbTaw+jTKYAyfUabbppIh1k782j/SzK1U9EUVjmDyxWUHDBljFP0PUQW5PaZtw
	rPbkjIqxjPJhCNeTqJxDir4+CkMqTwI1SHW3ug65/dgPoSFSVCVrXGv8utg/7oO4HWdPxUYO1aF
	j6ATNqYbIrUYsMBitnhkem/w+LFjip5mGE6IpgB4cS6qKCJTE7PBAXI5q53sTreDALmYWjd8afM
	2CzTtycti8+pmAl8wt7Zw7CumNFY41NFRjWqn3+xISFfC0JoKQ+o+VGZXvkOQf4u/EOLnidTaEG
	4CyPgPpPwLND7c9kohKQpD3Kh/NMu1nHJbsbpNPr6Xsi64SWb7FYi91Xj26mgmjjOZJeFR+kuaP
	JxXyt/M75l1OIj5HS4YIaNoE8OC0Dys36QgzMUN5XC2MVlNY1prA54wox9yJqrzoOWc8PI92UTE
	+bbI5LQ6e4TMqF1do6YX/Ss4rSVI1rs+KvWiwsFUrN665sD+l2g2c+zJr9wN3VXDYxmFlO9yU6B
	vBE+TsqFFzM2wZtD+SjfxE6294v5DpLTt1sIvElmnH6xRMamnPLbAex6qIgnUzipV5fvNtVjkz1
	h
X-Received: by 2002:a17:903:4b07:b0:2ed:38c0:3328 with SMTP id d9443c01a7336-2f42c5725fdmr34504325ad.28.1796847399898;
        Wed, 09 Dec 2026 12:16:39 -0800 (PST)
Received: from p14s.cg.shawcable.net ([2604:3d09:148c:c800:e9f1:78b2:5f84:ec43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c331a4dsm23896295ad.6.2026.12.09.12.16.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:16:39 -0800 (PST)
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
Subject: [PATCH v7 07/24] target/arm/kvm: Use kvm_vm_check_extension() where necessary
Date: Wed,  9 Dec 2026 14:16:10 -0600
Message-ID: <20261209201627.358877-8-mathieu.poirier@linaro.org>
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

