Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864285;
	b=sWpj3NjlvhSbjf3O4nGDkiYDcd+/pKKupAw4SB8q4pcExDJGrU8tZzLxqLYb7wOZ8tTY
	 ix8RdM3nTCHS1IXtEW9Ehh1qHCjS1wWW4z9OtvAEMok0Lf6LbFMOQu/NEONr6BXYCLpN6
	 yi1P54T+FuI5rdnCEHJwrFV3TYldA7D6scqCD74+l5dLeXXe2EjCdsicU3RR9tTKCZbPD
	 qjd+Af/JAMAbMUW2UBOi2XZo0/RYdAfqi52GfQTZurUE1ljso1xusib8FyaXQP71M6DWJ
	 4HzasD3wgEj8aqInCHfUnt5SaV/uCUiy0wssFxuZgZqp72sAbEy+BpnIK0dtkf1KtcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864285;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dXQYBDXm115/J7OPlda/Pjy+0yFFmCCMzTDUWakqHzI=;
	b=xf40wKayKzjFUghqc+xFlKjzrubdOWyZr41P/C189AKDo58bS5/jknsZLqAkx7hACdO4
	 TC1gCmXejvGWzpLdqK3OODcbG4X8RNOzwbp8bMogLjaxQMOfcjOjoYBgnFU+PhD8gFaxS
	 t/1MApYnWlymPQDf7YX3o1QsPX5A2s5+DFPEnXkRMeUt9dB8WPQNUfhj7UgM+zz22weAN
	 kdUsGPECvLLlFe4Cv244+GLhjE7pThXiB+on6dSBOJ45PRh6fYcfroMYQE747N8FEjhzL
	 eApD63kPhx9qTcHkG6669Wn0JO1rsu7rV+q0Ocv/TzsWHIjouKH7jDTC3iWMWakr1cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HRiNG6K7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5D28606A31A
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 14:44:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HRiNG6K7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 816941F000D9;
	Mon, 21 Dec 2026 14:44:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797864285;
	bh=dXQYBDXm115/J7OPlda/Pjy+0yFFmCCMzTDUWakqHzI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HRiNG6K71BBAEacthezIpmWkYr6OIYlnVRW8IH9NagJSQPnBsom4MkYOt2l8ytxVU
	 AE+yNFU7qK85vhst1lKk4kmk5+EbYolL+8EcGqQp5uLgFetA4SP3kk/yCcDhwArtNf
	 oWBd0/OTxIVRjSJQNGliMzYQb2wEf291g+aKt7CASZEQZp100LR9PFJPegrbagmJ8s
	 C3f8xAuzpnEFfGlUQnJSa0HBdBsz7NTBk1fHbPCZNXJ0ENRpUWMdfNQo+zVr1s/rTR
	 8S2BtWa+TEALApQsBHiQTBx7N4FpkIfuKtPRqgivBtVJPrk3rhHnCyRr1BwxAz8hjw
	 P8wxnNWunPCog==
Message-ID: <sashiko-outbox-281824@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 03/15] vfio: selftests: Select IOMMU backends at runtime
Reply-To: sashiko-reviews@lists.linux.dev
To: "Narayana Murty N" <nnmlinux@linux.ibm.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261221143109.90438-4-nnmlinux@linux.ibm.com>
References: <20261221143109.90438-1-nnmlinux@linux.ibm.com>
 <20261221143109.90438-4-nnmlinux@linux.ibm.com>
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
Date: Mon, 21 Dec 2026 14:44:45 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] vfio: selftests: iommu_container_supported() ignores missing
  VFIO_GROUP
- [Low] vfio/selftests: iommu_default_mode() exit(KSFT_SKIP) breaks
  harness SKIP()
- [Low] vfio/selftests: device_has_selftests_driver() skips
  multi-variant test
--

commit 58ebf29a3526f4250cbb2d567d400ae61025960b
Author: Narayana Murty N <nnmlinux@linux.ibm.com>

vfio: selftests: Select IOMMU backends at runtime

This commit adds runtime probing of supported IOMMU backends and replaces
the hardcoded default_iommu_mode with iommu_default_mode(), which honors
VFIO_SELFTESTS_IOMMU_MODE or picks the first supported mode.

> diff --git a/tools/testing/selftests/vfio/lib/iommu.c b/tools/testing/sel=
ftests/vfio/lib/iommu.c
> index b6f3c5c84e01a..a13e84e4bcbc9 100644
> --- a/tools/testing/selftests/vfio/lib/iommu.c
> +++ b/tools/testing/selftests/vfio/lib/iommu.c

[ ... ]

> +static bool iommu_container_supported(const struct iommu_mode *mode)
> +{
> +	int fd, version, ret =3D 0;
> +
> +	fd =3D iommu_probe_open(mode->container_path);
> +	if (fd < 0)
> +		return false;
> +
> +	version =3D ioctl(fd, VFIO_GET_API_VERSION);
> +	if (version =3D=3D VFIO_API_VERSION)
> +		ret =3D ioctl(fd, VFIO_CHECK_EXTENSION, mode->iommu_type);
> +
> +	close(fd);
> +	return ret > 0;
> +}

[Severity: Medium]
Can iommu_container_supported() return true for iommufd_compat_type1 and
iommufd_compat_type1v2 on a kernel built with CONFIG_IOMMUFD=3Dy and
CONFIG_VFIO_GROUP=3Dn?

Both modes use /dev/iommu, and iommufd_vfio_check_extension() returns 1
for VFIO_TYPE1_IOMMU and VFIO_TYPE1v2_IOMMU regardless of
CONFIG_VFIO_GROUP.  When vfio_pci_group_setup() then opens
/dev/vfio/<group>, it fails with ENOENT and aborts instead of skipping.

Checking for VFIO group support (such as the vfio character device in
/proc/devices) in iommu_container_supported() would avoid this.

[ ... ]

> +const char *iommu_default_mode(void)
> +{
> +	const char *env =3D getenv("VFIO_SELFTESTS_IOMMU_MODE");
> +	int i;
> +
> +	if (env) {
> +		if (iommu_mode_supported(env))
> +			return env;
> +
> +		fprintf(stderr, "IOMMU mode '%s' is not supported by this host, skippi=
ng test.\n",
> +			env);
> +		exit(KSFT_SKIP);
> +	}
> +
> +	for (i =3D 0; i < ARRAY_SIZE(default_iommu_modes); i++) {
> +		if (iommu_mode_supported(default_iommu_modes[i]))
> +			return default_iommu_modes[i];
> +	}
> +
> +	fprintf(stderr, "No supported IOMMU mode found, skipping test.\n");
> +	exit(KSFT_SKIP);
> +}

[Severity: Low]
Does calling exit(KSFT_SKIP) directly in iommu_default_mode() break
kselftest_harness skip reporting when called from FIXTURE_SETUP?

vfio_pci_device_test.c calls iommu_default_mode() inside FIXTURE_SETUP,
which runs in a forked child process under kselftest_harness.h.  Because
SKIP() is bypassed, t->results->reason stays empty and __run_test() emits
"# SKIP unknown" in the TAP output instead of the skip reason.

Calling exit() rather than _exit() in a forked harness child also runs
parent-registered atexit() handlers and flushes stdio buffers twice.

[ ... ]

> diff --git a/tools/testing/selftests/vfio/vfio_pci_driver_test.c b/tools/=
testing/selftests/vfio/vfio_pci_driver_test.c
> index 9538a3a436a6f..0202c1212b050 100644
> --- a/tools/testing/selftests/vfio/vfio_pci_driver_test.c
> +++ b/tools/testing/selftests/vfio/vfio_pci_driver_test.c
> @@ -255,7 +255,7 @@ static bool device_has_selftests_driver(const char *b=
df)
>  	struct iommu *iommu;
>  	bool has_driver;
> =20
> -	iommu =3D iommu_init(default_iommu_mode);
> +	iommu =3D iommu_init(iommu_default_mode());
>  	device =3D vfio_pci_device_init(device_bdf, iommu);
> =20
>  	has_driver =3D !!device->driver.ops;

[Severity: Low]
Will calling iommu_default_mode() here skip all variants of
vfio_pci_driver_test when VFIO_SELFTESTS_IOMMU_MODE is set to an
unsupported mode?

vfio_pci_driver_test is a multi-variant test using
FIXTURE_VARIANT_ADD_ALL_IOMMU_MODES(), whereas VFIO_SELFTESTS_IOMMU_MODE
is meant for single-mode tests.

Because device_has_selftests_driver() runs in main() before
test_harness_run(), an unsupported VFIO_SELFTESTS_IOMMU_MODE makes
iommu_default_mode() call exit(KSFT_SKIP) before any supported variants
can run, without producing TAP output.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221143109.9043=
8-1-nnmlinux@linux.ibm.com?part=3D3
