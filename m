Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796847409;
	b=JUoziqwk37i+NKZm3bhrdwh6NvOs3BgUZFaMOm5/Aw5J084nNa/jqxVjgvWpI19DO4OZ
	 qH2yTTXQN3UxOcv5Of/3eUyJbZG2UuR7R/x2ZGx+GOWZAt+d8QPAyjF+ttsMFawfqLIyk
	 gP/ysLvGRaOkAbnBTL8EZPOy3CpmqFpSF8huyiah2iAMAgQXYsFEYGMffiXbMYXPPO23J
	 OMJtKWYB9l/nGErmvhjIv/2CrdivHhMRz0FqCMSirGhhWhwPFZNHCOFw3EY2pv+GVvnI3
	 nSxQZqIspf6f7237u3Rozmoid+e0QA1uDjGskrAurtgSka7B9LPwSw+Mi4KvHt5xSfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847409;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0b6HKx3khhheivO0aRWRtEEFkl+KdmVojGQdS/EcMmA=;
	b=gl1ZYFVszsHD9YhSAEKfutA3BvAK4DjoLXG8vR/wHPJeDVxIwXFLPq5XWOng6tmiSBYt
	 Z4zw1tmvZYr7FYjpASH3fKHcZwo3f4X6mGbX4bEdVR3g6fFg/J324XKZuphO035kyXKM6
	 JXs8E1/8bG+HpdcYclh76CBMUgpK8uzLHg0UkoqkVxaq0z5ociNtipixRCXIdYjLyogSj
	 Hoitzm8/vlquYc0lpA+tEATSZCGINTh0ouUmmirHZ27yVfd0zLLmxAbmuNUYoQLaQKZGq
	 hzKBO3NZX5E02zMb3qvjaM1l6C1wUOutseaM04kVLKfHm6II3ioGzjyHSytf3VwOkhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="Wpw/aBFz";
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 837E4606A329
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 20:16:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 837E4606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Wpw/aBFz
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f0918f9e6cso6488845ad.1
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 12:16:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796847409; x=1797452209; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0b6HKx3khhheivO0aRWRtEEFkl+KdmVojGQdS/EcMmA=;
        b=Wpw/aBFzeN6+sWu4cpguwVk2DfFKHtvldEbhaXmB3mM9md3yNttovXxLKNflvPz+hw
         qp112sZV8SK91Sm8IUuZhgCqMQKxebEqT8hzfKUCcUpWAuUcsXpKKEykIQ7FQzRc5SGC
         vKKmz4U9374JzOdIbVrB13cJ/QJ8V1369vy0jn9V6++76/yCo1wrSZGpFOvWOi0IEaNO
         j2WzaT3ma82J4SpdiALkJY5H+obGu5smnSXyWQFePry4zue7z48deVpuYamk3zwJf/2C
         pJ2rsNec1slkr6G7e+5bKQqT5o4+WkkobzFI1XXqNlciDHeCxbCB9nLbAu3D0WIcfQNy
         f6uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796847409; x=1797452209;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0b6HKx3khhheivO0aRWRtEEFkl+KdmVojGQdS/EcMmA=;
        b=SUhGrySbNpHWyItgZ49bX7LiV01BhGc8EvTrX/olnygPQUbmmBG6HdOCuusfEHxAzr
         viFl/oRqMiLq0sR7ujpL9wKhNUTGCGlfKl9liGdSsXp82Q+54h3Xg+mXL/MsK7rAfF4k
         lpdDMUdM9amtf9hiSoLMH84bWXPnDmfZw6J6UQJJzV1sr7ZIdKJHb1Qe++mIlrd+aIZ6
         eDZK0HcJCFfF5SHPiCU2hEPloGs4uGnUCMHVDljwiBiXI70lFMR71FeT+e/SXL4ibf1N
         ZR0wU5LAavb6sPN8xjW3BZHvR4D9eFU99ITQIYt9Cna0j/EPRXMbG/1b6+NP2ILt35B3
         Vh/w==
X-Forwarded-Encrypted: i=1; AL+hErFZBK5d2onfl+6LDhFY6uFH8dnugoCdWxPNEMlQnl/XUA+dvyXDpU4ZGa1WZYa7Bpq/ay0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBYc6F4+Rb/RTKuRJ3Cgh+yIIw93izhlatn31IdOFO79WRRwXj
	1ifpG22FimjfuWfrIKNTa04yIOIIFzc2lSmjNKZNE0jA5e4aL33qEY5kFeqlSK5Ztsw=
X-Gm-Gg: AZFdTZcbbjFA9kB4Q/hQyMFsafa1To0TOmTJctggvzg9mZ6mZpt0MFnC94ib6cQFDRN
	TQdfsWRSsA3M1GsBEvbGTVB47dXdBeKhiXfjHk3rx9kHD8Xu9k65iq26GJ4XDYkNPhClKNz2nsh
	K/aIxav9x3A5/L/ClXco1hwdEibS0PQngtxl8/CEg/llYXyldiFoLj0xkS1SuzXbaHBAQLj5nfn
	2v8qNqzO+HhWjFfBKSrHNzL5iYpjv4XEIuuJi0aMvfrOesKRKmBkzFjtOPSmHTBhVFE8WLZ4cmI
	82MYex1RHAGe58edsBfR8fTGLmbvw/dEQQRuR66boIp0RBSyyMnuUnEAgXTzY4p+f2vEVc+zuzo
	cVJjN4BwyY6KzU1Y7aDJ4FySTaLxnqrM5divz18PJ1ae3MGMChzMsl+Xbs/oE6QzAOoLkCK1RoM
	E3QE5B0ihPMD7Wy8uN/jnmtxDj9ZvM/v/yKsKJsL3Y86H6XtqNZNiI0jKG8ukIahOy6F1neXWAK
	k4nqUm5F253MT2I9wbbLrcUXxIH6bTbRPju/KMF/NIrG6X9nL4PGDW+WYjG1jk+JVV9NOvJghX/
	EgmjVJ96ZgvR3hv3FG6NoGhByC8kG+pD+jjiEY3E64u0kLJQnsqHbEY=
X-Received: by 2002:a17:902:ec85:b0:2f0:4dea:d2b9 with SMTP id d9443c01a7336-2f42c53835amr39146925ad.28.1796847408824;
        Wed, 09 Dec 2026 12:16:48 -0800 (PST)
Received: from p14s.cg.shawcable.net ([2604:3d09:148c:c800:e9f1:78b2:5f84:ec43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c331a4dsm23896295ad.6.2026.12.09.12.16.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:16:48 -0800 (PST)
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
Subject: [PATCH v7 13/24] target/arm/cpu: Don't read Realm registers
Date: Wed,  9 Dec 2026 14:16:16 -0600
Message-ID: <20261209201627.358877-14-mathieu.poirier@linaro.org>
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

The host cannot access registers of a Realm. Instead of showing all
registers as zero in "info registers", display a message about this
restriction.

Signed-off-by: Jean-Philippe Brucker <jean-philippe@linaro.org>
Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 target/arm/cpu.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/target/arm/cpu.c b/target/arm/cpu.c
index dde03ffdd6fd..9d0bd8421e69 100644
--- a/target/arm/cpu.c
+++ b/target/arm/cpu.c
@@ -975,6 +975,11 @@ static void aarch64_cpu_dump_state(CPUState *cs, FILE *f, int flags)
     const char *ns_status;
     bool sve;
 
+    if (MACHINE(qdev_get_machine())->cgs) {
+        qemu_fprintf(f, "the CPU registers are confidential to the realm\n");
+        return;
+    }
+
     qemu_fprintf(f, " PC=%016" PRIx64 " ", env->pc);
     for (i = 0; i < 32; i++) {
         if (i == 31) {
-- 
2.53.0

