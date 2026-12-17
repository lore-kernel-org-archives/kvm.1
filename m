Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543512;
	b=uhrMnoJfAUhndPL4X8P2qzoXmQzroVOkVRxxF2RwYlXiBvmSjjuktuKvwlCjbioIgs3Q
	 6xB/THaLeBD9cJwiFjZk3xHEskoP3kpLz69iJKdAWtDkqEwYlfEaBk6AMw9OF7BeJHI3a
	 IoErodUbvp9Kyp92CWDV9t8c/5i00d1mLLhaIbQJ9eRIsWvVri21OxjHyYi7d/MF/ir5v
	 eLHGuriUFLWz/SFn44fUQKpIJ1wuEm1TsKJqyzY0gEwhuBpKB1MbgdlMwRPKHWuYY2hjf
	 Zw2PGTU8BbZho2dyv2c1F/hZMwxflk+/Id+vbqVd2AF1BbdMZ3kcPxzdHTEdLWc86Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543512;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kH8pQhkREIU74SHtQ57ILotvinGHdRLLkwynIXqi/JI=;
	b=r/b3IY8Osb9l153vMQXzg2W0Ez1DNXqncXfwQKftq6ZQKa9WmRa1s5tq6QFSg1AfJjY0
	 Jht3fr/jy1Ll5uCL+q2pcp2XRX35jEoyoAiwyG9s+p9yOHzCEuonqSSBpldur3+cWdRQo
	 LtWyH3Z7NwOxwP2EOUk3BQO+tBSfrIVhPfw0cYC/1omIlN2f/EcTOyMDyfSLQTI9v3mT5
	 A8XfG7Uw5UjjXSUNjG+YXVxg8papvOc39+6nwmNHKpG9OcMkt5blsjeq3h+EOVzFYLMWh
	 2oRw0magWL9VVSnyvvNFlB9fCJi8fQgrdQNE5b+XQ/o9LLV2UwE3Z0c2pzHKVPNG0Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Obh6kIrn;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9D3F606A31D
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 21:38:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9D3F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Obh6kIrn
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b9818deaafso311631a91.2
        for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 13:38:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797543511; x=1798148311; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kH8pQhkREIU74SHtQ57ILotvinGHdRLLkwynIXqi/JI=;
        b=Obh6kIrnj4lgLno5w6QdSvW9KGZM61MqVSNfi46Qcl9+lO7YGIf6d21zyAkVxXsuC0
         5x5+45MQhDuRwG+kjcBklwb7bP4GLoQCZS+NqFzQZc834x833zzj9ZtcM2zwqlzswDrb
         ribK/pAHnsXy1gH/W3uCfj4vMJ5tjXdr7hYZ28SKB0d2ObhVroSV7lqFsl4TPfRhpSi+
         PkVzyH1SYcUujz78GNJUAKPehR+XoCkOdUdnAngQpeWFDHFKiAkbax/JUjD4A4HBhNg3
         AzkGhtK09gBo6vxPszXa4ACztFKWUWyCMdtjj1dZYoibyeIDSx9aU2H40WDr7UvLUww3
         0ctQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797543511; x=1798148311;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kH8pQhkREIU74SHtQ57ILotvinGHdRLLkwynIXqi/JI=;
        b=2W3XLBpBMpWFNDyBZA01kGuGtY4Gdate5OXkFMnUeIO894L3OaQiSEUM/kKXc6hPgE
         1qnh8GaMNIUhfkCwKYc0kkzmZGnpu0xWjpuj1xwQikrMuJXhHqsOx6MKwkGpzRiO8Yyc
         DeDhVPfIkrJ94i0hupGNToFiTMs6etwAoaLUVEm3vfVCFY6rOeP7oo5bBh8mBPeooMqb
         E+xbncLxlk6AQfC6EZPnFo3yfMVo2mGE4lisgj31hR+0cckK8391FvY8J3Bnx2yopgPh
         JxgsoRQBQb3QLqzOGrPLF+eeTl9NjF6wCNR/AnkqiC/NnoNyNQBK76QsTvf0mK5a/6zi
         8Rgw==
X-Forwarded-Encrypted: i=1; AL+hErHi6xymmwbhtUKiCD80gVO40n8KLNnFvmSm4wNiyWGyD+MNroj63aWX3doGVBlLqboaFRw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSSOQ0s6i+zX9M5HWBS0W7cKcCZLyLpZryUCaGdW2ATrAnaztc
	SXtLCXHsQSbFd6w4DjJ7E8Xos+QcrLS8igJpHJpjnMZqgAAsOmzjylsCcH5yGJuehwo=
X-Gm-Gg: AZFdTZcZ1TpZsSlhjqy+27XqSFAs0bQPfJkbmpQKgHrIKOVDJGLyYa4uW9OJ32ZRy2f
	aM04cI/AfcNSdSEiocdCLVl7b/SD+AymbA4mhYKtJ4vhcQfZAX7A2FEx4J+pN6GrQeJdjDMdCV8
	ifgyBNToLV8Q0yL+JAShmQtB4oLmmRbuhHdRGknm3bXVm+N5Cq9t9gRPmvn8j2A8qECHGM7r8XW
	eaG8aE2R8SHPYRtOmOaqpm0+6OI3xO9+sj3MPJJaXBvMeInSh/y90vXw/vsNY9H7QlCrQHkq7i0
	Xnoqo8Cf324z5LcvbyZ9rfE47AExTq6uZqNmzVCv+WyeIsTaPSj6qNGwaLHg5L2nNZiciiPBPWR
	QnXpEv1+0SkJVumOGL+nYTexmeuRFy1GVKJh9tvjZpRth6uL49ZucysVfMqJshrQDOt5cefgq30
	gkftWQafM8iAuJVxeJICdYbUDH4PeYUA77DUlk4bd+g+9jQI1+UPrV5VtZQnEnbxman9hu6lCD2
	qM7MLcM8HP49VSs0UOERrK1Gg7O3AGRHOdKtoej1aHYxtgbqRQqdzaBnAsa/zKh1uCsSXo+oE6g
	miXOZoaXkTzDppu8QrpdmEkMcG8IOLottJLwjZMP6w5ggoplbWC9z/vGVKXRiUb5JZEIRII+kI5
	3
X-Received: by 2002:a17:90b:2e41:b0:3ab:36c4:b4ff with SMTP id 98e67ed59e1d1-3b970235c68mr2652742a91.24.1797543511072;
        Thu, 17 Dec 2026 13:38:31 -0800 (PST)
Received: from p14s.cg.shawcable.net ([2604:3d09:148c:c800:7411:473e:e9cc:6c79])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98910b424sm609991a91.0.2026.12.17.13.38.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:38:30 -0800 (PST)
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
Subject: [PATCH v8 17/24] hw/arm/virt: Reserve one bit of guest physical address for RME
Date: Thu, 17 Dec 2026 15:37:50 -0600
Message-ID: <20261217213757.2945959-18-mathieu.poirier@linaro.org>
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

When RME is enabled, the upper GPA bit is used to distinguish protected
from unprotected addresses. Reserve it when setting up the guest memory
map.

Signed-off-by: Jean-Philippe Brucker <jean-philippe@linaro.org>
Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 hw/arm/virt.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/hw/arm/virt.c b/hw/arm/virt.c
index 349257f53f2d..9dd89f39a044 100644
--- a/hw/arm/virt.c
+++ b/hw/arm/virt.c
@@ -4062,14 +4062,24 @@ static int virt_kvm_type(MachineState *ms, const char *type_str)
     VirtMachineState *vms = VIRT_MACHINE(ms);
     int vm_type = ms->cgs ? KVM_VM_TYPE_ARM_REALM : KVM_VM_TYPE_ARM_NORMAL;
     int max_vm_pa_size, requested_pa_size;
+    int rme_reserve_bit = 0;
     bool fixed_ipa;
 
-    max_vm_pa_size = kvm_arm_get_max_vm_ipa_size(ms, &fixed_ipa);
+    if (vm_type == KVM_VM_TYPE_ARM_REALM) {
+        /*
+         * With RME, the upper GPA bit differentiates Realm from NS memory.
+         * Reserve the upper bit to ensure that highmem devices will fit.
+         */
+        rme_reserve_bit = 1;
+    }
+
+    max_vm_pa_size = kvm_arm_get_max_vm_ipa_size(ms, &fixed_ipa) -
+                     rme_reserve_bit;
 
     /* we freeze the memory map to compute the highest gpa */
     virt_set_memmap(vms, max_vm_pa_size);
 
-    requested_pa_size = 64 - clz64(vms->highest_gpa);
+    requested_pa_size = 64 - clz64(vms->highest_gpa) + rme_reserve_bit;
 
     /*
      * KVM requires the IPA size to be at least 32 bits.
@@ -4078,11 +4088,11 @@ static int virt_kvm_type(MachineState *ms, const char *type_str)
         requested_pa_size = 32;
     }
 
-    if (requested_pa_size > max_vm_pa_size) {
+    if (requested_pa_size > max_vm_pa_size + rme_reserve_bit) {
         error_report("-m and ,maxmem option values "
                      "require an IPA range (%d bits) larger than "
                      "the one supported by the host (%d bits)",
-                     requested_pa_size, max_vm_pa_size);
+                     requested_pa_size, max_vm_pa_size + rme_reserve_bit);
         return -1;
     }
     /*
-- 
2.53.0

