Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778772;
	b=Ir+UHvxdwQg7Q52cM16sRFcS3yIISVn7rGTcReoe77GgwwL6BqVNaAH6LU87JtyS/TB4
	 GOczHHU1o0vp5uyOgxWh7G0PElMh4YNdQ6l63AUcTkp+/aNEPdmK/7OEcF70spkGGXifI
	 h74/MFKucrBxkfHo6w55M89kyAQm5fmpbkftCucXm8xfFh1ABwuMQxn/uc/wSCr9a6loV
	 acc0wiG+yVvZFcT6g4MU/vPVTDlNwJHXwdtUMWP9sJaV2cBRNyDEOm/LViQqFOdgYaR5Z
	 zLdA8uEAiRUK1aVJXGFKoTmnb5oBWq22fIZgE9YC3aKExDau2u5zra7ESJ/Q6SIteww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778772;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PIrJMYVBX5zr0i0Ggcdt+wlhCBpqDV6Oz4NkioHYI5g=;
	b=GUR9iZA1okA5zAFnOvPUsbv2eVcBBTxsqFA0VbP9W7NNoBJR3vWv/w0ImcckxjqyrXa2
	 14Io+6Zcb+13Q+nhB+DyBHfP3twLcWrvauSrztzRZJrYVQnU00CONkDkoBLfPkE02qyhx
	 q/av65VxfxTY/RLxVe6yBzzcGnBzzlzgIGEyVEwzwD/bx47Ud3DJEw7S8T/xYkgOgBdlS
	 eoeFZCdq0nZcQQA86DtZG4kDunJYZ8rzGFPn6l9L/s/bFgZSSQlylyX+OjTaYxRMiU80A
	 8kb1583rylQHZ5/KC9+NMuggb9x4UR1nMGOiyPyDz72vWkyB9IwkSa6ex4URV/k1zBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LX25Cz4b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 290C5606A31A
	for <kvm@vger.kernel.org>; Sun, 20 Dec 2026 14:59:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LX25Cz4b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A7671F000D9;
	Sun, 20 Dec 2026 14:59:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797778771;
	bh=PIrJMYVBX5zr0i0Ggcdt+wlhCBpqDV6Oz4NkioHYI5g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LX25Cz4bXAB1tXuHN2Jr8Zr/JfZZ3OasVhmMZF+niQc5LiElgUoM6Ko/cWflKHoyq
	 KiC7ymBJgjPiaD7zOkf7C1WKwfeOPb/Lx/1R03JQDEHEqPn0HNsMrGFDfNZTdUabyp
	 8emgn/d4UqoCjAazobk7E5/XtXBts0GbcafL2fbxo2cDrupd172LVoqFwXP9NGfDUC
	 dzrneGR4G2N7QMdYze0N0ES0gaOUlwovjJgHcouflhff8iUlBIUAdW77THVrYj7n1C
	 0Kh7EZTkNmuORUIS/30mCaVE3fZUN+lMl9glAgUxJ8HCOzW4HbhFWxePbSiEoYj03G
	 WnHEpH4SUpHxw==
Message-ID: <sashiko-outbox-280464@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 2/7] RISC-V: KVM: Separate PMU event allocation from
 installation
Reply-To: sashiko-reviews@lists.linux.dev
To: fangyu.yu@linux.alibaba.com
Cc: kvm@vger.kernel.org
In-Reply-To: <20261220144634.46306-3-fangyu.yu@linux.alibaba.com>
References: <20261220144634.46306-1-fangyu.yu@linux.alibaba.com>
 <20261220144634.46306-3-fangyu.yu@linux.alibaba.com>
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
Date: Sun, 20 Dec 2026 14:59:31 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] KVM: riscv: kvm_pmu_alloc_event() binds restored events to
  current task
- [Medium] KVM: riscv: kvm_pmu_create_perf_event() truncates 64-bit
  evtdata on RV32
--

commit 0312b49d06aca51762b536ec3b2ea3e940e3f3e4
Author: Fangyu Yu <fangyu.yu@linux.alibaba.com>

RISC-V: KVM: Separate PMU event allocation from installation

This commit factors out disabled perf event allocation into
kvm_pmu_alloc_event(), passes the counter value explicitly to
kvm_pmu_get_sample_period(), and saves the SBI event data and privilege
filters in struct kvm_pmc so vCPU restore can allocate replacement
events before updating bindings.

> diff --git a/arch/riscv/kvm/vcpu_pmu.c b/arch/riscv/kvm/vcpu_pmu.c
> index 704a67aa58759..174fd062c06b2 100644
> --- a/arch/riscv/kvm/vcpu_pmu.c
> +++ b/arch/riscv/kvm/vcpu_pmu.c

[ ... ]

> @@ -334,33 +334,48 @@ static void kvm_riscv_pmu_overflow(struct perf_even=
t *perf_event,
>  	rpmu->pmu.start(perf_event, PERF_EF_RELOAD);
>  }
> =20
> -static long kvm_pmu_create_perf_event(struct kvm_pmc *pmc, struct perf_e=
vent_attr *attr,
> -				      unsigned long flags, unsigned long eidx,
> -				      unsigned long evtdata)
> +#define PMU_FILTER_FLAGS (SBI_PMU_CFG_FLAG_SET_UINH | SBI_PMU_CFG_FLAG_S=
ET_SINH)
> +
> +static struct perf_event *kvm_pmu_alloc_event(struct kvm_pmc *pmc, unsig=
ned long flags,
> +					      unsigned long eidx, u64 evtdata, u64 value)
> +{
> +	struct perf_event_attr attr =3D {
> +		.type =3D kvm_pmu_get_perf_event_type(eidx),
> +		.size =3D sizeof(attr),
> +		.config =3D kvm_pmu_get_perf_event_config(eidx, evtdata),
> +		.config1 =3D RISCV_PMU_CONFIG1_GUEST_EVENTS,
> +		.pinned =3D true,
> +		.disabled =3D true,
> +		.exclude_host =3D true,
> +		.exclude_hv =3D true,
> +		.exclude_user =3D !!(flags & SBI_PMU_CFG_FLAG_SET_UINH),
> +		.exclude_kernel =3D !!(flags & SBI_PMU_CFG_FLAG_SET_SINH),
> +		.sample_period =3D kvm_pmu_get_sample_period(pmc, value),
> +	};
> +
> +	return perf_event_create_kernel_counter(&attr, -1, current,
> +						kvm_riscv_pmu_overflow, pmc);
> +}

[Severity: Medium]
Can kvm_pmu_alloc_event() bind restored perf events to the wrong task
when vCPU state is restored from a non-vCPU thread?

Passing current to perf_event_create_kernel_counter() attaches the
event to the calling thread's perf context.  If userspace restores PMU
state from a migration or main thread before running KVM_RUN on a
separate vCPU thread, RISC-V KVM has no PMU reload or rebind check on
KVM_RUN, so the restored counters silently fail to count guest
execution and never deliver overflow interrupts.

Deferring perf event creation to a vCPU request processed on KVM_RUN
(similar to arm64's KVM_REQ_RELOAD_PMU) would avoid attaching events to
the restore thread.

> +
> +static long kvm_pmu_create_perf_event(struct kvm_pmc *pmc, unsigned long=
 flags,
> +				      unsigned long eidx, unsigned long evtdata)
>  {
>  	struct perf_event *event;
> =20
>  	kvm_pmu_release_perf_event(pmc);
>  	pmc->started =3D false;
> -	attr->config =3D kvm_pmu_get_perf_event_config(eidx, evtdata);
> -	if (flags & SBI_PMU_CFG_FLAG_CLEAR_VALUE) {
> -		//TODO: Do we really want to clear the value in hardware counter
> +	if (flags & SBI_PMU_CFG_FLAG_CLEAR_VALUE)
>  		pmc->counter_val =3D 0;
> -	}
> =20
> -	/*
> -	 * Set the default sample_period for now. The guest specified value
> -	 * will be updated in the start call.
> -	 */
> -	attr->sample_period =3D kvm_pmu_get_sample_period(pmc);
> -
> -	event =3D perf_event_create_kernel_counter(attr, -1, current, kvm_riscv=
_pmu_overflow, pmc);
> +	event =3D kvm_pmu_alloc_event(pmc, flags, eidx, evtdata, pmc->counter_v=
al);
>  	if (IS_ERR(event)) {
>  		pr_debug("kvm pmu event creation failed for eidx %lx: %ld\n", eidx, PT=
R_ERR(event));
>  		return PTR_ERR(event);
>  	}
> =20
>  	pmc->perf_event =3D event;
> +	pmc->event_data =3D evtdata;

[Severity: Medium]
Should evtdata in kvm_pmu_create_perf_event() be u64 to avoid
truncating 64-bit event data on RV32?

kvm_riscv_vcpu_pmu_ctr_cfg_match(), kvm_pmu_alloc_event(), and the new
pmc->event_data field all use u64, while unsigned long is 32 bits on
CONFIG_32BIT.  As written, bits 63:32 of evtdata are silently dropped
for 48-bit raw and 56-bit raw v2 events before configuring the perf
event and saving pmc->event_data.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220144634.4630=
6-1-fangyu.yu@linux.alibaba.com?part=3D2
