Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839552;
	b=rXquL6dHL/RC4ycM83nNar3qKLvPLUtDp/ulwxl6HzixAciOaL2QoVll0bYizU5FZPIy
	 YGxXSle+S434s2OpWPi59wJ/z3pDLasxqeP0q0jA/xf4rMO9U6cJAWWA0RIxkRsG16DQ9
	 Mrq9k60VThxuXH3nEiLombCTTRR8gFLO8AxZ4tboBpVYzBSrjaxjThaJ5HPmagP4vXMuE
	 6fKoQixg7EcdbJdPsPRfzytfckVvDMll5hoi/i1uqXACknbF0OoPHPR52NDx3WNqh+In3
	 L9zMLtCh5HOGnvEYxOmQUuoO3YeTJtPRxSZpv9ng5JUFVtS/6JRlE81LcAdIFcKfmJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839552;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=H923guMU11xO5OixcyUhRAFMxIcgos5Ua7Fph00XAkE=;
	b=O17O0pT678ZrbD4eJWTgiW5I/zWA5ZujueSAomAwXH4fgOazLExvZs/vPF/vypzUz8uV
	 PYXP8BeGQbm8Ca1AwLiR7oZl3ArhQoTQCaW1Xp5yfxuG2hjrjQQCfZGqcRPcr5ULsoTBx
	 HhspcGuucMjV/bTPFQMBFIPy6loDyDVA5pZyYeqfSqthisgTnHNxNNw9aTseYOrBrE9ob
	 YAMbE6XxnedWqRpORh1+KZrwOBzP5iaxCenjJwPwhC6S+VmQ3oZlL0uhEC7N3SqjHKpcU
	 NGV1KcukYTPhmgPh8kG7smPsrdUgGJdhIdlxzY0Jq3ypSxyAsh8XIJVXCNzJs6UA9hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z1chV+av;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A5DD60A262B
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 07:52:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z1chV+av
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D529F1F000DB;
	Mon, 21 Dec 2026 07:52:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797839552;
	bh=H923guMU11xO5OixcyUhRAFMxIcgos5Ua7Fph00XAkE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Z1chV+avlU9OWqfOCtliFpCYdOY9weJmBI5R1EJLRUhBDXeS+vPtdh86vP93l6K0D
	 wi5Vwj1C+mRtcnHOp5MVXTJVwkShDwkrMFBtdWqrTDWidqruuzF0qjholiIHT9T8Km
	 fbb+KnL8ithknrNgeqjqQAmWZMxwLMycLm1DdeGNWbre3e/4HTtXcoZKQk1XIyRiqD
	 ZZ+7xa0MYscRvCiCDioyMgT+SlXtiGo8cgPHxuB0cAJ29/TaWDdOZ3EDcrdv3MRYzp
	 0unTFzbrLZuuodN/nO19sZyKzeSUuu0UXcUfbuhgP4Xo1nWiFLiYb8BsD1Y2Lmmy0A
	 veTC+wtfuXXMw==
Message-ID: <sashiko-outbox-281137@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 06/10] KVM: riscv: Enable in-kernel AIA for PVM
 backend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruoqing He" <ruoqing.he@lingcage.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261221073308.3706469-7-ruoqing.he@lingcage.com>
References: <20261221073308.3706469-1-ruoqing.he@lingcage.com>
 <20261221073308.3706469-7-ruoqing.he@lingcage.com>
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
Date: Mon, 21 Dec 2026 07:52:31 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] KVM: riscv: default SSAIA advertises CSRs that trap without
  in-kernel AIA
- [High] KVM: riscv: lost wakeup in kvm_pvm_vcpu_set_interrupt() on
  blocking vCPU
- [Medium] KVM: riscv: unlocked imsic->swfile reset and stale IRQ_VS_EXT
  in pvm_handle_sbi()
- [Medium] KVM: riscv: ONE_REG iprio1/iprio2 writes ignored by PVM AIA
  emulation
- [Medium] KVM: riscv: 9-bit ISELECT_MASK truncates and aliases PVM
  siselect/sireg
- [Medium] kvm/riscv: pvm_emulate_priv_insn() drops zero-value
  CSRRS/CSRRC AIA writes
- [Medium] kvm/riscv: SBI HSM hart_start leaves stale IRQ_VS_EXT in
  irqs_pending
- [Low] KVM: riscv: unlocked plain read of v->v_sip races in
  pvm_aia_vcsr_rmw()
- [Low] KVM: riscv: pvm_aia_vcsr_rmw() encodes invalid stopi.IPRIO 0 for
  SEI
--

commit 69800e7b8c1c03e6b4f70c6cbd7010851e7f21ef
Author: Ruoqing He <ruoqing.he@lingcage.com>

KVM: riscv: Enable in-kernel AIA for PVM backend

This commit registers the shared in-kernel AIA device in software-only
emulation mode for the PVM backend and allows AUTO mode to fall back to
EMUL when no HGEIs are present. It also adds S-mode AIA CSR emulation for
PVM guests.

> diff --git a/arch/riscv/kvm/aia.c b/arch/riscv/kvm/aia.c
> index 82d4c66635eac..08ebbfd3a5b08 100644
> --- a/arch/riscv/kvm/aia.c
> +++ b/arch/riscv/kvm/aia.c

[ ... ]

> @@ -781,4 +782,31 @@ void kvm_riscv_aia_exit(void)
>  }
>  EXPORT_SYMBOL_GPL(kvm_riscv_aia_exit);
> =20
> +int kvm_riscv_aia_pvm_register(void)
> +{
> +	int rc;
> +
> +	/* Pure software AIA (EMUL mode): no HGEI hardware files on PVM hosts */
> +	atomic_set(&kvm_riscv_aia_nr_hgei, 0);
> +	kvm_riscv_aia_max_ids =3D IMSIC_MAX_ID;
> +
> +	rc =3D kvm_register_device_ops(&kvm_riscv_aia_device_ops,
> +				     KVM_DEV_TYPE_RISCV_AIA);

[Severity: High]
Can registering the in-kernel AIA device expose a lost wakeup in
kvm_pvm_vcpu_set_interrupt() when an irqfd interrupt fires on a blocking
vCPU?

While a vCPU blocks in kvm_vcpu_block() after WFI, kvm_running_vcpu still
points to that vCPU until schedule() calls kvm_sched_out(). If a host
interrupt on the same CPU delivers an MSI or wired IRQ via irqfd_wakeup() ->
kvm_arch_set_irq_inatomic() -> kvm_pvm_vcpu_set_interrupt() after
kvm_vcpu_check_block() returns 0, the kvm_get_running_vcpu() !=3D vcpu check
in kvm_pvm_vcpu_set_interrupt() skips kvm_vcpu_kick() and therefore skips
kvm_vcpu_wake_up():

kvm_vcpu_block()
  set_current_state(TASK_INTERRUPTIBLE)
  kvm_vcpu_check_block(vcpu) =3D=3D 0
  <hardirq>
    irqfd_wakeup()
      ...
        kvm_pvm_vcpu_set_interrupt(vcpu, IRQ_VS_EXT)
          kvm_get_running_vcpu() =3D=3D vcpu  <-- skips kvm_vcpu_kick()
  schedule()  <-- sleeps with IRQ_VS_EXT pending

The vCPU then remains asleep despite the pending external interrupt until
an unrelated event wakes it. Calling kvm_vcpu_wake_up() unconditionally or
gating kvm_vcpu_kick() on READ_ONCE(vcpu->mode) !=3D IN_GUEST_MODE avoids
this.

> +	if (rc)
> +		return rc;
> +	static_branch_enable(&kvm_riscv_aia_available);

[Severity: Medium]
Does enabling kvm_riscv_aia_available expose an unlocked reset of
imsic->swfile in pvm_handle_sbi() during SBI HSM hart_start?

pvm_handle_sbi() calls kvm_riscv_vcpu_aia_reset(target) while holding only
tv->sip_lock, without target->mutex, imsic->vsfile_lock, or
imsic->swfile_extirq_lock. That runs a non-atomic memset(imsic->swfile, 0,
...) in kvm_riscv_vcpu_aia_imsic_reset() concurrently with incoming MSI or
APLIC injection:

CPU0                                CPU1
pvm_handle_sbi() (HSM hart_start)
  lock(&tv->sip_lock)
  kvm_riscv_vcpu_aia_reset(target)
                                    kvm_riscv_vcpu_aia_imsic_inject()
                                      lock(&imsic->vsfile_lock)
                                      set pending bit in swfile
                                      imsic_swfile_extirq_update()
                                        lock(&imsic->swfile_extirq_lock)
                                        set IRQ_VS_EXT in irqs_pending
                                        pvm_vcpu_refresh_sip(tv)
                                          lock(&tv->sip_lock) (waits)
    memset(imsic->swfile, 0, ...)   <-- races with swfile update
  __pvm_vcpu_refresh_sip(tv)
  unlock(&tv->sip_lock)

This can corrupt virtual IMSIC state or leave IRQ_VS_EXT pending after
swfile is zeroed. Because imsic_swfile_extirq_update() nests
imsic->swfile_extirq_lock outside tv->sip_lock, the reset needs to be
synchronized outside tv->sip_lock.

> diff --git a/arch/riscv/kvm/pvm/aia_pvm.c b/arch/riscv/kvm/pvm/aia_pvm.c
> new file mode 100644
> index 0000000000000..8adac8167ec06
> --- /dev/null
> +++ b/arch/riscv/kvm/pvm/aia_pvm.c

[ ... ]

> +	/*
> +	 * Major interrupt priority array iprio0..iprio15: default priorities (=
read-only 0).
> +	 * On RV64, odd iprio indices are reserved and must raise #ILL.
> +	 */
> +	if (isel >=3D ISELECT_IPRIO0 && isel <=3D ISELECT_IPRIO15) {
> +#ifndef CONFIG_32BIT
> +		if (isel & 1)
> +			return -EINVAL;
> +#endif
> +		*old =3D 0;
> +		return 0;
> +	}

[Severity: Medium]
Should iprio0..iprio15 handling here stay consistent with the
KVM_REG_RISCV_CSR_AIA_REG(iprio1/iprio2) ONE_REG registers?

Once v->ssaia is enabled, kvm_pvm_vcpu_ioctl() advertises iprio1 and iprio2
in KVM_GET_REG_LIST and KVM_SET_ONE_REG stores arbitrary values into
guest_csr.hviprio1 and hviprio2 via kvm_riscv_vcpu_aia_set_csr(). Because
pvm_aia_sireg_rmw() hardcodes reads to 0 and discards writes, and
PVM_CSR_STOPI ignores hviprio1 and hviprio2, state saved or restored via
ONE_REG silently diverges from guest behavior. Either back iprio0..15 and
stopi priority arbitration with guest_csr.hviprio1/2, or enforce
read-only-zero semantics in kvm_pvm_aia_set_csr() and get_csr().

[ ... ]

> +bool pvm_aia_vcsr_rmw(struct vcpu_pvm *v, int csr, unsigned long *old,
> +		      unsigned long new_val, unsigned long wr_mask)
> +{
> +	unsigned long pending;
> +
> +	if (!v->ssaia || !kvm_pvm_aia_initialized(v->vcpu.kvm))
> +		return false;

[Severity: High]
Does gating all Ssaia CSRs on kvm_pvm_aia_initialized() break guests running
without an in-kernel AIA device?

pvm_init() now calls kvm_riscv_aia_pvm_register(), enabling
kvm_riscv_aia_available globally. As a result, pvm_vcpu_init_pvm() sets
v->ssaia and advertises SSAIA by default on every new PVM vCPU even when no
in-kernel AIA device is created or initialized, contradicting
Documentation/virt/kvm/riscv/pvm-spec.rst. When a Linux guest boots with
SSAIA advertised and no in-kernel AIA, riscv_intc_init_common() registers
riscv_intc_aia_irq(), which reads stopi on the first interrupt and takes an
illegal instruction trap here.

Either gate only IMSIC and stopei operations on kvm_pvm_aia_initialized(),
or avoid advertising SSAIA by default until in-kernel AIA is initialized.

> +	*old =3D 0;
> +	switch (csr) {
> +	/* PVM guests have no VS-mode; guest_csr.vsiselect stores S-mode sisele=
ct. */
> +	case PVM_CSR_SISELECT:
> +		*old =3D v->vcpu.arch.aia_context.guest_csr.vsiselect & ISELECT_MASK;
> +		if (wr_mask)
> +			v->vcpu.arch.aia_context.guest_csr.vsiselect =3D
> +				((*old & ~wr_mask) | (new_val & wr_mask)) & ISELECT_MASK;
> +		return true;

[Severity: Medium]
Does masking vsiselect with ISELECT_MASK truncate siselect to 9 bits and
alias unimplemented selectors onto live IMSIC and iprio registers?

ISELECT_MASK in arch/riscv/include/asm/csr.h is GENMASK(8, 0) (0x1ff),
whereas AIA v1.0 requires siselect to hold at least all 12-bit values
0x000..0xfff without aliasing. Because both PVM_CSR_SISELECT and
pvm_aia_sireg_rmw() mask with ISELECT_MASK, writing a reserved selector >=3D
0x200 (or restoring one via KVM_SET_ONE_REG) wraps on readback and aliases
sireg accesses such as 0x270 onto 0x70 (IMSIC_EIDELIVERY) instead of
injecting an illegal instruction trap.

> +	case PVM_CSR_SIREG:
> +		return pvm_aia_sireg_rmw(v, old, new_val, wr_mask) =3D=3D 0;
> +	case PVM_CSR_STOPEI:
> +		return pvm_aia_topei_rmw(v, old, wr_mask) =3D=3D 0;
> +	case PVM_CSR_STOPI:
> +		if (wr_mask)
> +			return false; /* read-only CSR */
> +		pvm_vcpu_refresh_sip(v);
> +		pending =3D v->v_sip & v->v_sie;

[Severity: Low]
Is the unlocked plain read of v->v_sip here a data race with concurrent
writers?

pvm_vcpu_refresh_sip() drops v->sip_lock before v->v_sip is read, while
__pvm_vcpu_refresh_sip() on other CPUs writes v->v_sip with a plain store
under v->sip_lock during timer, IPI, and MSI delivery. Returning the
refreshed sip value from pvm_vcpu_refresh_sip() or using
READ_ONCE()/WRITE_ONCE() avoids the KCSAN data race.

> +		/*
> +		 * AIA default priority order at S-mode: SEI(9) > SSI(1) > STI(5).
> +		 * With iprio[i]=3D=3D0, stopi.IPRIO is 0 for SEI and 255 for lower-pr=
iority IIDs.
> +		 */
> +		if (pending & (1UL << IRQ_S_EXT))
> +			*old =3D ((unsigned long)IRQ_S_EXT << TOPEI_ID_SHIFT) | 0UL;
> +		else if (pending & (1UL << IRQ_S_SOFT))
> +			*old =3D ((unsigned long)IRQ_S_SOFT << TOPEI_ID_SHIFT) | 255UL;
> +		else if (pending & (1UL << IRQ_S_TIMER))
> +			*old =3D ((unsigned long)IRQ_S_TIMER << TOPEI_ID_SHIFT) | 255UL;

[Severity: Low]
Should stopi.IPRIO for IRQ_S_EXT be 1 rather than 0?

Under RISC-V AIA v1.0, IPRIO 0 in a non-zero stopi is reserved for
interrupts with higher default priority than supervisor external interrupts;
when iprio0..15 are read-only zero, stopi.IPRIO is 1 for every non-zero
stopi (matching aia_hvictl_value() in arch/riscv/kvm/aia.c), and under full
priority rules SEI priority is clamped to 1..255. Also, shifting by
TOPI_IID_SHIFT rather than TOPEI_ID_SHIFT would match the stopi CSR layout.

> diff --git a/arch/riscv/kvm/pvm/pvm.c b/arch/riscv/kvm/pvm/pvm.c
> index 7a174bbbb6f73..ec10128e263a7 100644
> --- a/arch/riscv/kvm/pvm/pvm.c
> +++ b/arch/riscv/kvm/pvm/pvm.c
> @@ -447,6 +447,30 @@ static bool pvm_emulate_priv_insn(struct vcpu_pvm *v=
, u32 insn)
>  		bool write =3D true;
> =20
>  		src =3D (funct3 & 4) ? (unsigned long)rs1 : tf_get(tf, rs1);
> +		if (pvm_aia_is_csr(csr)) {
> +			unsigned long wr_mask;
> +			/* Single atomic RMW against the software IMSIC state */
> +			switch (funct3 & 3) {
> +			case 1:
> +				wr_mask =3D -1UL;
> +				new_val =3D src;
> +				break;
> +			case 2:
> +				wr_mask =3D (rs1 =3D=3D 0) ? 0 : src;
> +				new_val =3D -1UL;
> +				break;
> +			default:
> +				wr_mask =3D (rs1 =3D=3D 0) ? 0 : src;
> +				new_val =3D 0;
> +				break;
> +			}
> +			if (!pvm_aia_vcsr_rmw(v, csr, &old, new_val, wr_mask))
> +				return false;
> +			tf_set(tf, rd, old);
> +			tf->sepc +=3D 4;
> +			return true;
> +		}

[Severity: Medium]
Does collapsing the write indicator into wr_mask drop side effects for
CSRRS and CSRRC when rs1 !=3D 0 and x[rs1] =3D=3D 0?

Under Zicsr, CSRRS and CSRRC still attempt a CSR write whenever the rs1
field is non-zero, even if the register value is 0. Here wr_mask evaluates
to 0 in that case, so pvm_aia_topei_rmw() skips clearing the top pending
interrupt on stopei, and PVM_CSR_STOPI succeeds instead of raising an
illegal instruction trap on the read-only CSR. Passing a separate write
flag to pvm_aia_vcsr_rmw(), matching the non-AIA path below, avoids
conflating rs1 =3D=3D 0 with src =3D=3D 0.

[ ... ]

> @@ -2118,11 +2142,17 @@ static int __init pvm_init(void)
>  	r =3D kvm_riscv_backend_register(&kvm_riscv_pvm_ops);
>  	if (r)
>  		return r;
> -	r =3D kvm_init(sizeof(struct vcpu_pvm), __alignof__(struct vcpu_pvm), T=
HIS_MODULE);
> +	r =3D kvm_riscv_aia_pvm_register();

[Severity: Medium]
Can SBI HSM hart_start now leave stale IRQ_VS_EXT asserted in
target->arch.irqs_pending after resetting the IMSIC?

pvm_handle_sbi() calls kvm_riscv_vcpu_aia_reset(target) (which zeroes
imsic->swfile without clearing irqs_pending) and then calls
__pvm_vcpu_refresh_sip(tv) without clearing target->arch.irqs_pending,
unlike kvm_riscv_reset_vcpu() on the H-extension path. If an external
interrupt was pending before hart_stop, __pvm_vcpu_refresh_sip() re-asserts
SEIP in tv->v_sip while the IMSIC software file is empty, causing spurious
external interrupts on the restarted hart until a later IMSIC write updates
it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221073308.3706=
469-1-ruoqing.he@lingcage.com?part=3D6
