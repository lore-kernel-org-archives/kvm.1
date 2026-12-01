Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796146396;
	b=JN6IA4eNpto0rqv8KmO3EDQ4OTbQ1r17xLwJwYX76UC0yMF9ug+1poOOq9GDQPPepJGi
	 VztyjFn3z/spTpXeQ0T8kzJtiw1a/lHj5LSj96YT/c7fVsd+X4Zw28lKsya2kVdFnjWjM
	 ca6y3yk+IgzvQINCGybvI24cZUt844KX8rAIX53t3/pLSsoTuThmwBsGJi6YbJSPjLpza
	 x1BXCC6tZeJOEuo2z4NOcV2yA57YOGXe5nz6+kLGRw6QteOLuUB8igd5oT/0ZdLZqldqY
	 4phIETL9VKzHQ4682VygH3e4/rlvH6dKAhidAhh5Pd3rZ/wmpbzXjjN8v27OSBJ/hKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796146396;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=pAqRzrWUcvmLyIeM/f5+NC2/60LW5DJ9TQLKAz7E49w=;
	b=QECB/i/1GhkDuNbybL8+NBDfguFb2fwGeM/Y+ZboXd9jVb3gwivzIQoF9aHevVp2Pi+t
	 C49hRwxslofZOQOi/Dbk5pqQQMpuFE9Y3lcPyuZGXDBD5H3sJIoSrqjf5uAsGsysy8kCG
	 pKEu015vl8ryEcnCCgvklWPdE3wVkE+mcEygxbB+MIbGHNTWd4RudzE3N30tle5x9OxdZ
	 sPUmPKcwLaZdDoK7m0h2cqEmL2sQ8MHflSrRCX+nGpAIPRV+6ujFmtplODB2X/K2bgkFA
	 Y+nY5yalkt7r70isBuGGuDupIPKpO7L8GNpXuhO3frw9HwE44kDy5DXp5tvjbTfYS1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oalB+m5d;
	arc=none smtp.remote-ip=95.215.58.184
Received: from mta1.migadu.com (out-184.mta1.migadu.com [95.215.58.184])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 824B7606A330
	for <kvm@vger.kernel.org>; Tue,  1 Dec 2026 17:33:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 824B7606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oalB+m5d
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=pAqRzrWUcvmLyIeM/f5+NC2/60LW5DJ9TQLKAz7E49w=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796146393; v=1; x=1796751193;
 b=oalB+m5dd4IWJkTmQRFYHbQ6RQ+SpZI9JAd7W0N9vjP9hXO2de1bTxlYQjrRsdXwgFwKHbJJ
 rXW+LDrn/LGwzPb8v+rdnH9DvHq1qN7gmwqD1PJ1NOsuqYYbZokeT6vFV9pCZ32Z4tMv0gYALZn
 L6muzTzHaXTFqMwbcVHMQDP8=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b983cc97f8e6b2b4;
	Tue, 01 Dec 2026 17:33:13 +0000
X-Mizu-Trace-ID: b983cc97f8e6b2b4
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c344fc3e3aso25895e87.0
        for <kvm@vger.kernel.org>; Tue, 01 Dec 2026 09:33:12 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEUuWitcGd89nwf2SSiXKZqBlbbhOa0qO2i88CseHAcSon2HbYqpNKBVIdA3uyy14y4q4s=@vger.kernel.org
X-Gm-Message-State: APuU4Z893m7hb22mn30+UAI6A8tkCVnIVXtCXpkODprkSzY6SesT7Jr9
	MgJpJTXjtZYoWvgUi0fHz+9/LaqME00pz226UcUWHpCvXQ/hISkKhcseoGfA8LWgAdcpQVD60N3
	lB99sLPcv7Cx8Hl4LW+iVm9mwKCUt3k8Lrf/NLDoj
X-Received: by 2002:a05:6512:1325:b0:5c3:48ca:9591 with SMTP id
 2adb3069b0e04-5c348ca9617mr449610e87.8.1796146391027; Tue, 01 Dec 2026
 09:33:11 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-vgic-rdist-index-v1-0-1a2264239600@gmail.com> <20261201-vgic-rdist-index-v1-2-1a2264239600@gmail.com>
In-Reply-To: <20261201-vgic-rdist-index-v1-2-1a2264239600@gmail.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Tue, 1 Dec 2026 17:32:34 +0000
X-Gmail-Original-Message-ID: <CA+EHjTzvc6D43PkCBWAyo-X4W7=-WTK1VFJo9zdFncH7EaOLAA@mail.gmail.com>
X-Gm-Features: Aa3M54pN__OVCcjACT6HJpjXzOWbsfOaOmRWcsiQ-It60s4nXD_N3SkKwnxhUJI
Message-ID: <CA+EHjTzvc6D43PkCBWAyo-X4W7=-WTK1VFJo9zdFncH7EaOLAA@mail.gmail.com>
Subject: Re: [PATCH 2/2] KVM: arm64: selftests: Test redistributor region
 indices above 255
To: raffaele.tranfaglia@gmail.com
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, Joey Gouly <joey.gouly@arm.com>, 
	Steffen Eiden <seiden@linux.ibm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Zenghui Yu <yuzenghui@huawei.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Eric Auger <eric.auger@redhat.com>, Christoffer Dall <christoffer.dall@arm.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Raffaele,

On Tue, 1 Dec 2026 at 08:30, Raffaele Tranfaglia via B4 Relay
<devnull+raffaele.tranfaglia.gmail.com@kernel.org> wrote:
>
> From: Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>
>
> Check that KVM_VGIC_V3_ADDR_TYPE_REDIST_REGION uses the whole 12-bit
> index field: registering the first region with index 256 must fail with
> -EINVAL, and reading the characteristics of the non-existent region 256
> must fail with -ENOENT. Before the fix, index 256 aliased index 0 in
> both cases.
>
> Signed-off-by: Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>

nit: you could also test the third case in patch 1's message,
registering region 256 once regions 0 to 255 exist, which is the one a
VMM with more than 256 regions hits.

Tested-by: Fuad Tabba <fuad.tabba@linux.dev>
Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>

Cheers,
/fuad
