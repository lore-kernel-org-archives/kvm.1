Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797872188;
	b=1eQt47IqWKpOsTS7dc5czi9ZUvfysEGwwc4VHXkXfCWXH1FmJnnyKeL2jRsDWwXsKQoL
	 8c96gkXt+F/g0i8lHo2I+oGn6ckRracgpat6tvmxTlgma5eULgiTZl3vuVr4sHK4pIISu
	 k4z7cUi/3nb8L8b5ahOnO67Q2yYKEvceOvpfeelIS2H47D+30O8Igj5BLoqQtsq2ZCzts
	 HAhA3awdlTy6oaB2UYSM1e82p5t2u7Fqp5yVf0N1MU2vHBViQBA3UWeIxKGzWAl6/7ZAf
	 fzvxoBmHE8bmjF8ZePscAEl9gUUruKya7bIXNRHYQtPIg0E1Ar3kcZkyJCYr2+Lxnfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797872188;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9K0mbJ8cd8WCu5wq3rUg5jnihWq8mdUzZxrv9BOLRQw=;
	b=LSKOChtfvremgYDJp/j9PfHFqkNzGuGSG0CSrJnjmmNqOTMY4XaW3e4Vs1F2yGl7Oye7
	 HyPhjP0ZDjyQszEycz3blhSnfkQ9Vj3FjUvL8y+NjV8ZozTyCXzWa8gyFjhOaAg9q/9s+
	 Ke4k07WyqDTDMEOTjYFPvTfl4IE/OTYgrGJcjhwKOCbCZfWThKhl+U9ElzHFBdNJ4oOml
	 KiJqAR2Z5QpzDvIBEsEokIJK+RUhT/SljH6OkrLwqYFjUV73ybAvS1VMHjaQPBtyg0FN5
	 I+gnyF/qONUfxUT0n1v8FKmi3WyytwgxM4umY1P/isBtrrJ+TIM/hNvPmzYJoakBovA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hPNMyC3/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7651E606A31A
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 16:56:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hPNMyC3/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A68B1F000D9;
	Mon, 21 Dec 2026 16:56:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797872188;
	bh=9K0mbJ8cd8WCu5wq3rUg5jnihWq8mdUzZxrv9BOLRQw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hPNMyC3/WAU/mwsheQknJVyBh5Osiz6bGIgyiWu0v2oSOK0/AU8qRajjlPZnabdx1
	 C2XtjMQD8lncq8Cg70ZanBTdbOYo764vJdvjIzLoIqCy1a6/ZEcDF7MAt7nNfLW0rY
	 VuMn44hs6vPS6ZbmNsNUsSVezEjklD3Dbe9CKgXrUxYJ4gJaqby6QyvjbskIX+gxju
	 jqlWVImzr0HWhnHBxMLVV3jU4KvBFLjswkgTisb6CYdVLMMV1mehCfK/jyQYJg48Ej
	 f7xchWvpT8dZj8tK/BbOrwrfPB+YdCGLDt0ai4F3iOWzlCSjJ4qLOh6qRTU3+2d+mm
	 Y2po+J8Y+bb8A==
Message-ID: <sashiko-outbox-281975@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 5/7] x86/virt/tdx: Make TDX module initialize the
 extensions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xu Yilun" <yilun.xu@linux.intel.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261222-tdx-module-ext-v7-5-712075981c3c@linux.intel.com>
References: <20261222-tdx-module-ext-v7-0-712075981c3c@linux.intel.com>
 <20261222-tdx-module-ext-v7-5-712075981c3c@linux.intel.com>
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
Date: Mon, 21 Dec 2026 16:56:27 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] x86/virt/tdx: leak and strand extension pages when
  tdx_ext_init() fails
- [Medium] x86/virt/tdx: UAF in is_pamt_page() after
  init_tdx_module_extensions() failure
--

commit 8814df211569c54c709da6fd817ac11415572cf9
Author: Xu Yilun <yilun.xu@linux.intel.com>

x86/virt/tdx: Make TDX module initialize the extensions

This commit defines TDH_EXT_INIT and calls tdx_ext_init() from
init_tdx_module_extensions() after setting up extension memory.

> diff --git a/arch/x86/virt/vmx/tdx/tdx.c b/arch/x86/virt/vmx/tdx/tdx.c
> index 12c4fe66c3a62..5e00a6f8d013a 100644
> --- a/arch/x86/virt/vmx/tdx/tdx.c
> +++ b/arch/x86/virt/vmx/tdx/tdx.c
> @@ -1344,12 +1344,35 @@ static __init int tdx_ext_mem_setup(void)
[ ... ]
>  static __init int init_tdx_module_extensions(void)
>  {
> +	int ret;
> +
>  	if (!(tdx_sysinfo.features.tdx_features0 & TDX_FEATURES0_EXT))
>  		return 0;
> =20
> -	return tdx_ext_mem_setup();
> +	ret =3D tdx_ext_mem_setup();
> +	if (ret)
> +		return ret;
> +
> +	return tdx_ext_init();
>  }

[Severity: Medium]
Does this leak and strand the extension pages allocated by
tdx_ext_mem_setup() when tdx_ext_init() fails?

tdx_ext_mem_setup() allocates ext.required_pages via alloc_contig_pages(),
hands them to the TDX module with tdh_sys_mem_add(), and discards the page
pointer.  If tdx_ext_init() then fails, init_tdx_module() jumps to
err_reset_pamts, which resets and frees PAMT pages and TDMR metadata but
leaves the extension pages permanently leaked without warning.

In addition, neither err_reset_pamts nor tdx_enable() calls
tdx_sys_disable(), and tdx_enable() skips register_syscore(&tdx_syscore)
on error.  Across kexec, those pages remain in TDX private memory without
poison clearing, which can trigger #MC on X86_BUG_TDX_PW_MCE platforms and
leave the TDX module active for the next kernel.

[Severity: Medium]
Can a tdx_ext_init() failure cause a use-after-free in is_pamt_page() and
leave the active TDX module reading freed PAMT pages?

init_tdx_module_extensions() runs after init_tdmrs() has already completed
TDX module initialization.  On failure, err_reset_pamts frees all PAMT
pages and calls free_tdmr_list(&tdx_tdmr_list) without disabling the TDX
module via tdx_sys_disable() or zeroing nr_consumed_tdmrs and tdmrs:

CPU0                            CPU1 (#MC)
init_tdx_module()
  init_tdmrs()
  tdx_ext_init() -> -EIO
  tdmrs_free_pamt_all()
  free_tdmr_list(...)
                                tdx_dump_mce_info()
                                  paddr_is_tdx_private()
                                    TDH_PHYMEM_PAGE_RDMD <-- freed PAMT
                                    is_pamt_page()
                                      tdmr_entry(...)    <-- use-after-free

On X86_BUG_TDX_PW_MCE CPUs, paddr_is_tdx_private() does not check
tdx_module_state.initialized and invokes TDH_PHYMEM_PAGE_RDMD whenever VMX
is enabled (before cpuhp_remove_state() finishes or later when KVM enables
VMX).  The still-active module then reads freed PAMT pages, and a PT_RSVD
result sends is_pamt_page() into the freed tdx_tdmr_list.tdmrs buffer.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-tdx-module=
-ext-v7-0-712075981c3c@linux.intel.com?part=3D5
