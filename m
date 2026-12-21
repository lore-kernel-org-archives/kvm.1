Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864253;
	b=S7oGt/IxqSH06U7QrAjY4VZFVRbuFczbkwt7WWPa9bvxxqaSjLGpKedKckEq0mbAtCVg
	 yY6b5bqJ82ei1cpZhHI3ZWG7KQY6HZH/mzgtTWbUExfcPUwUrk1EdHvPbrE+wc8g7GxHS
	 C+BMUSMjBzU8KqhR4eYBpVm7UVLmFisE6J1lTymenB07mSwkKMPJQfoKCzY73Ka+fQNQg
	 z/dsVo1YNMmWgyS/89MaGpaUHHcB1Xup3Zq01bjPmD+gTJ/Ey6cKcQapEdOCgHI17c1sS
	 qCvR1/xjKOYrrcD4wiQvCeOuhiueCjkUNUvccHr+lpWLXN5DCXElQwt7hw4oq30Ko4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864253;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dXZhgKO/GKu7sFFjJoCmTphSPzwT56ScSWg8qMrUnDw=;
	b=ztHkEl8SIHN/nrX9hOY+sI1sif1U2+dDTVrM5uf7jlm0A9nLPufk9KC02sm2S84rHxUY
	 Q8Q9C1l7BHMuU9BpSvrS7gT/5Rovi/kOG/brzs+6H8QzUln0v6+l2BWWBYPgsaVAOk4LJ
	 +y1/4Iq8UwPMuUClU7kLBmDLw20GxrX19dfQRqvS+zN/wLCGb9ZtlB9Lc+R1PPVmgHcl9
	 j0rzuc0zOM/76V4IV20q+WUsa92sFE+BTf1w8oaBMacvXN2L3JqneM4nODDAsMcTZirfD
	 GejIGO2bXBvOOpt/GxntzTZgXZvPnC2TuxOZkvqahr3MXXvJe90ENK6H24SBgMgvLYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h2cbArWP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D586606A31A
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 14:44:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h2cbArWP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6BDC1F000D9;
	Mon, 21 Dec 2026 14:44:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797864253;
	bh=dXZhgKO/GKu7sFFjJoCmTphSPzwT56ScSWg8qMrUnDw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=h2cbArWPi0l3ThDhmHYkLBzVHkcH0EgcIkKwAjHnbpaJophPfvzWhNlcQViyEolTv
	 NyhttFLS1sFOrxj+uFIY67y67/4AEWmRVR4/PjyN0lXUn4mGyN7KMi2Tf7xe/X9SFJ
	 9383+ITDHupHJEK3FLyhZJvNLLpC0QiMvlAQ+LrWNkWSKAy0j2OTv+xcUzv3m8rvP4
	 B4qp+kYK9crOyXDvCcpYTLs7eM1vD5qcwTHcGMT2rASEib312wOZ8G5p24WR8zFUOq
	 VKu68VNoeYy+lnBuEgojAkD89hhZV1/iIC100fbBTNp+vmAs2pc0AT1b9xURL0AMba
	 8VZOxtX8lzuRA==
Message-ID: <sashiko-outbox-281822@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 04/15] vfio: selftests: Skip unsupported IOMMU
 configurations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Narayana Murty N" <nnmlinux@linux.ibm.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261221143109.90438-5-nnmlinux@linux.ibm.com>
References: <20261221143109.90438-1-nnmlinux@linux.ibm.com>
 <20261221143109.90438-5-nnmlinux@linux.ibm.com>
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
Date: Mon, 21 Dec 2026 14:44:12 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] vfio: selftests: vfio_pci_sriov_uapi_test bypasses EOPNOTSUPP
  skip check
- [Low] vfio: selftests: VFIO_IOMMU_GET_INFO contention in
  vfio_container_set_iommu()
--

commit d2e25414b81fc2502a4d8068b547810b7f88cefc
Author: Narayana Murty N <nnmlinux@linux.ibm.com>

vfio: selftests: Skip unsupported IOMMU configurations

This commit skips VFIO selftest fixture variants when the requested IOMMU
mode is unavailable or incompatible with the test device, and validates
VFIO_SET_IOMMU errors instead of ignoring them.

> diff --git a/tools/testing/selftests/vfio/lib/vfio_pci_device.c b/tools/t=
esting/selftests/vfio/lib/vfio_pci_device.c
> index 4063a0e2b3df3..ec5db91ae35b8 100644
> --- a/tools/testing/selftests/vfio/lib/vfio_pci_device.c
> +++ b/tools/testing/selftests/vfio/lib/vfio_pci_device.c
> @@ -324,24 +324,92 @@ static void vfio_pci_group_get_device_fd(struct vfi=
o_pci_device *device,
>  					 const char *bdf, const char *vf_token)
>  {
>  	__vfio_pci_group_get_device_fd(device, bdf, vf_token);
> +
> +	/*
> +	 * With the iommufd compat container the device is attached to an iommu=
fd
> +	 * domain here. IOMMUs without iommufd support (e.g. the sPAPR TCE IOMM=
U)
> +	 * refuse that with EOPNOTSUPP, which just means the mode is unusable.
> +	 */
> +	if (device->fd < 0 && errno =3D=3D EOPNOTSUPP &&
> +	    device->iommu->mode->container_path &&
> +	    !strcmp(device->iommu->mode->container_path, "/dev/iommu")) {
> +		fprintf(stderr, "VFIO_GROUP_GET_DEVICE_FD(%s) failed with %s: %s, skip=
ping test.\n",
> +			bdf, device->iommu->mode->name, strerror(errno));
> +		exit(KSFT_SKIP);
> +	}
> +
>  	VFIO_ASSERT_GE(device->fd, 0);
>  }

[Severity: Medium]
Should this EOPNOTSUPP skip check live in __vfio_pci_group_get_device_fd()
instead of the static wrapper?

vfio_pci_sriov_uapi_test.c:container_setup() calls
__vfio_pci_group_get_device_fd() directly and returns (device->fd < 0),
so when /dev/iommu rejects attachment with EOPNOTSUPP (e.g. sPAPR TCE),
FIXTURE_SETUP() fails all iommufd_compat_* variants instead of skipping.

Moving the check into __vfio_pci_group_get_device_fd() avoids breaking the
VF token mismatch cases, as vfio_pci_core_match_token_uuid() returns
-EACCES or -EINVAL rather than -EOPNOTSUPP.

> =20
> +/*
> + * Return true if the container has an IOMMU driver. The container passes
> + * VFIO_IOMMU_GET_INFO, which has the ioctl number of
> + * VFIO_IOMMU_SPAPR_TCE_GET_INFO too, on to its driver, and fails it with
> + * EINVAL if there is none. Both structures start with argsz.
> + */
> +static bool vfio_container_has_iommu(struct iommu *iommu)
> +{
> +	union {
> +		struct vfio_iommu_type1_info type1;
> +		struct vfio_iommu_spapr_tce_info spapr;
> +		u8 buf[1024];
> +	} info =3D {};
> +
> +	info.type1.argsz =3D sizeof(info);
> +
> +	return !ioctl(iommu->container_fd, VFIO_IOMMU_GET_INFO, &info);
> +}
> +
>  void vfio_container_set_iommu(struct vfio_pci_device *device)
>  {
>  	struct iommu *iommu =3D device->iommu;
>  	unsigned long iommu_type =3D iommu->mode->iommu_type;
> -	int ret;
> +	int ret, err;
> =20
>  	ret =3D ioctl(iommu->container_fd, VFIO_CHECK_EXTENSION, iommu_type);
>  	VFIO_ASSERT_GT(ret, 0, "VFIO IOMMU type %lu not supported\n", iommu_typ=
e);
> =20
>  	/*
>  	 * Allow multiple threads to race to set the IOMMU type on the
> -	 * container. The first will succeed and the rest should fail
> -	 * because the IOMMU type is already set.
> +	 * container. The first will succeed and the rest fail with EINVAL
> +	 * because the IOMMU type is already set (vfio_ioctl_set_iommu()).
> +	 * An IOMMU driver returns EINVAL for a group that it cannot attach
> +	 * as well, so accept EINVAL only if the container has an IOMMU driver
> +	 * by now.
>  	 */
> -	(void)ioctl(iommu->container_fd, VFIO_SET_IOMMU, (void *)iommu_type);
> +	ret =3D ioctl(iommu->container_fd, VFIO_SET_IOMMU, (void *)iommu_type);
> +	err =3D ret ? errno : 0;
> +	if (ret && !(err =3D=3D EINVAL && vfio_container_has_iommu(iommu))) {

[Severity: Low]
Will calling vfio_container_has_iommu() on every EINVAL add mutex
contention to vfio_pci_device_init_perf_test?

In vfio_pci_device_init_perf_test.c:thread_main(), N threads race to
initialize devices on a shared container inside the timed window.  Every
losing thread gets EINVAL and now issues VFIO_IOMMU_GET_INFO, which takes
iommu->lock in vfio_iommu_type1_get_info() to build capability lists.

That contends with concurrent vfio_iommu_type1_attach_group() calls on
iommu->lock and distorts parallel initialization timings.  Caching the
initialized state on struct iommu once VFIO_SET_IOMMU or
vfio_container_has_iommu() succeeds would avoid repeating the ioctl.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221143109.9043=
8-1-nnmlinux@linux.ibm.com?part=3D4
