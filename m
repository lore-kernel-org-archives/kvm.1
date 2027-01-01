Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798763464;
	b=LnjcFi2cPdppUaCyWG+26Lrkp6+hBo5RnU4o38nbkTtI8Pxuky9ZD14wFQK0yOfn1jdd
	 LdD30XAwwvQcsH1PvVRjCnHqsEu0jpI2jIis0Jhf5LM3kLR+iLXaEds/YltrR7ayPdNQ4
	 +xHuzeWl/3fzqP7Ik7rlnwYuZiO9tsd8B9hxkpc3iYiBpaxBzw6f3GpiUvUD5OLN8QdIb
	 8Zt8HVjQyM+v9vuVvoSvUj2Rtd9jup60vD4C7ySRi7AI9To8Niy0akLfMst17UKvCFcLW
	 MQrVzr3IJURG/6+LiPrVEtHJLCj1SgmeSo6x+i8jzqytKkhQaMdwxp+Brko+ROrAWmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798763464;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1UAf3zZowp/Y5+L2f1j9eKRWyPtno2XP2oKZPONuFZo=;
	b=rcVV1JuvPobszhK/neThKI9ihX3oapLd2y2JYa3XRK5jiMHBrvkGqvB0q4kqOwOeZekD
	 WMmlShBhpqCM93HvTAGHauwAvUV+ezhn7YFYb06PTJyEtGFRXP7yKCp7zt/jIxqdF9rf4
	 7y3FcwZNlOBl+yAGtCFN5TvAbxH35g+SruFsXNCY8TwiL+dAzjlj+EPDZp8hCE7FfRU8q
	 OnYOjvVSkh6/Huf0EXTocxNwsPENJYHOa5y8aql88+lDj7UzwBxD1Mf+Vo36edRgEILJ4
	 hwLogio3FyS4yOAgF9KtqrQtK+A55NXxxVeCO5K0WGmRqtRrIGkpCWsVzYsY90CJqrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QFKzRZ5M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A1D9606A31F
	for <kvm@vger.kernel.org>; Fri,  1 Jan 2027 00:31:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QFKzRZ5M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 170DF1F000CA;
	Fri,  1 Jan 2027 00:31:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798763464;
	bh=1UAf3zZowp/Y5+L2f1j9eKRWyPtno2XP2oKZPONuFZo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QFKzRZ5MWs7wQXtuB9Wj9WotrvmQ6keE9ZxBvZQh154WdcX8V1318zEU1GOjiG2HL
	 LiXPtv4e0zhHKj9uftYWhhBxF2nq0F0snM3IVnT8kErb3/w+As7K/dMcUUBdODJ9k2
	 XGCn746E/T16+rcnTs2GxvbjQUq2ifzfI+8hHGArrG60jiCRfBXpvCLs/60v3H0Qo6
	 WTYR6W/ElgQARE4EaYB+KpDy86igFgKx1WE1P8I59E+FoZzNLHKC7wREx1P1yFfVUZ
	 LEg86SBzTAEviYJpNNi5im96KPop0MLKGiJ98ofhhkNtaUHTf9p3iuVu/dLZ+z/zDM
	 R0GQt1Y4LZJmg==
Message-ID: <sashiko-outbox-294388@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] KVM: nSVM: Derive L2's EFER.LMA from EFER.LME and
 CR0.PG on VMRUN
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?T3JrdW4gRW1pbiBTYXLEsQ==?= <sariorkunemin@gmail.com>
Cc: x86@kernel.org, kvm@vger.kernel.org
In-Reply-To: <20270101-kvm-nsvm-efer-lma-v1-1-870b3b577980@gmail.com>
References: <20270101-kvm-nsvm-efer-lma-v1-1-870b3b577980@gmail.com>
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
Date: Fri, 01 Jan 2027 00:31:03 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: nSVM: Fixes trailer cites WARN commit instead of VMRUN bug
  commit
--

commit fc4aa04551a6dcf1a8c2d390430e8b97f53c0590
Author: Orkun Emin Sar=C4=B1 <sariorkunemin@gmail.com>

> KVM: nSVM: Derive L2's EFER.LMA from EFER.LME and CR0.PG on VMRUN
>
> VMRUN ignores EFER.LMA in the VMCB save area, and nested_vmcb_check_save()
> accordingly doesn't check it against EFER.LME and CR0.PG.
> nested_vmcb02_prepare_save() only clears EFER.LMA when EFER.LME is clear
> and otherwise relies on svm_set_cr0() to fix it up. But svm_set_cr0() only
> updates EFER.LMA when CR0.PG changes, and L1 is always paging when it
> executes VMRUN. So if vmcb12 has EFER.LME=3D1, EFER.LMA=3D0, CR0.PG=3D1 a=
nd
> CR4.PAE=3D1, vcpu->arch.efer ends up with EFER.LMA clear even though
> EFER.LME, CR0.PG and CR4.PAE are all set.
>
> Since commit a9ec87610ccf ("KVM: x86: Recompute EFER.LMA instead of
> inheriting the current value on EFER writes"), the next EFER write that
> KVM handles for L2, e.g. a WRMSR to EFER that L1 doesn't intercept or
> KVM_SET_MSRS from userspace, recomputes EFER.LMA and hits the
> WARN_ON_ONCE() in set_efer(). The stale value also feeds is_long_mode()
> and the MMU role until then.
>
> Do what VMRUN does and derive EFER.LMA from EFER.LME and CR0.PG instead.
> nested_vmcb_check_save() already guarantees CR4.PAE when both are set.
> This also covers the opposite case of a stale EFER.LMA=3D1 with CR0.PG=3D0
> in vmcb12.
>
> Fixes: a9ec87610ccf ("KVM: x86: Recompute EFER.LMA instead of inheriting =
the current value on EFER writes")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/all/sashiko-outbox-182134@kernel.org/
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Orkun Emin Sar=C4=B1 <sariorkunemin@gmail.com>

[Severity: Low]
Should the Fixes: tag point to 3d6368ef580a ("KVM: SVM: Add VMRUN handler")
instead of a9ec87610ccf ("KVM: x86: Recompute EFER.LMA instead of inheriting
the current value on EFER writes")?

That commit only added the WARN_ON_ONCE() in set_efer() to catch existing
EFER.LMA bugs, whereas nested_vmcb02_prepare_save() already left EFER.LMA
stale for is_long_mode() and MMU role setup on older kernels.  Citing the
WARN commit will keep this fix out of older stable trees:

  Fixes: 3d6368ef580a ("KVM: SVM: Add VMRUN handler")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101-kvm-nsvm-e=
fer-lma-v1-1-870b3b577980@gmail.com?part=3D1
