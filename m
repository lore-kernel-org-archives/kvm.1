Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543524;
	b=oOXsWabBMI+TTwrUvVFTujo4UgKLWOf/gBJWm2ukg8K3IBGjiyzEsRbJTdbgLBmWUcum
	 oYWJdG16GKizt/63AJTTgztwo/FZvSUBuNFo0uKPAET6Tg/oD+4BcGMsN3SD4VVJLDWnA
	 NRuAcmk3LqSyJ5+EUCxcgDk0fsWmDudpybMT6AQ+njRrPiQEKacFkCzLa8eveITEI6U4L
	 q0PaVSXYRriUdKCOBolyTm4ss+NoBXJvNcNpWE88R2hjK0WAhCMFrwr7mK3Z43gy+n56S
	 2u/1/sFJ5nu/kldkZSvZ5gBqLXN6aVdc6OUpsyC1lldgoCPxAsJUbAvXylgtflRHtFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543524;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=y+u6Yq2Kmh1DA6S9pJr7fqXJM24Inl6fgSOuDXL+1Qo=;
	b=bpIvliAWtqRCIR5EsEOEN9la15ELX6HArCm+lKQrkHIs7r9OvXdrcFiy04LhUHqxglze
	 r6eqmBr8eP7dqHlbq6IYr20eu+ZREtm3bGxnwnKU4s/uQ1wzuN3lQAstBqvx6bwtV2Ol8
	 S40b636XvUcjgaTqchtroAQ2TmQ+TU2DDPFXzyUvQTs2wrj2dQL1MySZd44yL20M9SgVR
	 R/lJHQfBqandGPoPgAB995RFh5CufeV6u6Yc4t77RVIM9/ABP+NhSHJpbTLNFEhsyqoOJ
	 qQXZYA6FkrH6+5VGVzVdEn9wMqpEm0zLXIBnZ8RshKv+1AEvnVOs9UdEScLF6yTN+ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=wnGNkGGo;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C328606A32E
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 21:38:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C328606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=wnGNkGGo
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce1525052a1so525692a12.2
        for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 13:38:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797543524; x=1798148324; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y+u6Yq2Kmh1DA6S9pJr7fqXJM24Inl6fgSOuDXL+1Qo=;
        b=wnGNkGGo1I3eauxZHSavXn0pUf8V1He7oAlsd584SXPVytXP90okdocmVkup240O6w
         WxiB1hVMkhQ98pDr6Q5UoM/O6zDjaHy7rbJBU/1lujngk8DywBSMwtFzIIayHHLkaMib
         fgZN04LJ8qun3L91gc/wz7HoxLye77X/csijGF+IrE+F70gzopC9kRE6U+72kjWsW3Y2
         umrLuGaAl7LM3VSNd1S9ZoGvm137nGN3A1iIimuFfG8Ltx+7bd1R140sXalxDRdqdRlY
         5cD09GtIOD2fQb0hK8JHs4Kf4etU+iCS0L/MePUsC13WGkFOTU7aM/jfOuYZqA8CtVm3
         vlZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797543524; x=1798148324;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=y+u6Yq2Kmh1DA6S9pJr7fqXJM24Inl6fgSOuDXL+1Qo=;
        b=AzvD0zfhfxbwz5JcSg/1sdP7AIQLmDuuPKNfQDicgv9Fv05Ijy5yDkZVBGsIBmbUFs
         T3+nWSTSLfO2G1YLJDWPxjcNvJWkurNTStieEXZzIMhBV/So1a0tiYS/h0TGrnZdK4Y5
         mgxwn0ax7mV2UxNDQHl14oBRbo7a1F0C9gMkHMln9AH8GTyk3Txmtwof1qGb0Id/2KWw
         jT1DhE8Z1zWBFTRX/rd+dlNJTbLdi/gMuthS0P3T+UcGC3rtZmlSaw3R59YLx2vdG6fk
         Y8+IefIXW9Kqtzr3voH2FocbbH/y+zc2qODQfP+2G0cAYk1rk5xZFR/IDpd7xvGrd1Al
         R07g==
X-Forwarded-Encrypted: i=1; AL+hErHBM8AsYQMbdVFPehNgb7XEsdYL1/WIo4fJ8QHQ+yjqldHMl2n2JZWvAVMVp/IDyq3ueH0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEERS300N/IPGuLQGoS11mkwJkqwkI6y6IN1PlZbbfRtFiOx5zW
	o/Ox/9O8oEouXTmPrf5w15exT2KO5DYEghTuh34pzrSkScmINobQrTfh+7LgEyknRD4=
X-Gm-Gg: AZFdTZe9Yp2hbCJxNqTkU2GIRGS7M2tRJBYgn4DFOOYxykjnEt8YszNcZNsU+vhwdxx
	6qcMloMIaIdjDU1N8r+iY9h10kXSbsM7KJrEfngQu7j7AC24dV+a/WpRkAl1L0xaD/BwmYssSRW
	cxe808+xAlduBrzMtNV/5I0OAEJlwXY79DN06EYaItAW/R3GEzsFz12kwqy4gAAKkfiCA2+2HL4
	Q3Zur2N/J9b+9WNvlTE/g8h2+T6ZTJVwacSvXPOQidJQM17rTx3WnRg6Bc9GF5CZpb4BGDXCAo9
	dILp43vCOZPPWj/I1ZbbzT/ZZIw9w01lVgy51ziuFTnywOA/aQ9zHzw2fsC821OCpOPcNUqNbBP
	f68nwvh6Ym21VFttwrfSeN3hNYR9+G6/SmxouSGYuMrnSEtZd1GnVhRUotVtXhS0SIiMIsY0Iu/
	pa0NIvxaNZHksCCLoaXHX4HOz0rhmEDQ/MK6xX3+A1+lBnpVHx8IY7NCBIRUML1ChOvVCksToDT
	TMA/k3zyKBWfkgsVaLFpEe7XXaiu49gTz12AIwcb1dDbhVdK8XGRIIgyCKwCj4vp8903jUZoyM+
	mIgf+y8v7EC9wcnS3vM0XLQe3K2W28HmgxA5BfHg1ZMskitTosduJHAixYo04rqKeXJqIg0Zw+C
	V
X-Received: by 2002:a17:90b:4a81:b0:3b3:b0f4:1bf5 with SMTP id 98e67ed59e1d1-3b98f68ece5mr21169a91.25.1797543523621;
        Thu, 17 Dec 2026 13:38:43 -0800 (PST)
Received: from p14s.cg.shawcable.net ([2604:3d09:148c:c800:7411:473e:e9cc:6c79])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98910b424sm609991a91.0.2026.12.17.13.38.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:38:43 -0800 (PST)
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
Subject: [PATCH v8 24/24] hw/arm/boot: Skip bootloader for confidential guests
Date: Thu, 17 Dec 2026 15:37:57 -0600
Message-ID: <20261217213757.2945959-25-mathieu.poirier@linaro.org>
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

