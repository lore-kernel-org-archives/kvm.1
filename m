Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324996;
	b=ZHmrSPAuX984Hs4vear+ddoiI2VSiBCQ8uK+i5n0gaNbc3969C2k61dX/u3BJudhdmaU
	 mEk6XPxW+hPRHV1JIUMBKJIj/vY8WvG2skuWy1HJ6ThtWOMSV+2iPxeb96HaK4SYqtkoe
	 8RTmOwcUDAM9jYqeHMBADaEP6VWU1P//jmCiS2tTz0kyuxN6RZ97yrVKep+qmIjdR2KaO
	 ZkYAwJ+aKIzAu5Gkmrmd0Re1SsyMqN0SZAsdoL5bFQKL3gUOA3I++2GJSGrSAXwIIr8DW
	 PENZbLRxXz6I4RjWSbScWpQGroTqdcs7MSdIGLJFJLNgcWZnRS3GIOQvDjIjUhYAtvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324996;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oN0sHvFWQjnABlaWinQjT7wA23GcrDIAGuKE2hBaq/Y=;
	b=YDzWE7ANRnb4RaV7V9Dg1SWRGgzDs/KDjhQM3LqQXRG9NXi5bD7zHKrdoxthMOwc3u97
	 eQfVRiCeKMzWjseeGoeRqpVx5zpPvL06Z8B7LtUSJ4cR8mB9vMclzI4fyOCP6rK5ZsDbA
	 bxvqdXlI7pif58E7fBV/dK7rB/GxeORpp+M3n0tJpJ+2SfnPP6ykmADo5jPXnL6IumXtW
	 XTGaNZZIascFea0j01gxIUQ9ouH4DY7Wn4xVF9Ya+OTygPpXbmVxJQZ82/bfDkUuS0pji
	 YhnwHIGLuKhL+sAI5UIi66C6jetL5EmutFJ/T5daghHZGCs7l7FpHMa55TvFIeiagaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W72MTJbl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8114D606A329
	for <kvm@vger.kernel.org>; Tue, 15 Dec 2026 08:56:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W72MTJbl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30BC01F01569;
	Tue, 15 Dec 2026 08:56:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797324996;
	bh=oN0sHvFWQjnABlaWinQjT7wA23GcrDIAGuKE2hBaq/Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W72MTJblt2gkcClfiubQdjXhcm5aCtqHR/vlY2f9oASgQQzTmUPxHS1nIWMk2gTjC
	 06gyWPNhxuhOcVga3aO7riwEhFd7nVuV/Hu+7qu4QyPWmThqQLl8KAqpXcY2kMgwgU
	 X+9Ss04GJdqJRbZvFw2vLubwWSNLdwwbpXlPwnX/T9L81NYPL+OI1QxZ4lA+RhBOwb
	 gexk3zKayuDlrotKX8Rwz+430Z/1ro6pm0i8z1K9mrAVtigO9RcM/4T7OR7kkvcLiH
	 rtDtlVnbzlxEt3GfCLerqPvqAfeHpbUvqP9gwiTb0crxX0jsBuZFPZyyeOB4H741Ud
	 +Xvm1mbTymmow==
Message-ID: <sashiko-outbox-270251@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 3/7] KVM: guest_memfd: Reject non-folio-size aligned
 punch hole
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yan Zhao" <yan.y.zhao@intel.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261215080039.737545-1-yan.y.zhao@intel.com>
References: <20261215075803.737250-1-yan.y.zhao@intel.com>
 <20261215080039.737545-1-yan.y.zhao@intel.com>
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
Date: Tue, 15 Dec 2026 08:56:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] kvm: kvm_gmem_punch_hole() returns -EOPNOTSUPP instead of
  -EINVAL
--

commit e31a43e5e128ef26f7bebb35c5b6e1575ecc0566
Author: Yan Zhao <yan.y.zhao@intel.com>

KVM: guest_memfd: Reject non-folio-size aligned punch hole

This commit rejects hole-punching requests in kvm_gmem_punch_hole() whose
offset or length is not aligned to the inode's folio size.

> diff --git a/virt/kvm/guest_memfd.c b/virt/kvm/guest_memfd.c
> index b855b8d4733f1..dc674e2d82c39 100644
> --- a/virt/kvm/guest_memfd.c
> +++ b/virt/kvm/guest_memfd.c
> @@ -278,9 +278,16 @@ static void kvm_gmem_invalidate_end(struct inode *in=
ode, pgoff_t start,
>  static long kvm_gmem_punch_hole(struct inode *inode, loff_t offset, loff=
_t len)
>  {
>  	enum kvm_gfn_range_filter filter =3D kvm_gmem_get_all_gfns_filter(inode=
);
> +	struct gmem_inode *gi =3D GMEM_I(inode);
>  	pgoff_t start =3D offset >> PAGE_SHIFT;
>  	pgoff_t end =3D (offset + len) >> PAGE_SHIFT;
> =20
> +	/*
> +	 * Disallow misaligned requests to avoid splitting folios.
> +	 */
> +	if (!IS_ALIGNED(offset, PAGE_SIZE << gi->page_order) ||
> +	    !IS_ALIGNED(len, PAGE_SIZE << gi->page_order))
> +		return -EOPNOTSUPP;

[Severity: Medium]
Should this return -EINVAL instead of -EOPNOTSUPP?

kvm_gmem_fallocate() returns -EINVAL for misaligned offset or len and
reserves -EOPNOTSUPP for unsupported mode flags.  Once gi->page_order is
non-zero, userspace VMMs commonly interpret -EOPNOTSUPP as hole punching
being unsupported on the fd rather than a misaligned range.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215075803.7372=
50-1-yan.y.zhao@intel.com?part=3D3
