Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796086815;
	b=xQ0qQWb2npL2Di128WNS2LusSCOBUK9GeUEWRDIAcWThV8nI/RMex1I1sRcbdoszBLy9
	 OUerSrEiWmBhZ6ZbCYK7uuvySMv5N6nd+LYRu3AOe/dhgn3nPyhM3sQ7nEeOv7Kl65wb+
	 VHKKx7Slx7NquFsO2VSnw3qk9s0MU/GZlCWnHgg+VZyMxVs49bFhO5kmNP8IsLY98cwFx
	 zzd039POTu7dblma3a5YaRRyByqjwH7XOvClvlIXWxxkB8p3Zgfyki1HqmALig5x/gwnR
	 1P9CdCxSjmb244b0IDonJw2db3Tv+1piOXQj8Wv4h3L4qekTIV6F0sDaTBJymqs0C1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796086815;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=nMfdgZb6kLTS9fzoIwd20x5ijYfEkWZbvacS/CaLRNI=;
	b=KB51Q+E65o1IsQBAKO4DlgRCjokNmVbROHv/dohUsG2H/b5NZ/fh6swzhDjgYSCLZHN/
	 nxXzmWbxD7eFpxnT73XbPYNNDdFsfzeRVI5mqKfApIdKzMgnx9lFUsgy88JJVz0ouyjRC
	 ZLUSqaYfpKKns7cJt53xQCU0jbnWjrJv11jRXY49YOC22LTIzajOMI/xSGnyyMrX/Ye5h
	 obdAtmqB4BTSEhH7xx8JeOHBDz4NPaU/QWNUX+Ismai1p+S3lZQz4IpNvJuiDt3Qg1O4S
	 fcSFtewSoiiRGiviSDF9xP+tIOtOc2CLK0kxNPoF4SZs3schOdOMVF4Io5x1viF4/eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ksRgVQVN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D6CA606A31A
	for <kvm@vger.kernel.org>; Tue,  1 Dec 2026 01:00:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ksRgVQVN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 246FE1F0089B;
	Tue,  1 Dec 2026 01:00:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796086814;
	bh=nMfdgZb6kLTS9fzoIwd20x5ijYfEkWZbvacS/CaLRNI=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=ksRgVQVNT5iq7z2XAqrizR8HJ8fnGG+CaCut67Y1XsuzR3SYX5/OZ7+guIdNJGFEf
	 rP9uH0v4lWaccdxCsrqFafp79lAJ3erTqQDQkw0ZY4yHajWVKrLt2GwEDFtUUoPGFV
	 3gqLemDK7pJhn/sKWBakq8D0MPWVz41GUC+FLQYs2BZ+9vgK5xaNEHsA9BeZXSv3yf
	 N6lSJtyZcCaOng4aRCghxeyePW03mfvFRQs82dRWBFw4Zs6SQCYLK5wLnoVgAlz4No
	 E3qS4KYObpjw1qrSyoN9QCDgXLnSr0qxPQaU0YASns1PpfLTpm88wZvfIqTJKlwj3o
	 sLsaTEJhbPaQw==
Message-ID: <sashiko-outbox-242304@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH tsm 4/4] attestation: Move AMD SEV Guest tsm_report
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jason Gunthorpe" <jgg@nvidia.com>, kvm@vger.kernel.org
In-Reply-To: <4-v1-56c8df81fd64+16c-att_start_jgg@nvidia.com>
References: <4-v1-56c8df81fd64+16c-att_start_jgg@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 01:00:13 +0000
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] attestation: sev-guest module rename breaks vmpck_id module
  parameter ABI
- [Low] attestation: CONFIG_ATTESTATION_AMD_SEV_GUEST drops default m
  from SEV_GUEST
--

commit ca861c491d1af0016726a054ada60dd92452cdc8
Author: Jason Gunthorpe <jgg@ziepe.ca>

attestation: Move AMD SEV Guest tsm_report driver

This commit moves the AMD SEV guest driver from
drivers/virt/coco/sev-guest/ to drivers/attestation/amd/ under the new
CONFIG_ATTESTATION_AMD_SEV_GUEST option.

> diff --git a/drivers/attestation/amd/Kconfig b/drivers/attestation/amd/Kc=
onfig
> new file mode 100644
> index 0000000000000..c3203d2f184f0
> --- /dev/null
> +++ b/drivers/attestation/amd/Kconfig
> @@ -0,0 +1,15 @@
> +# SPDX-License-Identifier: GPL-2.0-only
> +config ATTESTATION_AMD_SEV_GUEST
> +	tristate "AMD SEV Guest Attestation Driver"
> +	depends on AMD_MEM_ENCRYPT

[Severity: Low]
Should ATTESTATION_AMD_SEV_GUEST preserve the "default m" that SEV_GUEST
had?  Without it, existing configs with AMD_MEM_ENCRYPT and ATTESTATION
enabled will disable the SEV guest driver by default on olddefconfig.

[ ... ]

> diff --git a/drivers/attestation/amd/Makefile b/drivers/attestation/amd/M=
akefile
> new file mode 100644
> index 0000000000000..2d2f5ca188813
> --- /dev/null
> +++ b/drivers/attestation/amd/Makefile
> @@ -0,0 +1,4 @@
> +# SPDX-License-Identifier: GPL-2.0-only
> +attestation_amd_sev_guest-y :=3D sev-guest.o
> +
> +obj-$(CONFIG_ATTESTATION_AMD_SEV_GUEST) +=3D attestation_amd_sev_guest.o

[Severity: Medium]
Does renaming the module from sev-guest to attestation_amd_sev_guest
break the vmpck_id module parameter and module reloading?

sev-guest.c defines module_param(vmpck_id, int, 0444), and
Documentation/virt/coco/sev-guest.rst tells users to recover from a wiped
VMPCK by reloading the sev-guest driver with vmpck_id.  Changing
KBUILD_MODNAME without MODULE_PARAM_PREFIX or MODULE_ALIAS("sev-guest")
moves the parameter from sev_guest.vmpck_id and
/sys/module/sev_guest/parameters/vmpck_id to
attestation_amd_sev_guest.vmpck_id and breaks "modprobe sev-guest".

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/0-v1-56c8df81fd64+1=
6c-att_start_jgg@nvidia.com?part=3D4
