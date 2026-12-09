Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796848852;
	b=tWVQzmlDjvgYUgB2gWSAW6LjsiAJwMVia4FhCec8O3atQ3aR6so9qgOw4OMKOToqItc4
	 G36g7izdIpDycWbjia8eFC7zQ52nsWQb1dcQiEz+0v4abyOcidLlttWVaVXLjMD1RVYNh
	 +0VoamffV9kJhPaqQ1of7Fpbt4uo34Ft9OcHNOfZYSV5kZ+wRpsvkGJLrV22PtCn6MWRv
	 3509D1P8oBce925kyIvOpQqWCW+hjHp5U8uTWR5eZinyVzXyceDVyknkCrErZEMBozn2d
	 p6X3Jip7r0DXoLS48vJOOhjDJMNbF2zC9IFflogq4KvG4iV24yWMXCvZ+y4TpRZ52Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848852;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aerlRSHNpinWyqr/Wf204CRfwRGcCvBSGB7mxnhb3XU=;
	b=LhgYagHTZeoibIAs3T/vXkzb7xt93Y1st08ytPKrhe7Ebp725rD3SkPRz70ofQEutXNc
	 FGczyXRu7Mn4WFxiSIUI1qZ7VpOO5Fqf1thYXEqPtLfVCP6vyic0uYwvmMQpC2e/T7pcg
	 H44EBOSyxn4LvBsjFyr7PHQjmuEihTAi34t0AGzZnMwztNXN6446B5iIWV15lQUFqLOVD
	 o2GdJZFogHNmHGhnxyX4RgQaQRjzK1ZdnwzJ3skEAP7KEthB6TS+wLCkkvuhaWYwnghUP
	 U48fP1wehZrwlBCJd3l1keGqrGJqGKLh4DNhyDbWqIjy0JKeNGgdGF1Jkmj2OFokddg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P+fctG7H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 747DD606A31A
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 20:40:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P+fctG7H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE6DE1F0092B;
	Wed,  9 Dec 2026 20:40:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796848852;
	bh=aerlRSHNpinWyqr/Wf204CRfwRGcCvBSGB7mxnhb3XU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=P+fctG7HLOLE0sMDvY7zXq59kJ0lhu2WRwlNyiw30W3GLizzYzzfPGWH+lktOizUd
	 ynqY04iWGKvazdI+yEsmP9G2VW7J/wvFm5t1e10NnJ9r4iTnSQslKmwTp03a3jDRSL
	 b0E6TSxwMFNQUdMqg16tHUtr5v++1xctx01pFUjPDrnKqUM4j6o+EMY4CVKsXGOrlJ
	 IplUkdTHEpsy5HkZnZJeIBTSrO3PlmZOh1d/Qvn8AFywC/PFTp7mBMnstNiLKv3+01
	 Jx9Va1JF6tDgo2rb8DOnwLqA+ub1Kqabw2IT+q0kdVcLjW8+l9SoCzY7mI8D8xFa4S
	 mybdV8xpEmdZA==
Message-ID: <sashiko-outbox-259652@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH tsm v2 2/4] attestation: Move the ARM Realm Token
 tsm_report driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jason Gunthorpe" <jgg@nvidia.com>, kvm@vger.kernel.org
In-Reply-To: <2-v2-f24a29e72636+3bb3-att_start_jgg@nvidia.com>
References: <2-v2-f24a29e72636+3bb3-att_start_jgg@nvidia.com>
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
Date: Wed, 09 Dec 2026 20:40:51 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] attestation: undisclosed Kconfig rename from ARM_CCA_GUEST
  breaks configs
- [Medium] attestation: module rename drops arm-cca-guest alias and
  changes driver name
--

commit 6ba4f1e055effca3759ec2c413f61dcea4185e85
Author: Jason Gunthorpe <jgg@ziepe.ca>

attestation: Move the ARM Realm Token tsm_report driver

This commit moves the Arm CCA guest attestation driver from
drivers/virt/coco/arm-cca-guest/ to drivers/attestation/arm/cca-guest.c,
along with its Kconfig and Makefile entries.

[ ... ]

> diff --git a/drivers/attestation/arm/Kconfig b/drivers/attestation/arm/Kc=
onfig
> new file mode 100644
> index 0000000000000..8c54374930b75
> --- /dev/null
> +++ b/drivers/attestation/arm/Kconfig
> @@ -0,0 +1,12 @@
> +# SPDX-License-Identifier: GPL-2.0-only
> +config ATTESTATION_ARM_CCA_GUEST
> +	tristate "Arm CCA Realm Token Attestation Driver"
> +	depends on ARM_RMM_RSI
> +	depends on HAVE_ARM_SMCCC_DISCOVERY
> +	help
> +	  Driver for the Realm Token provided by the Root of Trust inside
> +	  the Realm Management Monitor (RMM) through an RSI.
> +
> +	  Reports are available in user-created directories under
> +	  /sys/kernel/config/tsm/report/ with provider "arm_cca_guest".
> +	  This driver does not expose TSM measurement registers.

[Severity: Medium]
Does renaming CONFIG_ARM_CCA_GUEST to CONFIG_ATTESTATION_ARM_CCA_GUEST
silently drop this driver from existing kernel configs?

Existing .config files that enable CONFIG_ARM_CCA_GUEST will disable the
Arm CCA attestation driver on make olddefconfig or make oldconfig, and the
commit message does not mention the Kconfig rename.  Keeping the old symbol
name or providing a transition default would avoid breaking upgrades.

> diff --git a/drivers/attestation/arm/Makefile b/drivers/attestation/arm/M=
akefile
> new file mode 100644
> index 0000000000000..cf39145ac103f
> --- /dev/null
> +++ b/drivers/attestation/arm/Makefile
> @@ -0,0 +1,4 @@
> +# SPDX-License-Identifier: GPL-2.0-only
> +attestation_arm_cca_guest-y :=3D cca-guest.o
> +
> +obj-$(CONFIG_ATTESTATION_ARM_CCA_GUEST) +=3D attestation_arm_cca_guest.o

[Severity: Medium]
Should the renamed attestation_arm_cca_guest module keep a
MODULE_ALIAS("arm-cca-guest") for backwards compatibility?

Renaming the module from arm-cca-guest.ko without an alias breaks explicit
modprobe arm-cca-guest calls and modules-load.d entries, and the commit
message does not note the module rename.

Changing KBUILD_MODNAME also silently renames the sysfs driver from
/sys/bus/arm_smccc/drivers/arm_cca_guest to
attestation_arm_cca_guest, because cca_tsm_driver.name in cca-guest.c
still uses KBUILD_MODNAME instead of "arm_cca_guest".

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/0-v2-f24a29e72636+3=
bb3-att_start_jgg@nvidia.com?part=3D2
