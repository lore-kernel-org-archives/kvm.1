Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797212395;
	b=zsxIsC4GI4oMDxhplMU89CzKXZg6KUVTEMb1qkyVz8ojNXiRpWPbtdJB4yNvf9H0W/V3
	 4+Tg8rUl3rXa9kIRjcr6GF5TKVKfRQUq9PqfZrvDbKFfMcOeoCmFDcT9g3tnTXiwHwauV
	 XfRCoxxqvQT1FF2gugygageFXjKL6Voszg8C9FyFxrAIt4aNEMFM/k51Rvw4QbTAor22y
	 rSLUprQ2h2AvNnRhuqjF7LbPahw4QU2jpw/TfhVGZFDwS7bwn0A28o5b+w1an7HhW+rIY
	 wiOZaVra3TN7BlK/g1xoUEfhQ+c6RcteJguNFZ4z6UOFUVrLq3kmqtD/8PQNyx0S/1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797212395;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pQtRQm428Q2aff21FN5p00REepq1MJ56sfaFvs7JWU8=;
	b=ZjxVqt3+2LFqwvDUGR475sx5eR1nUE47ryDMvbSHy6jc3S7eavZreMBDT/i5pXaz4/Vq
	 GF3NR1aKN9KriFC+VBhviozr4UfErQBK3dQFC2BYhAuWUWaEBHcE6NMdCoS6xHlljZy/a
	 u/3dvgPUkWSPaN59Kq5O71hoH2ZxX4COf11kQZQBnW6gW91wy4UJs7icPtCi3O5aJc9U7
	 yo+VVYDzEZPOyEARpK5UdTA1l+7NZxd5FdLBp+By6kPOV3FC2ZN5Y12ZMGAEoBBgzGdS5
	 lGWzEtpeXuBrKhKyWOIFJyHH31nezE2KMhSRmq6cgNzCqBbAO5V1ZvHAnxm/OdJw+WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ViA9xMCV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95331606A31D
	for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 01:39:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ViA9xMCV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 186541F01563;
	Mon, 14 Dec 2026 01:39:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797212395;
	bh=pQtRQm428Q2aff21FN5p00REepq1MJ56sfaFvs7JWU8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ViA9xMCVUEHTFapFHmnTr6Ul0gXkdV6/c/eVYDlB6Bfv5YKwA7Ff4ZAft3/H8GsAx
	 UrkZ5+Dh4qRk4v3jbXhcop0j1mG38TvazZ4Ud0smLakzLDC++D9mBx3Gx6gO9a04rE
	 ecBGZcXiMbVT7ZCzHb8k/OqCOzUGBTu5S1514XmF7YboVjPrArfoZwrfZHS70VjBmO
	 YwlVwuQcHG4WgKeaybDsnAXZlVGLoVNxIAASIJqFzDCCp7FEFAyNjomeJ3hU7mklxs
	 cUcnVwAoXx6uGhhnFj8nTIIr7EFUqc2j70SOhEgWYiM1XS3tDTbn5Dpnx/bnQBAN+C
	 HRYKL9Z3tC5yA==
Message-ID: <sashiko-outbox-267595@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 15/18] iommufd: Implement ioctl to mark HWPT for
 preservation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Samiullah Khawaja" <skhawaja@google.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261214011648.1324877-16-skhawaja@google.com>
References: <20261214011648.1324877-1-skhawaja@google.com>
 <20261214011648.1324877-16-skhawaja@google.com>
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
Date: Mon, 14 Dec 2026 01:39:54 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] iommufd: unbounded O(N) XArray scan under spinlock in HWPT
  mark_preserve
- [Low] iommufd: UAPI mismatch and warning when re-marking HWPT for
  preservation
--

commit 9fcf785903ef1d01a5644a8c769add2ee6a10188
Author: YiFei Zhu <zhuyifei@google.com>

iommufd: Implement ioctl to mark HWPT for preservation

This commit adds the IOMMU_HWPT_LIVEUPDATE_MARK_PRESERVE ioctl to mark
paging HWPTs for preservation using a new XArray mark and a userspace
token, protected by a per-context liveupdate_mutex.

> diff --git a/drivers/iommu/iommufd/liveupdate.c b/drivers/iommu/iommufd/l=
iveupdate.c
> new file mode 100644
> index 0000000000000..39c2045b5e1aa
> --- /dev/null
> +++ b/drivers/iommu/iommufd/liveupdate.c
> @@ -0,0 +1,75 @@

[ ... ]

> +	mutex_lock(&ictx->liveupdate_mutex);
> +
> +	xa_lock(&ictx->objects);
> +
> +	/* PRI use cases are not supported. */
> +	if (hwpt->common.fault) {
> +		rc =3D -EOPNOTSUPP;
> +		goto out_unlock;
> +	}
> +
> +	xas_for_each_marked(&xas, obj, ULONG_MAX, IOMMUFD_OBJ_LIVEUPDATE_MARK) {

[Severity: Medium]
Can holding xa_lock(&ictx->objects) across this unbounded linear scan
starve concurrent ioctls or trigger soft lockups?

IOMMU_HWPT_LIVEUPDATE_MARK_PRESERVE is exposed on /dev/iommu and
/dev/vfio/vfio without CAP_SYS_ADMIN or a cap on marked HWPTs.  Marking N
HWPTs does O(N) non-preemptible work per call and O(N^2) total spinlock
work, stalling concurrent ioctls waiting on ictx->objects.

Tracking marked tokens in an rbtree or hashtable keyed by
liveupdate_token under ictx->liveupdate_mutex would avoid both O(N^2)
scaling and holding the ictx->objects spinlock during uniqueness checks.

[ ... ]

> +		if (hwpt_marked =3D=3D hwpt)
> +			marked =3D true;
> +
> +		if (hwpt_marked->liveupdate_token =3D=3D cmd->hwpt_token) {
> +			if (hwpt_marked =3D=3D hwpt)
> +				goto out_unlock;
> +
> +			rc =3D -EADDRINUSE;
> +			goto out_unlock;
> +		}
> +	}
> +
> +	__xa_set_mark(&ictx->objects, hwpt->common.obj.id, IOMMUFD_OBJ_LIVEUPDA=
TE_MARK);
> +
> +	if (marked)
> +		pr_warn_ratelimited("Overwriting HWPT liveupdate token from: %llu to %=
llu\n",
> +				    hwpt->liveupdate_token, cmd->hwpt_token);
> +	hwpt->liveupdate_token =3D cmd->hwpt_token;

[Severity: Low]
As reported by Pranjal Shrivastava on v2 [1], should re-marking an
already-marked hwpt_id with a different token overwrite liveupdate_token
and return 0 with a kernel warning?

The UAPI documentation in include/uapi/linux/iommufd.h states that
reusing a token within the iommufd returns -EADDRINUSE and notes there is
no unmark operation, without mentioning token overwriting or same-HWPT
idempotency (which returns 0 instead of -EADDRINUSE here).

If changing an existing token is invalid, returning -EBUSY or -EEXIST
avoids accidental overwrites; if both behaviors are intentional,
documenting them in include/uapi/linux/iommufd.h and dropping
pr_warn_ratelimited() would keep the UAPI contract consistent.

[1] https://lore.kernel.org/r/agzsngLHDmoD3JxT@google.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214011648.1324=
877-1-skhawaja@google.com?part=3D15
