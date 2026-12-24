Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798146523;
	b=12H3TZ7RPi49HTeA+r+mB2G26kKrhv17BY2BAYqw38H6OhxIk9jc0JqZy5xIIXoR8vto
	 vvK2sA2vxi0DZM1aVEmJ3LA9d651640Uwxn9dENSdb9mJSFsiMMgfxfY58JcSsDv2shTY
	 UUAGv+0OyBkcQK87UTWf1hJTXteurOp/j1JI/ksD7eg7KlEjlxUr4zHw8Bk2UFWlmTjgz
	 6w0ROHfkO/hBKHT9a3a9NAZ5z1c3RzQbQi7G62DxRwerFsFWOq82SsHokRwOeSoe7TXGF
	 q6TaRaGFMtyOMe6qTUzDxYWrtpiX3lZZDF3Nh6tNhp7AfdCkIO0l+7WLQ1K87kLURVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798146523;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1FPdvvoEbM965s19IgDYlbVUsCSiXlFLL6N2TtJhxFg=;
	b=YK/TBi7LEMAAgWOikBXREiosbm50YvJ0FJBqHztAKbY/WB873te94ZxCqp/9uGYYva5v
	 OJkEJlTdg0lCIYf1COLnpeQvXaSAP782IUeXbotvLgAWnwUQxPOB7cRZk3odtcgCbsrcs
	 oNFn4uJ55fTTNu3MZa2VcMcrSa/AwJikWzwD+uTYPAKICyLWKSOZ1od0FjyslPGZaKvhz
	 MBMhHSF8IFGfcfMOinhTG+a87+3bDXNqZC31ZWjRE0LPV+Gs9PDsEKDB0dx13XtQjGq4h
	 5nh/NlhoKuqrECgmYHBKcG9QTtivz+3XnVsRl9mP4kRYq/pLyi7CkjcBeeTaamCKNsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CU+dfI8p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9486606A68D
	for <kvm@vger.kernel.org>; Thu, 24 Dec 2026 21:08:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CU+dfI8p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 439181F000D9;
	Thu, 24 Dec 2026 21:08:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798146523;
	bh=1FPdvvoEbM965s19IgDYlbVUsCSiXlFLL6N2TtJhxFg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CU+dfI8phpLaTcFVztqb3YepCsxbEOlySxJgU6pdsPH+7fFIY1v+Uu1AzSeWVUh3P
	 cw5hRm1oXkE4HRYgwaaYGx3OMw9ICBioudQXu5NOUjK16/QUVNApppxGVsS8jJZsg+
	 AhTLT8F0PRdw8FoW5zse290ZMwpdK01zHyO1oilca0gZVFl6RXEd02n/JkBkfkHNs5
	 94XSVmRSylH4E/QBSRny37KLDocseoQtbTgcIW9002MO76eocz7p1jXfrAJ8+B6YJI
	 eKV153gjhVEA0XD8TFVBGw1ORcZOthBiS9kG26TNZmaIfR9/P/AzPzOk922P0N7EIe
	 xwO4bQYUr0PlQ==
Message-ID: <sashiko-outbox-287693@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/4] powerpc/85xx: Use -mcpu=8548 to build for e500
 cores
Reply-To: sashiko-reviews@lists.linux.dev
To: "Josef Schlehofer" <pepe.schlehofer@gmail.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261224205552.40369-2-pepe.schlehofer@gmail.com>
References: <20261224205552.40369-1-pepe.schlehofer@gmail.com>
 <20261224205552.40369-2-pepe.schlehofer@gmail.com>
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
Date: Thu, 24 Dec 2026 21:08:42 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] powerpc: stale E500_CPU prompt name in CRYPTO_AES_PPC_SPE
  Kconfig help
--

commit 4ee63f644f93b4cbeaba037566d8413a33f8ab37
Author: Josef Schlehofer <pepe.schlehofer@gmail.com>

powerpc/85xx: Use -mcpu=3D8548 to build for e500 cores

This commit switches E500_CPU's TARGET_CPU from "8540" to "8548" so clang
can build kernels for e500v1 and e500v2 cores, and updates the E500_CPU
Kconfig prompt accordingly.

> diff --git a/arch/powerpc/platforms/Kconfig.cputype b/arch/powerpc/platfo=
rms/Kconfig.cputype
> index f0adbf7ecb7f5..0b566f2e9f78a 100644
> --- a/arch/powerpc/platforms/Kconfig.cputype
> +++ b/arch/powerpc/platforms/Kconfig.cputype
> @@ -222,7 +222,7 @@ config G4_CPU
>  	select ALTIVEC
> =20
>  config E500_CPU
> -	bool "e500 (8540)"
> +	bool "e500 (e500v1 and e500v2)"
>  	depends on PPC_85xx && !PPC_E500MC

[Severity: Low]
Should the help text for CRYPTO_AES_PPC_SPE in arch/powerpc/crypto/Kconfig
also be updated?  It still directs users to "CPU selection: e500 (8540)" to
enable SPE.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224205552.4036=
9-1-pepe.schlehofer@gmail.com?part=3D1
