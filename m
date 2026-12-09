Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796848954;
	b=UjXyyR31HW+PZaEaE5QEMid/jaMdHBPDF3z/U+fIS57WuA0UYtjCa/0yp42Ncmdu9jRo
	 pRL6CMeZpy1GqoDBlP/4ydpNfDGe9U4O3nDAoqsMJVx06cgun56Xo/osuZpg7fR2VcOjz
	 pLoQwzREDuRdQh0O9DeRy3RDimvIwsA8ThjfY7d2gKFZsJUH+H4+5Xl214XF0j36x1awp
	 nuOU1j9iCExGOzo6AKJ88s62t+wvAXZhOy31kWyJLRuMCrU9hcTbPk3eZ8zGH086ENSoz
	 gG6NHVTXJcgsMZhEOpiKUAX+lGswhMgdJyWTTlaKNF1CVKHfbDsyVCHokgfK6u7yViA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848954;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oBWjgl8d/G6iwS8KkU80GucodwXgs1p1HkgARXPLfQM=;
	b=T1t18BCCVG2XUlkT0ts5TyXonHUJGKWfpudAeLNDYg/Pls6nFIW6R0FWfWUBjsV8LGOl
	 wDPwx9L/eivap8sYFIX9M/Eashhko9loScrL3Mv/NmKywA+lWky096ekWsN9MWWolFHQR
	 b6P4chE7DnHVQiWybizItL3O6JjFMATx9RphHGb/2dCfgjk6NIYvAaCNYQrQyU9IhXZz8
	 xz3W3FY0r9hb80Rs+2B02DJVRSMSRZglojHnhwlnKV5lYIUqJQ7F+AOSavcYvjN42Ql7t
	 mFewOsTs8WwLtoSJiLX4KUS8IhOvArZK+J50HgFn7+gM+Nq44P98xBEV2Ma9baiHwcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mMXXF5Y8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 221B5606A31D
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 20:42:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mMXXF5Y8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B32E1F0092B;
	Wed,  9 Dec 2026 20:42:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796848953;
	bh=oBWjgl8d/G6iwS8KkU80GucodwXgs1p1HkgARXPLfQM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=mMXXF5Y8Dbasc1OhXUMVR5U+ZZJ3sMisLJ8QqbYxARFPKaPRErqcX6umYYFZFQZ8j
	 NzNvb5gv+ycg13b3x3/weRUyFFpWzfRUMz9YvTCq0CQyUjOGw8Z/6XPu1JQ4/+d+XM
	 RYNHkXQfYhAxnJ+GtqwiCfeTZde6zInKB3Fdu8TO9NE439Ypaa6Q1/GcBfz47x71vA
	 KQuYz3rCtjc6UuodtpLLCQQxqbemAL9AuPCWGHu6RIxTwCPtvudSSXYhyIw3EfPe5I
	 9jFT1PnuUpw7E8A6HmZsOFx8EiN6LnKoNWx96EbZ4F3ibRIEExjTA/P5KchFGGPEDH
	 kxvFXWnoYC+lg==
Message-ID: <sashiko-outbox-259654@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH tsm v2 3/4] attestation: Move Intel TDX Guest tsm_report
 and mr driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jason Gunthorpe" <jgg@nvidia.com>, kvm@vger.kernel.org
In-Reply-To: <3-v2-f24a29e72636+3bb3-att_start_jgg@nvidia.com>
References: <3-v2-f24a29e72636+3bb3-att_start_jgg@nvidia.com>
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
Date: Wed, 09 Dec 2026 20:42:33 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] attestation: tdx-guest module renamed without MODULE_ALIAS or
  disclosure
- [Medium] selftests/tdx: missing CONFIG_ATTESTATION=3Dy in config drops
  TDX guest driver
--

commit 02b4a21fa0acfccb8c87b0857e79a0404090687e
Author: Jason Gunthorpe <jgg@ziepe.ca>

attestation: Move Intel TDX Guest tsm_report and mr driver

This commit moves the Intel TDX guest attestation driver from
drivers/virt/coco/tdx-guest/ to drivers/attestation/intel/, renames its
Kconfig symbol and module, updates the restricted symbol exports in
arch/x86/coco/tdx/tdx.c, and updates the TDX selftest config fragment.

[ ... ]

> diff --git a/drivers/attestation/intel/Makefile b/drivers/attestation/int=
el/Makefile
> new file mode 100644
> index 0000000000000..43ba77b6bfa01
> --- /dev/null
> +++ b/drivers/attestation/intel/Makefile
> @@ -0,0 +1,4 @@
> +# SPDX-License-Identifier: GPL-2.0
> +attestation_intel_tdx_guest-y :=3D tdx-guest.o
> +
> +obj-$(CONFIG_ATTESTATION_INTEL_TDX_GUEST) +=3D attestation_intel_tdx_gue=
st.o

[Severity: Medium]
Should tdx-guest.c add MODULE_ALIAS("tdx-guest") for backwards
compatibility?

Renaming the module from tdx-guest.ko to attestation_intel_tdx_guest.ko
breaks explicit modprobe tdx-guest invocations in userspace scripts and
modules-load.d configs, since only the x86cpu modalias is exported.

Also, renaming CONFIG_TDX_GUEST_DRIVER to CONFIG_ATTESTATION_INTEL_TDX_GUEST
under the default-n CONFIG_ATTESTATION menu causes existing configs upgraded
via olddefconfig to silently drop the driver.  Neither the module rename nor
the Kconfig rename is noted in the commit message.

[ ... ]

> diff --git a/tools/testing/selftests/tdx/config b/tools/testing/selftests=
/tdx/config
> index aa1edc829ab67..c5382d0cbcbad 100644
> --- a/tools/testing/selftests/tdx/config
> +++ b/tools/testing/selftests/tdx/config
> @@ -1 +1 @@
> -CONFIG_TDX_GUEST_DRIVER=3Dy
> +CONFIG_ATTESTATION_INTEL_TDX_GUEST=3Dy

[Severity: Medium]
Does tools/testing/selftests/tdx/config also need CONFIG_ATTESTATION=3Dy?

drivers/attestation/Kconfig defines menuconfig ATTESTATION without a
default y and gates drivers/attestation/intel/Kconfig on it.  When make
kselftest-merge runs olddefconfig, CONFIG_ATTESTATION_INTEL_TDX_GUEST=3Dy is
silently dropped, leaving /dev/tdx_guest absent and failing tdx_guest_test.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/0-v2-f24a29e72636+3=
bb3-att_start_jgg@nvidia.com?part=3D3
