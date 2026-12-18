Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592900;
	b=HK3stSzp/rwFtx2B9l4YQDF2UNekyBJnCygkHQiCU/g0IcFOdLOub2AGtRnwRXvFbYgY
	 KvgpXp5pDlUiW9amu6mWKJIJ27yKIZlmeqKFWUbG5zjqBdKsoxSz/budamNQ90YfDdx/2
	 zXI8FUaEMG4l94WoWvrz7gUGVprFLoJ64FFz8XkWq8j+P8DG/gKt4+MVzfj4ham7F+Gkw
	 Fi27412rMIVhVzLDI2qOJEhoC8H2MjcfVzGsNd1yqAKejgHBdq2MJPdBP6LStvaqFB8Jj
	 jKNCf9zkFg9eNHRFZSjxl5vOIuGiwmkJOE2ZQLyyM5M5o1UBl1U2b92PCkQxIGjzjxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592900;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=eeXxs2yttyCoLbZ90Kff5tTXiE34q5+CYcD+3x6Si2Y=;
	b=ygLxn/lm/Tp8YnOWmo9cuXli7Hc+p0R7btM/cEXz9CY4r9MOJBOdyxTQGuT4Btpfx2q4
	 KvWeUQRnWaBgMPx1Pnuhj+GDotxCJU/XLdGTLhx2z/Fru6pIpGJUiMNQWqr1Pbh/S1YSa
	 f/2ZI4swAqgatL0zb293E0r0QTVJwEhnUuwaYJJEgm/p8ECyyfYm7issBcbFJ54lStgs5
	 IvZnUw+PXyQR+KO89S1MIoVKtiVYKeTat2BspW1x17VGT2xoKo4iIofbHf3pRhXB1mt7F
	 4pZrVzcyrkRq5hOdDxz58I8RyKc6rZiMDFByxrslaI+UC0lSpMSqDcD5h8WJB5FQohQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b="a/ZwUY8h";
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68A98606A32D
	for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 11:21:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68A98606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=a/ZwUY8h
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so1433763f8f.1
        for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 03:21:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797592899; x=1798197699; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eeXxs2yttyCoLbZ90Kff5tTXiE34q5+CYcD+3x6Si2Y=;
        b=a/ZwUY8hhYwiuHXQ8F4AbkrsOW/3S0qOFG50TENnBaraxJrjkba96fgBvLYO/MSMCX
         xp61pII0Wp+JJhuk6+YKxij/6udhEfOJlh3LNBzPqr+O/n3cVJAyCfIfkPUhAjyfTUP9
         30u3AxLZC6QZJwPmAvY03sP6aGmXwylpy9Ubqt33I8wL8R81uxa3ON0h/dZwMqGp5tWq
         1wa6B4839q4q6WN5WaMXdENawmpBRaqRKeXVqWBSE6GpbJLLUYcSf28skx8WxJEH8Uff
         TzIzeShpsmWlVNjFf3hYV9KJTz/pGva0xQ/LRbl4I5olbcWn9rsx1kTYqlGQ+z51f8z0
         bZ6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797592899; x=1798197699;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eeXxs2yttyCoLbZ90Kff5tTXiE34q5+CYcD+3x6Si2Y=;
        b=wFGxtTrsXVaqeWy26yvlWdhoiIUcfGIl2HL/UFWwco0MG2DEJxqSqGTZXX1wb43h0o
         arLBVPMTaTVcQxUw7GGLKqP2Bi2KgAeYKRV6GP38LxGEes+UZjXfEuIFMiBMhEcyG8UQ
         d4/Yf4bnoy+k8uOzJ4uWDTAjodEqRj+tH76jDbGRGOagWEij25F5zH5en+KdMH+Kwf31
         XAe537xrGUwXft+xko7XENCpbd0auFYger69YOcInNM/I6vQ6FYMDwf4O7p4vt4ZhITc
         OshDnYdL1ja8MjebBt8AMAMuZ2CBeUxTyjVLkFoILmjp6EMOUZTug3eKjWxlrjjXn2QD
         +Cqw==
X-Forwarded-Encrypted: i=1; AL+hErGLCVc/pkMt/T9zLrZrK+CoSKjm+niGwxhohQht4FQd/+e0CQxM5s9gEtYVykkP7Rf2vsw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNVlcMX/n+qFHlK3aqPLxyJQkpDCn5K545SygkJ6NRy59FN9Pk
	fnsVjXkVg660sF1d9DHmuDeRP6b5mFEpSOuRRCbv7XPhcxvwmAf8kPmPrns4kNj64yU=
X-Gm-Gg: AZFdTZf9T1kc9aKNB4n9WOmFsV1QDC3/n1l3wKeNeO1bCsT1EXr5k2yk2nM8HZctnpJ
	KTxNMFWQttFix6LVldtIbklGOdyCLWeFfFJbuwHV68PR3GrO75Ot45JYTHNF3E8p7FTDTLRYQUc
	/RayvcFQ8HgDTlN0eCjJAP5PlP09oWQhWYqrmgks6Bj3ivThdM1JTdBDPNYT6hvUtZPCFTirYiu
	y9sYxAciwNqIbGMsNrscvyTC9xDDKAIp3LgHzWgryytwV+U4kqastwNltqcMRcgEaO1wiRruiV+
	GFfXUnbXMNt7J+fiekpzgl5OAO0GWL4dVeexGbL62qSS6eaI5Kcq4X3S+whBwUJPofYYR5jAN9s
	60RVGfQfgVlWkqheHAnBucO/K9jn/8YUoCuZdpKR346Ow5ETSe4V7kdybPzhMSfqFfZQWA4vUQX
	gm6SlstY4F0bQF6ZE5xICAdNuPLFqau/7LahMI3+j7ZNzy7qlK86TaT6CjuvBjVZEDqMPBV/jG0
	tjCuAUWpIMxfUTrW+fBL7xuhdL+2bENKRLEa53bRbSZUAmpbOJxD8yio+LnJ5LcLPrJeki20Ony
	O3Ueh/m4Mg8FFMdsMM5+gPIdAxUCivVP3MraoYZNM4lMUDlJMmZQxeZc7WtLtG0=
X-Received: by 2002:a05:6000:45ca:b0:4ec:278:9e1f with SMTP id ffacd0b85a97d-4ec1df53df8mr6600235f8f.12.1797592898865;
        Fri, 18 Dec 2026 03:21:38 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eba2ea9c6asm12308885f8f.18.2026.12.18.03.21.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:21:38 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Fri, 18 Dec 2026 14:21:06 +0300
Subject: [PATCH 4/5] KVM: arm64: selftests: Update the mixed REDIST_REGION
 and REDIST test
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-vgic-setup-v1-4-b4fac7ab895f@pereq.eu>
References: <20261218-vgic-setup-v1-0-b4fac7ab895f@pereq.eu>
In-Reply-To: <20261218-vgic-setup-v1-0-b4fac7ab895f@pereq.eu>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Eric Auger <eric.auger@redhat.com>, 
 Andre Przywara <andre.przywara@arm.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>, 
 Sascha Bischoff <Sascha.Bischoff@arm.com>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 kvm@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Dan Carpenter <dan@pereq.eu>
X-Mailer: b4 0.16.0

This selftest checks for bugs where we mix the old
KVM_VGIC_V3_ADDR_TYPE_REDIST and new KVM_VGIC_V3_ADDR_TYPE_REDIST_REGION
redistributors.  It registers a REDIST region first followed by a
REDIST_REGION, but it uses index 0, which is rejected by the index check,
not the mixing check.  Add a REDIST_REGION with index 1.

Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 tools/testing/selftests/kvm/arm64/vgic_init.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/tools/testing/selftests/kvm/arm64/vgic_init.c b/tools/testing/selftests/kvm/arm64/vgic_init.c
index 5752ddedbaf8..fbf79032d619 100644
--- a/tools/testing/selftests/kvm/arm64/vgic_init.c
+++ b/tools/testing/selftests/kvm/arm64/vgic_init.c
@@ -237,6 +237,12 @@ static void subtest_dist_rdist(struct vm_gic *v)
 					    KVM_VGIC_V3_ADDR_TYPE_REDIST_REGION, &addr);
 		TEST_ASSERT(ret && errno == EINVAL,
 			    "attempt to mix GICv3 REDIST and REDIST_REGION");
+
+		addr = REDIST_REGION_ATTR_ADDR(NR_VCPUS, 0x100000, 0, 1);
+		ret = __kvm_device_attr_set(v->gic_fd, KVM_DEV_ARM_VGIC_GRP_ADDR,
+					    KVM_VGIC_V3_ADDR_TYPE_REDIST_REGION, &addr);
+		TEST_ASSERT(ret && errno == EINVAL,
+			    "attempt to mix GICv3 REDIST and REDIST_REGION index 1");
 	}
 
 	/*

-- 
2.53.0

