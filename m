Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324636;
	b=ha6b91IYi/LTBeDSvCDeIDPG2jhNSZeDSP9pel+LxtZTjmMuaoLF15y1Js5aFF11ic5w
	 yz7IVLh+K7QHWlmSfcti98spEf3S1DnRfAJrVHMV1Omkd4jcHNdouM9/jLMPWh7W8srNB
	 gySac3vdEtAhkSavO5M/UITxpasIoDsBeVaFPReil5dUJtYSFXFxsjqlGu+vnFSW3faF9
	 OtTiVu8tXhaMUz/FDMLQ6PiwOGUrOdxMmy3c93vXHFXwvAoS9LaOyOuNv/SAzPv6KwINm
	 0Qnrq9kz1M4PKNyMlRqaSTx2Pc5C8UnWEjwzpoaMszRtQB/092vpZ8RuSjzAfQJ8GCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324636;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DFelHqB8HotR7uL6y2+DwNTdu4KVy/2NMGlJqeoBSG8=;
	b=skjvK19BG90CfDT+SoEnmuYnyHWCcwkfpbLjZ/AvmFJyR3Yg0nV0qpTGRZ6RZKoYlGSu
	 4uza7DLsaMBHAB5VAK53G1Pf4h+VsJ/gfrpaA3riqCrVqtNf6O/jdO1OQdF5RmWOeL+Gm
	 4/gHx7o1c5ku6d5A+Y2sM46Txju5nDYvyHbgymtSuLI0W2f95d3YnNz9V5BLYwyTgNtUb
	 JMMIW6kuMYx1BNUYhVxA441hL9++KRBbKcjGoMAoTaeGzYNO2gKYTeM1sz/ZW3WXeXkmG
	 ZdDtDllIbDpAMVIhphSeUyWRzQ86xMDsqD9IkwFUzN4FkaP+MrDrjaK5yuoNZEISThw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QomGlPa8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20288606A324
	for <kvm@vger.kernel.org>; Tue, 15 Dec 2026 08:50:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QomGlPa8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBDBF1F01565;
	Tue, 15 Dec 2026 08:50:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797324636;
	bh=DFelHqB8HotR7uL6y2+DwNTdu4KVy/2NMGlJqeoBSG8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QomGlPa8n8jGKyWkNI9gAipHg/wMcWdXVah+mImvwpCaDAaDsQsJyFVnoEPlGCH+F
	 tRf2eZCH+OHw8CZhKiOuHCRfCNTBqp4peMU7Ev+TzUjrm40gB+vCXyv92oiKcsuxA6
	 1OuGhIjVACc+87fMbVYp07aEBUArF7sMCeSqaWVxs4msGoXlzS3ZOxzGewBiDl+N2e
	 yyXYgxuRT5jUXKAOTwZJa3OJpy7Z73LttBKGRbqvKUCSLssxtuDaGBgRltNaRS0BrL
	 g7zslMozWPExxL2m3NvJ7Lmmu27aPMJSLUl2brADd0CpXuMsrQ5PaZX58NzaKEdUTm
	 cL+pXjbBjJfHA==
Message-ID: <sashiko-outbox-270240@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 1/7] KVM: guest_memfd: Get folios with explicit
 orders
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yan Zhao" <yan.y.zhao@intel.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261215075957.737491-1-yan.y.zhao@intel.com>
References: <20261215075803.737250-1-yan.y.zhao@intel.com>
 <20261215075957.737491-1-yan.y.zhao@intel.com>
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
Date: Tue, 15 Dec 2026 08:50:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] KVM: guest_memfd: missing -EEXIST retry in
  __kvm_gmem_get_folio()
--

commit eb35bf9b847dae5be5eab4ae9ae63728dc2dec77
Author: Yan Zhao <yan.y.zhao@intel.com>

KVM: guest_memfd: Get folios with explicit orders

This commit replaces __filemap_get_folio_mpol() in kvm_gmem_get_folio()
with a new __kvm_gmem_get_folio() helper that allocates and adds an
order-0 folio directly via filemap_alloc_folio() and filemap_add_folio().

> diff --git a/virt/kvm/guest_memfd.c b/virt/kvm/guest_memfd.c
> index 3e02acf889396..fae4079c1bb57 100644
> --- a/virt/kvm/guest_memfd.c
> +++ b/virt/kvm/guest_memfd.c
> @@ -117,6 +117,29 @@ static bool kvm_gmem_range_has_attributes(struct ino=
de *inode,
>  	return true;
>  }
> =20
> +static struct folio *__kvm_gmem_get_folio(struct address_space *mapping,
> +					  pgoff_t index,
> +					  struct mempolicy *policy)
> +{
> +	const gfp_t gfp =3D mapping_gfp_mask(mapping);
> +	struct folio *folio;
> +	int err;
> +
> +	folio =3D filemap_alloc_folio(gfp, 0, policy);
> +	if (!folio)
> +		return ERR_PTR(-ENOMEM);
> +
> +	err =3D filemap_add_folio(mapping, folio, index, gfp);
> +	if (err)
> +		goto err_put;
> +
> +	return folio;
> +
> +err_put:
> +	folio_put(folio);
> +	return ERR_PTR(err);
> +}
> +

[ ... ]

> @@ -141,9 +165,8 @@ static struct folio *kvm_gmem_get_folio(struct inode =
*inode, pgoff_t index)
>  		return folio;
> =20
>  	policy =3D mpol_shared_policy_lookup(&GMEM_I(inode)->policy, index);
> -	folio =3D __filemap_get_folio_mpol(inode->i_mapping, index,
> -					 FGP_LOCK | FGP_CREAT,
> -					 mapping_gfp_mask(inode->i_mapping), policy);
> +	folio =3D __kvm_gmem_get_folio(mapping, index, policy);
> +
>  	mpol_cond_put(policy);

[Severity: High]
Should __kvm_gmem_get_folio() or kvm_gmem_get_folio() retry the lookup
when filemap_add_folio() returns -EEXIST?

Previously __filemap_get_folio_mpol() retried lookup on -EEXIST.  Callers
like kvm_gmem_fault_user_mapping() and kvm_gmem_get_pfn() only hold
mapping->invalidate_lock shared, so concurrent faults on the same
unpopulated index can both miss in filemap_lock_folio() and race here.

With -EEXIST returned directly to callers, the losing thread triggers a
spurious VM_FAULT_SIGBUS via vmf_error() in kvm_gmem_fault_user_mapping()
or a spurious KVM_EXIT_MEMORY_FAULT from kvm_gmem_get_pfn().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215075803.7372=
50-1-yan.y.zhao@intel.com?part=3D1
