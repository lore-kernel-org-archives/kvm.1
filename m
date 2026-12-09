Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796847414;
	b=AM5rL7P71ytVI5zLb4QOaBXtjLJQjY2HbiXVjWb+Z5A6RnOspndDZT0eU3Iw5lq4dzFU
	 RfiPW1aP2DHa7YYk6DfgFcTsgNsEuYFVfoR3gm6uE3WXLlGYporMTmwznlXtOOt+bhrmW
	 M24vYfc0AYbvwWlfQpjnT8mx7eFHiIHIPbfMcgZkHmJzXt30rXLDGmhusbRZhvX5knaVL
	 VQZY5kzJOHfWw+vtCGs4gB1b6dHf9u7E7i/AQE537OcXueus8Ev9+wGnbb/ngnZCVy8R8
	 z9hMHH9eLHmzsB0ODGIvOEhqHF80jJ9LIwcw/B6i0FM4msdLlfL9tVFu1cvecN9gciQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847414;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Gfp51PLlf67b5A5in6MUJzCYhyc5cgtldNZyxdvH6Ec=;
	b=1l00tnaX+H23XYdzB1RB2C2E9Xa+wA+CNLDE16CbOMXCcyNQ6I7rWhnZmqv74W0oA9xF
	 k8sw12oV167c6Bjda9U43xTw03AvaGk1JJ64BZvpFymtg2U/heelV2UDwwrDYY65vIqbi
	 XQX0J9cZuUhjbTlWgPdHCUHhH7Jk8L/utOHdMSaPBD1nHzPCi4h1jWD094sVdYZPQaO4M
	 dvG2e12bI9mtNMOHCqaOxwTX7q7xddQUf8vjSHTWb/+45h+xWqYhDsMDKppoynIvhe6AL
	 Lc1xdIqaWjOKZDmz1K+ZhJfzxVXslg8z2GOHTYu9m5UxzY07HCkDZYD3Dnfw8MKEquQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=S0JYx7qQ;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AFAC606A32F
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 20:16:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AFAC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=S0JYx7qQ
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f020d0169eso7999925ad.0
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 12:16:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796847413; x=1797452213; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gfp51PLlf67b5A5in6MUJzCYhyc5cgtldNZyxdvH6Ec=;
        b=S0JYx7qQJ1SVypwtCx/dIq0/z00j3T4e/fTLHsDjZxN4saShq7Jd6s/vgBmJ+biqHd
         N7ezlqVedPnWBdVYfZnfU839L/BBzu3B1L/KCDYDpLiRyS5vkIg0sTdufx9HgVdM5woK
         TrbgzyfdimhR0RhdF+K5TpwoxkX/usChQQTq/h85ru/oTV9PMbOoyTkjSDCP4u4/VWdY
         1txXN3rWXc/aUJV3VxISrifwhWeHnRfMv0ghjOd0b22p1Vxdl4vvv1yjttgJlwcyeP1K
         KcZULDlmFlM83UdlhnSWwkdytg5yLAHihk3U5JjVOBfqqmSJfBw2TUloYKt0sLt/GBJR
         2bTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796847413; x=1797452213;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gfp51PLlf67b5A5in6MUJzCYhyc5cgtldNZyxdvH6Ec=;
        b=Q7begchxYb22ZSbPQqrhC791zA1C4/ZdJyhc40KHJLw7agvgiT6D4u0/j3ITN4ruRR
         ENOQNHp5hznu3JDN4HZeVhitnIV7/MlowmSYlIAopv25INKT9hsm3UyTy69fZhEljOls
         lPnYeWW2wi1varNL/c5R6DmSQnTB1mFQVNOxOHvcUKTNSrPzGiTbB8KgAOBZV9u0/wZk
         QtmMa9X3h1QHKZdXgWXqYuccDyuJMAppFp+WvYZ1MTIbegYpBI4Au3HQ9vOs6LSIMsRP
         NicedPN9gzU6lxRZU/21aE18BQ8LbAQc4lnU527BLchPYH5bZVTASzhALW9h74UvrFe/
         d8pQ==
X-Forwarded-Encrypted: i=1; AL+hErFPsAo+y0RZHhGlNsT3+1gmxGy5gyaMXSv3BUmzSFQyrkzg4jaImELYgzqd3zAXRimqAl8=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3Js/r8OAKR1Vnzf6AWzHgdJLoWl+OCfcHg1hz5LHCcDXbaEhn
	iUkhr4SRCrScRjfhZSK56cay6joJqTLIYG8dMSbrszLWRperH+diR2XiPaT5Urd77UQ=
X-Gm-Gg: AZFdTZfL3GJ1fmjJ9/+5e11wYkL/JK0ZD+CbwAejEAaxy0Vl/JG0/4qs4KRbak+0c+L
	3hcYSr5KjIDuUV/8ZskaNPXu/DWTvuVOC2z/ogu5Wil6uXtOveX653gRgExc3WFQYeIMaV+62fR
	MJZJPUItEwIEldZCPr6RVGyWGAUI7ax3dx3vs1/1/L1wj78NQOAQbn3iacHqN5dRdAU9hnr+uum
	EjqKSoI6Q6eRIhPB1jQwFJM1z4qvxqMfI+uyxH5I7OHkUng26lCV6CxyBPFV3UyQi7Oc8jvLVqb
	u+YqT91KT3TkgW2bI9Md2CY+msMSRSS56Op/rp9z0UyeB1SObDQSvLC6SKJ9wMsC6taseKQjZNo
	6RA8Y8hlMh3OyQ1CPDyav2fHXBlSBjB8DJ65nPGze6pz5PXFKqjqpp3Mt/ULporTn+YXDjI4099
	hF/4oSfefGnR/SREfjtr85LiMndfKWxn+kRZrdhtm2HW1HtSbdlFOQc7GBiTGcfw98cmKtdkZed
	KD+YwjJxn4wC70Id/VuAamoPwi8BGlBMVLxXm5YIYR4b56ff+870750sSdWJM9UVXQPnIzF3Nwd
	6S/Y2gpBrcTVvR10CwCnQDqP7pHBdSOgbd0tXg/FQW0Vb3RI2I+kvu59
X-Received: by 2002:a17:903:1b04:b0:2e8:7686:4d46 with SMTP id d9443c01a7336-2f42c53535emr40932125ad.34.1796847413339;
        Wed, 09 Dec 2026 12:16:53 -0800 (PST)
Received: from p14s.cg.shawcable.net ([2604:3d09:148c:c800:e9f1:78b2:5f84:ec43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c331a4dsm23896295ad.6.2026.12.09.12.16.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:16:52 -0800 (PST)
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
Subject: [PATCH v7 16/24] hw/arm/virt: Embed Realm VM type with IPA address space
Date: Wed,  9 Dec 2026 14:16:19 -0600
Message-ID: <20261209201627.358877-17-mathieu.poirier@linaro.org>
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

