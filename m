Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807254;
	b=zRpq1HH/r+EsgF7jOGdD3YoW3M5NA0eFC85U4z0dpMEWIlUdm3hyEmJiSxo/Iv7GjOVX
	 +dZTZ2PJeLlwrJ4ri12kPq8Wbp76zY6RKqzlWPdiORLwC+CHc5Q+ejGc/KUqCxJU9k7I/
	 0aSOND3YS4O5Sgeh9O2Hbu/QetOO8v3vGPqrF/mLhvGi7frfcbHmqh7hmewbfpfNEuPQc
	 HgC6LQE0J979eQpVsVoHNVer0WDAH8U8jx1n9Ow8IvhvZQAsQZ32jPOe/pR20br5F5f/F
	 KSvBd2nQPSzCR/W2Lc//V0p2eanUMfiZT/ICLbJy4CNNglfkwuF/W2nQEQs6aTXxNSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807254;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vhIuDoavc8epB2MfL5CCG0LdjGE6DskVL4jxjJNU8yU=;
	b=BhmPyFILkcxGITXL+MFN3fDhJDvdcdTFaOFb5XGRPVx3VNKWdAVmCUTT9CBRqvMsoNOg
	 PQrpcRxnH4dv8wN+y2Sg6ldkziFLgMjxkOLlCCWBEujdlqUSwxtpOaYvY6AfeTZ+A3bTd
	 kz5VUXozIFbZ+VNEehdEpYe5OvD6dVV7aRMMoY1ZFiTyDCbozjHSzPc3Gx5NvWpZCdTA4
	 JPVovRSus73FEp8+do5/A2x20Z69VVTJWxaXxYhP08H/Cr3R4TARNGgIRFCZcn+Cbl9CV
	 8PTIV5xIx6GLi9nr6NF2PFWfc/PTLNwHthtlyRMPs9WOrPoP1RnCBhtjgR2tKcmO5rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gdRP7RtH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DEF4606A338
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 09:07:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gdRP7RtH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 06F211F00936;
	Wed,  9 Dec 2026 09:07:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796807254;
	bh=vhIuDoavc8epB2MfL5CCG0LdjGE6DskVL4jxjJNU8yU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=gdRP7RtHff7OIuw7NxoSBib98exT42DKvHT3sw3GEBAID5dcy2q5GjZg1GxbjL9IK
	 m03lsAeIRUCnYdTmCsdl6eBuOxC0X++Dkf7aZZWCpnpo4N0PbsMOFvHZrTbHBd123h
	 1yY9u7M+/Ol7WsgJ7YwrNCaCUwMGwtnnsXqSQYklow/bjoGhaRuj6GgdrYP2M1WlMx
	 5B0R4dIhloVUgGjRNLulbfuKHZJwr9MadfRrgDit2F2vayCUFtOrQ10b1VH7m1NVz/
	 uPHsu3LzEOa4/Gs36c4WES08qXM8IUdJoEmCSZ5phsYdqIrNActdaVawYC4hYvWZIX
	 hSqNQGSPBL+sQ==
Message-ID: <sashiko-outbox-258341@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/2] x86/virt/seamldr: Support large TDX module
 binaries
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chao Gao" <chao.gao@intel.com>, kvm@vger.kernel.org
In-Reply-To: <20261209083305.15163-2-chao.gao@intel.com>
References: <20261209083305.15163-1-chao.gao@intel.com>
 <20261209083305.15163-2-chao.gao@intel.com>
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
Date: Wed, 09 Dec 2026 09:07:33 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] x86/virt/seamldr: costly order-4 kzalloc_obj() in
  seamldr_install_module()
--

commit edf7625a240e5fdbb29067dcd31fcc4fc17581cf
Author: Chao Gao <chao.gao@intel.com>

x86/virt/seamldr: Support large TDX module binaries

This commit expands struct seamldr_params to 16 pages with chained tail
pages so P-SEAMLDR can load TDX modules larger than 496 pages.

> diff --git a/arch/x86/virt/vmx/tdx/seamldr.c b/arch/x86/virt/vmx/tdx/seam=
ldr.c
> index b1137ca6150d4..45ba5f25c29c3 100644
> --- a/arch/x86/virt/vmx/tdx/seamldr.c
> +++ b/arch/x86/virt/vmx/tdx/seamldr.c
> @@ -24,7 +24,24 @@
>  #define P_SEAMLDR_INFO			0x8000000000000000
>  #define P_SEAMLDR_INSTALL		0x8000000000000001
> =20
> -#define SEAMLDR_MAX_NR_MODULE_PAGES	496
> +/*
> + * The number of pages in 'struct seamldr_params'. The value is arbitrary
> + * and can be increased to fit larger modules.
> + */
> +#define SEAMLDR_PARAMS_NR_PAGES		16

[Severity: Medium]
Can growing struct seamldr_params to 16 pages cause seamldr_install_module()
to fail with -ENOMEM under memory fragmentation?

seamldr_install_module() allocates struct seamldr_params with
kzalloc_obj(*params).  At 64KB, that becomes a physically contiguous order-4
GFP_KERNEL request, which exceeds PAGE_ALLOC_COSTLY_ORDER.

On a long-running TDX host where guest TD private memory is unmovable, if
direct compaction fails to form an order-4 block, even small module updates
under 2MB fail with -ENOMEM.  tdx_fw_write() then reports that as
FW_UPLOAD_ERR_FW_INVALID.

Since the tail pages are linked by physical address via next_pa, allocating
params with kvzalloc_obj()/kvfree() and using slow_virt_to_phys() instead of
__pa() in seamldr_install() and populate_module_pa_list() avoids the
contiguous order-4 allocation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209083305.1516=
3-1-chao.gao@intel.com?part=3D1
