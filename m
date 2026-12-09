Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796796352;
	b=fK+8W9oeFwnXVaKNdwQ37k+6zs4JVPp7/Fy3YJNuWx8ZJD4daQKaRgZYHRnzLfV65DSq
	 9FX6+rR5eL/z2ArIkGVBOIPTerPeRk6+INI6lqEM2+i/SIaLVd0kfchNYRkyHEQlanieP
	 P0BS/OMeTvlcWx4hBxmR9+Cz39NrYzn54BrWHTTaRZeh5pGy/mzORozctKsKsBrB71W2a
	 tos9Qen6bzmzIM+A0Sh7hfdAavYtFYmNK015nYdsbkpYQ1B/PfggSFbp+2WZ+OD01wG9j
	 V7tJw2cLxKHt5lBd3ERCKcqvKcHigeqKcb1MurbbdNRPFNxvwELBcRTsNiDZbTffX8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796796352;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tQPB2YHYy1jHmcOW/mNeCh2OuEooKNWgm9iXFwUP+iY=;
	b=Ouw3XsR4S7QF0L0hLrZc5Qtqlwvvc6lTxSyLJAx1gJGouE6MRWrKIneXdyOjWM+kLOoj
	 UYr7qOjXQ63yzCCRg/q8ACVsBkEEFtmQR0YeCn/NOATs4OdsPtXNnHCFcdw4vskzj+fkW
	 4iElpbNJ7NmDrxvGLUHCSRS7RiiwHBz5kcEfW832HiY+tEocupuP89ixhxWulpMXjHcqU
	 zstHkYp20eJVOdVntH/yuv0c+b1Kf5BFDaHoDGTbd+5VAGorXJHNBMW8vI2+GuVaROWHa
	 QTiJhMDoDq4OpaRGvkoffRQ3nHhCSsfD1OLlJX1CtIhD9vOFxbUOe9JW06A3QLvM2UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KeQrNdCo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46F1B606A31D
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 06:05:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KeQrNdCo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9B121F0092B;
	Wed,  9 Dec 2026 06:05:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796796351;
	bh=tQPB2YHYy1jHmcOW/mNeCh2OuEooKNWgm9iXFwUP+iY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=KeQrNdCoMDDxpQXMdBI4r7Jf7SemiZbSVdz62Um0FKmoOkx0jVyNDwmjZcAXqK3dP
	 KB86c+CbD4clOSjc3ATHD+6tklnVs3bK6lzHUvssTYWBr41xU6S4ZZLIZe2ZPh/Z/h
	 okbtfRnCz4aN+l6GDiFb1HAhgc9dPs0i126l5VSboip4bwg6NREDpOeApUVukBr/Ap
	 NYi919Di0ck4mDzc4o2oytsIQlNrl1oef6fueu6fzb9b22nsFuCoiAHXaTsOPA0V4H
	 wX9K162+5LEkbfYMA/v4JBM01/YN+44HnxW4EqTlgrcYPfpt42CReDF+XnXOjmWx4z
	 o10hkJiO8ZwHw==
Message-ID: <sashiko-outbox-258092@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] x86/kvmclock: Preserve the scheduler clock across
 hibernation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Brian Cosgrove" <cosgroveb@gmail.com>, kvm@vger.kernel.org
In-Reply-To: <CAGKCzNAPwjOex+WC-n8eZmZwyHCo59ZMH69qY9HyJPGBJh_GCg@mail.gmail.com>
References: <CAGKCzNAPwjOex+WC-n8eZmZwyHCo59ZMH69qY9HyJPGBJh_GCg@mail.gmail.com>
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
Date: Wed, 09 Dec 2026 06:05:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] x86/kvmclock: kvm_register_clock() logs before sched clock
  offset restore
--

commit 81330b49062cadd8fe7b2116439dd77575590448
Author: Brian Cosgrove <cosgroveb@gmail.com>

x86/kvmclock: Preserve the scheduler clock across hibernation

This commit saves the guest scheduler clock before hibernation and
recomputes kvm_sched_clock_offset on resume after re-registering the
primary CPU's clock page.

> diff --git a/arch/x86/kernel/kvmclock.c b/arch/x86/kernel/kvmclock.c
> index cb3d0ca1fa225..77fc35f764815 100644
> --- a/arch/x86/kernel/kvmclock.c
> +++ b/arch/x86/kernel/kvmclock.c

[ ... ]

> @@ -202,11 +207,13 @@ static void kvm_register_clock(char *txt)
> =20
>  static void kvm_save_sched_clock_state(void)
>  {
> +	kvm_sched_clock_saved =3D kvm_clock_read() - kvm_sched_clock_offset;
>  }
> =20
>  static void kvm_restore_sched_clock_state(void)
>  {
>  	kvm_register_clock("primary cpu clock, resume");
> +	kvm_sched_clock_offset =3D kvm_clock_read() - kvm_sched_clock_saved;
>  }

[Severity: Low]
Can pr_debug() inside kvm_register_clock() log a backwards or wrapped
timestamp on resume?

kvm_register_clock() writes msr_kvm_system_time, switching CPU 0's pvti to
the new VM's clock, and immediately calls pr_debug() before
kvm_sched_clock_offset is updated.

With dynamic debug enabled for kvmclock.c and PVCLOCK_TSC_STABLE_BIT set,
vprintk_store() -> local_clock() -> kvm_sched_clock_read() subtracts the
stale pre-hibernation offset from the new clock value, recording a backwards
or unsigned-underflowed timestamp for that message.

Updating kvm_sched_clock_offset right after the wrmsrq() and before the
pr_debug() would keep the resume log timestamp monotonic.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/CAGKCzNAPwjOex+WC-n=
8eZmZwyHCo59ZMH69qY9HyJPGBJh_GCg@mail.gmail.com?part=3D1
