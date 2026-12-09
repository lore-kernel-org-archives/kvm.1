Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849031;
	b=K5pEcwFPYY6LXz7SsG2UPZG4aNf+K/3Av/9ERfW45ynXe0/2TErf+MR4yVZvWJpCZxh0
	 zOvTToKgVRLH2GEh+rJt1ybzUcqNORweOeBQkeDtYrWVhbS1f8U8WA6OFCdzhjBcoTPGt
	 UGZ+HPfoYJ775XwiZeJnMiZDK+q7R9KOGecd2IWvJev8KE8qXHwnjNERhdk1l3OO8JmoA
	 jr6zM1QpehYnlouqED+anVMYBxeRDZqppnhhNw+qAXp1eYqZ29TMNr9/JlCu3jjjwbvdI
	 2l2+cndzJGkcxk5YMT+L3Z8f3F0l3SFMGchKfWUHenJ9A2ZyzqqhtvwvKk2Lt3Tq20g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849031;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lYbHZ2XTJGRcQA3ZvUDxxPjP1lxZZerj9/1igWokuU4=;
	b=RxyMHtJBwM1LqRbfvHj/WbVOd6ffL4GKJFn877m+6x57H35kzjxBf+9sFrcluP07vDEu
	 xjbOmd5NMSIqDFcOn9qUXdOGPLeXO9iGD/bhH1E1jVPB8QFniy2rBVasypa45h5b3DrTq
	 vCgU2TkiH4liy72aPmfy1aNDQ9W5CKDGlRLP5lIb/JpoPP5lBj0gwl+ITkA2kUyHYA1A7
	 tIRMGr88yaTm/KGwUCxZEF3T72EdY/b9ig3ACbluivcWpippzlfJgMUrPWOFkTmIAM6v/
	 ZzYOyz7D4TnSt/MpwQRcQi4yrIJxbyeUm5MfLnMBIrt2gk+kU3YSeLgMFDdDQVZc/UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="lV/JQxy/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 079AF606A31A
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 20:43:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lV/JQxy/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D7381F0092B;
	Wed,  9 Dec 2026 20:43:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796849030;
	bh=lYbHZ2XTJGRcQA3ZvUDxxPjP1lxZZerj9/1igWokuU4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=lV/JQxy/Y/HLOL1A5L02uWRBEJ+20F5CQhJ3Xpvu96RPmUAVzKuNTivr2Eukpa10Y
	 6d8A0gRngWPFAZUXqjdGIzoN8o37aJeao5vNV565UsqQ4h/VQqzyuPK0/tR6iB7ILV
	 5Ub3sow/E662EOATPYvHF8Sy9Yn3YUDSkAbnxHLEisWYJXbWx+xRt0UShRLaK+Xwa1
	 L2jWKxCOopouEddRHKfVu6sue/BG6oEtiWqILv8smaNprFiZTkmSfaFEPogcweMu5J
	 zBaIiQE04TNdApkCrnwIsBKYJUmirZD5oc/lAJgWZ3CbXWmvEXtTp2YREezBLPJ62u
	 YK9RGNEZfq+3w==
Message-ID: <sashiko-outbox-259655@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH tsm v2 1/4] attestation: Start the new subsystem using
 tsm_report and mr
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jason Gunthorpe" <jgg@nvidia.com>, kvm@vger.kernel.org
In-Reply-To: <1-v2-f24a29e72636+3bb3-att_start_jgg@nvidia.com>
References: <1-v2-f24a29e72636+3bb3-att_start_jgg@nvidia.com>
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
Date: Wed, 09 Dec 2026 20:43:50 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] selftests/tdx: missing CONFIG_ATTESTATION=3Dy in tdx/config
  drops guest driver
- [Medium] attestation: missing transitional default on ATTESTATION
  breaks olddefconfig
--

commit 3445db0aaf2ee968b24755216448cf0ef5b4590c
Author: Jason Gunthorpe <jgg@ziepe.ca>

attestation: Start the new subsystem using tsm_report and mr

This commit moves the tsm-report and tsm-mr core code and documentation into
a new drivers/attestation subsystem gated by CONFIG_ATTESTATION, and
switches existing consumers from selecting TSM_REPORTS and TSM_MEASUREMENTS
to depending on ATTESTATION.

> diff --git a/drivers/attestation/Kconfig b/drivers/attestation/Kconfig
> new file mode 100644
> index 0000000000000..86672fa9477b2
> --- /dev/null
> +++ b/drivers/attestation/Kconfig
> @@ -0,0 +1,17 @@
> +# SPDX-License-Identifier: GPL-2.0-only
> +
> +menuconfig ATTESTATION
> +	tristate "Attestation and root of trust devices"
> +	select CONFIGFS_FS
> +	select CRYPTO_HASH_INFO

[Severity: Medium]
Will switching existing consumers from select TSM_REPORTS/TSM_MEASUREMENTS
to depends on ATTESTATION silently disable them on make olddefconfig?

ATTESTATION has no default and no transitional symbols for TSM_REPORTS or
TSM_MEASUREMENTS, so upgrading an existing .config with make olddefconfig
sets CONFIG_ATTESTATION=3Dn and drops CONFIG_SEV_GUEST,
CONFIG_TDX_GUEST_DRIVER, CONFIG_ARM_CCA_GUEST, and CONFIG_SAMPLE_TSM_MR.

Defining transitional TSM_REPORTS and TSM_MEASUREMENTS symbols here with
default TSM_REPORTS || TSM_MEASUREMENTS on ATTESTATION would preserve
olddefconfig compatibility while keeping fresh configs defaulting to n.

[ ... ]

> diff --git a/drivers/virt/coco/tdx-guest/Kconfig b/drivers/virt/coco/tdx-=
guest/Kconfig
> index dbbdc14383b13..bfb7e6787ffc8 100644
> --- a/drivers/virt/coco/tdx-guest/Kconfig
> +++ b/drivers/virt/coco/tdx-guest/Kconfig
> @@ -1,8 +1,7 @@
>  config TDX_GUEST_DRIVER
>  	tristate "TDX Guest driver"
>  	depends on INTEL_TDX_GUEST
> -	select TSM_REPORTS
> -	select TSM_MEASUREMENTS
> +	depends on ATTESTATION
>  	help
>  	  The driver provides userspace interface to communicate with
>  	  the TDX module to request the TDX guest details like attestation

[Severity: Medium]
Does tools/testing/selftests/tdx/config also need CONFIG_ATTESTATION=3Dy now
that TDX_GUEST_DRIVER depends on ATTESTATION?

That fragment only contains CONFIG_TDX_GUEST_DRIVER=3Dy.  Merging it via
make kselftest-merge or scripts/kconfig/merge_config.sh onto a config
without CONFIG_ATTESTATION=3Dy silently drops CONFIG_TDX_GUEST_DRIVER, so
/dev/tdx_guest is not built and tdx_guest_test fails when opening it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/0-v2-f24a29e72636+3=
bb3-att_start_jgg@nvidia.com?part=3D1
