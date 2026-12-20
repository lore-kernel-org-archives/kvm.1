Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778604;
	b=x0k/ZWJAnx4nqMulaO7Iqm9uZUlOUe5cWcPMdoqRsVRvNwfEXfkNlGGcMAlFnVdENtwp
	 GV8e4SjBD2xpex8NJEULxfNRfRdXnOzY2gSi71HBX3Uk2qBGMnSv3Wbltxi2138OtJ0fy
	 GMtOaqU4OinJh1UazQr3jtCm/DWDBMrT0GHH6mo2StzP/fDs69hYSEtjg2qd8UBxTuI6m
	 vSpYlRzh3zb3tpDCxhHeLM/bB5nF683P3eWiKZeT4hOtfjA0MzCDT/w86nQL4mOxHDOSp
	 mqY17GYspiJRFsslY7ERUtbvxB0BPXeTiPH8bxBGHD9BbCiyQNjek0UhO+IPy7Uf26A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778604;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GCBg0VdHYA42lh9HTuN4LZBjTd/Ylwhlcmv5SPt3FkQ=;
	b=A+B+AfGTsGhfOS/wP1OWCT5fL2A+Rvya+u1gJ105vNKQUo11R9DIrX7FyZ6uu7I7sGeE
	 u3Bg0gdGjKj5fLHf7M3UNKHQbx8DOmLe7meUCvdaiBI4x63Nw1w67o5LiM3Qoqvx8lSCj
	 oPjirXrpYSWBVJC+B5CXo5oxe8PJ8aeHskLmitZN23DIzY0iJOQnmTHKp2yvpTYSxwSUQ
	 /ANE7Q2gtjOjsKkaeoMC8HF0aiLLwJrq+CDkd7kKcg7mtHT3wNQ5Gs/9DveevePYOFXv3
	 6tTWg32PcHJAeepYe3ixj3wajX2WZ8BjBgyieoOGmoX2Jsf/W0RNPZspxUX8zCxm9GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PlTTkzEM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8012B606A31A
	for <kvm@vger.kernel.org>; Sun, 20 Dec 2026 14:56:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PlTTkzEM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 008AE1F000D9;
	Sun, 20 Dec 2026 14:56:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797778604;
	bh=GCBg0VdHYA42lh9HTuN4LZBjTd/Ylwhlcmv5SPt3FkQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PlTTkzEMVE2vBk/EQ5QQn3PDHpFD8YMFlDka1TqxhUcYnBYIzCNDzC8u+exVtIgGf
	 JxQ/wsuX86LJcl+oDlpRZsz/2vXDp9vx+IWtQhqJGSXL9T/9LS1mSDEC3nSALZpC2y
	 +BNk9eyTbua0atujt4KKYZBh0p3FUlcrdUf1JmLECDr4079TJlFpIs6Ed2X4PmZrKm
	 wxwALUSJUY/c00a+NxjuRiJUvAHAULfwyJ5YBAztVBZ3waUO34Z6VX6/vdMPAFZ3fK
	 JmgmJzGPr9bF5ncsBcRCuiWjUllH9GORQ6TCgRDCHjwIu8Gssu3hpocxEXTqVrEeyl
	 9llN6NewX7EJA==
Message-ID: <sashiko-outbox-280457@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 6/7] KVM: riscv: selftests: Add SBI PMU state to
 get-reg-list test
Reply-To: sashiko-reviews@lists.linux.dev
To: fangyu.yu@linux.alibaba.com
Cc: kvm@vger.kernel.org
In-Reply-To: <20261220144634.46306-7-fangyu.yu@linux.alibaba.com>
References: <20261220144634.46306-1-fangyu.yu@linux.alibaba.com>
 <20261220144634.46306-7-fangyu.yu@linux.alibaba.com>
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
Date: Sun, 20 Dec 2026 14:56:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: riscv: selftests: premature PMU state probe in
  finalize_vcpu()
--

commit 489ae5e08a34e6071cc606f66f971fab581c41bf
Author: Fangyu Yu <fangyu.yu@linux.alibaba.com>

KVM: riscv: selftests: Add SBI PMU state to get-reg-list test

This commit updates the RISC-V KVM get-reg-list selftest to query
KVM_REG_RISCV_SBI_PMU_GLOBAL after enabling the SBI PMU extension, populate
the expected PMU counter registers from num_hw_ctrs, and print symbolic nam=
es
for the PMU state registers.

> diff --git a/tools/testing/selftests/kvm/riscv/get-reg-list.c b/tools/tes=
ting/selftests/kvm/riscv/get-reg-list.c
> index 71e5969142b30..8ff5e284134f1 100644
> --- a/tools/testing/selftests/kvm/riscv/get-reg-list.c
> +++ b/tools/testing/selftests/kvm/riscv/get-reg-list.c
> @@ -281,6 +281,19 @@ void finalize_vcpu(struct kvm_vcpu *vcpu, struct vcp=
u_reg_list *c)
> =20
>  		/* Try to enable the desired extension */
>  		__vcpu_set_reg(vcpu, feature, 1);
> +		if (s->feature_type =3D=3D VCPU_FEATURE_SBI_EXT &&
> +		    s->feature =3D=3D KVM_RISCV_SBI_EXT_PMU) {
> +			struct kvm_riscv_sbi_pmu_state pmu;
> +
> +			rc =3D __vcpu_get_reg(vcpu, KVM_REG_RISCV_SBI_PMU_GLOBAL, &pmu);
> +			__TEST_REQUIRE(!rc, "No SBI PMU migration state");
> +			TEST_ASSERT(pmu.num_hw_ctrs <=3D KVM_RISCV_PMU_MAX_HW_CTRS,
> +				    "Invalid PMU counter count");
> +			s->regs_n =3D 2;
> +			for (int j =3D 0; j < pmu.num_hw_ctrs; j++)
> +				if (j !=3D 1)
> +					s->regs[s->regs_n++] =3D KVM_REG_RISCV_SBI_PMU_COUNTER(j);
> +		}
> =20
>  skip:
>  		/* Double check whether the desired extension was enabled */

[Severity: Low]
Should this check that KVM_RISCV_SBI_EXT_PMU was actually enabled before
reading KVM_REG_RISCV_SBI_PMU_GLOBAL?

kvm_vcpu_sbi_find_ext_withstate() requires the extension to be enabled, so
when SBI PMU is unavailable the read fails with -EINVAL and skips with "No
SBI PMU migration state" instead of reaching __vcpu_has_ext() below, unlike
check_fwft_feature() which checks __vcpu_set_reg() first.

Using __TEST_REQUIRE(!rc, ...) also turns any KVM_GET_ONE_REG regression on
KVM_REG_RISCV_SBI_PMU_GLOBAL into a skip instead of failing the test.

On RV32 kernels (where kvm_riscv_vcpu_pmu_get_state() returns -EINVAL) and
older kernels without PMU migration state, this also skips the entire
sbi-pmu config instead of falling back to s->regs_n =3D 1 to keep testing
KVM_RISCV_SBI_EXT_PMU and the base registers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220144634.4630=
6-1-fangyu.yu@linux.alibaba.com?part=3D6
