Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324820;
	b=uqXA9mkUGT1uh/U9NrZl169AO9yKdsQpKRD9yLUmaX1pBHdfFLDoXdvdUC1JzOsHEe+7
	 3ahUN6FiUKz9NxStFaQQjRtZjeFH5/ua5bJ6HPTxyDXE/kOfCYp6dm6JPxMOIVHG7I98x
	 EIQqYnRWxa8t5GioXPxLXZFa1/Y7M6WjZALj1hya9MGRDJl7FCsVBJObD0+XexlJM2RWg
	 v9tIFxDeJeszogwL8TY+O48p/zEzX0TRlxFBGlApfve8IRsONVFGrG9/apt29opdyLWIB
	 mclStm2X/YDYcn6DPLNhrsopeQCKreIxBQRN4lNbmU7DWt5+GebAjMzPUNK0hE4bjiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324820;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xZi4HzxBxGj5X6lrLVpEx39wJ1p+iTY4HKaSOkJJ8d8=;
	b=2as1b758Bl0vRAPOCIBudpe824BS1NYNTSnhoHsBXd1LxTUSI9n14CSHfQboIrAxCUFw
	 yUp2OA9RHoo9s+TOyoRtUah71tKA0MR9M4ou5GN8uuQugS6dG30uqvnFMZoJWuYikkxVX
	 3Fro5oBdvtwNmB0E00iOnb6epSz2vhOAzZBTpw1S9FmMO+CCJfuFMinP7Mst4XgVGPdcq
	 6Uu2OeVSZKPdv3YyJQMrNsYuyAch1fmWtIvdnYaLKykZqfoCqy+q1Mibs3UCEPrpC5r24
	 i6okz5/NLcz9aknaYa3Ao2LpcEOpdWaxSjCCM9ScxLHVztFHZmlBenN/1Xb9GfQqEnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=APWGgGP6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DD8B606A31D
	for <kvm@vger.kernel.org>; Tue, 15 Dec 2026 08:53:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=APWGgGP6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4D6F1F01564;
	Tue, 15 Dec 2026 08:53:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797324819;
	bh=xZi4HzxBxGj5X6lrLVpEx39wJ1p+iTY4HKaSOkJJ8d8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=APWGgGP6xDN4CnxVr6lnsS16/WRwaa6qUd9IZeR/P0AOFUt8wwxrzX3Z05a0MoiVO
	 hJHrHct3+/UyX6ZDf8rAkdPPoD2/Ln9pUkgKGKrPbMusCvxAYjEX2X8wUdIYyyd8Gk
	 oRYPc6rY1beRLHUsZ7ce8KD3OY7IFZejzKFkDK5dx0EqVIAWm/0XNE5qPY2RHtlIqX
	 UgmuAbZblkynEQFiomdsL/TPEHV7KDncnUQ8BE6gXI0fZpwC3iTFuOLmO9Il+9BmV2
	 uKkZ+0978It4+dUaNfr02JTlSjyVSJDNnaXnXiAsJ9ybLdp2DYchcryOvb/QALqyeO
	 /2cdaukihydTw==
Message-ID: <sashiko-outbox-270245@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 2/7] KVM: guest_memfd: Alawys allocate folios of
 gmem inode's page order
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yan Zhao" <yan.y.zhao@intel.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261215080024.737528-1-yan.y.zhao@intel.com>
References: <20261215075803.737250-1-yan.y.zhao@intel.com>
 <20261215080024.737528-1-yan.y.zhao@intel.com>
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
Date: Tue, 15 Dec 2026 08:53:39 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] KVM: guest_memfd: missing -EEXIST retry in kvm_gmem_get_folio()
- [Low] KVM: guest_memfd: private page_order duplicates page-cache folio
  order API
--

commit 83934b34d9d3347a7645c55dda731674d3fe805d
Author: Yan Zhao <yan.y.zhao@intel.com>

KVM: guest_memfd: Alawys allocate folios of gmem inode's page order

This commit adds a page_order field (defaulting to 0) to struct gmem_inode
and updates kvm_gmem_get_folio() to align indices down to page_order and
allocate folios of that exact order.

> diff --git a/virt/kvm/guest_memfd.c b/virt/kvm/guest_memfd.c
> index fae4079c1bb57..b855b8d4733f1 100644
> --- a/virt/kvm/guest_memfd.c
> +++ b/virt/kvm/guest_memfd.c
> @@ -43,6 +43,9 @@ struct gmem_inode {
>  	 * this maple tree.
>  	 */
>  	struct maple_tree attributes;
> +
> +	/* The granularity for gmem inode to allocate folios */
> +	int page_order;
>  };

[Severity: Low]
Can guest_memfd use mapping_set_folio_order_range() instead of tracking a
private page_order in struct gmem_inode?

When both min and max order are set on inode->i_mapping,
__filemap_get_folio_mpol() aligns the index with mapping_align_index(),
avoids falling back below min_order, and retries on -EEXIST.

Keeping the order private leaves mapping_min_folio_order() at 0, so core
mm helpers such as min_order_for_split() remain unaware of guest_memfd's
minimum folio order.

[ ... ]

> @@ -165,7 +174,9 @@ static struct folio *kvm_gmem_get_folio(struct inode =
*inode, pgoff_t index)
>  		return folio;
> =20
>  	policy =3D mpol_shared_policy_lookup(&GMEM_I(inode)->policy, index);
> -	folio =3D __kvm_gmem_get_folio(mapping, index, policy);
> +
> +	aligned_index =3D ALIGN_DOWN(index, 1 << order);
> +	folio =3D __kvm_gmem_get_folio(mapping, aligned_index, order, policy);
> =20
>  	mpol_cond_put(policy);

[Severity: High]
Does kvm_gmem_get_folio() need to retry filemap_lock_folio() when
__kvm_gmem_get_folio() returns -EEXIST?

Callers like kvm_gmem_fault_user_mapping() only hold
filemap_invalidate_lock_shared(), so concurrent faults within the same
1 << order range can both miss filemap_lock_folio() and race in
filemap_add_folio().

The losing thread returns ERR_PTR(-EEXIST), which vmf_error() turns into
VM_FAULT_SIGBUS.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215075803.7372=
50-1-yan.y.zhao@intel.com?part=3D2
