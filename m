Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798303715;
	b=y0hYpZu3NG+uNeKp15wrrKqfUpSSJ/WlHpjjEAkLXJhtjxtGJ67HWkHsMeBI2+M85QB8
	 BBbcA0zcRrIQzc5v2ih7NFl7P583IPdPTe4tO61/Qed1lFqrH3uYhWpRiCqFyXoeb/BxZ
	 9ptsZYoU4PqIrGRMBl0g0DXMuI8Qu1MvUfR4opyYbmVQ7ZEEFhGAU3jIQ88SdrnpEMzfG
	 ahoINSyUwQ/lXt3E5BGXl+93eEMzi54MdOO9DffFRBy5zkE6GkQyagVnpAo11iDMBZLs3
	 LRttFiKvmpEZidql1ORRuXSuzvqn7qYylLeQaBL696dnEyZUnUBJlkF/llrcH+Qf/uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798303715;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JiQ7jVihrzgOYf9il+Y/MKkKcNqnliaEiM3C1WKtTXI=;
	b=W0OzX2reH+0Eg4B43gJSopeqekJGqvjSTAJ5EK1UwIgHBtVWz2Razq/4xvELrIbhn88+
	 QJq6qopDJhOhc7Q2zGcgTKvFXrmckE1vQPaBlBiediC3c6oo5ZDcdZaT+xQjhc1iHUiGO
	 wIUIl1HOeDHBniBB3s0Dp0ccnclXkNEnuTRNzMB3kvgv4678SRGs737QPHsnn56bTGDXi
	 8aXsEd4S6flzkUfhIK9R3F5ubkGmpAe7SgaJ42yqDsx9jxy5Rcto0c5FguSnT1M61UqXr
	 qLGsq2tNRyLqv6TPBvAJYNa7hAjv15RkN1o16fXCiJVFnEMu59JH6EDh0k2hB2MAeQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FXtYJcBR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38D27606A31A
	for <kvm@vger.kernel.org>; Sat, 26 Dec 2026 16:48:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FXtYJcBR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A93951F000D9;
	Sat, 26 Dec 2026 16:48:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798303714;
	bh=JiQ7jVihrzgOYf9il+Y/MKkKcNqnliaEiM3C1WKtTXI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FXtYJcBR9u/hCRqzmCSgh0DNvO6BSEHa7wi7vy6HDMXMpFron4vQR9WXephQncqlz
	 VSO/SO0q0QB2TTzf4yJbnr6R4XW2ZJNhnL4k+DaHGISKcn4aDqY2Amycs/sAPp9V/3
	 9872TqpUaSYimpdcU9vRcoZ3L7PdWWViINtVa+FbM8bGhmSQEVEfUxXIPLOvF4KSLm
	 UHSoX/zDkd/GRYHMt+X55btJCkEUt6enS/BGVdj8f7Jk4w6vUpGdoj15jaRD7f4Thw
	 Mz8Ckkg3sJTj9CbEG7ltEWrVoECIN8HrVBV6CxUyLLioQfQ8UpPHW+81FpkuxBzU5c
	 kFcqdba15jv/w==
Message-ID: <sashiko-outbox-289100@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/5] KVM: selftests: Test reserved and non-canonical
 MSR values from the host
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zihui Guo" <youzih27@gmail.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261226164000.766825-4-youzih27@gmail.com>
References: <20261226164000.766825-1-youzih27@gmail.com>
 <20261226164000.766825-4-youzih27@gmail.com>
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
Date: Sat, 26 Dec 2026 16:48:34 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: selftests: host_test_reserved_val() ignores use_one_reg
--

commit 3fbde4fe4df472f48b0571d2e923c443b0068b0b
Author: Zihui Guo <youzih27@gmail.com>

KVM: selftests: Test reserved and non-canonical MSR values from the host

This commit adds non-canonical test cases for IA32_S_CET and IA32_U_CET
to msrs_test, and exercises writing each MSR's reserved value from the
host via KVM_SET_MSRS.

> diff --git a/tools/testing/selftests/kvm/x86/msrs_test.c b/tools/testing/=
selftests/kvm/x86/msrs_test.c
> index f7e39bf887ad3..2a962b7c0eb7e 100644
> --- a/tools/testing/selftests/kvm/x86/msrs_test.c
> +++ b/tools/testing/selftests/kvm/x86/msrs_test.c

[ ... ]

> @@ -315,6 +321,41 @@ static void host_test_msr(struct kvm_vcpu *vcpu, u64=
 guest_val)
>  		    reset_val, msr, val);
>  }
> =20
> +static void host_test_reserved_val(struct kvm_vcpu *vcpu)
> +{
> +	bool is_supported =3D kvm_cpu_has(msrs[idx].feature) ||
> +			    kvm_cpu_has(msrs[idx].feature2);
> +	u64 rsvd_val =3D msrs[idx].rsvd_val;
> +	u32 msr =3D msrs[idx].index;
> +	u64 want, val;
> +	int r;
> +
> +	/* Skip the checks if ignore_msrs is enabled, same as in the guest. */
> +	if (!rsvd_val || ignore_unsupported_msrs)
> +		return;
> +
> +	/* KVM lets the host change the read-only bits of MISC_ENABLE. */
> +	if (msr =3D=3D MSR_IA32_MISC_ENABLE)
> +		return;
> +
> +	r =3D _vcpu_set_msr(vcpu, msr, rsvd_val);
> +
> +	want =3D fixup_rdmsr_val(msr, rsvd_val);
> +	if (!is_supported || rsvd_val =3D=3D want) {
> +		TEST_ASSERT(!r, "Expected failure on set_msr(0x%x, 0x%lx)",
> +			    msr, rsvd_val);
> +		return;
> +	}
> +
> +	/* The value is truncated, not rejected, e.g. TSC_AUX on AMD. */
> +	TEST_ASSERT(r =3D=3D 1, "Unexpected failure on set_msr(0x%x, 0x%lx)",
> +		    msr, rsvd_val);
> +	val =3D vcpu_get_msr(vcpu, msr);
> +	TEST_ASSERT(val =3D=3D want, "Wanted 0x%lx from get_msr(0x%x), got 0x%l=
x",
> +		    want, msr, val);
> +	vcpu_set_msr(vcpu, msr, msrs[idx].reset_val);
> +}

[Severity: Low]
Should host_test_reserved_val() respect use_one_reg instead of always
calling _vcpu_set_msr() and vcpu_set_msr()?

When KVM_CAP_ONE_REG is supported, main() runs test_msrs() again with
use_one_reg set to true, and host_test_msr() switches to vcpu_set_reg().
Without checking use_one_reg here, the second pass repeats KVM_SET_MSRS
and leaves KVM_SET_ONE_REG untested for reserved MSR values.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226164000.7668=
25-1-youzih27@gmail.com?part=3D3
