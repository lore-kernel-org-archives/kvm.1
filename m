Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797212579;
	b=vJiCVRwTmROUxGqfgBmo/Ug13O5TkjdfE2Br3pTfkH5J6FRcRZ/OI0cxFPdtidM0lRLF
	 lOOYQXXlhfhqOANejKfrWoobxqWszfRljaoE5jL0zkhreL04hiD5UD0qMM41t10YZwk5Z
	 si976L7XzGenzP8hCdmf/Y0Wp/FTrem9UsHtRJaqOzYrxPBhnfXsycXtMa1kWlPiI1wwH
	 XErSSy3k3bzSJHrIQzZquYeDzrRvAertfu2YmvQj99a5i+wa+sjJwOy7Ia4y6qahH3Qny
	 lLPbHAKyl6X9ONDXCRrlEGyzaEuobvWfTD0yGLfH028IltPS31JI5fQ8urHw4XZIUFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797212579;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Kv1L7Y4W4T5ts6i576I8eDPfi/q4QYzBFYUSLtds94c=;
	b=qGOe4Kmig+kC8HbOrCBVHZDQZGV8Ko60NWNXi7k5/2giiEB56nVEEqo/BrxAsLs5WG/H
	 w1koz6J0fF1cbjH1eZ5mOlhtBAcIF1PI9ksp7DJNKNY8RSeFHv8gf/L96Szhhn1tm8cJB
	 owSDFymlmySXd9+z4lNy7TPs1Wi1mlzgGZztl28dJHEbVKyTT1C41pemcNpHj8dAZ8P97
	 APCllWchOKNjsTr27MnwYmwsABW1jJR5DCIh/5p7okIFCkYcDn63rGDf9oF/j3hUKalnS
	 KomgXmrKPQztzKNusoss9sD5Sx/gcLrSRpJGMAc1OUR8BNQ0w2mG2cIFKJxI1a59Wrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QvaL0CfS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2005606A31D
	for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 01:42:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QvaL0CfS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 492C21F00936;
	Mon, 14 Dec 2026 01:42:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797212579;
	bh=Kv1L7Y4W4T5ts6i576I8eDPfi/q4QYzBFYUSLtds94c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QvaL0CfSHOPBFdSYDpF4KMDjOLUXZxrKgiWM8H9bJ5UKNM9oO1rLCxsdGBKBjwi5x
	 2K+8BLKF9cc+pAYlK95LQPETx5nR29hHrfsA0elVrS8RyjtSlGJn2CxkP2oVROU+xk
	 Dvpi9NnP4PgT5UxVGBC3xANeZWJRnZm8Vj21RuC8R69XRtm4Cg/EnVTwfOZXXROzmM
	 OLONWjvQZMqMpk7ESoUhMlwva9OypIDwno2C8TdESeUXzz1Wq6mwZ/IvxUcfxtVRX0
	 IpD05UmYot9lw+D7DtnzcEAc7CjU4dQkR5hq2BO+LHyeHyS/BVdrsq6q82CAX9ak1+
	 XU3lmOQzRmp9A==
Message-ID: <sashiko-outbox-267606@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 18/18] iommufd/selftest: Add test to verify iommufd
 preservation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Samiullah Khawaja" <skhawaja@google.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261214011648.1324877-19-skhawaja@google.com>
References: <20261214011648.1324877-1-skhawaja@google.com>
 <20261214011648.1324877-19-skhawaja@google.com>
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
Date: Mon, 14 Dec 2026 01:42:58 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] iommufd: iommufd_hw_pagetable_detach() races with
  liveupdate_reboot()
- [Low] iommufd/selftest: preserve dev ioctl races with
  liveupdate_reboot()
--

commit 84adbf3cb8cc7ad11e3da954f00ff88385a00fb8
Author: Samiullah Khawaja <skhawaja@google.com>

iommufd/selftest: Add test to verify iommufd preservation

This patch adds a kexec selftest for iommufd live update preservation,
along with a new IOMMU_TEST_OP_LIVEUPDATE_PRESERVE_DEV selftest op and an
internal __iommufd_device_preserve() helper.

> diff --git a/drivers/iommu/iommufd/selftest.c b/drivers/iommu/iommufd/sel=
ftest.c
> index 8a89b2c1bef2f..bf160f0fda8b5 100644
> --- a/drivers/iommu/iommufd/selftest.c
> +++ b/drivers/iommu/iommufd/selftest.c
> @@ -2117,6 +2117,33 @@ static int iommufd_test_dmabuf_revoke(struct iommu=
fd_ucmd *ucmd, int fd,
>  	return rc;
>  }
> =20
> +/*
> + * Preserve the IOMMU state of a device bound to this iommufd, as a vfio=
 cdev
> + * preserved in the same live update session would. The iommufd must alr=
eady
> + * be preserved, so the HWPT of the device is preserved.
> + */
> +static int iommufd_test_liveupdate_preserve_dev(struct iommufd_ucmd *ucm=
d,
> +						u32 dev_id)
> +{
> +#ifdef CONFIG_IOMMU_LIVEUPDATE
> +	struct iommufd_device *idev;
> +	int rc;
> +
> +	idev =3D iommufd_get_device(ucmd, dev_id);
> +	if (IS_ERR(idev))
> +		return PTR_ERR(idev);
> +
> +	mutex_lock(&ucmd->ictx->liveupdate_mutex);
> +	rc =3D __iommufd_device_preserve(idev, 0);
> +	mutex_unlock(&ucmd->ictx->liveupdate_mutex);
> +
> +	iommufd_put_object(ucmd->ictx, &idev->obj);
> +	return rc;
> +#else
> +	return -EOPNOTSUPP;
> +#endif
> +}

[Severity: Medium]
Now that a device can be preserved from userspace, can
iommufd_hw_pagetable_detach() race with liveupdate_reboot() on a preserved
device?

kernel_kexec() invokes liveupdate_reboot() without freezing userspace.
Meanwhile, a concurrent VFIO_DEVICE_DETACH_IOMMUFD_PT or VFIO cdev close
reaches iommufd_hw_pagetable_detach() -> iommufd_device_unpreserve_locked()
(added in commit "iommufd: Add APIs to preserve/unpreserve a vfio cdev")
while holding only igroup->lock, with no serialization against
luo_session_serialize_rwsem or liveupdate_reboot().

CPU0 (kexec)                      CPU1 (userspace)
kernel_kexec()                    VFIO_DEVICE_DETACH_IOMMUFD_PT
  liveupdate_reboot()               ... -> iommufd_hw_pagetable_detach()
    luo_session_serialize()           mutex_lock(&igroup->lock)
                                      iommufd_device_unpreserve_locked()
                                        iommu_unpreserve_device()
                                          liveupdate_flb_get_outgoing()
    luo_flb_serialize()
      refcount_read(
        &outgoing.count)          <-- serializes transient +1 refcount
                                          ops->unpreserve_device()
                                          liveupdate_flb_put_outgoing()

luo_flb_serialize() reads private->outgoing.count without holding
private->outgoing.lock or flb_obj->lock, so it can serialize the transient
reference into fh->ser[i].count.  In the new kernel, incoming.count then
never drops to zero, permanently leaking the incoming iommu_flb object,
its preserved KHO memory, and its module reference.

Concurrent iommu_unpreserve_device() and hardware domain detach can also
unpreserve KHO page tables and mark serialized IOMMU metadata as deleted
during kernel_restart_prepare(), handing torn or unpreserved IOMMU state
across kexec.

[Severity: Low]
Can iommufd_test_liveupdate_preserve_dev() itself race with
liveupdate_reboot() and kexec shutdown?

Normal iommufd_device_preserve() runs from a liveupdate session preserve
callback while luo_session_ioctl() holds luo_session_serialize_rwsem for
read.  This selftest op is invoked directly via IOMMU_TEST_CMD and holds
only ictx->liveupdate_mutex and igroup->lock, while iommufd_ser_file_ops
has no .freeze callback to synchronize on ictx->liveupdate_mutex during
liveupdate_reboot().

CPU0 (kexec)                      CPU1 (userspace)
kernel_kexec()                    ioctl(IOMMU_TEST_CMD)
  liveupdate_reboot()               iommufd_test_liveupdate_preserve_dev()
    luo_session_serialize()           __iommufd_device_preserve()
                                        iommu_preserve_device()
                                          liveupdate_flb_get_outgoing()
    luo_flb_serialize()
      refcount_read(
        &outgoing.count)          <-- serializes transient +1 refcount
                                          iommu_ser_set_alloc()
  machine_shutdown()              <-- halts CPU1 mid-mutation

If luo_flb_serialize() overlaps with iommu_preserve_device(), it captures
the transient +1 reference on iommu_flb and leaks the incoming
iommu_flb_obj and its KHO folios in the new kernel because
iommu_liveupdate_flb_finish() never runs.  If machine_shutdown() halts
CPU1 mid-mutation, the new kernel can also receive partially initialized
iommu_device_ser or iommu_hw_ser entries in KHO memory.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214011648.1324=
877-1-skhawaja@google.com?part=3D18
