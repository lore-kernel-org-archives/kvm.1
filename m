Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864571;
	b=AtCbraEVbmh05kqGBFXQ3RkDfH8uwbMWc1YEs8U40kW+4OZgwS7iNjHSi7RMKJHpURVI
	 y131ofylr6AYjCUeo1ozoRzEY/4QCIkfSFFySCIRBfxuZ0pkovyVpqZnqPOpTVm+pKpCb
	 bkMDVhmVi8ShojXECbM4Fg683Y+RQ7BZgL/Feiv/WZkvnI0rcav0N4Lf/v+7bYdrGFMkz
	 M8Q2fDKTDg9WVEHp5Yt6T0W5HmzCLShSiyPRXtw6qUwnM4Eqpk5zbRI5XMtttPbxm1l67
	 EaufzNIk46EdefJy97LhjcXWko9Z6UJECGkXkSz7tOr/m7bh3RnUro7A6Y4SpRfd77g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864571;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nQQQGLb32ehfH9/zhfLPEuWzV2Y78ZLJI2mCM1KkVC4=;
	b=Wmh6tq050shF27/RZS8rOPeOg3zLfP+eFOSNeQW8w8lJkH79cMuDONXTdfRdkdS58ipV
	 MIclrorHXQHv4pYEciBQepOzvMAuHNYYanSyWxiR22Web36nab079E6RdoAMdy8oPOcvO
	 8qVF4knEcx83FU6Ee/elsQBf9h4LATRGQ3UgYskhTEkR4mTxA8I7drFp+PVFtAm0mMdQX
	 iygMXMVfUazYqgNygTdxJ3s6ZbK5C2imoUNArJ+2bJtRZRIuTD+LQOrWPbBk1iMq48n7E
	 eITRJVCIEeydRsF59fd4JPxhCW5g9ruUBzmEojAAKcDYB0sgWoxM5NpsORpC3q2OZPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FvAJ1S9d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75D29606A31A
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 14:49:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FvAJ1S9d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 062471F000D9;
	Mon, 21 Dec 2026 14:49:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797864571;
	bh=nQQQGLb32ehfH9/zhfLPEuWzV2Y78ZLJI2mCM1KkVC4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FvAJ1S9dq9d7w77NdE6ktu7ybJrUOJvDAm8HgzTqVIxpuF3yHIoYkYm2q8zmqq04D
	 Q292IleXo8TnhLKl5A3zAbPM2fdlkfOKBOmiNXHtUObhph87ExgzTZWkciHbyxa1XG
	 jG5nGi9m0kvt+UF49wppy3uMsMQpXLJJnx6SfUThhssQ6ltwDFCrORQ1NQkfyRymmz
	 b3UPNmqlxHhfc9TdhBZ+yec52sFbEB7j6BYbYVsJ6w7VoMVR8bUCaVuLPznbubWHPh
	 vqb+oDsvqkgSQuA9P+rpUI+PTCL3kAbsOgmKH/YFfSjKbH6OZrAjD8/lz0xmanPEV1
	 qpx0/MA6jvYDw==
Message-ID: <sashiko-outbox-281833@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 01/15] vfio: selftests: Fix 64-bit assertion format
 specifiers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Narayana Murty N" <nnmlinux@linux.ibm.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261221143109.90438-2-nnmlinux@linux.ibm.com>
References: <20261221143109.90438-1-nnmlinux@linux.ibm.com>
 <20261221143109.90438-2-nnmlinux@linux.ibm.com>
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
Date: Mon, 21 Dec 2026 14:49:29 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] vfio: selftests: missing Fixes trailer for VFIO_ASSERT_OP format
  fix
--

commit 5a0da110681e1b7252e20eb99a224f3d02166dd1
Author: Narayana Murty N <nnmlinux@linux.ibm.com>

> vfio: selftests: Fix 64-bit assertion format specifiers
>
> The VFIO_ASSERT_*() macros print their operands with %#lx after casting
> them to u64. u64 is unsigned long long on some architectures, which
> makes the compiler warn about the mismatch.
>
> Cast the operands to unsigned long long and print them with %#llx.
>
> Signed-off-by: Narayana Murty N <nnmlinux@linux.ibm.com>

[Severity: Low]
This fixes a -Wformat build failure (since the vfio selftests build with
-Wall -Werror) in VFIO_ASSERT_OP(), which was originally introduced before
the header was split.  Should this include:

  Fixes: 19faf6fd969c ("vfio: selftests: Add a helper library for VFIO self=
tests")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221143109.9043=
8-1-nnmlinux@linux.ibm.com?part=3D1
