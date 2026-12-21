Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839988;
	b=yso1VaX07H6LW8Am5wEo6/yqqX4Y2FuVHi4X7s/q15/SO2iQnZgsGSRQILxhet0jnVUA
	 5qIOIiMZ0b/b6SFaIoviqMguZGX4fYW2mWco40QqHSAOsatOOq0/poaRpUyQOxIEOH3bk
	 uBo1ptEfgIGXsXrKnfzkhrkI+0yUDDtnfCvGfM+axHCEKPpPAPLOFut7idBMAgI8Vaktb
	 ig4bafkI8uVYXHu9DQvlQ0bA+dpGqz7XdO/qVbFt8G5zY3rlx1sEp5bjyaFDY95kAmCPs
	 NnzwquaUlbUvLV5r6CoHBVH4whuPV8bX9m/Ejae2RxoHJuiO/n46L7mbJmRwy92brbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839988;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Z05QMm/KdSlBrAPtEZRdJlMAKLU/r7O4ToP+uA5qrxY=;
	b=VNqe2ICrfiToAkNl3M3l+f4Cc2S1YCrVwIn7TqHvnZZNY2vktHnbXRlLoiteR9OiEZ5E
	 pS3l6Bh80MjheMvqp1dCu6li6/6YY2iRlrSUunuZdCmGzFhIVSdaMxi99sAetygHMmZrP
	 vQve2NNH0QxB2UQ8q/CKhKxI/4nANiukqNckjrDLbActbUhPW64y21XSN8SsfGExura5g
	 YLz2Obw0tiV1ihL4KzSRoN6H7Xt0OVKBsnoiPTaFVMLLBV+aIxrcoCiCrYTQschyauPei
	 ysrhv7VhjfhVItp0GSrgQG5L0bplzfQtt7hevYZEyiyHY7/EhbE6d6BUVvQ/637bVEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jMxhrFlL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7343F606A31A
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 07:59:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jMxhrFlL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 341E11F000DA;
	Mon, 21 Dec 2026 07:59:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797839988;
	bh=Z05QMm/KdSlBrAPtEZRdJlMAKLU/r7O4ToP+uA5qrxY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jMxhrFlL40nTt35bBabWk+sPbNfYMYVQehnl/hX0kSxBQH6w0j6nzvv7KZWfXuiZl
	 RV/D2XYnZuo1QdOfIaMMGREq9UZaplXe+/pU9wT7Mjhem48WdbVG16Mq+w+xjPzKrL
	 C0TQuaxxC91oNLltSU6xoEzfX1L7bG1W4LW4MUELgOXcdwo737Jxk9Tkd3pPR20GqY
	 W8dBJGNoZmz+UexVdjD65FVARpYmPQBwcalbNFWhBwmwMMMnKNaeVqhA5cYk9YQgRs
	 ZmhBgD5XdBxlJKm882G9KXOkIMdzjcoHAvZLVudSUOYcbcPLF8p4SIOhCv5CbcSWdx
	 ogoddE/M7U09Q==
Message-ID: <sashiko-outbox-281163@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 06/10] KVM: riscv: Enable in-kernel AIA for PVM
 backend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruoqing He" <ruoqing.he@lingcage.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261221073645.3768556-7-ruoqing.he@lingcage.com>
References: <20261221073645.3768556-1-ruoqing.he@lingcage.com>
 <20261221073645.3768556-7-ruoqing.he@lingcage.com>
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
Date: Mon, 21 Dec 2026 07:59:47 +0000

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] KVM: riscv: pvm_aia_vcsr_rmw() rejects Ssaia CSRs without
  in-kernel AIA
- [Medium] KVM: riscv: PVM ONE_REG iprio1/iprio2 ignored by aia_pvm.c
  emulation
- [Medium] KVM: riscv: CSRRS/CSRRC with zero value drops write intent on
  AIA CSRs
- [Medium] KVM: riscv: 9-bit ISELECT_MASK truncates and aliases siselect
  in PVM
- [Medium] KVM: riscv: pvm_handle_sbi() leaves stale IRQ_VS_EXT in
  irqs_pending on reset
- [Medium] KVM: riscv: pvm_handle_sbi() races AIA reset against IMSIC
  and ONE_REG
- [Medium] KVM: riscv: kvm_pvm_vcpu_set_interrupt() skips wakeup on
  same-CPU irqfd
- [Low] KVM: riscv: double atomic_read TOCTOU in aia_config() AUTO mode
  fallback
- [Low] KVM: riscv: pvm_aia_vcsr_rmw() encodes invalid stopi.IPRIO
  values
- [Low] KVM: riscv: unlocked plain read of v_sip in pvm_aia_vcsr_rmw()
--

commit dffb19cf6f87574673693f0a4cc10a58c6a6a205
Author: Ruoqing He <ruoqing.he@lingcage.com>

KVM: riscv: Enable in-kernel AIA for PVM backend

This commit registers the shared in-kernel AIA device in emulated mode
for the RISC-V PVM backend, allows AIA AUTO mode to fall back to EMUL
when no guest external interrupt files exist, and adds S-mode AIA CSR
emulation for PVM guests.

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
> +	if (rc)
> +		return rc;
> +	static_branch_enable(&kvm_riscv_aia_available);
> +	static_branch_enable(&kvm_riscv_aia_sw_only);
> +	return 0;
> +}

[Severity: Medium]
Can enabling kvm_riscv_aia_available here leave stale IRQ_VS_EXT asserted
after an SBI HSM hart_start resets a secondary PVM vCPU?

Once kvm_riscv_aia_available is enabled, kvm_riscv_vcpu_aia_reset(target)
in pvm_handle_sbi() runs kvm_riscv_vcpu_aia_imsic_reset(), which zeroes
imsic->swfile without clearing target->arch.irqs_pending.  Unlike
kvm_riscv_reset_vcpu() on the H-extension backend, pvm_handle_sbi() never
clears target->arch.irqs_pending before calling __pvm_vcpu_refresh_sip(),
so virtual sip.SEIP stays stuck set with an empty IMSIC and triggers
spurious external interrupts once the restarted hart enables interrupts.

[Severity: Medium]
Does activating kvm_riscv_vcpu_aia_reset(target) in pvm_handle_sbi() also
race with concurrent MSI injection and ONE_REG CSR accesses?

pvm_handle_sbi() calls kvm_riscv_vcpu_aia_reset(target) while holding only
tv->sip_lock, without target->mutex, imsic->vsfile_lock, or
imsic->swfile_extirq_lock:

CPU0                              CPU1
pvm_handle_sbi()
  lock(&tv->sip_lock)
  kvm_riscv_vcpu_aia_reset()
    memset(guest_csr, 0, ...)
                                  kvm_riscv_vcpu_aia_imsic_inject()
                                    lock(&imsic->vsfile_lock)
                                    set_bit(..., eix->eip)
                                    unlock(&imsic->vsfile_lock)
    memset(imsic->swfile, 0, ...)   <-- races with set_bit / swfile read
                                    imsic_swfile_extirq_update()

Non-atomic memset() of guest_csr and imsic->swfile can tear IMSIC/CSR
state, lose newly injected MSIs, or desynchronize IRQ_VS_EXT from swfile.
Also, holding tv->sip_lock across the reset prevents calling
imsic_swfile_extirq_update(), which takes imsic->swfile_extirq_lock before
pvm_vcpu_refresh_sip() acquires tv->sip_lock.

> diff --git a/arch/riscv/kvm/aia_device.c b/arch/riscv/kvm/aia_device.c
> index 5e88fb9ae5e9c..f67b79b4c236b 100644
> --- a/arch/riscv/kvm/aia_device.c
> +++ b/arch/riscv/kvm/aia_device.c
[ ... ]
> @@ -65,8 +65,14 @@ static int aia_config(struct kvm *kvm, unsigned long t=
ype,
>  			switch (*nr) {
>  			case KVM_DEV_RISCV_AIA_MODE_EMUL:
>  				break;
> -			case KVM_DEV_RISCV_AIA_MODE_HWACCEL:
>  			case KVM_DEV_RISCV_AIA_MODE_AUTO:
> +				/* Fall back to EMUL if no guest external interrupts exist */
> +				if (!atomic_read(&kvm_riscv_aia_nr_hgei)) {
> +					*nr =3D KVM_DEV_RISCV_AIA_MODE_EMUL;
> +					break;
> +				}
> +				fallthrough;
> +			case KVM_DEV_RISCV_AIA_MODE_HWACCEL:
>  				/*
>  				 * HW Acceleration and Auto modes only
>  				 * supported on host with non-zero guest

[Severity: Low]
Can falling through from KVM_DEV_RISCV_AIA_MODE_AUTO into
KVM_DEV_RISCV_AIA_MODE_HWACCEL cause AUTO mode to fail with -EINVAL
instead of falling back to EMUL?

kvm_riscv_aia_enable() concurrently lowers kvm_riscv_aia_nr_hgei during
CPU online without holding kvm->lock.  If it drops to 0 between the two
atomic_read(&kvm_riscv_aia_nr_hgei) calls, the HWACCEL check returns
-EINVAL.  Breaking directly after the check in the AUTO case avoids the
second read and the race.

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
Does hardcoding iprio0..15 to read-only zero leave PVM ONE_REG state out
of sync with guest-visible AIA behavior?

Once v->ssaia is enabled, kvm_pvm_vcpu_ioctl() advertises
KVM_REG_RISCV_CSR_AIA_REG(iprio1) and iprio2, and
kvm_riscv_vcpu_aia_set_csr()/get_csr() accept and read back arbitrary
non-zero values in guest_csr.hviprio1/hviprio2.  Because
pvm_aia_sireg_rmw() and PVM_CSR_STOPI ignore those fields, userspace state
restore or live migration with non-zero priorities silently succeeds while
the guest still sees zeroes and default priorities.  Either reject/zero
iprio1/iprio2 in ONE_REG on PVM or back iprio0..15 and stopi with
guest_csr.hviprio1/hviprio2.

[ ... ]

> +bool pvm_aia_vcsr_rmw(struct vcpu_pvm *v, int csr, unsigned long *old,
> +		      unsigned long new_val, unsigned long wr_mask)
> +{
> +	unsigned long pending;
> +
> +	if (!v->ssaia || !kvm_pvm_aia_initialized(v->vcpu.kvm))
> +		return false;

[Severity: High]
Will rejecting all AIA CSRs when !kvm_pvm_aia_initialized(v->vcpu.kvm)
crash PVM Linux guests booted without an in-kernel AIA device?

pvm_vcpu_init_pvm() sets v->ssaia =3D kvm_riscv_aia_available() and
advertises RISCV_ISA_EXT_SSAIA by default on every PVM vCPU.  When a VMM
boots a guest with a userspace PLIC and no KVM_DEV_TYPE_RISCV_AIA device,
Linux's riscv_intc_init_common() sees Ssaia and installs
riscv_intc_aia_irq(), which reads CSR_TOPI on every interrupt, hitting an
illegal instruction trap here.  Only stopei and IMSIC indirect registers
depend on an initialized IMSIC; siselect, stopi, and iprio0..15 belong to
Ssaia regardless.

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
alias out-of-range selectors onto live AIA registers?

ISELECT_MASK in arch/riscv/include/asm/csr.h is GENMASK(8, 0) (0x1ff),
whereas AIA v1.0 requires siselect to hold at least 0x000..0xfff.  Because
both PVM_CSR_SISELECT and pvm_aia_sireg_rmw() mask with ISELECT_MASK, a
selector such as 0x270 silently aliases onto 0x70 (IMSIC_EIDELIVERY) and
mutates live IMSIC state instead of raising an illegal instruction trap.

[ ... ]

> +	case PVM_CSR_STOPI:
> +		if (wr_mask)
> +			return false; /* read-only CSR */
> +		pvm_vcpu_refresh_sip(v);
> +		pending =3D v->v_sip & v->v_sie;

[Severity: Low]
Is this unlocked read of v->v_sip a data race with remote interrupt
delivery?

pvm_vcpu_refresh_sip() updates v->v_sip with a plain store under
v->sip_lock and drops the lock before this plain load executes, while
remote CPUs concurrently write v->v_sip under v->sip_lock (for example via
kvm_riscv_vcpu_aia_imsic_inject() -> kvm_pvm_vcpu_set_interrupt()).
Returning the refreshed sip value from pvm_vcpu_refresh_sip() or pairing
WRITE_ONCE()/READ_ONCE() avoids the race.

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
Does encoding IPRIO as 0 for IRQ_S_EXT violate the AIA v1.0 stopi format?

Per AIA v1.0, stopi.IPRIO =3D=3D 0 is reserved for interrupts with higher
default priority than SEI; with all iprio registers read-only zero, the
simplified stopi.IPRIO is 1 for all nonzero stopi values (or 1..255
derived from the IMSIC top interrupt for SEI).  Also, TOPI_IID_SHIFT would
match stopi better than TOPEI_ID_SHIFT even though both equal 16.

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

[Severity: Medium]
Can CSRRS and CSRRC with rs1 !=3D 0 and x[rs1] =3D=3D 0 lose their write si=
de
effects on stopi and stopei?

When rs1 !=3D 0 holds zero, src is 0 so wr_mask becomes 0, which
pvm_aia_vcsr_rmw() treats as a pure read.  Per Zicsr and AIA v1.0, that
still counts as a write: it fails to inject an illegal instruction trap on
read-only stopi and fails to clear the top pending interrupt (EOI) on
stopei, which can leave an external interrupt stuck pending.  Passing an
explicit bool is_write (true for CSRRW/CSRRWI or rs1 !=3D 0) fixes both.

[ ... ]

> @@ -2118,11 +2142,17 @@ static int __init pvm_init(void)
>  	r =3D kvm_riscv_backend_register(&kvm_riscv_pvm_ops);
>  	if (r)
>  		return r;
> -	r =3D kvm_init(sizeof(struct vcpu_pvm), __alignof__(struct vcpu_pvm), T=
HIS_MODULE);
> +	r =3D kvm_riscv_aia_pvm_register();
>  	if (r)
>  		goto err_unregister;

[Severity: Medium]
Now that registering in-kernel AIA exposes kvm_pvm_vcpu_set_interrupt() to
atomic irqfd injection, can a halted PVM vCPU miss a wakeup on the same
CPU?

With KVM_DEV_TYPE_RISCV_AIA registered, KVM_IRQFD can inject MSIs in
hardirq context via irqfd_wakeup() -> kvm_arch_set_irq_inatomic() ->
kvm_pvm_vcpu_set_interrupt().  In arch/riscv/kvm/pvm/ops.c,
kvm_pvm_vcpu_set_interrupt() guards kvm_vcpu_kick(vcpu) with
if (kvm_get_running_vcpu() !=3D vcpu), which stays false during the
pre-schedule window of kvm_vcpu_block() before kvm_sched_out() runs:

kvm_vcpu_block()
  set_current_state(TASK_INTERRUPTIBLE)
  kvm_vcpu_check_block()               /* returns 0 */
  <hardirq>
    irqfd_wakeup()
      kvm_arch_set_irq_inatomic()
        ...
          kvm_pvm_vcpu_set_interrupt()
            kvm_get_running_vcpu() =3D=3D vcpu  <-- skips kvm_vcpu_kick()
  schedule()                           <-- sleeps with IRQ pending

Because kvm_vcpu_wake_up(vcpu) is skipped, current->__state is never reset
to TASK_RUNNING and schedule() puts the vCPU to sleep with IRQ_VS_EXT
pending.  Calling kvm_vcpu_wake_up(vcpu) unconditionally (matching
__kvm_vcpu_kick()) avoids the missed wakeup.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221073645.3768=
556-1-ruoqing.he@lingcage.com?part=3D6
