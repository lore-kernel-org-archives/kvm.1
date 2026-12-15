Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797320513;
	b=QRnXktSASnCM7UbAGeJE41YPwVwKl3CGLTkQF2TBtvQE078rhxcFvsKLFkIOgm9roq/Y
	 Gu8e8WasyufnPUUhKefh4CEXmuroala6pmHK4sPRmShKfvUMawMKwzvHHHUhZE2dMqrhW
	 JWfvGbroZqefZ/cys8WbxX3zBFQANdA+EsHulZ75cYFYpmeV6yPjxc2mM/3iv5yfdje/R
	 YQu9dIHcpVn3ej2TM3itih/lLb/XuDamePQr1w2ZU2lPRKYEpFVUiB5OUhTyO/i6FL6PA
	 MImvzIQ7aOo5RcWHc6SvtXQdZDxBdwR1rBqGBXm/FURiRWMd1pWYhZYSim0BFnafYog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797320513;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7FJrkE3KxAGiZdP2LuSoOxwYcDu1Qr+ve/FwmHGB1DY=;
	b=GVg0OO5eVUNFRkjzLDAJgXaYwNPaLJlid7G0n5/7evMXqooq4ppzkH7q54dlCl8p6ADz
	 C+fBM20LoXtrOCqfBsdMAJvLrRIJ1XM6aKT27rVB0qmefrCYxbkV79gEDyUzJWkMp7rbm
	 wXc/wHJvJvsV8HGhpm+Z79PgG/2n/Zd0O48fKKdJIrg52OFJ0Zn7laSHVfPq2K7NgMX/o
	 uNGas1mWHHCsssPGFrG25uNvNpqSvdVyJGr4Pb0Gkv8tiAkWFQe52MFQ/RoAUeBEy65Br
	 uy4oDfuIkWIzSvbrEAxwe9FlXOqjJqQpbh5HtsZBa5Ds0lyZZnt34EKTaNrDZJOYlGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T6ipx9Oa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AB90606A31D
	for <kvm@vger.kernel.org>; Tue, 15 Dec 2026 07:41:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T6ipx9Oa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02D511F00936;
	Tue, 15 Dec 2026 07:41:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797320513;
	bh=7FJrkE3KxAGiZdP2LuSoOxwYcDu1Qr+ve/FwmHGB1DY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=T6ipx9OaVllC6Z2/omWFxUlXWfQK4qUZ9L7Ec9PtlWQgb4wU4vhJH6ZFcadQVAY3X
	 I0BAZlS7dBO5vnfAmbdW+Hai1xQbqyGv6Uqx06JmEl+9b2E+Mmht2lVj+ohmE1DuvA
	 piexBbKcgQu2ofuy8Wc9RMUeFuzM0hENq6o7p13K3OXIDCW5NePWl97qFnFtgTyetq
	 lrvBR9fSgMkVj6HqsWZiyTNTyapJtYzoWpGY5N9YBsItZs/r9LnWvFAXcGPWnTKuJ3
	 wznY53enwHBOJgfBmia0UcOJayTrBZqOyqPVyhTV/q73zQnCbgBhURllWSRKwnK3Is
	 ILBLPTBg7uuZQ==
Message-ID: <sashiko-outbox-270142@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] vfio/pci: Skip the reset on open after a reset on
 release
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qiliang Yuan" <qiliang.yuan@linux.dev>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261215-feat-vfio-pci-open-reset-v1-1-8de5a1d7ce61@linux.dev>
References: <20261215-feat-vfio-pci-open-reset-v1-1-8de5a1d7ce61@linux.dev>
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
Date: Tue, 15 Dec 2026 07:41:52 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] vfio/pci: skipping open reset bypasses variant driver reset
  callbacks
- [High] vfio/pci: reset_works left unset or stale when open reset is
  skipped
- [Medium] vfio/pci: unsynchronized data race on vdev->reset_done with
  AER handler
- [Medium] vfio/pci: reset_done not invalidated by active siblings or
  SR-IOV
- [Medium] vfio/pci: reset_done not cleared across system suspend or
  hibernation
- [Medium] vfio/pci: vfio_pci_core_sriov_configure() fails to clear
  reset_done
--

commit 4ff7ed75804baac25710a77e30b926f0e300bafb
Author: Qiliang Yuan <qiliang.yuan@linux.dev>

vfio/pci: Skip the reset on open after a reset on release

This commit adds a reset_done flag to struct vfio_pci_core_device to
record when a device was reset on release or during a device-set bus
reset.  It skips pci_try_reset_function() on the next
vfio_pci_core_enable() when reset_done is set and clears the flag on open
and on AER error detection.

> diff --git a/drivers/vfio/pci/vfio_pci_core.c b/drivers/vfio/pci/vfio_pci=
_core.c
> index fcbb2da860e2a..ded345b616435 100644
> --- a/drivers/vfio/pci/vfio_pci_core.c
> +++ b/drivers/vfio/pci/vfio_pci_core.c
> @@ -595,12 +595,19 @@ int vfio_pci_core_enable(struct vfio_pci_core_devic=
e *vdev)
>  	if (ret)
>  		goto out_power;
> =20
> -	/* If reset fails because of the device lock, fail this path entirely */
> -	ret =3D pci_try_reset_function(pdev);
> -	if (ret =3D=3D -EAGAIN)
> -		goto out_disable_device;
> +	/*
> +	 * Skip the reset if the device was reset after its previous user
> +	 * released it. If reset fails because of the device lock, fail this
> +	 * path entirely.
> +	 */
> +	if (!vdev->reset_done) {
> +		ret =3D pci_try_reset_function(pdev);
> +		if (ret =3D=3D -EAGAIN)
> +			goto out_disable_device;
> =20
> -	vdev->reset_works =3D !ret;
> +		vdev->reset_works =3D !ret;
> +	}
> +	vdev->reset_done =3D false;

[Severity: High]
Can skipping this block leave vdev->reset_works permanently false on an
FLR-capable sibling device?

If another device in the same vfio_device_set closes and triggers
vfio_pci_dev_set_try_reset() before a sibling is ever opened, the bus
reset sets cur->reset_done =3D true on the unopened sibling while its
reset_works is still false.  On first open, vfio_pci_core_enable() skips
pci_try_reset_function() and never initializes reset_works.

That omits VFIO_DEVICE_FLAGS_RESET from VFIO_DEVICE_GET_INFO, makes
VFIO_DEVICE_RESET return -EINVAL, and causes vfio_pci_core_disable() to
fall back to a full pci_reset_bus() on every release, which sets
reset_done =3D true again and traps the device in that state.

Separately, if an administrator updates the device's reset_method in
sysfs while it is closed with reset_done set, vdev->reset_works stays
stale on the next open.  Should reset_works be refreshed via
pci_reset_supported(pdev) even when the reset is skipped?

[Severity: Medium]
Does vdev->reset_done stay true across host system suspend or hibernation?

vfio_pci_pm_ops and VFIO_PCI_CORE_DEFINE_CALLBACKS only register runtime
PM callbacks and do not clear reset_done on system sleep or restore.
After S4 hibernation restore (or S3 resume where firmware or Option ROMs
re-initialize the device), pci_pm_restore() restores standard config
space without resetting the function.

The next vfio_pci_core_enable() would then skip pci_try_reset_function()
and hand non-reset hardware state to userspace while saving that state in
vdev->pci_saved_state.

[ ... ]

> @@ -781,8 +788,10 @@ void vfio_pci_core_disable(struct vfio_pci_core_devi=
ce *vdev)
>  		if (bridge && !pci_dev_trylock(bridge))
>  			goto out_restore_state;
>  		if (pci_dev_trylock(pdev)) {
> -			if (!__pci_reset_function_locked(pdev))
> +			if (!__pci_reset_function_locked(pdev)) {
>  				vdev->needs_reset =3D false;
> +				vdev->reset_done =3D true;
> +			}
>  			pci_dev_unlock(pdev);
>  		}

[Severity: High]
Does setting vdev->reset_done here bypass variant drivers'
err_handler->reset_prepare() and err_handler->reset_done() callbacks?

Unlike pci_try_reset_function(), which wraps the reset in
pci_dev_save_and_disable() and pci_dev_restore(),
__pci_reset_function_locked() never invokes those callbacks.  Skipping
pci_try_reset_function() on the next open drops them on every reopen.

This breaks four in-tree variant drivers: xe-vfio-pci skips
xe_sriov_vfio_wait_flr_done(), letting the next tenant access the VF
before PF-side GGTT and LMEM sanitization completes, and nvgrace-gpu
skips post-reset GPU readiness polling needed to avoid RAS errors.

It also leaves virtio-vfio-pci's cached virtvdev->pci_cmd uncleared
across users, and skips QM_RESETTING serialization and QM_NOT_READY
reset handling in hisi_acc_vfio_pci.

[Severity: Medium]
Can an active sibling in the same IOMMU group dirty the device after
vdev->reset_done is set to true?

vfio_pci_core_disable() sets reset_done even when other devices in the
group or dev_set remain open, then calls pci_restore_state() (which
restores PCI_COMMAND_MEMORY) and pci_disable_device() (which only clears
PCI_COMMAND_MASTER).

In a non-ACS IOMMU group, a sibling that stays open can issue P2P DMA
writes to the closed device's decoded BARs or mutate shared multifunction
state.  If the sibling later closes with a successful FLR, no bus reset
runs and the next tenant's open skips resetting the first device.

[Severity: Medium]
Should vfio_pci_core_sriov_configure() clear vdev->reset_done when SR-IOV
VFs are enabled or disabled on a closed PF?

While the PF has no VFIO user and holds reset_done =3D true, sysfs
sriov_numvfs can wake the PF to D0, program its SR-IOV capability via
pci_enable_sriov(), allow VFs to mutate shared PF/VF hardware state, and
later call pci_disable_sriov() without resetting the PF.

On the next PF open, vfio_pci_core_enable() skips
pci_try_reset_function() and snapshots that potentially dirty post-SR-IOV
state into vdev->pci_saved_state.

[ ... ]

> @@ -2319,6 +2328,8 @@ pci_ers_result_t vfio_pci_core_aer_err_detected(str=
uct vfio_pci_core_device *vde
>  {
>  	struct vfio_pci_eventfd *eventfd;
> =20
> +	vdev->reset_done =3D false;
> +
>  	rcu_read_lock();
>  	eventfd =3D rcu_dereference(vdev->err_trigger);
>  	if (eventfd)

[ ... ]

> @@ -2640,8 +2651,10 @@ static void vfio_pci_dev_set_try_reset(struct vfio=
_device_set *dev_set)
>  		reset_done =3D true;
> =20
>  	list_for_each_entry(cur, &dev_set->device_list, vdev.dev_set_list) {
> -		if (reset_done)
> +		if (reset_done) {
>  			cur->needs_reset =3D false;
> +			cur->reset_done =3D true;
> +		}
> =20
>  		pm_runtime_put(&cur->pdev->dev);
>  	}

[Severity: Medium]
Is vdev->reset_done unsynchronized between
vfio_pci_core_aer_err_detected() and the open/close paths?

report_error_detected() invokes vfio_pci_core_aer_err_detected() under
device_lock(&dev->dev) without holding dev_set->lock, whereas
vfio_pci_core_enable() and vfio_pci_dev_set_try_reset() access reset_done
under dev_set->lock without holding device_lock.

Because pci_reset_bus() drops device_lock before returning, an AER error
can be lost right after a bus reset:

CPU0                              CPU1
vfio_pci_dev_set_try_reset()
  pci_reset_bus(pdev)
    ...
    pci_bus_unlock(bus)
                                  report_error_detected()
                                    device_lock(&cur->pdev->dev)
                                    vfio_pci_core_aer_err_detected()
                                      cur->reset_done =3D false
  cur->reset_done =3D true  <-- overwrites AER invalidation

The plain read and write of vdev->reset_done in vfio_pci_core_enable()
also race with vfio_pci_core_aer_err_detected(), allowing an open to skip
the reset and save post-error state.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-feat-vfio-=
pci-open-reset-v1-1-8de5a1d7ce61@linux.dev?part=3D1
