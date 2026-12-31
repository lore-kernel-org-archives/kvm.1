Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798708438;
	b=J2RoOEdjphFyrRg1nN7jmXw4v3gwmns1dmtmNmgWhx7N39DhIUl6jR4fqNxj76wbMeUH
	 mB2H2o0nv0CHm9xVzpPmgoLh9vZmXgGGWelrLU8APPDDkckdTjNysZI8M1GFHDKecHG/+
	 mqBvMbpf3wZbn0cNYts9msoyYUX2QXUf4SitgDfVk0IRethfYkDo1IWlh3XgJR7Z9OKyh
	 mj6PuDM1dc+FYRYr4MEqIOpE9rKJcalQOz5LpeZPeSyM0z9NWH99nTSWurcMD7pffimit
	 2yeEVEDvf/7Y7MFJMWlOa7HDnvhCxT2Iwgt+X2hp1OuocaLMPC+NovYvzcJYTUPY2mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798708438;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jT8Xr53MnHUVXOfrPIn3t/2Qpx1SRa/EtQTG1weizZI=;
	b=JnZF9S0IDk5D2kIcFz8k5fN1fZ06fRr44CziIT/ub/f5/Occ5D1Ckd6AQBQfA0BML/3u
	 435D4S2UezD27/BGet129d0F0a64I+aR2Rmd7Lmm+1xMfdlw0kByEa3zpXZP8s/kgCvQ6
	 4YmaeP2S5jK7xhGUv+OgeM3SOz616sEA5ABZ/9tpFGYwHCDaW+e2wFHGGCmV/mUjHloSo
	 6ojWwfYsGaPWMX/RBjdFPrvzFed/uZe+S9Vw1BENQbTHIMiIA0H9HRnCU0Wn63B8KUvQs
	 0c6mqRC5aqD3kvpvcOlt73PYm2j+JGL+YBNScx3Zei2Trr7q9iwpn6uZFKkaUKPO+8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nTUtjGVE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3617A606A683
	for <kvm@vger.kernel.org>; Thu, 31 Dec 2026 09:13:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nTUtjGVE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC06A1F000DA;
	Thu, 31 Dec 2026 09:13:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798708438;
	bh=jT8Xr53MnHUVXOfrPIn3t/2Qpx1SRa/EtQTG1weizZI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nTUtjGVEZGJ+kZyGHhLZrHImvue4sb2ivg5j7FQN9NS69LzPoMGACg/5E3WMxMKPK
	 F9A/FNqhbsQSls+1sHgE4NG+yNg6LuW7TQSsLIflvWDo6sji+18IOsGuL5UY8wQGjN
	 UACwbedp6/jk0I2606W/Rs+43oiF24Mw99y38sSBV9VG27T3te63X06odG8K++uH5u
	 zsTceuQdfi+eRhRagEmXd3jJ2I/toNcSZpIeFBQt9/1aZg5Wr67FX+3aoe55MhcZ3M
	 pioSo/LzoqDe0FMrsWyOR79dkG1H1kUu8pOhJeD7cxh03Zr89EZF4R774exl4z7ziK
	 nJDe5MAsldxCA==
Message-ID: <sashiko-outbox-293770@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] RISC-V: KVM: Fix overflow reporting in PMU snapshots
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhanpeng Zhang" <zhangzhanpeng.jasper@bytedance.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261231090346.89328-2-zhangzhanpeng.jasper@bytedance.com>
References: <20261231090346.89328-2-zhangzhanpeng.jasper@bytedance.com>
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
Date: Thu, 31 Dec 2026 09:13:57 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] KVM: riscv: stale ctr_overflow_mask bits in
  kvm_riscv_vcpu_pmu_ctr_stop()
--

commit 6e1ad1b72f4ff5799d5643a18f4d179c1c068de7
Author: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>

RISC-V: KVM: Fix overflow reporting in PMU snapshots

This commit updates kvm_riscv_vcpu_pmu_ctr_stop() to clear a counter's
bit in kvpmu->sdata->ctr_overflow_mask using BIT_ULL() when it has not
overflowed, and stops clearing that bit on SBI_PMU_STOP_FLAG_RESET.

> diff --git a/arch/riscv/kvm/vcpu_pmu.c b/arch/riscv/kvm/vcpu_pmu.c
> index ea788619091ad..db4177939d9a9 100644
> --- a/arch/riscv/kvm/vcpu_pmu.c
> +++ b/arch/riscv/kvm/vcpu_pmu.c
> @@ -715,7 +715,9 @@ int kvm_riscv_vcpu_pmu_ctr_stop(struct kvm_vcpu *vcpu=
, unsigned long ctr_base,
>  			 * which indicates the absolute counter index.
>  			 */
>  			if (test_bit(pmc_index, kvpmu->pmc_overflown))
> -				kvpmu->sdata->ctr_overflow_mask |=3D BIT(i);
> +				kvpmu->sdata->ctr_overflow_mask |=3D BIT_ULL(i);
> +			else
> +				kvpmu->sdata->ctr_overflow_mask &=3D ~BIT_ULL(i);
>  			kvpmu->sdata->ctr_values[i] =3D pmc->counter_val;
>  			shmem_needs_update =3D true;
>  		}
> @@ -724,14 +726,6 @@ int kvm_riscv_vcpu_pmu_ctr_stop(struct kvm_vcpu *vcp=
u, unsigned long ctr_base,
>  			pmc->event_idx =3D SBI_PMU_EVENT_IDX_INVALID;
>  			clear_bit(pmc_index, kvpmu->pmc_in_use);
>  			clear_bit(pmc_index, kvpmu->pmc_overflown);
> -			if (snap_flag_set) {
> -				/*
> -				 * Only clear the given counter as the caller is responsible to
> -				 * validate both the overflow mask and configured counters.
> -				 */
> -				kvpmu->sdata->ctr_overflow_mask &=3D ~BIT(i);
> -				shmem_needs_update =3D true;
> -			}
>  		}
>  	}

[Severity: Medium]
Does updating kvpmu->sdata->ctr_overflow_mask in place still leave stale
overflow bits behind across snapshot calls?

The loop only touches bits in ctr_mask with pmc_in_use set and no error.
When riscv_pmu_del() stops an overflowed counter with ctr_mask =3D 1 and
then calls ctr_stop() with SBI_PMU_STOP_FLAG_RESET, the second call hits
SBI_ERR_ALREADY_STOPPED and clears pmc_in_use without updating the mask.

With the reset clear removed, bit 0 stays stuck in ctr_overflow_mask, so
later pmu_sbi_stop_hw_ctrs() calls with ctr_base =3D 0 falsely report
counter 0 as overflowed.

Stale bits also survive across ctr_mask and ctr_base changes: if counter 3
overflows under ctr_base =3D 0 and is later removed, a follow-up snapshot
with only counter 4 active never visits bit 3, and pmu_sbi_stop_hw_ctrs()
reads sdata->ctr_overflow_mask without masking by used_hw_ctrs[].

On RV32, switching ~BIT(i) to ~BIT_ULL(i) also introduces a regression
where bits 32..63 reloaded from guest memory by
kvm_riscv_vcpu_pmu_ctr_start() can never be cleared because
for_each_set_bit() only iterates up to BITS_PER_LONG (32).

Building a fresh u64 overflow mask starting from 0 per snapshot call and
assigning it to kvpmu->sdata->ctr_overflow_mask before
kvm_vcpu_write_guest() would avoid all of these stale bits.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231090346.8932=
8-2-zhangzhanpeng.jasper@bytedance.com?part=3D1
