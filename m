Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543509;
	b=THIzoImt8D//o20OsAmip0bZpWhbYfmxSlPQ0dyCUjhZu2agOu4T38Og4LDSotO6Ykq+
	 edl4yzFgImI2cqQoxmO+jyng+qHpmMo/K4dQnqNw2ICaoINkUC2KdPWDi0gYTwOr8Sv3W
	 nkUNEqyMcseTvmTljk5qucpdrfBqSpDymIEbKn3Ysm/A27gWx363iJ0PZ656XkGJWzGHR
	 mOOqwflp4B8RIqwvjte4hLOC3lmQzRx3WA/UaGEUMTDtL0aO/W3XVLozAaNToBIRT4XIi
	 Frhyzy1oIzmh/3vj2ONfDqLvk3K2l+Jwo0ioILOM0QT1+TxFYL/SSZ02ujekBiOfDCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543509;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Gfp51PLlf67b5A5in6MUJzCYhyc5cgtldNZyxdvH6Ec=;
	b=UKmmDZb3PIQU9QEJU+aYEDdUWcvHnLjywNSr+iLpL49DKYgJae/+fFqBeraTh3xzDqoK
	 HVkbLYQ3tMBpW81Bo8+DfB6BwCLGEU1NgBKgcnu+MCaGTcQ4RpxDpbQdFcEEqGyWROJxm
	 tYB1T9d7G5kVhtOD5cTSXA/6j9UDULZMcywKYKQOyoxeS7zbthMIUghXuGKgwLPLYtDiV
	 0YyOIe5uBbQ66hquxJ5Ug3d6+HzMCZizIl6qxzio4J4gSQ8W7EXr3yzIWYoZVWHLnxzNM
	 xIZOx4oM4tSIGS7v2NSny9NZsaH3qQ8oPoI2esQtEYHWsgJ8QcZj0Dcb+l0EL42qeGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Imrb1JGX;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE373606A331
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 21:38:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE373606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Imrb1JGX
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce3ecf37de5so933842a12.1
        for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 13:38:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797543508; x=1798148308; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gfp51PLlf67b5A5in6MUJzCYhyc5cgtldNZyxdvH6Ec=;
        b=Imrb1JGXM1GxXXRKL4N7yiEh52KoIR+O50Lnj9tglKPTvNwMLh+bBv9MBblGBPwV3t
         8pUGl4U4MjFegMcKisFyl/KOUoFodvYOLtqRxt4H9MYxys2iVAIrKbbd2rzx8FCwzn18
         KD69xGLc3NR5yAQtGd2AxEKkTjn6fwNpneAQE1WMDyonMmPcWS5VItZ2hVs6chXY+6Sn
         /L0KqE3a7gtPD5ofgCjTGsxDCPN2DS6F7wuoTETQYtUF40eFCNfz3Lj8JhaH0kIx+vZv
         ohlRqXNvlkVcLMaSey06WEPxWGfaDW/g27oJghwRmxF+I9NEH6UPjQbEKxUnXzkxGO55
         FFKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797543508; x=1798148308;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gfp51PLlf67b5A5in6MUJzCYhyc5cgtldNZyxdvH6Ec=;
        b=ygnbFYVs3QiT05w1PfJ+DF+YJ8Vj5T0Gv+3uFiD7fhI2q+Nwag4vF+VnHCaK1pfnDg
         ZYjfEvbGN4soFPSXbo4ksoQpFd6kf4uZruQUvMVlcIL2OkNswgvyJS8E6qh9MNPMxT76
         k1rdxRTO4O7voFcq2ELJrKhdo1KC6SmPgC9PK+7l6kvyDzFhYE+bn3I9dVnzaiEeHzdu
         kqwdQr3VHfTxo64tVae+ewlBvU1Iib8G9Rtse6IHfS7rChq6ZEU/1a0L3YE06ny9XCWy
         YJGtp62/yxMshqrgmTp+EGT5HfpqobPp0i8Z5LtoymFaDpdbEHPBC2MZtYxYnsst6ygM
         CTpg==
X-Forwarded-Encrypted: i=1; AL+hErFwzlmF0+eW8htHvdIPpvUfW95eu9U/UVc/1BqCPSrgAcw7YNkg7dKQuAThxhliqI9QX+g=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6bzftfa2WaCV7OlA7Q+sZnmwwIEMpcf3dhmFcghrlf1pM5F8l
	kwNXGjWj7Q23LDnF4nLRRdF9Zl7+G2PBT0sG7bPuWI9FQvnUAXpYo8of9//BwqXzlVM=
X-Gm-Gg: AZFdTZcbBCXqD1Vacl4g9/89F1skFElgdV78Q3s1DscJ1tnrnCw17pdOKnO3VJpIoPi
	SbloIrX9vWlVXigME9U51c7lgIQKDw353tf4ZPhm0OFHGSjOg0oOZFfIp1T7IU2zB/YSGOHYEDz
	OrZGQa38MUZMkBjDtQ/nMTXIjgZtzL7nbnMFwp5JzBwWzS+tfZKaaBfihpSjfa+b3TSnf1vhabx
	quwjnd4uazjP3lcndHcpAo/Vr4LBlX8amGYL1sB5e3et8fnsX6Wd7xXW5OEtLM7lDMU9UbfayN8
	adZG/e9GtvHNPBS1XBWrAYz2m+w5gpf0kcea45hzm/xhxnkEzmoNqxm1K1DG3DUxzIQ+DlQtjAP
	05I/mlajzAa84kxMB4NWDFcfpBY5JS7ZUU3JIfik1YsZnwGOHSOh/kvSL6VijWLbK18Ty04qo78
	W1vj/zKEWp2k1Oseq/9/aPaoLJK6430yrz2aF9n3yTi+nga7xJSj1kiz5TIOOvsqMFCRDMFFWdC
	qZXjkU4pD09PveKeNOmIDe79X+/w3C7jwyWHUijM2uj6+lr7k9uvUsp+Q7oVky2SJerdxvPbEoB
	VGKR7I0glHbuz/NHycCoHsdtDCKP4QvQlvHoZjl7mF/eLv0q954WT1JpJSaXYrD3QOBd9LGaIIR
	H
X-Received: by 2002:a17:90b:4d09:b0:3b3:c4dd:5437 with SMTP id 98e67ed59e1d1-3b96f55b2a7mr2603659a91.5.1797543508217;
        Thu, 17 Dec 2026 13:38:28 -0800 (PST)
Received: from p14s.cg.shawcable.net ([2604:3d09:148c:c800:7411:473e:e9cc:6c79])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98910b424sm609991a91.0.2026.12.17.13.38.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:38:27 -0800 (PST)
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
Subject: [PATCH v8 16/24] hw/arm/virt: Embed Realm VM type with IPA address space
Date: Thu, 17 Dec 2026 15:37:49 -0600
Message-ID: <20261217213757.2945959-17-mathieu.poirier@linaro.org>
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

Set the Ream VM bit in the IPA address space size when needed.

Signed-off-by: Jean-Philippe Brucker <jean-philippe@linaro.org>
Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 hw/arm/virt.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/hw/arm/virt.c b/hw/arm/virt.c
index 0ed6df4b9b9e..349257f53f2d 100644
--- a/hw/arm/virt.c
+++ b/hw/arm/virt.c
@@ -95,6 +95,8 @@
 #include "qemu/guest-random.h"
 #include "hw/watchdog/sbsa_gwdt.h"
 
+#include <linux/kvm.h>
+
 static GlobalProperty arm_virt_compat_defaults[] = {
     { TYPE_VIRTIO_IOMMU_PCI, "aw-bits", "48" },
 };
@@ -4058,6 +4060,7 @@ virt_machine_get_hotplug_handler(MachineState *machine, DeviceState *dev)
 static int virt_kvm_type(MachineState *ms, const char *type_str)
 {
     VirtMachineState *vms = VIRT_MACHINE(ms);
+    int vm_type = ms->cgs ? KVM_VM_TYPE_ARM_REALM : KVM_VM_TYPE_ARM_NORMAL;
     int max_vm_pa_size, requested_pa_size;
     bool fixed_ipa;
 
@@ -4087,7 +4090,11 @@ static int virt_kvm_type(MachineState *ms, const char *type_str)
      * the implicit legacy 40b IPA setting, in which case the kvm_type
      * must be 0.
      */
-    return fixed_ipa ? 0 : requested_pa_size;
+    if (fixed_ipa) {
+        return 0;
+    }
+
+    return requested_pa_size | vm_type;
 }
 
 static int virt_get_physical_address_range(MachineState *ms,
-- 
2.53.0

