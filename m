Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796847426;
	b=aw618P7Wo4drCrwbchSchsssFUj5KOoqNP0SJ1RNyJNNJaNE7VufwgSq2zQlTrPpXlAy
	 izgxnsJTksx1D1wqDsiXqeIPpA4L+bnlDVSJg62y6J9iFReijFsHxDP72+idzqvu9KruQ
	 tVs5uVHTyOQk53jtaxHrkLdwpGMvf/uV+TXJkm+58q5eyuhk8hv1PK2eSerrj+uuN+ele
	 GVpUR0BNxCV2JHUpEcbdJ9JjazLkEhSGLHPQsPGEtQwkQfmq8fvFD3iDNGqzb99V4d+82
	 4NbwVtHnBHfSsNM45Wjz1oel25lz3AlZFnJgUwMg1u/Z0Yn8FpO43y0rGS+y2tn22+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=y+u6Yq2Kmh1DA6S9pJr7fqXJM24Inl6fgSOuDXL+1Qo=;
	b=5o4qhCzXr/bpvEVrIZEFLAGVYGNoyIYQOr76kTp0N+72QjmrKZ5OCaPZiwJ/Ii8KnFxl
	 PMg8kjYsNbhv5j8x2SgE0MA2eN/G+aFjmoU+hJyK8cXjaDpjtHIr2y2AaFAthWTxmvO4x
	 dgip2hpbBnHzLbxRpDK7m6cSzfpPb3Nzd/oGw3jvJ1SR2Bg9Lm6f7ZIvh7dGVA59EVLjH
	 HUIl4VbOOxeTipX8tXjZeYplAtfH8dj7e3ZEZT8ub91C7hV7egwwWbNBrh7BSFDq7WWeK
	 132KSFozZEeTzrAumuvSLE7QuFnnngKYxrpg0A33bt1zh31fjwwdOatgfreHXsReCag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=tVxnw2Ih;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAF96606A33B
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 20:17:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAF96606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=tVxnw2Ih
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f0464dd6b6so8741465ad.1
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 12:17:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796847425; x=1797452225; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y+u6Yq2Kmh1DA6S9pJr7fqXJM24Inl6fgSOuDXL+1Qo=;
        b=tVxnw2Ihw62wQOe22OaDLRLNwF7VeN6AE9L/iSmNUn4nSRr6xrKZCY2UOEpS7F93EW
         8W/NdPCtvB0Cv6KL0VHDPDSe5cxoURvHkNiWoja80ktoVVYtas+Lt//7Gd380ypPLMGA
         CGVloKjk+NnTCF8CiVv6AVKXT7ocRhQY3j2MlrhQ6jwkCFQahhvDQB/xp2ifPBD8kPtp
         ex730PsLH/Bmng4rLqcX2SaolEXJ9wIo/zXkxOCili50dPr7RWoXZD27pA11eIsUYPIR
         oWWk8nbrqhVGx9rQRCZXneAiJdsfsrE5Nt2HxRmpIgEgB6xdcbXhlELt5FAlJLN8+bM7
         +UQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796847425; x=1797452225;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=y+u6Yq2Kmh1DA6S9pJr7fqXJM24Inl6fgSOuDXL+1Qo=;
        b=gv48Y0p93xk7UuSl3aybtJoJkuaHgug6S/KvWNPpeu/QzEWBl31Js11OsgCoVc0acQ
         zNG4Xyw6yINUdFNGx0tZbD3/WOp88jvlP3G/rIMpQ0VJ3r+XxwpUl7EicUR+BVxQCQS2
         V0vYlgcUreS7m5GZSRmfQPVeyxIG5LxnPsc3+tAXziXxP0kSKdVU66uC6o4GZuGNs6jw
         ZLdMuedCb/peWnMUoezOZ9og0D6e1PPvNBiZISljOjLDYar/dcY2hSNhGDsRvQgj+vbG
         k5p+/+8CtbEn+uH3tWoelMXC+UWCdBmv4gebz7I1DCfv76ZBm456EIg5PPxryy7qLYbJ
         YcLw==
X-Forwarded-Encrypted: i=1; AL+hErHTTV9f8dQY7fQmPFoo9xnwexEKPROCMOedfwR+Ofy62m9gsDuYZ4RtbmE/oXp5+Q/f/oc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdsckP3MymjksVmaDQ2jEPsB4oTsfvSi/8uKJl+u+kwx4W8/cC
	3Cl6xQsWMpqq4lfW9Z9eIqIbyliKYtasmJrqn41t89kplsMdMpQSJJYtbl/n/pMTV2k=
X-Gm-Gg: AZFdTZc+L3ds2FHlgwS3kP235mDLckbkL1D6q1NRgKfZXBWnqldJ4z0UblQCuOVRydn
	afPId5LZflK5a+5qYUE13KFy/MzKdF8MvE1Gh6dikJ6VJ6hpqjr2HLrSfBn8GQv+JLiC+r6OcJh
	DSSGiMLyj0/0BzOVjJhdYTff77mQb6ZSL/yN9O2Q9f7VmC4r4TatecalMk2bYy84R0acm8ZPuIa
	mGJtYVEDEI+i+YmT1REbV/JoxTvtg6fqsl1tsm8ORqWpdDmY0pWtnf6XuBOioJSQjlxQKI6DTf6
	6EfYja6ZGB5uSRUuIRNy9BH8F3zvRUbwGSKFTBcW8uKvZJSmxscvVj9X0xhA26GhkJUMW7M3FNI
	ZzeZm9C39IT48rxBjvFxIBWf5Hm1cuqdp3OVVAPnJqhzRKTBERkeVEmiY8TXuJwaxsC1lkfpeS2
	5wU08kxr7Am0D/Cnj1WthrUpF6H+OHFbMvWJTTjRKtSnMzU7Gp9O3oIF8cBmK0U2JP7hTMY/rNs
	ATT5azx6IW1t9dGoGMlRMPbK5vAttPE1mfoK2E4ecGtEhm0iKH378DV2EKQGbKBIn6lZFJHeIxf
	X0IPFywnEUBMMAK54BiXjJhLfxk0fjwEFwrDxVjJZw0fF6bbOkyf9n4=
X-Received: by 2002:a17:903:2f10:b0:2f0:3d6d:a089 with SMTP id d9443c01a7336-2f42c3410c9mr39467035ad.1.1796847424927;
        Wed, 09 Dec 2026 12:17:04 -0800 (PST)
Received: from p14s.cg.shawcable.net ([2604:3d09:148c:c800:e9f1:78b2:5f84:ec43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c331a4dsm23896295ad.6.2026.12.09.12.17.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:17:04 -0800 (PST)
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
Subject: [PATCH v7 24/24] hw/arm/boot: Skip bootloader for confidential guests
Date: Wed,  9 Dec 2026 14:16:27 -0600
Message-ID: <20261209201627.358877-25-mathieu.poirier@linaro.org>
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

An independent verifier needs to reconstruct the content of guest memory
in order to attest that it is running trusted code. To avoid having to
reconstruct the bootloader generated by QEMU, skip this step and jump
directly to the kernel, with the DTB address in x0 as specified by the
Linux boot protocol [1].

[1] https://docs.kernel.org/arch/arm64/booting.html

Signed-off-by: Jean-Philippe Brucker <jean-philippe@linaro.org>
Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 hw/arm/boot.c | 24 ++++++++++++++++++------
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/hw/arm/boot.c b/hw/arm/boot.c
index 9b3d3558bcbc..da4f399a3026 100644
--- a/hw/arm/boot.c
+++ b/hw/arm/boot.c
@@ -731,7 +731,13 @@ static void do_cpu_reset(void *opaque)
             if (cpu == info->primary_cpu) {
                 AddressSpace *as = arm_boot_address_space(cpu, info);
 
-                cpu_set_pc(cs, info->loader_start);
+                if (info->confidential)  {
+                    assert(is_a64(env));
+                    env->xregs[0] = info->dtb_start;
+                    cpu_set_pc(cs, info->entry);
+                } else {
+                    cpu_set_pc(cs, info->loader_start);
+                }
 
                 if (!have_dtb(info)) {
                     set_kernel_args(info, as);
@@ -821,7 +827,8 @@ static ssize_t arm_load_elf(struct arm_boot_info *info, uint64_t *pentry,
 }
 
 static uint64_t load_aarch64_image(const char *filename, hwaddr mem_base,
-                                   hwaddr *entry, AddressSpace *as)
+                                   hwaddr *entry, AddressSpace *as,
+                                   bool confidential)
 {
     const size_t max_bytes = LOAD_IMAGE_MAX_DECOMPRESSED_BYTES;
     hwaddr kernel_load_offset = KERNEL64_LOAD_ADDR;
@@ -873,7 +880,8 @@ static uint64_t load_aarch64_image(const char *filename, hwaddr mem_base,
              * bootloader, we can just load it starting at 2MB+offset rather
              * than 0MB + offset.
              */
-            if (kernel_load_offset < BOOTLOADER_MAX_SIZE) {
+            if (kernel_load_offset < BOOTLOADER_MAX_SIZE &&
+                !confidential) {
                 kernel_load_offset += 2 * MiB;
             }
         }
@@ -957,7 +965,8 @@ static void arm_setup_direct_kernel_boot(ARMCPU *cpu,
     }
     if (arm_feature(&cpu->env, ARM_FEATURE_AARCH64) && kernel_size < 0) {
         kernel_size = load_aarch64_image(info->kernel_filename,
-                                         info->loader_start, &entry, as);
+                                         info->loader_start, &entry, as,
+                                         info->confidential);
         is_linux = 1;
         if (kernel_size >= 0) {
             image_low_addr = entry;
@@ -1098,8 +1107,11 @@ static void arm_setup_direct_kernel_boot(ARMCPU *cpu,
         fixupcontext[FIXUP_ENTRYPOINT_LO] = entry;
         fixupcontext[FIXUP_ENTRYPOINT_HI] = entry >> 32;
 
-        arm_write_bootloader("bootloader", as, info->loader_start,
-                             primary_loader, fixupcontext);
+        /* Immediately jump to the kernel when guest is a Realm */
+        if (!info->confidential) {
+            arm_write_bootloader("bootloader", as, info->loader_start,
+                                 primary_loader, fixupcontext);
+        }
 
         if (info->write_board_setup) {
             info->write_board_setup(cpu, info);
-- 
2.53.0

