Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797212637;
	b=y/EDMYnmYVWYuZOMPjoBs//cgNU+nTmKirZ3XSJdxe783ZOg/L8P1E0WZKlr+ulGx2yZ
	 uxocFCxqjMPQhNtLeY/7Cgo7nFgYuxt402PVmkKrJXvyhSjdXUOZMTt9t8fbDffn7dKIj
	 /3kDoeLVXd8Q6oO088KKM6sRKrPzvHhu6vDP/1HvYa9+JMbFdbQcaUE/pxBfqIuBPL1fR
	 iP3BIvnFtMEzg4Ktm1gcqvJgAefMfJU2Rf5MQDoK3iL3gN7kvXAQv5T9bnPeQ2g40V3nU
	 aJJaeY7EaJmNlv5tqwWi1x+uQQn0zzZ5kYuUJ+xzlWXx/N7Ahtm+lnI18++xrq+iDlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797212637;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lwYaFHlKpY305R/pjdvi7wHPvwS7N1dSXX71iESXb1Q=;
	b=iVDQAkFckXJDm4rscX/PmQ5W5GsmKVs7QOUx/OLLO/bik9dkhtoPkl2JjKqPnpydypTZ
	 iA56gknR+pfRaqQWdgqX5witJMBS/JuFXwuo3QrYNRd1d8R5YxVHHhmb46OWTQ598pdGi
	 PlnogPkkOCgPOT/tg78gyaHgOgDG2A9g7lWLd40AVT4xfzipBiGTEPIEw/yM+fmr9AI5Y
	 17B7cviTncFH3l1YYcPPx63pORFWsKIqUWY7rhG5cP1ATgr2vm4SU+sUHyOUFp4AKyKXK
	 iDPsxxQPhrdUrdXBqi+6EGeh4tIDKfdqSYAJXO9hHoSANecVZdxSZY+Vy1pmZodaywA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cBGHGGjN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B972D606A31D
	for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 01:43:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cBGHGGjN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FC3B1F01563;
	Mon, 14 Dec 2026 01:43:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797212637;
	bh=lwYaFHlKpY305R/pjdvi7wHPvwS7N1dSXX71iESXb1Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cBGHGGjNg8rK+oxoYokMZVTzcU6T5vVPXZ2jJaEo4cx1qixp6SnAEUrlqWgb9eOr3
	 q65RxUwvwPPNC2pOZIBGzl3hG0D4N7mCYt2XA7Sg69T8b/4WlqSst5V6DbQKNApJY4
	 1Zlq6tqrNS/5KaSHtrl0pbo9ZRCekajoqLp7pHOsE3APJd6W8gbXSotsRgl61bwQRN
	 ZBSqdunZE8U3IxRhlZo5lHMQIxKN5gd180vM9Cd8hPIx2RQp3nSzz7ovr4xrqNtMqe
	 pM6Wc3P07rpJk36C3TKd/c17JzQuE5mvzOwFz840++ms69yHJJZr8OdujE42i172YY
	 D7bwHs34jyBOg==
Message-ID: <sashiko-outbox-267611@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 13/18] iommu: Restore and reattach preserved domains
 to devices
Reply-To: sashiko-reviews@lists.linux.dev
To: "Samiullah Khawaja" <skhawaja@google.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261214011648.1324877-14-skhawaja@google.com>
References: <20261214011648.1324877-1-skhawaja@google.com>
 <20261214011648.1324877-14-skhawaja@google.com>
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
Date: Mon, 14 Dec 2026 01:43:56 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] iommu: bus_iommu_probe() failure bypasses restored-device
  panic guard
- [Medium] iommu: iommu_init_device() error path bypasses
  restored-device panic guard
- [Medium] iommu: synchronous pt restore under flb_obj->lock causes
  per-page reserve storm
- [Low] iommu: O(N * M) linear scan in iommu_init_device_restored_data()
  on PCI probe
--

commit 06e5489d815f2e827c060a08f5bab841424fe66f
Author: Samiullah Khawaja <skhawaja@google.com>

iommu: Restore and reattach preserved domains to devices

This commit attaches incoming live-update state to preserved PCI devices
during IOMMU probing, restores their preserved page-table domains during
default domain setup, and keeps those domains attached across resets and
device removal.

> diff --git a/drivers/iommu/iommu.c b/drivers/iommu/iommu.c
> index b1c9fe854ac94..76d677221d7ec 100644
> --- a/drivers/iommu/iommu.c
> +++ b/drivers/iommu/iommu.c

[ ... ]

> @@ -513,6 +515,10 @@ static int iommu_init_device(struct device *dev)
>  		goto err_free;
>  	}
> =20
> +#ifdef CONFIG_IOMMU_LIVEUPDATE
> +	iommu_init_device_restored_data(dev);
> +#endif
> +
>  	iommu_dev =3D ops->probe_device(dev);
>  	if (IS_ERR(iommu_dev)) {
>  		ret =3D PTR_ERR(iommu_dev);

[Severity: Medium]
Can an error in ops->probe_device(), iommu_device_link(), or
ops->device_group() bypass the restored-device panic guard?

If any of those fail after iommu_init_device_restored_data() attaches
restored state, iommu_init_device() frees dev->iommu and returns an error,
causing __iommu_probe_device() to exit before reaching the panic() at
err_put_group.  In iommu_bus_notifier() (and for -ENODEV in
probe_iommu_group()), that error is swallowed, leaving the restored device
live with dev->iommu_group =3D=3D NULL so iommu_device_use_default_domain()
returns 0 and allows any driver to bind while preserved DMA is active.

[ ... ]

> @@ -723,6 +768,9 @@ static int __iommu_probe_device(struct device *dev, s=
truct list_head *group_list
>  err_free_gdev:
>  	__iommu_group_free_device(group, gdev);
>  err_put_group:
> +	/* Without a group, any driver could bind to a restored device */
> +	if (dev_iommu_restored_state(dev))
> +		panic("%s: failed to probe restored device\n", dev_name(dev));
>  	iommu_deinit_device(dev);
>  	mutex_unlock(&group->mutex);
>  	iommu_group_put(group);

[Severity: Medium]
Does this panic guard cover deferred default-domain setup failures in
bus_iommu_probe()?

During boot-time iommu_device_register() -> bus_iommu_probe(),
probe_iommu_group() passes a non-NULL group_list to __iommu_probe_device(),
so iommu_setup_default_domain() runs later in bus_iommu_probe().  If
iommu_setup_default_domain() fails before reaching
__iommu_group_restored_device() (for example -ENOMEM in
iommu_group_alloc_default_domain() or iommu_get_dma_cookie()),
bus_iommu_probe() returns immediately without panicking or unlinking
remaining groups from its stack group_list.

iommu_device_register() then calls iommu_device_unregister(), stripping
restored devices of their IOMMU groups so drivers can bind while preserved
DMA is active, or on a multi-IOMMU system where an unpreserved IOMMU
registers first, leaving restored devices on another IOMMU with
dev->iommu_group set, no restored domain attached, and dangling
group->entry pointers.

[ ... ]

> diff --git a/drivers/iommu/liveupdate.c b/drivers/iommu/liveupdate.c
> index 22a42f5abe96d..df14c5ab7af67 100644
> --- a/drivers/iommu/liveupdate.c
> +++ b/drivers/iommu/liveupdate.c
> @@ -680,3 +680,119 @@ void iommu_unpreserve_device(struct device *dev)

[ ... ]

> +void iommu_init_device_restored_data(struct device *dev)
> +{
> +	struct iommu_device_ser *device_ser;
> +	struct iommu_flb_obj *flb_obj;
> +	struct kho_block_set_it it;
> +	int ret;
> +
> +	if (!dev_is_pci(dev))
> +		return;
> +
> +	ret =3D iommu_liveupdate_flb_get_incoming(&flb_obj);
> +	if (ret)
> +		return;
> +
> +	mutex_lock(&flb_obj->lock);
> +	iommu_ser_set_for_each(&flb_obj->device_set, it, device_ser) {
> +		if (match_device_ser(device_ser, to_pci_dev(dev))) {

[Severity: Low]
Does this linear scan over flb_obj->device_set scale quadratically on hosts
with many PCI devices and preserved entries?

iommu_init_device() calls iommu_init_device_restored_data() for every PCI
device probed during bus_iommu_probe() and on later PCI/SR-IOV hotplug,
scanning every entry in device_set (including IOMMU_SER_FLAG_DELETED
tombstones) under flb_obj->lock.  For N PCI devices and M serialized
entries, boot probing takes O(N * M) time, and because the incoming FLB
session never finishes, every subsequent VF or PCI probe keeps paying the
O(M) scan; indexing the incoming device_set once at retrieve time (for
example in a hash table or xarray keyed by domain and devid) would make
lookups O(1).

[ ... ]

> +	ret =3D pt->ops->restore(pt, domain_ser);
> +	if (ret) {
> +		iommu_domain_free(domain);
> +		domain =3D ERR_PTR(ret);
> +		goto out;
> +	}

[Severity: Medium]
Can calling pt->ops->restore() synchronously under flb_obj->lock cause a
per-page lowmem-reserve recalculation storm and soft lockup on large
preserved page tables?

pt->ops->restore() walks the entire page-table hierarchy without
cond_resched() and calls iommu_restore_pages() for each individual
page-table page, which runs kho_restore_folio() -> kho_restore_page() ->
adjust_managed_page_count() -> setup_per_zone_lowmem_reserve() ->
calculate_totalreserve_pages() across all online NUMA nodes and zones on
every page.  For a large-memory VM with 4 KiB mappings (hundreds of
thousands of page-table pages), this amplifies kexec blackout latency,
holds flb_obj->lock and group->mutex throughout the walk, and risks soft
lockups or RCU stalls on non-preemptible kernels.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214011648.1324=
877-1-skhawaja@google.com?part=3D13
