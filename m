Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796625241;
	b=Tz+sMUgnJtzBOdjoA90uhPOE8cnK+dXlgqXj1Ir56F8WyAIGlcUAVpPYALn4ZSmUexkw
	 lVlKRFiziShNZdD4GoSOO5rPMiwbsahT6V0eCTbysg3kXoLDBXk93QMFeB3X5czNxGRSe
	 2KBB3QQovGVxAdItuzrlflJjTLG0JaVoAiqhU68jtpsC2U0wCC8YID7cFH4/mfj1FO5T/
	 38hxque3VIR2LSAkothCXtjxhP9vSlzJ76l5NPiN8smC5NqhD/zwCXutmUmiv4QgDVFIq
	 XJaI7jy09GqUm4Pr/29NHmwurBZwGU3NAyrreNZbajSuoCzc1z5zyOimyjIU9Piua6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796625241;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=7wh1cD/YkfhJTU3IPqU1rco7FTjXRisx7PmnvQfdLlg=;
	b=YixWVrfff7GvCxzNxIwonFzkN9bVu89l8O2OD3LkzPNudN747QfNC6IcoPAbTPh2n2PK
	 S193/wPiYQ0MuV2xs4rz1rDceSqFWVjxvhJFhelb2Qwm+dtEVmluNLmYBgQWLXVGwEpNw
	 O/bUJ9v5mF54hOyS0SX11SVVi+RnmAd2F08KC3wa2c+UZ42pB1z8ti0uyTOPF/slt3LeV
	 Q6x/Y7iFiBzN2byCNJx/CeRHz3ZpobIjsBSaTwW9iJJZ6eD96ossJbYf5Ad3bn3zoPxz2
	 ofqFF+3Q/0//lMnu1AxMytJarvSBu9E0kxhyAJgVbm1QpkvVW7ydfukGD8BsebYRjNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=keFnYhgr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A95D606A332
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 06:34:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=keFnYhgr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E9331F00936;
	Mon,  7 Dec 2026 06:34:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796625240;
	bh=7wh1cD/YkfhJTU3IPqU1rco7FTjXRisx7PmnvQfdLlg=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=keFnYhgrE+4upV3saNUY1liYtQIepnOiz7ztiNL1svEJQ0fz5I2+kzNq3O6W+GRaj
	 raWaivP2CPPfPTvTVBp9xiLMvLC9DZYPfp7pAyEzyDvMR8+VDL4tsjD3WZFM66H/Gb
	 8x9hh/quZzVToZpTkPYTNXr2SHjQAxYZn0FU3Jk/UgaA/BOh4Kl9k5h/Td5o39j3aw
	 Y4cx9N9IwZTrz6P98hD91enzXQzObn/Ai7EMeojD8/GXaL8WGrMzUFG5onMNZ8VoOx
	 V0kxVscMHT0ZpDLq9/7D82hJov0ZniWjK28SUEEK6RaFotJNzbWENOhJ/0IDUhnRy3
	 64mWaMAaOIglg==
Message-ID: <sashiko-outbox-253409@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] KVM: x86: Fix stalled descriptor table accesses
 to MMIO
Reply-To: sashiko-reviews@lists.linux.dev
To: "Weichen Chen" <weichen.chen@linux.alibaba.com>, kvm@vger.kernel.org
In-Reply-To: <20261207060851.53832-2-weichen.chen@linux.alibaba.com>
References: <20261207060851.53832-1-weichen.chen@linux.alibaba.com>
 <20261207060851.53832-2-weichen.chen@linux.alibaba.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 06:34:00 +0000
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: x86: unguarded 64-bit size in em_lgdt_lidt() exceeds 32-bit
  desc_ptr
--

commit 6b3bc155f7cd259291724cd1a5ac8debce373714
Author: Weichen Chen <weichen.chen@linux.alibaba.com>

KVM: x86: Fix stalled descriptor table accesses to MMIO

This commit switches LGDT, LIDT, SGDT, and SIDT to use emulated memory
accessors so that descriptor table accesses targeting MMIO queue MMIO
fragments and exit to userspace instead of stalling.

> diff --git a/arch/x86/kvm/emulate.c b/arch/x86/kvm/emulate.c
> index e071b1de1dac0..cf4bea3dea945 100644
> --- a/arch/x86/kvm/emulate.c
> +++ b/arch/x86/kvm/emulate.c

[ ... ]

> @@ -3483,14 +3465,15 @@ static int em_sidt(struct x86_emulate_ctxt *ctxt)
> =20
>  static int em_lgdt_lidt(struct x86_emulate_ctxt *ctxt, bool lgdt)
>  {
> -	struct desc_ptr desc_ptr;
> +	struct desc_ptr desc_ptr =3D {};
> +	unsigned int base_bytes;
>  	int rc;
> =20
>  	if (ctxt->mode =3D=3D X86EMUL_MODE_PROT64)
>  		ctxt->op_bytes =3D 8;
> -	rc =3D read_descriptor(ctxt, ctxt->src.addr.mem,
> -			     &desc_ptr.size, &desc_ptr.address,
> -			     ctxt->op_bytes);
> +	base_bytes =3D ctxt->op_bytes =3D=3D 2 ? 3 : ctxt->op_bytes;
> +	rc =3D segmented_read(ctxt, ctxt->src.addr.mem, &desc_ptr,
> +			    sizeof(desc_ptr.size) + base_bytes);

[Severity: Low]
Can this trigger a FORTIFY_SOURCE build failure on 32-bit x86 with
CONFIG_KVM_WERROR enabled?

On CONFIG_X86_32, struct desc_ptr is 6 bytes, while the unguarded
X86EMUL_MODE_PROT64 branch passes a constant size of 10 with &desc_ptr
to segmented_read() -> read_emulated() -> memcpy().

Although X86EMUL_MODE_PROT64 is unreachable at runtime on 32-bit hosts,
inlining those helpers into em_lgdt_lidt() exposes a 10-byte write into
desc_ptr to fortify_memcpy_chk(), emitting a __write_overflow_field()
warning.

Guarding the X86EMUL_MODE_PROT64 check with IS_ENABLED(CONFIG_X86_64)
eliminates the 10-byte path on 32-bit builds at compile time.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207060851.5383=
2-1-weichen.chen@linux.alibaba.com?part=3D1
