Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798530121;
	b=Jh1HzPBaPZ5Rx+2gge4pH5K6GWHNPgWMivBHUaxrmAPwaqkw/HdZSLVd39aGe0VUEO5W
	 ZU1j3TypOY5nj+h8AO2EvV0KhYuuiHUP/Iji080JA0HuNXog9jZ01oun9vMLTmgGOcHnq
	 hY/yRimrjOrR3vO8oY0HG6x6dH4/JgEqB7cydBej3mV/TUwhN++8Y8amBx4PwHmQRgB09
	 lRZu7HmNt0RSdmqbSuwr3U2ev8eWvIXIg36dSh74azX2Q8IQ/x3jWBN/yxMHhiFf/aWRy
	 78C9DablmdBiDQJL9OGJtv3M1sSpIeujw1XT7sJh2xsjA41QZJHh0vFV4dVI5u6OdJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798530121;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6RzrRZ4v6RtiFJP7gq2a7qL71rcGGZzwB3boSn9JoN0=;
	b=3lsxCYU5ZHA+/qW49D99z/aI/hzomzVJAcw4QXVUB4Rjzj+uakaMfikNswrHgeeBUs9w
	 tejAIrtTyI4N0IR3rizPwG+TfNHfnnvlL7pB9SERKiLEeScZ1cJE/jrxmzNufPaofNIdh
	 kvSH09GiPwJYYjUEYu91YSE7qCjTqF3PT6AcL/2Jh2RLuFH6As+wpAiHee3cAPpGTOm7X
	 iCtgMsEZSkLilQoZePgi95ZhEhvdQd/+xTOfxlHklqnn4GcEAb2rve/Zp8R/08dIjjuBF
	 nlYar3DoBu+ZDdvFsCY6FEDAHkN5vIZIc1PsBellCwteZBojqjxXscm7p0vktZt6WZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mJu53mlY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E63C606A682
	for <kvm@vger.kernel.org>; Tue, 29 Dec 2026 07:42:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mJu53mlY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BA111F000D9;
	Tue, 29 Dec 2026 07:42:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798530120;
	bh=6RzrRZ4v6RtiFJP7gq2a7qL71rcGGZzwB3boSn9JoN0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=mJu53mlYF8d+lMigWdJOwVoqbj/bjHg8eRyzwPH28MiMkdkQGWcNMP+Z/VkzO6ViH
	 kPcHs3NGQsjrwKZnpcF4SxB4yaZBeVjwz1sefd9lYCvW3E+c35E9MRXPI74+W62P/7
	 N9paUB6QXf+dAA88eq6CFYP0TMPbOIvobZFyoBALAIdIkflVInvhLC/cVc1BQ71mB6
	 HvX6o4NuyH2LL6T5dpZ1Vz/qoFkcphUhd7iPJuBy+AnsRhvTHfk8z7uhXmatMuItIO
	 y7wu7T5jdJ2m+RRzhW08dlToBsQp8IlDKSY98o0IKVsz45BM8z5TBCmsQgdRx+zWFC
	 5mk7TLserGVBw==
Message-ID: <sashiko-outbox-291257@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] x86/kvm/i8254: Fix kvm pit one-shot mode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Damien Zammit" <damien@zamaudio.com>, kvm@vger.kernel.org
In-Reply-To: <20261229073325.230206-1-damien@zamaudio.com>
References: <20261229073325.230206-1-damien@zamaudio.com>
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
Date: Tue, 29 Dec 2026 07:41:59 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] x86/kvm: PIT mode 1 drives OUT low before GATE rising edge in
  pit_get_out()
- [Low] x86/kvm: missing Fixes trailer for commit 7837699fa6d7
--

commit f92ad66eabc8d9ec5fed2b6508a7a2161a2d3b09
Author: Damien Zammit <damien@zamaudio.com>

> x86/kvm/i8254: Fix kvm pit one-shot mode
>
> According to the original 8254 spec (1987), the one-shot
> output transitions from low to high at the end of the countdown.
> That is, while counting, the output should be low.
> This output logic is the same as for mode 0, so should be computed as suc=
h.
>
> Signed-off-by: Damien Zammit <damien@zamaudio.com>

[Severity: Low]
This fixes the inverted PIT mode 1 output polarity introduced when the
in-kernel PIT model was added.  Should this include:

  Fixes: 7837699fa6d7 ("KVM: In kernel PIT model")

> diff --git a/arch/x86/kvm/i8254.c b/arch/x86/kvm/i8254.c
> index 1982b0077ddda..14fdec65e3c48 100644
> --- a/arch/x86/kvm/i8254.c
> +++ b/arch/x86/kvm/i8254.c
> @@ -151,10 +151,8 @@ static int pit_get_out(struct kvm_pit *pit, int chan=
nel)
>  	switch (c->mode) {
>  	default:
>  	case 0:
> -		out =3D (d >=3D c->count);
> -		break;
>  	case 1:
> -		out =3D (d < c->count);
> +		out =3D (d >=3D c->count);
>  		break;
>  	case 2:
>  		out =3D ((mod_64(d, c->count) =3D=3D 0) && (d !=3D 0));

[Severity: Medium]
Does merging mode 1 into mode 0 drive the output low before a gate rising
edge?

In the 8254 spec, mode 1 keeps the output high after loading the count
and only pulls it low when a gate rising edge starts the countdown.  In
KVM, pit_load_count() sets count_load_time =3D ktime_get() immediately
without waiting for a rising edge in pit_set_gate().

Channel 2 starts with c->gate =3D=3D 0 in kvm_pit_reset().  If a guest loads
a mode 1 count before raising gate, reading port 0x61 bit 5 via
speaker_ioport_read() now sees d < c->count and returns 0 instead of 1,
then flips to 1 after c->count ticks even if gate never rises.

Tracking whether mode 1 has been triggered by a gate rising edge (and
returning 1 until then) would keep pre-trigger output high while
preserving the fixed polarity during the countdown.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229073325.2302=
06-1-damien@zamaudio.com?part=3D1
