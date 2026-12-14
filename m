Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797211813;
	b=rwk0aOq83hC2GisyMMk6LqRbwuhRDq+CLphfg0xlZzegY5OLb8DWKguH6coDOXLPmATv
	 xzZ2iEGtDc4xreR105K1ErSKa6lzW/r7l9qEIHdDdbsPkOMdJUM3pQ3fPX3L4z+ycMnJV
	 5Gs+oGym/87MLdeEHajg6RuE1qeadSKbQ96RuxvYBHsDPvpH1WyX8Ks3il3uHuKCypPL9
	 6nPc+ETpWL8b+tmgJJ0I+O4jvdHiQcV97WA+iXssT+gPAeq5EVifH4YZEqvHVmzhJfZMe
	 PKO4T572+s68DUu1aGkjOxvVq/7CT618RXuCCFNUQhfKA02nqv5dZFwdaT3aFtPrA9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211813;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ts6A4tKGBG55Mgq+tOPnBBL8OU5sM/xNEM2W0pdmi8Q=;
	b=oqQKDhxegkB+d3Vc/b3ImJU3VNijVF48BGII/62OAtXeQoVmC+Wt/RLlr3zZtY/DewxT
	 ZAEKl/Dj5cpcqCcwjiStD9B5mE7DfPQqpB8Vx5qgmUfQvdH4PG9cY4IhnDgzeegU3MHbc
	 /rX7WArjphGjv2npjDmjdXZOEkC9fBe8gsXArn+otLYdTn3xpWWwh+yLyRBIgQI/lZQW1
	 n4VZz4d0HKjUOUBWGxQLAShPALf5W244cXyH8ICmCxNnyX4LxxvAV42x+a6O1ByuFChRp
	 KvvAfsspg7suzVTqu8Ih0wh5tl1Pi2TggxmHqE/cKZnyGShQv2b4hp3M2gm+0vBHV9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Y8fef/3K";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2986606A327
	for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 01:30:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y8fef/3K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 507BC1F00936;
	Mon, 14 Dec 2026 01:30:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797211813;
	bh=Ts6A4tKGBG55Mgq+tOPnBBL8OU5sM/xNEM2W0pdmi8Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y8fef/3KsMef7k5kHGXw+3sGCrrHra7IkmCdGAMHjnf0eZfyA4HYHxFaBZlC2fYNE
	 ouWic236u11lbTfM7ZKjJwT/IDSVMOE54LbwhIJnEGlBZUwh56QmYBmXT8vOWONbGh
	 vSxMiwj/JqS/eWQr89cwP58QDHhDGw0xtmml/TIdkLKqAnQLAua8eDwwOqXhQEQyVK
	 YhV5Y7Q5/xcSF/ZV5bKOd+zzlht8FhJwt7yyL/Vv2d1WkgAY0zrwKH+I5ACLZo6mf3
	 JzY8/XZ8/NmMQ2kJ2LhzCyFJT8ysm0DhWK9fLQ8G+GlvJa5sDj0+ZuwdEKfzI+gIFQ
	 YDhpwooDp9Gng==
Message-ID: <sashiko-outbox-267571@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 10/18] iommu/vt-d: Combine disable_dmar_iommu() and
 free_dmar_iommu()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Samiullah Khawaja" <skhawaja@google.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261214011648.1324877-11-skhawaja@google.com>
References: <20261214011648.1324877-1-skhawaja@google.com>
 <20261214011648.1324877-11-skhawaja@google.com>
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
Date: Mon, 14 Dec 2026 01:30:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] iommu/vt-d: release_dmar_iommu() disables translation with
  active domains
--

commit cfaaf39336bc107fcc06a3d54f55537ed68d16d3
Author: Samiullah Khawaja <skhawaja@google.com>

iommu/vt-d: Combine disable_dmar_iommu() and free_dmar_iommu()

This commit merges disable_dmar_iommu() and free_dmar_iommu() into
release_dmar_iommu() and simplifies the teardown paths in init_dmars(),
intel_iommu_add(), and dmar_iommu_hotplug().  It also removes the early
return when domain_ida is non-empty so translation is disabled before
freeing IOMMU resources.

> diff --git a/drivers/iommu/intel/iommu.c b/drivers/iommu/intel/iommu.c
> index b880eea48eff7..d7bbf21059a14 100644
> --- a/drivers/iommu/intel/iommu.c
> +++ b/drivers/iommu/intel/iommu.c
> @@ -985,21 +985,17 @@ static void iommu_disable_translation(struct intel_=
iommu *iommu)
>  	raw_spin_unlock_irqrestore(&iommu->register_lock, flag);
>  }
> =20
> -static void disable_dmar_iommu(struct intel_iommu *iommu)
> +static void release_dmar_iommu(struct intel_iommu *iommu)
>  {
>  	/*
>  	 * All iommu domains must have been detached from the devices,
>  	 * hence there should be no domain IDs in use.
>  	 */
> -	if (WARN_ON(!ida_is_empty(&iommu->domain_ida)))
> -		return;
> +	WARN_ON(!ida_is_empty(&iommu->domain_ida));
> =20
>  	if (iommu->gcmd & DMA_GCMD_TE)
>  		iommu_disable_translation(iommu);
> -}
> =20
> -static void free_dmar_iommu(struct intel_iommu *iommu)
> -{
>  	if (iommu->copied_tables) {
>  		bitmap_free(iommu->copied_tables);
>  		iommu->copied_tables =3D NULL;

[Severity: Medium]
Can dropping the early return here disable DMA translation while devices
are still attached to active domains?

During ACPI hotplug removal, dmar_hp_remove_drhd() skips its active
device-scope check when dmaru->include_all is set.  Devices on other PCI
root bridges in the same segment can still have active domains in
iommu->domain_ida when dmar_iommu_hotplug(dmaru, false) runs.

Calling iommu_disable_translation() in that state drops DMA isolation for
those devices.  Because dmar_iommu_hotplug() also returns 0,
dmar_hotplug_remove() proceeds to free struct intel_iommu while live
dmar_domain objects still reference it, causing a use-after-free.

Should release_dmar_iommu() return -EBUSY when domain_ida is non-empty,
matching dmar_ir_hotplug() when ir_table->bitmap is non-empty, instead of
disabling translation and tearing down the IOMMU?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214011648.1324=
877-1-skhawaja@google.com?part=3D10
