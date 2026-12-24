Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798146747;
	b=UPI2Ay5p4Yvr7OxwyUa/n3sFNbqyHEvhbe3NiokDBnFcJmX7Ci+wx+EjxH7B883WEcwa
	 NE8TUGgRouCGCYeE9WYpL7dHb33sVMI0fLcX+97bm+g6LK+f/+/tDOWX2qdOE72tgHmW8
	 C8R7IxgL3cvnj7b9JmhzpgeByFvTuqp1FRu+prJZqtYF/WqkAhvSSs8j46f/HQbC9FLxX
	 pSV+McQ2sm8R0xPlkP545JDYstU4JShwB8Uc8/pugbVBMXZK4V4bmrAn2UCoMxjrb+RHJ
	 2MfRd0gSdsL7FGPfquGhbBsCGhN+jqANgK9N8u6TrobYt7SWQwXIgH7D/sge47H44RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798146747;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=M3PrSIFiOXtDk/p8q7+pGMWHsxz6IQxH1+AZbxyWQjQ=;
	b=bRCuUaIl1XJr/ZIh5QoeSBparMwSTQuwXpMbkFcTNlBN9MOpi1PjDC2c/1QGoTt92qAU
	 GWQNxj3EdNpnRHpN7z0xZqQaWEQ1CfoNGMA5AX1Ixy+HH5m7xnCd4+1TfYhR3717QJzsx
	 Uee4BIO6aNcf7RM/88Rrfe3orvHzwBEPXc1CeBPTmEXgea4s+2WcWcjJeQ0KgP/prGh8s
	 JwVvaezyt7uMmLSQyitp/GS3pUVG4iRF88+4SkambuIHETwJYwItthvU4qi3MWznC49K6
	 z4cRjYcoEBIdb1KolLbax4GlS2bdI032V7DGNecoSesC7dMIIKTClI/Fw/2Vx+lgUUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FAGxgkMy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E57D6606A31A
	for <kvm@vger.kernel.org>; Thu, 24 Dec 2026 21:12:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FAGxgkMy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A5EF1F000D9;
	Thu, 24 Dec 2026 21:12:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798146746;
	bh=M3PrSIFiOXtDk/p8q7+pGMWHsxz6IQxH1+AZbxyWQjQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FAGxgkMyh+/Sca/MgT548IoroeCJQfUZc4f8urG5HJJh5+mjWTyznA2xvlE51qcwx
	 v/3iKnrKuATVzam8jty5VdSGpdESjO5nzXeOby/AOaMfRN7y5oeHMRY7XQh1KR+ljR
	 aLh9Egcf0fzF2063Fs0mIn00m7e9CADpahm/fJl8uJJ/oTiM1xq4L/EJLC0j26qIeX
	 7k+75GGqjra8+7obnqAjaNhSV1tUgkuzKAeBu8ycHZZmheKKDpp6EnFECXCLwql7TK
	 h2GTYbxLrjVsCZLW7oxYpXgFBtLimWM9GMbtKyD4hMLttgRVfqd8l9bL8HSF0wQ/g8
	 b/S0OkdPIOgDg==
Message-ID: <sashiko-outbox-287697@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] powerpc/barrier: Include asm/synch.h for LWSYNC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Josef Schlehofer" <pepe.schlehofer@gmail.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261224205552.40369-4-pepe.schlehofer@gmail.com>
References: <20261224205552.40369-1-pepe.schlehofer@gmail.com>
 <20261224205552.40369-4-pepe.schlehofer@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 21:12:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] powerpc/barrier: compat vdso32 demoted from lwsync to sync on
  Book3S 64
--

commit e6a617ad722c95e3000bc11d98072e2d44c81409
Author: Josef Schlehofer <pepe.schlehofer@gmail.com>

powerpc/barrier: Include asm/synch.h for LWSYNC

This commit includes asm/synch.h from asm/barrier.h so that LWSYNC is
defined before the barrier macros expand it.

> diff --git a/arch/powerpc/include/asm/barrier.h b/arch/powerpc/include/as=
m/barrier.h
> index 9d2f612cfb1d7..ec9a3719feb1e 100644
> --- a/arch/powerpc/include/asm/barrier.h
> +++ b/arch/powerpc/include/asm/barrier.h
> @@ -9,6 +9,7 @@
> =20
>  #ifndef __ASSEMBLER__
>  #include <asm/ppc-opcode.h>
> +#include <asm/synch.h>
>  #endif
> =20
>  /*

[Severity: Medium]
Does this demote the barriers in the 32-bit compat vDSO on 64-bit Book3S
from lwsync to sync?

The compat vDSO objects (vgettimeofday-32.o and vgetrandom-32.o) are built
with -m32 on CONFIG_PPC64, so __powerpc64__ is undefined.  Before this
patch, those units never included asm/synch.h, so LWSYNC passed through to
the assembler as lwsync.

With asm/synch.h included, LWSYNC now expands based on __powerpc64__:

arch/powerpc/include/asm/synch.h:
#if defined(__powerpc64__)
#    define LWSYNC	lwsync
#elif defined(CONFIG_PPC_E500)
#    define LWSYNC					\
	START_LWSYNC_SECTION(96);			\
	sync;						\
	MAKE_LWSYNC_SECTION_ENTRY(96, __lwsync_fixup);
#else
#    define LWSYNC	sync
#endif

On 64-bit Book3S (!CONFIG_PPC_E500), compat vDSO hits the #else branch
with no __lwsync_fixup entry, so vdso_fixup_features() cannot patch it.
Every 32-bit compat clock_gettime() then runs two heavyweight sync
instructions in vdso_read_begin() and vdso_read_retry().

On 64-bit Book3E (CONFIG_PPC_E500), compat vDSO also emits unnecessary
__lwsync_fixup entries even though all 64-bit CPUs support lwsync.

Changing #if defined(__powerpc64__) to #if defined(CONFIG_PPC64) in
arch/powerpc/include/asm/synch.h would match 1f1676bb2dd5
("powerpc/barrier: Use CONFIG_PPC64 for barrier selection") and keep
lwsync in the compat vDSO.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224205552.4036=
9-1-pepe.schlehofer@gmail.com?part=3D3
