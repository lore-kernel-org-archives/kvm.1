Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797211974;
	b=RtZRhsqUtUQBDa9DilNN980Hgjz154A5VIRbZ80o3qN1aZEs7J2qgC3uu9z+CdPWh+Vm
	 3xUTF60mYwc5P9mUrWSrmzfQS1Cx6VHpL9R99onmydLc4hUvqVmgSYxpxrI7BKGu7lfmH
	 QQrsGa2emrp9xqgAgQhihaHzgbWCBGZSk34mGE6INlBhqwtakxKm0t7CABn6H5Qw6Qfnx
	 OqviuphtgpcILjtrSLvFxn+KDxFJjH+f4NVmeLDsJkHJXBWBeien2LOsFgoMo3BpDvpLH
	 SswYIVCfjq1a/4XuKqMZv4uPZ0Q4OWoPZWziAd0aafcpa/Z7SCUPA9Mv5KhTrUh0+Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211974;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pRms/IihFkSGsz6huIdTX+sreUAxXRVEkQVNAbPxP5Y=;
	b=kerAFPtI++E3NZrR/YuM8DdSCglDAJy9PpI0l2OfBDpaRbWnHvs9egFr82LeEsExA48w
	 2wKx/EB0n51thC63fhtBwvfRqAYxVUX2gyaFXuUM+nOqk/RVYFgyIouISvSngok+Hbph2
	 g/iH49fP1Lnrb2rqqgCRdKa5eW681X21rTPlsFapW650pmjvtsgs4H1JtSytHEa1MKEDY
	 5bpGCM1mWywsPNBUgPWIH9xR8zjfZlnVXLBSLiYCkZzcgtA9zYsvHS6jIo3Md7rVElW5d
	 pT4uQGocy2HpxNFlGF+c7ctG4VBVFNXrWF60Tf9ystTqaKjdfKeqoS88zIgAFNhouHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bwQi4fRK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52E20606A327
	for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 01:32:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bwQi4fRK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B76B1F01563;
	Mon, 14 Dec 2026 01:32:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797211974;
	bh=pRms/IihFkSGsz6huIdTX+sreUAxXRVEkQVNAbPxP5Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bwQi4fRKhDBKc5eaV8ZrctoMfQtxm34DXxf5Bl3uAKg1imWN7CON3zugTVtqS+9bf
	 VEaj3FcLWJTwkT897y0FgZBCkwR35pLn9nEJ/7Hs6CstAPQwH1U6BHW5050c2Y7nTS
	 WrpkCdYWPmTRm7eKYgwO4S991oMy4gXQmtQ/SKZPlHwjCikww1hehd9wCWNVYPc3Xp
	 RlB2C1HGD2w/WsBbRfbw7V9edl52Om8y6KSvXnZ5dIz0gjGG2odCVAIeuVCVKB9i/7
	 yp3n9XOqRMOJu5F6ok72lZiZ8+OrWTKxylV3pXLEWpL6t35IyokfY8aezMhy1hmQ1f
	 Cwu4HcsG6kizw==
Message-ID: <sashiko-outbox-267576@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 11/18] iommu/vt-d: Restore IOMMU state and reclaim
 domain IDs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Samiullah Khawaja" <skhawaja@google.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261214011648.1324877-12-skhawaja@google.com>
References: <20261214011648.1324877-1-skhawaja@google.com>
 <20261214011648.1324877-12-skhawaja@google.com>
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
Date: Mon, 14 Dec 2026 01:32:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] iommu/vt-d: missing IDA_START_DID lower bound in
  restore_used_domain_ids()
--

commit 18527f60781c01a986779eb2ec52e23c61b8aabe
Author: Samiullah Khawaja <skhawaja@google.com>

iommu/vt-d: Restore IOMMU state and reclaim domain IDs

This commit restores preserved Intel IOMMU root and context tables during
boot across live update, reclaims domain IDs used by preserved devices,
and panics if a preserved IOMMU fails validation or is torn down.

> diff --git a/drivers/iommu/intel/liveupdate.c b/drivers/iommu/intel/liveu=
pdate.c
> index aa6b516e6dff4..dc25062a0542d 100644
> --- a/drivers/iommu/intel/liveupdate.c
> +++ b/drivers/iommu/intel/liveupdate.c

[ ... ]

> +static int restore_used_domain_ids(struct iommu_device_ser *ser, void *a=
rg)
> +{
> +	u64 id =3D ser->attachment.attachment_id;
> +	struct iommu_hw_ser *iommu_hw_ser;
> +	struct intel_iommu *iommu =3D arg;
> +
> +	if (WARN_ON(!ser->iommu_phys))
> +		return -EINVAL;
> +
> +	iommu_hw_ser =3D phys_to_virt(ser->iommu_phys);
> +	if (iommu_hw_ser->type !=3D IOMMU_SER_TYPE_INTEL)
> +		return 0;
> +
> +	/* Only allocate domain ID from associated IOMMU HW unit */
> +	if (iommu_hw_ser->intel.phys_addr !=3D iommu->reg_phys)
> +		return 0;
> +
> +	/* An out of range domain ID means the preserved state is corrupt. */
> +	if (id >=3D iommu->max_domain_id)
> +		return -EINVAL;
> +
> +	return reserve_domain_id(iommu, id);
> +}

[Severity: Low]
Should this also reject domain IDs below IDA_START_DID?

VT-d paging domain IDs are allocated starting at IDA_START_DID (2) in
domain_attach_iommu(), while 0 and FLPT_DEFAULT_DID (1) are reserved.

Because reserve_domain_id() accepts any ID in [0, iommu->max_domain_id),
a zeroed or corrupted attachment_id of 0 or 1 is silently inserted into
iommu->domain_ida instead of returning -EINVAL and failing the restore.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214011648.1324=
877-1-skhawaja@google.com?part=3D11
