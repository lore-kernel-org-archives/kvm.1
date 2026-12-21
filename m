Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797872454;
	b=ssQUvpvVioqP9yuMzCNRp0IZdUNvBdK22/5dsrO9z8cqagEXS1wM+ebKkB3jajVtWG7O
	 aF267VNcsv+XNLlY/wGqH7XPIJdEG0a9zY1rm1qd0bSPmb2GSqSr6k06W9QSkYa3Plr1Q
	 RBjAjxaUwvQN+mNhk/HsMtbU4KFEVvXzZlbh6zab1LV6QUXN3fSCjFFYmoV091ia5+/TL
	 nWm7VVLpIoD9xXwUzN7n8Imphagq+Lz5yByjd0eoAim9y1Gjfq/oF/S/thSfVThT8MreI
	 ao36I0sA+CUbMtv1oy/dff/HfyoW31E0lW412l7sCKInfcmRDOJzSeOUF/r0YbHG/1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797872454;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mdJm2kNQF8a5DkwxC0IFabxz8zabU6wtAXxQ/Kwjtis=;
	b=ow30ZJ+4oX+OfjAKNifCayfUatmeR1xZKPnVxK1i+LW67qszQSnZp5HiwXUYbZsFFQ8z
	 NFx4miA77TVoM9CHTagPaxDJyj86zsmhymQUA73I5zCRKBQuAqsP+ncOMuzKGMFvoFgLM
	 HHKTTlTg0ICoi/S3t6w3u7j1+zQ0Leb1tjrrbyXRKAHpFWrSE0WSTEub75V8H2kdg9CMB
	 ptGCI1V4Z5ZOk00GOXz2V+ZuAPRBWJDIxnvDzX5vmWK4qo9iq9KNRZKHaQyA4Bo4jDFG8
	 iLF0V7V2wZUsm9cRELYM3E2DhHzji/s/5FDjJ0DJLBfcU3rYykYF5GwtuwOYPKXf0ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="H/3Tqo2J";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8289606A31A
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 17:00:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H/3Tqo2J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BE711F000D9;
	Mon, 21 Dec 2026 17:00:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797872453;
	bh=mdJm2kNQF8a5DkwxC0IFabxz8zabU6wtAXxQ/Kwjtis=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H/3Tqo2J7aEv7XPExt/Pc5xoMofgtG7FNG8xMU1bvyDX3tl6W77x1TkDaDOPeIaKk
	 PlI81g6uLgvi//sKtd0rFBG/Fmxe/oufTGqisz97QijwJHJaBM4S08nA1FHs5eeitE
	 d0PDAov4KehNU/LN4Xe7R+4QCbU7yrtXkh8VXH6OqACC5Lwg6PnY16BkJF1uwNwfZr
	 RmbCbKqxZm1fu+hT3TBj6pbeWUUan7O+FfZfDwge9ko5tpll+vGT/XqHLT4codjHPe
	 +PV4TLJxgs8sAv4xclodW+fJQB8+6+jaET7f2Vhmk3ckyCZSt+7A/kbpl4OINBbv+t
	 4p0QOFJU1V8Ug==
Message-ID: <sashiko-outbox-281988@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 3/7] x86/virt/tdx: Add extra memory to TDX module for
 the extensions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xu Yilun" <yilun.xu@linux.intel.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261222-tdx-module-ext-v7-3-712075981c3c@linux.intel.com>
References: <20261222-tdx-module-ext-v7-0-712075981c3c@linux.intel.com>
 <20261222-tdx-module-ext-v7-3-712075981c3c@linux.intel.com>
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
Date: Mon, 21 Dec 2026 17:00:52 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] x86/virt/tdx: tdh_sys_mem_add() logs stale TDH.EXT.MEM.ADD leaf
  name
--

commit 07bf3300e582d0957ced9873dd2b6467c425414f
Author: Xu Yilun <yilun.xu@linux.intel.com>

x86/virt/tdx: Add extra memory to TDX module for the extensions

This commit queries the TDX module for the memory required by module
extensions, allocates a contiguous block of pages, and passes them to
the module via the TDH_SYS_MEM_ADD SEAMCALL during initialization.

> diff --git a/arch/x86/virt/vmx/tdx/tdx.c b/arch/x86/virt/vmx/tdx/tdx.c
> index d65ca5af554da..4b02b215a4eb3 100644
> --- a/arch/x86/virt/vmx/tdx/tdx.c
> +++ b/arch/x86/virt/vmx/tdx/tdx.c
> @@ -1210,6 +1210,140 @@ static __init int init_tdmrs(struct tdmr_info_lis=
t *tdmr_list)

[ ... ]

> +static __init int tdh_sys_mem_add(struct tdx_hpa_list *hpa_list,
> +				  unsigned int nr_pages)
> +{
> +	struct tdx_module_args args =3D {
> +		.rcx =3D to_hpa_list_info(hpa_list, nr_pages),
> +	};
> +	u64 ret;
> +
> +	do {
> +		/*
> +		 * The TDX module overwrites RCX to track progress when this
> +		 * SEAMCALL leaf is interrupted. Use seamcall_ret() to save and
> +		 * pass the updated value back on retry.
> +		 */
> +		ret =3D seamcall_ret(TDH_SYS_MEM_ADD, &args);
> +	} while (ret =3D=3D TDX_INTERRUPTED_RESUMABLE);
> +
> +	if (ret !=3D TDX_SUCCESS) {
> +		pr_err("TDH.EXT.MEM.ADD failed: 0x%016llx\n", ret);
> +		return -EIO;
> +	}

[Severity: Low]
Should this pr_err() message say "TDH.SYS.MEM.ADD" instead of
"TDH.EXT.MEM.ADD" to match the TDH_SYS_MEM_ADD leaf invoked above?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-tdx-module=
-ext-v7-0-712075981c3c@linux.intel.com?part=3D3
