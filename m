Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543490;
	b=ZG0B/KDPJaLHtuichI4QAP0DI5bNij1nXMYp0g+vwQfqdDDWdqkGBLQugWf8Be2Wlf6q
	 dWBltltxbpri6tBYGi5XDA2eQMigaBlaiepj8u6n5LD16oM7OiRMCxUrj5xSi2v7cL9Vs
	 7dkmF6lChNz+3V52/eWdwBdEdetcdwhcXNWn6O2lMDDCDF82/wtc2VR0UCB4UGOyenDvs
	 rUDuYJVF9CFSNRZcmqOyg05FoA5tDMG2PDupxE8+EashkbHaVt7UW52n/PSqRq/rucKXf
	 0gTjoO+LP2bFe6ZXW3QnRhUiL7rLrhu237Sd4eiiAo3qLvicIzytnOLdckGQpFTkDbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543490;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=e6cGpCW9ua2cMf+lJeF3kZN84gK1Yf677YZr+Kh5B/8=;
	b=QLPlkNX2jd7tdWonBjbTciVjT7jMhB+29yM3dDESx5O+Jv9K2k8sQN98nVgsOZR4/dm1
	 hVAd9NxCXefZWHhfar0MV/3knV9Q3tH63NSgg7cSIAd5loPkTf4eJjCM7GXsyFbexoKL2
	 EESRpaoo37J0Ciw0ZOCvSul+hnEgPwo8uX1UcwwiMAEfbzB3cM8Xl3/stK97CoKFn+FM/
	 jan4r12q/5HeA68613/Sa4ETqVr6awwnN0pQRGTtIG77YTOY+7hdZL4Is9FnRH+Y3ciX+
	 xqH2hlCfN8uC3tGt5EcLF1nDphhcpRbQ+sNDQeH5jCXFz1aO7Bt61xwM2WkngAKwdrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=DDCV5HIx;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B556B606A31D
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 21:38:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B556B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=DDCV5HIx
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce1b586179dso16322a12.1
        for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 13:38:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797543489; x=1798148289; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e6cGpCW9ua2cMf+lJeF3kZN84gK1Yf677YZr+Kh5B/8=;
        b=DDCV5HIxovWqjseTd5EaYIG1UayYwsYlr3uWo/JUROg0NUoQinEwQfGxCJVjukCOJ3
         +tUra3fZ0JeBOO+tpaR7av9uotLY6XI1dvhS8sVHW8K4zbGGgXaomeDICTSH0QW/cOsq
         ZEFgXkzThyvtgMXAdYLx2Y2VtbbOrLNyeXdZ+0ODvkNw5OuFTorG1KPbm7KKnHHjst7V
         2g50q61E6zdllkygsQVR1Kuegi4UvUZ7DJu9DfDd0TrXqAZ81ND4CaYXCuANLgJh0h0q
         L328K042TtFv1Vrhl/skHphNyhw3Su/wA99yvObnOrsoXxxL6DKd8sKnMMxxj9j5qR7g
         q/sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797543489; x=1798148289;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=e6cGpCW9ua2cMf+lJeF3kZN84gK1Yf677YZr+Kh5B/8=;
        b=RVrxMXcUDTSzXROjy507ISwS+E9cRGdDmkZTbgoq7rgCaY1tciZ9hvs2SwcsTgXQu2
         7qj0YKYdBd1Xdal7N6uTAItK5yvEw5jvZgxBK/juNi2OGObhdbDBSZDS0Z5JDc4ZKPNV
         3BZCDfKatfBdpi2W5Tg4BBtdUQk1WtSl0IZyQa/syDWGgqMYjk9zG+ddO0bATj+0N6b9
         UTBZxuYBY0NRwNC/8fc2QZZzln37Sb9waa3NCisxd5yD+SdR3P9S0/Xci7se69xkUMUY
         3lhY29x3DCFvnMxgHo4JZt0RGnFEYtHaGMZRxUAxaOmvoZsYtZx0ZibV95g/8NsCst42
         M/wA==
X-Forwarded-Encrypted: i=1; AL+hErHq2xsi1UffjpgNO+KR/KDi3AEb6hAPoL3Vx3AkFJk2whMHKAB0XtCysR8me7uhKpU4j4I=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2g6rkcgi7Eg5J5QSMx0Dn0rfFesf5GI3msax0c4JwToZjsd/r
	T5liYom9PMDGJHjpSunVx+NtOdvzDKbbKkJXzEZqeN4uWl74XDdSzgZXgDSqAefCP+E=
X-Gm-Gg: AZFdTZcnvhz4F1p1O165NyvrDvRI8BS8rBB64fsfcoYclR+C/H1qhZARPw6x3SAoACD
	h47UJ4B8WNMEDhEwYi3v1na7pYQ1IXjnn8LtCcuzwgJgdEtl6VUBxuiXEo+NRDkNQz1w5LdOrNI
	IPLEy3uN9XSMmVGzw49NGu4RozlTAIpNG7NTR3F+z0bkMolWDKhhqHLQYmGx8jTJ86K7ltwjEfS
	5hW3ZXMUWPM8kUifgMMirMjclNCAVLz+9D+wzXBpH8NZXYVdd0UblCOMLgi16t/wY1vbKcfFTpj
	X2WubuHkmxqxlfj0jtZ/U0H+7wTpy+ZMxGW8ojWs3I8L2hlsOLw2IAdbIwdlbfOC3OAz0g6fJEO
	b8f9Ou/xdbTwiAQTByoiZNziqw73GzISmxfMDLsRS6M0bwc8g/3eowjjB4aJKVTkRc2P3logNZa
	r0oCezdu3Nk6dNEuTuGhlIWTDUFSSATSV9omQq3RgDfUof7oI6o/l75/kfz4buo+Jk6Fgnx91D2
	al48NxpZc72eVV78kd5MKG7JT4evpS6Q0/c07KbjWowicBHbfjucGrH9xqtecC+o3NzYdkmxFbV
	0krJTPjhPnAKB72EIn6jXmVy9rYx29F3ESMQcKHx9G7ToBdDKtxHUik581CRHsILRfZ/iaZybd4
	y
X-Received: by 2002:a17:90a:e70c:b0:3b1:bd6d:fcc2 with SMTP id 98e67ed59e1d1-3b9701ad360mr1683957a91.40.1797543488982;
        Thu, 17 Dec 2026 13:38:08 -0800 (PST)
Received: from p14s.cg.shawcable.net ([2604:3d09:148c:c800:7411:473e:e9cc:6c79])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98910b424sm609991a91.0.2026.12.17.13.38.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:38:08 -0800 (PST)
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
Subject: [PATCH v8 06/24] target/arm/kvm: Create scratch Realm VM when requested
Date: Thu, 17 Dec 2026 15:37:39 -0600
Message-ID: <20261217213757.2945959-7-mathieu.poirier@linaro.org>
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

When a Realm is requested, create a scratch Realm VM by setting bit 30
of the argument given to the KVM_CREATE_VM ioctl().  Bit 7-0 are reserved
for the guest PA size.

Signed-off-by: Jean-Philippe Brucker <jean-philippe@linaro.org>
Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 target/arm/kvm.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/target/arm/kvm.c b/target/arm/kvm.c
index 941951a9bc05..63a3e78efd53 100644
--- a/target/arm/kvm.c
+++ b/target/arm/kvm.c
@@ -110,6 +110,8 @@ bool kvm_arm_create_scratch_host_vcpu(int *fdarray,
                                       struct kvm_vcpu_init *init, Error **errp)
 {
     int ret = 0, kvmfd = -1, vmfd = -1, cpufd = -1;
+    MachineState *ms = MACHINE(qdev_get_machine());
+    int vm_type = ms->cgs ? KVM_VM_TYPE_ARM_REALM : KVM_VM_TYPE_ARM_NORMAL;
     int max_vm_pa_size;
 
     kvmfd = qemu_open_old("/dev/kvm", O_RDWR);
@@ -122,7 +124,7 @@ bool kvm_arm_create_scratch_host_vcpu(int *fdarray,
         max_vm_pa_size = 0;
     }
     do {
-        vmfd = ioctl(kvmfd, KVM_CREATE_VM, max_vm_pa_size);
+        vmfd = ioctl(kvmfd, KVM_CREATE_VM, max_vm_pa_size | vm_type);
     } while (vmfd == -1 && errno == EINTR);
     if (vmfd < 0) {
         error_setg_errno(errp, errno, "Failed to create the scratch VM");
-- 
2.53.0

