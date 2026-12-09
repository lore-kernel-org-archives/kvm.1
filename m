Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796847418;
	b=ce0//IV6HYrRrvdv7i2osK/1gXW43i6koQzTLXpeaQb/3k0ypNjEh+fe7g+dhyssa93r
	 vuMBGqzCQ1gOnWN64GS9bx+byIvEJ4Dpw2YZ1sjbpjHZRx5mZLPbjxJM953OakFC1ZEnP
	 /prlD4cXOyPZOfrI0Rd5LlZ8hPDvHDoMihRVqDOZrT1SciumV89lktNQmodyIdf+HCUqK
	 25U13iWvGNsw5820dbDMUy2O8r4Wn155vVC1fRGTppz2qnaEZuL5mFg9MOjGn2rDfuXkm
	 TYiBwOURm2xKCnZZQuK60DoK34YxA/FSykKrZH4YrJ+pL7QBkF8LzbTI0t8WkH1ZD7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/mw9MRLyLESc8KIvtqveP6obTMbEMi6oIn8oBDFbEyA=;
	b=AYLpXhS77Oh+AlTSlby41XdUHVyC/EEwf72T0oX0yaznL/JV31ocK5KcuboOoXtMEdCR
	 SOWOLU3Ajs145pyogQ6EXCvUGpj0os6M8O4qWHx2mRwxw9AHnES00PCCB7Xfn5vpRvpBA
	 Q/3bBMHPs6yil5+kNaFnEEhizqk6h2mfOEdloGmPsL/YA+XvlMfUaG8ROLcTjxDwCpaEN
	 1qfwoRULqV+z9kOm6sAZrPAqsQB+pX25TLkLXHcG5YZA8WdFLw3qbVTItrBZ49yeunbqi
	 exgsVFz+O5rJs+yvN6RFkq+k9HzqEHOReIB4XxL9QVCd99p+5Cn2eoJKkyIb7qhFtnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PPgFf34+;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33BE6606A32D
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 20:16:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33BE6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PPgFf34+
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f04b676219so9499315ad.0
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 12:16:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796847417; x=1797452217; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/mw9MRLyLESc8KIvtqveP6obTMbEMi6oIn8oBDFbEyA=;
        b=PPgFf34+gxGpMSlEFgkR2q2lpuVSEG2cteAaXSOCo2bO0LhGOjV0i6p4foH0qozFHV
         t7Xko4HYsTnm9UrwSeEqWeZGjJ8oi/MWOfpl7yc4q8LriZ1LHThL4gWrlvLkSevkoF1T
         4IHsAQK5uowSTToOuhLkxf1Tu4YaKVT7HRhs9YtemcuSeqtGgL2vtvAeVSO7CP8oR6Z4
         tOHFjmpkU7tVDp0oLfXnhgr22FqydPsg/uuAMDQCK9pOGKuXFxL2vWc6rxsodvIJ7raI
         rvq9xwm39dxaKZ2pFKUa+170CfoOILUgOfRBWciP2A7G5cfgFd6Wyl2BHdAnXugLC5Y2
         6qZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796847417; x=1797452217;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/mw9MRLyLESc8KIvtqveP6obTMbEMi6oIn8oBDFbEyA=;
        b=Em0Am53hVTIdz6o4a4ZIpyee79fptAyYl9+pKIiXJVDZyNvZk5TMhD4UmYyulN3mvw
         zn7gnS7ZLp5VW9NRJ165o9YF+4I3bDHy4NkH0HxL2a4430Dap/3GxqpUkIgFv7A4xEII
         HHEYs+VaDMR5/Zex9SYDUWQZYdTWdoq37h0+QLrkIU/Kn8AL+X0p1OVOv82bsrbHYgkQ
         WfzxX3BHbkYKJ7dDS/hbYLvX/Tu2AD/V9KI0mtPW0W5dKRQ4fxhw5XRa10v3DcKXiln7
         5PKYvzSndUjvspA1Q/FF71ma6UMcAYEC6cw95pT7ynZziFI0/OuzBe3Y/RPbEWWyUujr
         QbEg==
X-Forwarded-Encrypted: i=1; AL+hErEDNtttzVsNCV0IjL7jP8pGMwgZntds9ZlRurRSK1o3wfdq5ZnW8pLimV+1Pf9CZDFxxf4=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/TBdlFTRmzx/Ff0LWRRMI4ZKsn4hU33X+5iZxCaw4Goe1qy07
	3lfab1zMJRcgvvSyKJXEDn+QKPhAeXTK8pCEbu9Dpu0HqhAmnVUdiUgDqwGstGFBmYc=
X-Gm-Gg: AZFdTZduKA2hf0+xPZ+ri+MJtuFrAmy4DDOlv1IjZFeaMGqfBjm155R6A64Gj1MguD+
	KV6T8e+VSg9lsTAdQl4D/tXuwYqeIFvBT2+Xz7vZFk3s9lG+Kaxn9AcZCBGwrA0sgs6YIBexfzK
	uzZHcks+m0Ju2aoMOU4rQg1yseT2fo1VPv92cuV+MKl69LKpD5a5g8nyF3z3qMCrtKUtwuYdwxG
	tdQLOhgdEJiAJ4HZVtLY9kKHvVjlr9m4EVE6iq6xe5bVJ0yHr0Ry/FPAQHE8tCTQfbJMJ7a7YGl
	yeiRMZJsGZDLLTYuyQj9bTjtWNbNGCAtlGuiP4b/X6xMwiKXDwK0pBDWt4DdflGN2hiE21aoYED
	+7/LoKhB1TytfWunGA0OhQ69xkiMG1Q/6L3Avqt4g+Uwhow0+axnxks23bolmq8GCDN06W3VMGD
	0x256jp3QigQO9JVm+WdL/RUF83A+F7+aMWbfk1FrEruSTWX581ejMQ5DxjhZyEeDex8aRvEbxB
	Ysi+vbU813gI164C0iX4rFcurBOKcFt3PLywpvDjV08SG3h2WdZ4/5GBK88CwU6g2fZh+8dbOGV
	9l9HhW9AWwBAUuSFkblIERgfKIKc9e4UhDKJOd89iAAum5904fViNyU=
X-Received: by 2002:a17:903:22c3:b0:2e8:18ca:5f46 with SMTP id d9443c01a7336-2f42c559480mr38796725ad.14.1796847417386;
        Wed, 09 Dec 2026 12:16:57 -0800 (PST)
Received: from p14s.cg.shawcable.net ([2604:3d09:148c:c800:e9f1:78b2:5f84:ec43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c331a4dsm23896295ad.6.2026.12.09.12.16.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:16:57 -0800 (PST)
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
Subject: [PATCH v7 19/24] hw/arm/virt: Move virt_flash_create() to machvirt_init()
Date: Wed,  9 Dec 2026 14:16:22 -0600
Message-ID: <20261209201627.358877-20-mathieu.poirier@linaro.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Jean-Philippe Brucker <jean-philippe@linaro.org>

For confidential VMs we'll want to skip flash device creation.
Unfortunately, in virt_instance_init() the machine->cgs member has not
yet been initialized, so we cannot check whether confidential guest is
enabled. Move virt_flash_create() to machvirt_init(), where we can
access the machine->cgs member.

Signed-off-by: Jean-Philippe Brucker <jean-philippe@linaro.org>
Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 hw/arm/virt.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/hw/arm/virt.c b/hw/arm/virt.c
index 9d53ed4d51ca..f1ca233a1566 100644
--- a/hw/arm/virt.c
+++ b/hw/arm/virt.c
@@ -2922,6 +2922,8 @@ static void machvirt_init(MachineState *machine)
     unsigned int smp_cpus = machine->smp.cpus;
     unsigned int max_cpus = machine->smp.max_cpus;
 
+    virt_flash_create(vms);
+
     possible_cpus = mc->possible_cpu_arch_ids(machine);
 
     /*
@@ -4444,8 +4446,6 @@ static void virt_instance_init(Object *obj)
 
     vms->virtio_transports = NUM_VIRTIO_TRANSPORTS;
 
-    virt_flash_create(vms);
-
     vms->oem_id = g_strndup(ACPI_BUILD_APPNAME6, 6);
     vms->oem_table_id = g_strndup(ACPI_BUILD_APPNAME8, 8);
     cxl_machine_init(obj, &vms->cxl_devices_state);
-- 
2.53.0

