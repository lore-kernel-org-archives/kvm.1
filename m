Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797213038;
	b=hLGPvu7+RI+Rf2iMGnDPJJzifyBSRS+gnVjbj1Vw7DQMpxjsSHihH3Q7UYxKttXqHPXi
	 dBMWPC44Ff26zocFFtAO1kGQJs+zeJv537FTihqsE6vGlJmjWJnsT+T33Q/aowEEIA/+8
	 sCSXj5SKEFDdO28iujsgkVVAVm4uuOfKBzrQgWOveGgLFEvOOntW7in9B76Cux3eaGpr0
	 QMp1JL0yFlJN38xPVXx0TeL6bzg/ldtgL84xHQk+BQNJl5LzMhHbU3A4NPiIFRZQ3e1WN
	 TzU45ASqbjq/cO1nUnBYhCJnCXPD0bCU4xZXHMzdZJFyqdFi8/MRdqdGiqAh+GoAaig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797213038;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gJOLv5M1kpPPJn5r3CH4MSCm8CkMYXts9SQHcqFEExo=;
	b=ZWMjkH693zkOEsAC1w170np8Kuxs5OxyctX49b35FTaorVNjtJmqaRlJ1equw1tKv+8k
	 7ZrynYgat+nXj7BwN/k41clGt6sgGZvhSVeXsHjU/iNxhydvxcSvIw67bH5eK+hYrkJ3I
	 c2GeSVk+e9aWfxDXAZc3/VYTz0nxOc2wCXUfOJb9QlGK5duJBnVWFx1oAO7ehnwABsK6z
	 0sKPg6wj51m0UkInOQvcTfq+WG2PkafQRRpux4MN3TnijEB5WBKmsN1y7uPZ76uI0jGKg
	 feAZt9hpxZEzbxH5WvrQu+Zghf7vavwHy2mUxJw+rhpCYwHCP97ynL0/HtbqWPl6kFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RWBGFisd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9324F606A31D
	for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 01:50:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RWBGFisd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D6521F00936;
	Mon, 14 Dec 2026 01:50:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797213038;
	bh=gJOLv5M1kpPPJn5r3CH4MSCm8CkMYXts9SQHcqFEExo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RWBGFisdDc8KJ68SAGxDPxaR/9/V4sAAeu8QXKzt/SMtyodiK69rXPAimcz0J21CN
	 mTRFpoz3QOCUAmKAxspSG4ahKzS2jokDFj11ywHSFBeZ03oNzfJWMjFDchQ3XNW8p3
	 zbNtFGaC8KslE8S3q1sLiXULKkVZGldS4HKAK+R4W+i3qqT6dRZ+vnf7AoR9A4S6Kx
	 IlPCXXIrRKpIgjcs7PZN54G1xR5j8OthnPa4tYpuMHDhSqxW7WvB3qr9ORIfXOJdGo
	 /gZePMUds0Yx5QWFIh2bI/iVtLCqPqYwOuf5nTtLklMPTBN1c+atPq53CG8wWbYQQN
	 gYemg6aY1qPQw==
Message-ID: <sashiko-outbox-267618@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 16/18] iommufd: Persist iommu hardware pagetables for
 live update
Reply-To: sashiko-reviews@lists.linux.dev
To: "Samiullah Khawaja" <skhawaja@google.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261214011648.1324877-17-skhawaja@google.com>
References: <20261214011648.1324877-1-skhawaja@google.com>
 <20261214011648.1324877-17-skhawaja@google.com>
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
Date: Mon, 14 Dec 2026 01:50:37 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] iommufd: iommufd_liveupdate_preserve() leaves stale
  hwpt_array on race
- [Medium] iommufd: iopt_area_validate_file_pages() misses memfd i_size
  bounds check
- [Low] iommufd: iopt_cut_iova() splits preserved IOAS areas before
  -EBUSY
- [Low] iommufd: O(A * F) linear session file scan in
  iopt_validate_preserved_memory()
--

commit 6160ed7a04226d17d5842bed7e2f5b57235f6e86
Author: YiFei Zhu <zhuyifei@google.com>

iommufd: Persist iommu hardware pagetables for live update

This commit registers iommufd with the LUO framework and implements the
preserve and unpreserve callbacks for marked HWPTs.  It also marks IOASes
with preserved domains as immutable so mapping, unmapping, and SW MSI
install operations fail with -EBUSY.

> diff --git a/drivers/iommu/iommufd/io_pagetable.c b/drivers/iommu/iommufd=
/io_pagetable.c
> index 6118f1d100155..71d6c802d0f26 100644
> --- a/drivers/iommu/iommufd/io_pagetable.c
> +++ b/drivers/iommu/iommufd/io_pagetable.c

[ ... ]

> @@ -770,6 +788,12 @@ static int iopt_unmap_iova_range(struct io_pagetable=
 *iopt, unsigned long start,
>  again:
>  	down_read(&iopt->domains_rwsem);
>  	down_write(&iopt->iova_rwsem);
> +
> +	if (iopt_liveupdate_immutable(iopt)) {
> +		rc =3D -EBUSY;
> +		goto out_unlock_iova;
> +	}
> +
>  	while ((area =3D iopt_area_iter_first(iopt, start, last))) {

[Severity: Low]
Can VFIO_IOMMU_UNMAP_DMA still mutate a preserved IOAS before this check
returns -EBUSY?

When ioas->iopt.disable_large_pages is set, iommufd_vfio_unmap_dma() calls
iopt_cut_iova() before iopt_unmap_iova().  iopt_cut_iova() only takes
iopt->iova_rwsem and never checks iopt_liveupdate_immutable(), so
iopt_area_split() fragments iopt->area_itree and pages->domains_itree on a
failed unmap ioctl.  Taking domains_rwsem (before iova_rwsem) and checking
iopt_liveupdate_immutable() in iopt_cut_iova() would prevent these side
effects.

> diff --git a/drivers/iommu/iommufd/liveupdate.c b/drivers/iommu/iommufd/l=
iveupdate.c
> index 39c2045b5e1aa..982403e36ed60 100644
> --- a/drivers/iommu/iommufd/liveupdate.c
> +++ b/drivers/iommu/iommufd/liveupdate.c

[ ... ]

> +	while (index <=3D last_index) {
> +		phys_addr_t phys =3D iommu_iova_to_phys(area->storage_domain, iova);
> +		struct folio *folio;
> +
> +		if (!phys)
> +			return -EINVAL;
> +
> +		folio =3D page_folio(pfn_to_page(PHYS_PFN(phys - page_offset)));
> +		if (folio->mapping !=3D pages->file->f_mapping)
> +			return -EINVAL;

[Severity: Medium]
Does checking only folio->mapping allow a beyond-EOF folio that memfd_luo
did not preserve to stay DMA-mapped across kexec?

memfd_luo_preserve_folios() only preserves folios below
DIV_ROUND_UP_ULL(i_size, PAGE_SIZE), leaving any beyond-EOF folios
unpreserved while they remain attached to inode->i_mapping.  Such a folio
can be pinned and DMA-mapped via IOMMU_IOAS_MAP_FILE if ftruncate() and
fallocate(FALLOC_FL_KEEP_SIZE) race with memfd_pin_folios():

CPU0                              CPU1
memfd_pin_folios()
  end >=3D i_size_read(...) [ok]
                                  ftruncate() -> shrinks i_size
                                  fallocate(FALLOC_FL_KEEP_SIZE)
                                    shmem_get_folio(..., SGP_FALLOC)
  filemap_get_folios_contig()
  folio->mapping =3D=3D f_mapping     <-- pins beyond-EOF folio

After kexec, the incoming kernel treats that unpreserved physical page as
free RAM while the device still has active DMA access through the preserved
HWPT.  Checking folio_pos(folio) < i_size_read(file_inode(pages->file))
here would reject beyond-EOF folios.

[ ... ]

> +static int iopt_validate_preserved_memory(struct io_pagetable *iopt,
> +					  struct liveupdate_session *s)
> +{
> +	struct iopt_area *area;
> +	int ret =3D 0;
> +
> +	down_read(&iopt->iova_rwsem);
> +	for (area =3D iopt_area_iter_first(iopt, 0, ULONG_MAX); area;
> +	     area =3D iopt_area_iter_next(area, 0, ULONG_MAX)) {
> +		struct iopt_pages *pages =3D area->pages;
> +
> +		if (!pages)
> +			continue;
> +
> +		/* Only allow file based mapping */
> +		if (pages->type !=3D IOPT_ADDRESS_FILE) {
> +			ret =3D -EINVAL;
> +			break;
> +		}
> +
> +		/* Make sure that the file was preserved. */
> +		ret =3D liveupdate_get_token_outgoing(s, pages->file, NULL);
> +		if (ret)
> +			break;

[Severity: Low]
Could this avoid calling liveupdate_get_token_outgoing() on every area when
consecutive areas are backed by the same file?

liveupdate_get_token_outgoing() does a linear walk of
file_set->files_list, making this loop O(areas * session_files) while
holding session->mutex, ictx->liveupdate_mutex, and iopt->iova_rwsem.
Caching the last validated struct file pointer would avoid repeated scans
when many areas map sub-ranges of the same memfd.

[ ... ]

> +	if (num_hwpts) {
> +		hwpts =3D vcalloc(num_hwpts, sizeof(*hwpts));
> +		if (!hwpts) {
> +			kho_unpreserve_free(iommufd_ser);
> +			rc =3D -ENOMEM;
> +			goto out_unlock;
> +		}
> +
> +		rc =3D kho_preserve_vmalloc(hwpts, &iommufd_ser->hwpt_array);
> +		if (rc) {
> +			vfree(hwpts);
> +			kho_unpreserve_free(iommufd_ser);
> +			goto out_unlock;
> +		}
> +	}

[ ... ]

> +	iommufd_ser->num_hwpts =3D i;
> +
> +	args->serialized_data =3D virt_to_phys(iommufd_ser);
> +	args->private_data =3D hwpts;

[Severity: Medium]
Can concurrent HWPT destruction leave iommufd_ser->num_hwpts as 0 while
iommufd_ser->hwpt_array still holds KHO-preserved pages?

iommufd_object_remove() only synchronizes on xa_lock(&ictx->objects), not
ictx->liveupdate_mutex, so marked HWPTs can be destroyed between the
counting pass and the preservation pass:

CPU0                                  CPU1
iommufd_liveupdate_preserve()
  xa_lock(&ictx->objects)
  num_hwpts =3D 1
  xa_unlock(&ictx->objects)
  hwpts =3D vcalloc(...)
  kho_preserve_vmalloc(hwpts, ...)
                                      iommufd_destroy()
                                        iommufd_object_remove()
                                          xa_lock(&ictx->objects)
                                          removes marked HWPT
                                          xa_unlock(&ictx->objects)
  xa_lock(&ictx->objects)
  /* 0 marked HWPTs left, i =3D=3D 0 */
  iommufd_ser->num_hwpts =3D 0          <-- hwpt_array still preserved

Across kexec, a retrieve/finish path that gates kho_restore_vmalloc() on
ser->num_hwpts !=3D 0 will never restore or free the preserved vmalloc and
chunk metadata pages, leaking physical memory.  Deferring
kho_preserve_vmalloc() until after the second pass (and freeing hwpts when
i =3D=3D 0) would avoid the inconsistent state.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214011648.1324=
877-1-skhawaja@google.com?part=3D16
