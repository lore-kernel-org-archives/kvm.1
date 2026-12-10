Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796941956;
	b=unRKNEXOwUtSDSdy2zzYwaZAXp0sKyXiAsuER6XLLv9gHvBaiqIx4ypqeNTUBsz+goXG
	 oz6dbAwP0eftC0Zo0BDp/cVCDDaHpjk9gVIaftZrB9/wl/nbaQyJRZvnpGgZiet8jDLcP
	 coLKujUx497KUfZMPbcIWKmpJ/A453GSwN+kuw1LXxYuyyR3781FE/3CDCNByjX7nFb/e
	 G8nxXGU/W9W1W4xGSJCXP6fCzYT1EPy+UvpEQWCVs+l6aC3CnyoR0wCxtteUyuiCkF+An
	 it8m31EY7HYZWNBayV/CgGT35M43ApvAyRlzVNym6bbQPWEYMxj7eFn8iFmRjce3Hhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796941956;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=HUI6NwE++DH7RlHKhL2yJHwlHdmLo47o/3uumt1xKLc=;
	b=M92P7q27wbbw3prPdxXX/lbliY/Ss6UOyc9HApBp1q1l4yXP1b6Js7nkDbbjE2nwkE8a
	 ZbeZVkZbV8imjTpRDT1t/h7uYU9TzYYHKsJHQPK7VdT5uzYElXyosKa4Qwq8W6OJlyR5z
	 pzHvoN7Yjr0m1ijVC78/7KseZ5bRa4T/TtyM3nhobU6qiksN9pW8RCUh2IbntHRFi8KBn
	 MtjFuISfRYm7SB/K2XLc0XbNl+8UQGIwVsCuHQQLBUi767GDUX/oQMVtXv7LSz53MJYt5
	 L94Cs4NGEECp6OwIa1PIn4Gp//hQG3sjxWEpbWUS3PfQ0IBO9uA7cZEEcPu5ye7VO+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=shazbot.org;
	spf=pass smtp.mailfrom=shazbot.org;
	dkim=pass header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=f3wWXPCk;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=gX7ngY06;
	arc=none smtp.remote-ip=103.168.172.154
Received: from fhigh-a3-smtp.messagingengine.com (fhigh-a3-smtp.messagingengine.com [103.168.172.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35B93606A32D
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 22:32:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35B93606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=shazbot.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=shazbot.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=f3wWXPCk;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=gX7ngY06
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 7650D140026D
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 17:32:35 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-09.internal (MEProxy); Thu, 10 Dec 2026 17:32:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=shazbot.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796941955;
	 x=1797028355; bh=HUI6NwE++DH7RlHKhL2yJHwlHdmLo47o/3uumt1xKLc=; b=
	f3wWXPCkqtgWop2jG/IwJBsabBAt98Sdq+jIDFm4Adl6LDc2WAssm8VqrNke6/W4
	WVnBWytftPeYsmC/E/kEytq/yUJFQ4pWTb3RyA8SEyEvHE/1xn+NNFMqDPAlvYr0
	xuD9GbKliGF9IKPf3LjgWhuPlMSmvDlyNg+iaH362rrw8T3QXFbU2SWP9OqtjdLp
	zSfXhcIYWXHZnn32BWEqX7EEf6TeOLMWoetdcHJ7O2jTfDJ9rasIRKt+ndz+FQtu
	wRDE31IbtJsQGSOOpQ9GBcrtizQ8qsMRgjP/bpUXOzwJFO6js3YsVdgl7g1ZTcYI
	3SWFAONuJHVZu+MowwFYLw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796941955; x=
	1797028355; bh=HUI6NwE++DH7RlHKhL2yJHwlHdmLo47o/3uumt1xKLc=; b=g
	X7ngY06xhnxJ2TVM92uWXSdB8O9Ua72epX8iOtxW2iWOsBCxtdxJMFc26EUGv4jy
	t4xOah5ddusxVq8am3btXko7+NIzBRBm+Y6CUmc33ujXnZiq0inbtLPpRscZT1Ye
	Mpz1XJBuW+wXCz2KgWdqGSwqTxDwmMJOQKgokVjIUIZd/Z5zWiuzsedVokwBEx2z
	Og9MEhVeKW/FvUVOzg+nlWuTjpm02JuXKrTGejwyJXlAz/XpjHDqb9P3v61uprr6
	m7BlBPbqB2bsLF/uNVZKSU/3EW7LvelVdnvEtntzJKqB82jFk9zL8w2L/Y4cUcyP
	JXpmJBymZv7UqfYudj3iw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=shazbot.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796941955; d=shazbot.org;
	mf=PGFsZXhAc2hhemJvdC5vcmc+; rt=PGt2bUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:hGkCrT5RPCLMrM+AMy5Rf0hJmS52iF694FGpHBod/kSqbvC
	eaabx0kYMAge1eY65wshbQs1QKgquJ14Jn6Qf8vKPeil7VvQzA7lXLD2+f1CIUO7
	zpYPF4Y5DqAyxVpcJE2NWJPV8LP/17F/P16UNsUI/hh34k0Kre+ehwE0GJC2ZI3K
	zGwzaCKgOcsyjiyGgJQBexNOGPCpuECbBt2fZq2j4YtKqN0anfqB3DGFEMuRLK4h
	ShSkrZSnCks3cNmVRIr4OzT3S5CjZP88xycpOEE8A4J1uKpEvcrh8WS/u3RMtCwb
	qOJaRbdPbEkcq/c4IYnoM837ngxVHGbR5PfaW3w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:8J/UVf2jE4QsGKW4145DasWUevbKaHS2xyVN9CiT+Gk=:v6TIKbV5ZSJtStQRdzd5iBoBGRgk6QaYemQGVkOUQao=;
X-ME-Sender: <xms:gygba6EEAhA0pwujiGUALMhSl-OsbalyZ9N_NAfG0zociXHzb-ucMg>
    <xme:gygbayOFnZ6ZiWkjR8cTxMK4Bg3_lC4AQmVTt6-YRrkzK-piHEAT8zBAPThGFb8od
    -LvXjDC12zq0EZQWen4lxBe3lbtpH37xGqGGUVHSITf2w3xrwI-BD8>
X-ME-Received: <xmr:gygba8e0Bcj05M4NkHrgQozIE-Q40kWvBXHvp9zwlqqwTKak89UcndWxclF-gA>
X-ME-Proxy-Cause: dmFkZTGZS7A1dFRI6CQfYclNzxDPSosZv0aSrEmr8Mhwj52U0pOfiwPALUtYVloybiVlRk
    5x8D/Fmij5+voKqfvh9aa1Sebj3s6f/xpDCR3iwsWjDMB5Qe42MHQPXl3pkDr7oEWHa/wn
    rR54cFmqmh4BdbuTxFjsYZcLrY2jHcm7zxc2C5wgITwyGpUflJRAQdD7m1tYWs4jJGJ/V9
    +vIQi65Edez3LKgGd934+W5gY5M/3Rmyzwp6XAzYadeveTtUXip21uBTa1+u2vaCXLmk2b
    pEpkUmn8FuUiIzQ1VZ97dqJN12bl7RX7w/Yk0MjAp/ySrvfskFSYgDA2XaiAwgT5xSAsDG
    jZCMh5QUfnj40fmuju7a+txLazRmOjM1k+ZcAxQBFGbD1FE9O4fS4uM84GUzdZcVFAKCHL
    gcSoqZz4Rg7JuQiJSTJISaX8Wr89m6w4OqTsVxkjaNSTd2mWYQcnWhnqVu5N9hr1Pyn7H5
    l0fY/S4vFibaC7xqlq61zWWuO8BpBwKu3ld9sc9IoceUiRBC0u9vrW5GJlToJY7G4L5qSB
    LDGYrlqM7mOR0lXSj9RQ17Fhpeg1ZK5UZdcFGpqDUeHA1iYrIpGVobRGSNXv04x11KVp6Z
    1CW+bRsU1Qpe63cWzFkm9xTE8hSHSK5dIlJYFPZB3rWqXCeiiVrpxWqLj7YQ
X-ME-Proxy: <xmx:gygba_vs7QkVQehAoiV8D91DKOqq8jI12z8zEQH4dji7ZbfOREOBiw>
    <xmx:gygba9klsVOyggkv2UG1ceBwL5uEPz_4RNb-Rsc1k48cbhFdlodREw>
    <xmx:gygbaxxtduB3ygVxwgkTAFSVEP7eExJ6t2sB8t6ViwVKOwwfVc5XxA>
    <xmx:gygba_PkfCza7XfyZnDdLiwgPOBacgzPTeUSQ0qoAhJTtYNr3ZYGSw>
    <xmx:gygba2p7Oc4XTH-8lMHOSwsUYoD1Rq40BcTyO9rogwiHp5BiXzTl0dKR>
Feedback-ID: i03f14258:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 17:32:34 -0500 (EST)
Date: Thu, 10 Dec 2026 15:32:20 -0700
From: Alex Williamson <alex@shazbot.org>
To: James Houghton <jthoughton@google.com>
Cc: Cornelia Huck <cohuck@redhat.com>, Samiullah Khawaja
 <skhawaja@google.com>, kvm@vger.kernel.org, alex@shazbot.org
Subject: Re: [PATCH v2 0/3] vfio/type1: Harden iommu_unmap() error handling
 and warnings
Message-ID: <20261210153220.29e05077@shazbot.org>
In-Reply-To: <20261209155125.244575-1-jthoughton@google.com>
References: <20261209155125.244575-1-jthoughton@google.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed,  9 Dec 2026 15:51:22 +0000
James Houghton <jthoughton@google.com> wrote:

> Hi Alex,
> 
> This small series hardens iommu_unmap() error handling and warning
> checks in vfio_iommu_type1.c:
> 
> 1. In vfio_iommu_replay()'s error unwind path, check iommu_unmap()'s
>    return value before unpinning, WARN_ON_ONCE(!unmapped) and break if
>    nothing was unmapped, and advance pos by unmapped.
> 2. Check iommu_unmap()'s return value with WARN_ON_ONCE() in
>    vfio_unmap_unpin() (secondary domains) and vfio_iommu_map()'s error
>    unwind path.
> 3. Convert the remaining WARN_ON() calls in vfio_iommu_type1.c to
>    WARN_ON_ONCE() to avoid log flooding in per-page/per-DMA loops.
> 
> I found the issue in patch 1 while doing some vfio-related work in a
> downstream kernel (an internal Sashiko review found it), and patches 2
> and 3 seemed like natural improvements on top. I haven't hit any of
> these issues in production.
> 
> Changes in v2:
> - Patch 1:
>   - WARN_ON_ONCE() and break on !unmapped instead of unmapped != size,
>     so partial unmaps continue making forward progress, and advance pos
>     by unmapped. (Thanks Alex!)
>   - Drop Cc: stable@vger.kernel.org.
> - Patches 2 and 3 are unchanged.
> 
> v1: https://lore.kernel.org/kvm/20261208191945.2481980-1-jthoughton@google.com/
> 
> These patches have only been compile-tested.
> 
> Based on v7.4-rc5 (fe6ff8d5d675).
> 
> Thanks!
> 
> James Houghton (3):
>   vfio/type1: Check iommu_unmap() return value in vfio_iommu_replay()
>   vfio/type1: Warn on iommu_unmap() failure in vfio_unmap_unpin() and
>     vfio_iommu_map()
>   vfio/type1: Use WARN_ON_ONCE() instead of WARN_ON()
> 
>  drivers/vfio/vfio_iommu_type1.c | 57 ++++++++++++++++++---------------
>  1 file changed, 32 insertions(+), 25 deletions(-)
> 

Applied to vfio next branch for v7.5.  Thanks,

Alex
