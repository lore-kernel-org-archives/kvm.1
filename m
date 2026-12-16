Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407023;
	b=XXWZBjfzKoGIYkN4mxmzKZNKsKCVETT4GyQDYRtdVnQ2yJvbY2fWtNw0lUb+2lRaOvAs
	 HBzK6aVDr/AYhIM4gLeEok/0fnPsollcDLhMEcS47yi/ATAlTj5eDnQFeggNvvDY2wLsf
	 ATvxH2BnmQn857L9ACE1Lx0tEoPU7a17Cu+fjYWesZlpYtzOfj/08Axx8B2396qfktwiC
	 iZNsvX9sinMRuCR8pzO3eMSSgln0G7DsxaOyTj6P5uFSBwQvVVMGZWxRL72YpqjyL14Sj
	 JM01Re4YMEeQQiBZ3/uJTQP5Lp3G3AzJPJd+Klr70vvCTKXSkSnjWWzgE8ZR2k/jtUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407023;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=p1+iy+CK7F5bcGhFW820hXn2kMe3CkCXU1qY7KT+gsc=;
	b=QTOcVL2SbIHJ7rC+QbWMD+IrQVGMhTJKUPI1Vh92Xaf1xhfpSH6nzKZ4fTJC/xDKed0t
	 5bAwKHs5Q47VGUBjmICw8wt0RhJVFzqKURgB9TNRIFxMNrZv8ilh91VF5vcV/rDOgtOdm
	 QgN6Hah2RhOToKXJXwulkT4F0hCMlqT5Poimf5W8C0t8zDlYQV54aXT1Ufspg7JiyWWI3
	 FoEq76F3k2RFEaChqZ+wK2Yv6N4IpKOG6XjIZEFJG+4tCPwsIZR+1KvMzWB9E5pRStnMd
	 3JJwM2uVcbvpn64vubuhxD0nE4nK3r8ThC+jhwdTK0L4rU3bOq2rgh0egVS56MZvj8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SawQnFw0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D6F7606A31D
	for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 07:43:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SawQnFw0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19F681F00936;
	Wed, 16 Dec 2026 07:43:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797407023;
	bh=p1+iy+CK7F5bcGhFW820hXn2kMe3CkCXU1qY7KT+gsc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SawQnFw0AZKHgRYtIPVvJe5bc56j+J69QfpQ4Fvn3tVUmK9ZNpnXtrUputFsTPhOj
	 8LC5luSBK5KOpByhdvaKXONv/TjbAzfMnGcGLA2fMO/6s32JLx0cPP7Ey/p7GzOin9
	 K/EZwisTuhUUK5osgW97vNX9Dt02kOGYY5fNbvRqfKGlySb7jsesde3FIcigcR561Y
	 n90m+JNFrCps09HAqKwEd1OEY1JC8GbegboF0bMuR77FgfRxEP3X3RREJcokHA2qlw
	 jvon4M05GFmA/j1VbXGMiw2zMnjZVsCKfRNAkWJwA4H1XjSc2eGVMkp8rFVaG0NlnF
	 ZU8w2MATRjNuQ==
Message-ID: <sashiko-outbox-272402@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] vfio/pci: Skip the reset on open after a reset on
 release
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qiliang Yuan" <qiliang.yuan@linux.dev>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261216-feat-vfio-pci-open-reset-v2-1-5941e306ddb5@linux.dev>
References: <20261216-feat-vfio-pci-open-reset-v2-1-5941e306ddb5@linux.dev>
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
Date: Wed, 16 Dec 2026 07:43:42 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] vfio/pci: vfio_pci_core_enable() checks reset_done without
  pci_dev_trylock()
- [Medium] vfio/pci: vfio_pci_reset_reusable() does not exclude SR-IOV
  virtual functions
- [Medium] vfio/pci: vfio_pci_reset_reusable() misses host and root-bus
  PCI siblings
- [Medium] vfio/pci: vdev->reset_works stays stale after sysfs
  reset_method disable
- [Medium] vfio/pci: clearing reset_done in .prepare races with deferred
  close on sleep
- [Medium] vfio/pci: vfio_pci_reset_reusable() misses siblings added to
  IOMMU group
- [Medium] vfio/pci: vfio_pci_reset_reusable() accepts synthetic
  vfio-noiommu groups
--

commit c4e525fa048918eb61f258602283ba51ae52bed4
Author: Qiliang Yuan <qiliang.yuan@linux.dev>

vfio/pci: Skip the reset on open after a reset on release

This commit tracks whether a PCI function was successfully reset on release
in vdev->reset_done so the next vfio_pci_core_enable() can skip the open-ti=
me
reset.  It limits reuse to single-device IOMMU groups without VFs, active
dev_set peers, or reset_prepare/reset_done callbacks, and clears reset_done
on AER errors, SR-IOV changes, dev_set opens, and system sleep preparation.

> diff --git a/drivers/vfio/pci/vfio_pci_core.c b/drivers/vfio/pci/vfio_pci=
_core.c
> index fcbb2da860e2a..f8184c83071d0 100644
> --- a/drivers/vfio/pci/vfio_pci_core.c
> +++ b/drivers/vfio/pci/vfio_pci_core.c
> @@ -538,6 +538,51 @@ int vfio_pci_core_runtime_resume(struct vfio_pci_cor=
e_device *vdev)
>  EXPORT_SYMBOL_GPL(vfio_pci_core_runtime_resume);
>  #endif /* CONFIG_PM */
> =20
> +/* Firmware or a resume path may change the device state during sleep. */
> +int vfio_pci_core_pm_prepare(struct vfio_pci_core_device *vdev)
> +{
> +	WRITE_ONCE(vdev->reset_done, false);
> +	return 0;
> +}
> +EXPORT_SYMBOL_GPL(vfio_pci_core_pm_prepare);

[Severity: Medium]
Can clearing reset_done only in .prepare race with a deferred file release
during system suspend?

suspend_freeze_processes() does not freeze system_wq or flush
delayed_fput_work, and device_prepare() releases device_lock(&pdev->dev) as
soon as .prepare returns:

suspend thread                    kworker (system_wq)
--------------                    -------------------
device_prepare(&pdev->dev)
  device_lock(&pdev->dev)
  vfio_pci_core_pm_prepare()
    reset_done =3D false
  device_unlock(&pdev->dev)
                                  delayed_fput_work()
                                    __fput() -> vfio_pci_core_disable()
                                      pci_dev_trylock(pdev)
                                      __pci_reset_function_locked(pdev)
                                      reset_done =3D true  <-- survives sle=
ep
platform sleep and resume

Because vfio_pci_pm_ops and VFIO_PCI_CORE_DEFINE_CALLBACKS register no
.complete callback, reset_done stays true across wake-up and the next open
skips the reset even though firmware or resume may have altered device stat=
e.
Clearing reset_done in .complete (which pci_pm_complete() calls under
device_lock() even with direct_complete) closes this window.

[ ... ]

> +static bool vfio_pci_reset_reusable(struct vfio_pci_core_device *vdev)
> +{
> +	struct pci_dev *pdev =3D vdev->pdev;
> +	const struct pci_error_handlers *err_handler =3D pdev->driver->err_hand=
ler;
> +	struct iommu_group *group;
> +	unsigned int count =3D 0;
> +
> +	if (err_handler &&
> +	    (err_handler->reset_prepare || err_handler->reset_done))
> +		return false;
> +
> +	if (pci_num_vf(pdev) ||
> +	    vfio_device_set_open_count(vdev->vdev.dev_set) > 1)
> +		return false;

[Severity: Medium]
Does vfio_pci_reset_reusable() miss SR-IOV virtual functions?

pci_num_vf() always returns 0 for a VF (!dev->is_physfn),
vfio_pci_core_register_device() gives each VF its own single-device dev_set,
and VFs normally have singleton IOMMU groups.  While the VF is closed, its
active PF can still change VF state via PF-to-VF mailboxes, VF configuratio=
n,
or a PF reset without clearing the VF's reset_done, causing the next VF open
to skip pci_try_reset_function().  Checking pdev->is_virtfn here would
exclude VFs.

[Severity: Medium]
Can vfio_device_set_open_count() miss active PCI siblings that are not in
vdev->vdev.dev_set?

dev_set only tracks VFIO-registered devices, so an ACS-isolated multifuncti=
on
sibling bound to a host driver is in neither dev_set nor vdev's IOMMU group
(unlike vfio_pci_dev_set_resettable(), which walks the slot or bus via
vfio_pci_for_each_slot_or_bus()).  Similarly, vfio_pci_core_register_device=
()
gives each root-bus function its own dev_set, so opening a root-bus
multifunction sibling via VFIO neither raises vfio_device_set_open_count()
nor clears reset_done on the other function, allowing shared hardware state
to change before the next open.

> +	group =3D iommu_group_get(&pdev->dev);
> +	if (!group)
> +		return false;
> +	iommu_group_for_each_dev(group, &count, vfio_pci_count_dev);
> +	iommu_group_put(group);
> +
> +	return count =3D=3D 1;
> +}

[Severity: Medium]
What if another device joins the same IOMMU group while vdev is closed?

iommu_group_for_each_dev() only checks membership at close time.  If a
non-ACS sibling is later hotplugged or rescanned via sysfs,
iommu_group_add_device() appends it to the existing group without clearing
vdev->reset_done.  If that sibling runs under a host driver (or, on a root
bus, opens via VFIO in its own dev_set), it can perturb vdev across the
non-ACS fabric while vdev's next open still sees reset_done =3D=3D true and=
 skips
the reset.

[Severity: Medium]
Does this IOMMU group check accept synthetic vfio-noiommu groups?

For group-based noiommu devices, vfio_noiommu_group_alloc() allocates a
single-device struct iommu_group and attaches it to dev->iommu_group, so
iommu_group_for_each_dev() counts 1 and returns true even though no IOMMU
isolates the device from non-ACS siblings (unlike cdev noiommu devices, whe=
re
dev->iommu_group is NULL).  Checking vfio_device_is_noiommu(&vdev->vdev)
would reject noiommu devices consistently.

[ ... ]

> @@ -595,12 +641,23 @@ int vfio_pci_core_enable(struct vfio_pci_core_devic=
e *vdev)
>  	if (ret)
>  		goto out_power;
> =20
> -	/* If reset fails because of the device lock, fail this path entirely */
> -	ret =3D pci_try_reset_function(pdev);
> -	if (ret =3D=3D -EAGAIN)
> -		goto out_disable_device;
> +	/*
> +	 * Skip the reset if the device was reset when its previous user
> +	 * released it. If reset fails because of the device lock, fail this
> +	 * path entirely.
> +	 */
> +	if (!READ_ONCE(vdev->reset_done)) {
> +		ret =3D pci_try_reset_function(pdev);
> +		if (ret =3D=3D -EAGAIN)
> +			goto out_disable_device;
> +
> +		vdev->reset_works =3D !ret;
> +	}
> =20
> -	vdev->reset_works =3D !ret;
> +	/* This device may now touch the others in its dev_set. */
> +	list_for_each_entry(cur, &vdev->vdev.dev_set->device_list,
> +			    vdev.dev_set_list)
> +		WRITE_ONCE(cur->reset_done, false);
>  	pci_save_state(pdev);

[Severity: High]
Can skipping pci_try_reset_function() here race with a concurrent PCI reset
or AER/SR-IOV callback because pci_dev_trylock(pdev) is no longer acquired?

Previously, pci_try_reset_function() always called pci_dev_trylock(pdev) and
failed open with -EAGAIN if device_lock() or pci_cfg_access_lock() was held.
When reset_done is true, vfio_pci_core_enable() now proceeds straight into
pci_save_state() and vfio_config_init() under only dev_set->lock, which can
interleave with a sysfs reset_store() -> pci_reset_function():

CPU0                              CPU1
----                              ----
                                  reset_store()
                                    pci_reset_function(pdev)
                                      pci_dev_lock(pdev)
                                      pci_dev_save_and_disable(pdev)
                                      __pci_reset_function_locked(pdev)
vfio_pci_core_enable()
  READ_ONCE(vdev->reset_done)
  pci_save_state(pdev)  <-- overwrites saved_config_space mid-reset
                                      pci_dev_restore(pdev)
                                        <-- restores mid-reset state
                                      pci_dev_unlock(pdev)

Because pci_cfg_access_lock() only blocks pci_user_* config accessors and n=
ot
kernel pci_read_config_*() calls, pci_save_state() can overwrite
pdev->saved_config_space with mid-reset values that pci_dev_restore() then
writes back to hardware.  The same unlocked read also opens a TOCTOU window
against vfio_pci_core_aer_err_detected(), vfio_pci_core_sriov_configure(),
and vfio_pci_core_pm_prepare(), which all serialize under
device_lock(&pdev->dev).  Acquiring pci_dev_trylock(pdev) (and returning
-EAGAIN on contention) around checking and consuming reset_done would
preserve the exclusion.

[Severity: Medium]
Can vdev->reset_works stay stale as true if reset methods are disabled via
sysfs while the device is closed?

Writing an empty string to the sysfs reset_method attribute clears
pdev->reset_methods[0] without clearing vdev->reset_done.  On the next open,
skipping the reset leaves vdev->reset_works true, so VFIO_DEVICE_GET_INFO
falsely advertises VFIO_DEVICE_FLAGS_RESET and VFIO_DEVICE_RESET zaps BAR
mappings and moves dmabufs before failing with -ENOTTY instead of returning
-EINVAL.  Refreshing vdev->reset_works =3D pci_reset_supported(pdev) on the
skipped-reset path would keep it accurate.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-feat-vfio-=
pci-open-reset-v2-1-5941e306ddb5@linux.dev?part=3D1
