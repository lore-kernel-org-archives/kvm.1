Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798811936;
	b=F8F9Y/fBAfiSwy71T5t0/uPF5Jt/3nLsu+INWvrceIt7q9GOw9GwdSLDZVzvJEsnlP9f
	 DZX5OQDA+l5xDkiRzuDa2jag0R9bRuoD/vPCmjBZuP3oru0Z+ClWu0/sY8Y9aW7QXizNX
	 jl+WuahXvMFZ23lVeuXiLOumWTnblp5NRNhiCwVeO7/IJD0vd88/qMNAPVAf3gLEGYSUl
	 4ESFwQut4UTOJQASlfD3+d07h5tKN8O1q7gFCFGHF8PtrAXaLXvAWSmjBa6H+N6K42HJk
	 u8iMWpVZYvzHEKxTiMn8UC6W4TA5+i1AcoNivVCFSG1jWY8RqP2ZE5Oh4Q5Fy1qXAdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798811936;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fcuktFeXaMUmAU4JeYgP1Xh90i12jzXtt8gMiSyWwS4=;
	b=ZcXMg32Ssr1jH7eQ0Zfuj333cxhBI83y5+6DlQoXUk4HAFP6ootURB2plY8qMT+krIR0
	 gJub2JizLMTzlCoWu108thB9YDrzBnCIDuP1C6pe48gYJaN91Fe1OzEyPUihnngcidlyk
	 D6X0KPMh/lLxCN9dDuZJqt0xVe4JaafZ4OSsTNaWTQG3W5mPC7Xx7RLVDegYjbPfMDpYG
	 AaKR6wXPPCdyfk4tc+vhF4aFQ4Cu1JS3hnkDBlxI9Ujy/19R94Drgu42B1P0/lF17t+O5
	 9jgnKTkaGpi9Ykn0WjglaKpe8E/UQ1xc4CokKMhgmDGE82tXprMCE9JDYdDMygd4aZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n9pjNDeM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91366606A31F
	for <kvm@vger.kernel.org>; Fri,  1 Jan 2027 13:58:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n9pjNDeM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C37341F000C4;
	Fri,  1 Jan 2027 13:58:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798811936;
	bh=fcuktFeXaMUmAU4JeYgP1Xh90i12jzXtt8gMiSyWwS4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n9pjNDeMz61W5527bS5qCvlyeYq0zs1Ky5WZV7lBPIawDvducQMZ8XTv9y9RiMJlA
	 4k1Dk3vPMP86L7quR9DcWtMEnQq1A1REYKrYOE0JgT85SQ0HWtTQNNJB+PH1/MC20d
	 UCplKQ70s/DzrGbX+7ng2u6RuVj3uQ1AYH434OK76dV7m2Fglk1Xhn/TE9hkHzW+Wk
	 vH3gzNfIIUBVYtmLf+H6yPq11ixeSv9yMpXGrYUFp47DlQB79uea4Zl5iBQKG182c7
	 bXDivco7V82POij2hz32usTL43hR8Z5REpK2md/IvcapfohnEaAMzN6QR9gb+Ydi6S
	 ZJLHL8UNQsiog==
Message-ID: <sashiko-outbox-294741@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 4/4] KVM: PPC: Book3S HV: Refcount VPA L2 latency
 counter enablement
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gautam Menghani" <gautam@linux.ibm.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20270101131508.215467-5-gautam@linux.ibm.com>
References: <20270101131508.215467-1-gautam@linux.ibm.com>
 <20270101131508.215467-5-gautam@linux.ibm.com>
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
Date: Fri, 01 Jan 2027 13:58:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] KVM: PPC: l2_counters_ctrl refcnt imbalance across DLPAR CPU
  hotplug
--

commit c583fe0890814e20d582a7572b70b12e797241f2
Author: Gautam Menghani <gautam@linux.ibm.com>

KVM: PPC: Book3S HV: Refcount VPA L2 latency counter enablement

This commit adds per-CPU reference counting under a per-CPU raw spinlock to
kvmhv_set_l2_counters_status(), so lppaca_of(cpu).l2_counters_enable is only
toggled on 0 <-> 1 transitions.

> diff --git a/arch/powerpc/kvm/book3s_hv.c b/arch/powerpc/kvm/book3s_hv.c
> index 42848ddefb569..fbda3434b3cd1 100644
> --- a/arch/powerpc/kvm/book3s_hv.c
> +++ b/arch/powerpc/kvm/book3s_hv.c
> @@ -4143,20 +4143,39 @@ static DEFINE_PER_CPU(u64, l1_to_l2_cs);
[ ... ]
>  void kvmhv_set_l2_counters_status(int cpu, bool status)
>  {
> +	struct l2_counters_ctrl *ctrl;
> +	unsigned long flags;
> +
>  	if (!firmware_has_feature(FW_FEATURE_LPAR))
>  		return;
> -	if (status)
> -		lppaca_of(cpu).l2_counters_enable =3D 1;
> -	else
> -		lppaca_of(cpu).l2_counters_enable =3D 0;
> +
> +	ctrl =3D per_cpu_ptr(&l2_counters_ctrl, cpu);
> +	raw_spin_lock_irqsave(&ctrl->lock, flags);
> +	if (status) {
> +		if (ctrl->refcnt++ =3D=3D 0)
> +			WRITE_ONCE(lppaca_of(cpu).l2_counters_enable, 1);
> +	} else {
> +		if (ctrl->refcnt > 0 && --ctrl->refcnt =3D=3D 0)
> +			WRITE_ONCE(lppaca_of(cpu).l2_counters_enable, 0);
> +	}
> +	raw_spin_unlock_irqrestore(&ctrl->lock, flags);
>  }

[Severity: Medium]
Can DLPAR CPU hotplug leave ctrl->refcnt imbalanced now that
kvmhv_set_l2_counters_status() requires paired enable and disable calls per
CPU?

kvmhv_counters_tracepoint_regfunc() and kvmhv_counters_tracepoint_unregfunc=
()
still iterate for_each_present_cpu(cpu) without CPU hotplug exclusion, while
pseries_add_processor() and pseries_remove_processor() mutate
cpu_present_mask on pSeries LPARs.

If a CPU is hot-added while the kvmppc_vcpu_stats tracepoint is enabled and
vpa_pmu_add() takes a reference on that CPU, unregistering the tracepoint
visits the newly present CPU and decrements ctrl->refcnt to 0, prematurely
clearing lppaca_of(cpu).l2_counters_enable while vpa-pmu is still active.

Conversely, if a CPU is hot-removed while the tracepoint is enabled,
kvmhv_counters_tracepoint_unregfunc() skips it and leaks ctrl->refcnt,
leaving l2_counters_enable stuck at 1 across re-addition since vpa_init()
does not clear it.

Since smp_setup_pacas() allocates lppaca_ptr for every possible CPU at boot,
using for_each_possible_cpu(cpu) in both tracepoint callbacks would keep
per-CPU refcounts paired across hotplug.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101131508.2154=
67-1-gautam@linux.ibm.com?part=3D4
