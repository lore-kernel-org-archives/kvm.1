Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798030639;
	b=vwwgO5WpQaBzzrI071UzhQAOsFFHjDKCllqm2QiKjYEfpkwMpb4iIXm3sK/vvsC9+jmu
	 x7r1HtU1Fy5ptcvbrsBmiC7ppLnyv1MqkjtTapafcm5dPvDKp45dd1JNBbOmc1W0gjfzv
	 hzuPiE9ZvdN8WIDy8TOrtcl+TD2Jnebzhrpcl2AQOb8U/bgB88Tgz6ftbu4KSGSHq+DRr
	 83bnK0JnbprC3++fqdAcqvt40yulEga9rkiMr+T9uCec10TuLehsXRvM1MXYzN4S4EZ/d
	 8nxddAkCXyS4NsyKN6jHsvESJ8Afk77lVoUgxcdhTbfYP+VgN4O2BipfAe/EeIU6PoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798030639;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ll0EPXduab7VttTC5lSB49ZwjKf5VGs3vh+8xZvOGMo=;
	b=xX8uhr+59PhBfPh2KZ8R6Qkc9zziKtCQNXHtdPCxRVhsqbE+ps4maYfNI0D7ZgsD8dI1
	 /R5mc/oQuS6q4LkwHCnfw2sFPbuyHKNJSfhzjJL2Q6nmeW94FJDwuafWYdB6aZLnndiEv
	 xe/JksLomtohcx5J27cfVjD5RKBQXkZvbF3MdvW3vWkIZg2vDcuK8fflYQj405+ZQS/+C
	 vJdgyV9gtjUgblDMFNW471B4LIB0qdu+3d8BQDFuQcDKNR0sKGyYlU0NUw2+76cn1y1cY
	 IOUs+d+Li2MJUvvHbeFpJzymHHwGVX3mNLBWIWT3fR5qyC/HqNPsG1IRwojt14X7JWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gukB/9IX";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7704F606A31A
	for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 12:57:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gukB/9IX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D4691F000DA;
	Wed, 23 Dec 2026 12:57:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798030639;
	bh=Ll0EPXduab7VttTC5lSB49ZwjKf5VGs3vh+8xZvOGMo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gukB/9IXf/PVBpXAtVOn+aQ79kXH6q+zE3hbqWzxJw3gn/jwjIJQvDxWU2aWFVapw
	 0wt9kfVneyj2QG2DsrD52Fad73yykxFcKWMymUUVpeT3qPjzZUhj2KxB8zF0PGsIeG
	 6QEVaFH/Or3tUe62dgp9K/UoWOfPA0V6u4lWSvMG7mhPeUrQUEGjypd7SQSRSyns+p
	 4nPhOSL1SlCQskTI9wq43JAldIs/1SBHYMy841z/eugeYbjQz7uspK2TMWF8cGDaLv
	 uma2tgC7iJIob7eoFFJwHjBKRQkioB5VT2vHyo3LdcLfgo474u+c8AxGPASy8sXVyw
	 VqemvzrivyXtw==
Message-ID: <sashiko-outbox-286172@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] KVM: MIPS/VZ: Refuse to run a guest whose FPU cannot be
 hidden
Reply-To: sashiko-reviews@lists.linux.dev
To: "Imre Kaloz" <kaloz@kernel.org>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261223123830.13763-1-kaloz@kernel.org>
References: <20261223123830.13763-1-kaloz@kernel.org>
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
Date: Wed, 23 Dec 2026 12:57:18 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] KVM: MIPS/VZ: pr_err_ratelimited() called inside guest RCU EQS
  window
- [Medium] KVM: MIPS/VZ: kvm_vz_vcpu_run() early return leaves
  vcpu->mode IN_GUEST_MODE
- [Medium] KVM: MIPS/VZ: pr_err_ratelimited() in kvm_vz_vcpu_run() runs
  in RCU EQS
- [Medium] KVM: MIPS/VZ: kvm_vz_vcpu_run() breaks non-FPU guests and
  nofpu hosts
--

commit 0e94eafb761f1e9cda871b418937756c3e1d8adc
Author: Imre Kaloz <kaloz@kernel.org>

KVM: MIPS/VZ: Refuse to run a guest whose FPU cannot be hidden

This commit adds a check in kvm_vz_vcpu_run() that fails KVM_RUN with
-EINVAL and logs a ratelimited error when KVM_CAP_MIPS_FPU is disabled
and hardware Guest.Config1.FP still reads as set.

> diff --git a/arch/mips/kvm/vz.c b/arch/mips/kvm/vz.c
> index ccab4d76b1265..d9532e432b1f1 100644
> --- a/arch/mips/kvm/vz.c
> +++ b/arch/mips/kvm/vz.c
> @@ -3252,6 +3252,18 @@ static int kvm_vz_vcpu_run(struct kvm_vcpu *vcpu)
>  	int cpu =3D smp_processor_id();
>  	int r;
> =20
> +	/*
> +	 * Some cores, such as the Octeon III CN7020, keep guest Config1.FP set
> +	 * when root clears it, so the guest sees an FPU. Without
> +	 * KVM_CAP_MIPS_FPU, Status.CU1 writes are dropped and the guest hangs
> +	 * on its first FPU access.
> +	 */
> +	if (cpu_guest_has_conf1 && !vcpu->arch.fpu_enabled &&
> +	    (read_gc0_config1() & MIPS_CONF1_FP)) {

[Severity: Medium]
Does unconditionally failing KVM_RUN here regress non-FPU guests and
hosts booted with nofpu?

KVM_CAP_MIPS_FPU is optional, and a guest that never uses the FPU (such
as a guest booted with nofpu or built with CONFIG_MIPS_FP_SUPPORT=3Dn)
previously ran without hitting the hang because kvm_trap_vz_handle_gsfc()
already strips ST0_CU1 and ST0_FR when !kvm_mips_guest_has_fpu().

On a host booted with nofpu, fpu_disable() clears MIPS_CPU_FPU so
raw_cpu_has_fpu is 0.  kvm_vcpu_ioctl_enable_cap() then rejects
KVM_CAP_MIPS_FPU with -EINVAL, leaving every KVM_RUN failing with an
error message asking to enable a capability that KVM refuses to enable.

> +		pr_err_ratelimited("kvm: guest FPU cannot be hidden, enable KVM_CAP_MI=
PS_FPU\n");

[Severity: High]
Is it safe to call pr_err_ratelimited() inside the guest RCU extended
quiescent state entered by kvm_mips_vcpu_enter_exit()?

kvm_arch_vcpu_ioctl_run() calls local_irq_disable() and then
kvm_mips_vcpu_enter_exit(), which calls guest_state_enter_irqoff() before
kvm_vz_vcpu_run().  That enters an RCU extended quiescent state and tells
lockdep that hard IRQs are enabled while hardware IRQs remain disabled.

Calling pr_err_ratelimited() here runs ___ratelimit()
(raw_spin_trylock_irqsave()) and printk() (SRCU and console paths) while
RCU is not watching, tripping DEBUG_LOCKS_WARN_ON(lockdep_hardirqs_enabled(=
))
under lockdep and violating RCU EQS safety under
CONFIG_CONTEXT_TRACKING_USER.

[Severity: Medium]
Does calling pr_err_ratelimited() here also violate the noinstr and
lockdep hardirq-state contract of kvm_mips_vcpu_enter_exit()?

Because guest_state_enter_irqoff() marks hardirqs on while hardware IRQs
are off, raw_spin_trylock_irqsave() in ___ratelimit() triggers lockdep's
unannotated irqs-off warning and disables lockdep.  Moving the check and
logging before local_irq_disable() in kvm_arch_vcpu_ioctl_run() fixes it.

> +		return -EINVAL;
> +	}

[Severity: Medium]
Does returning -EINVAL here leave vcpu->mode stuck in IN_GUEST_MODE?

kvm_arch_vcpu_ioctl_run() sets vcpu->mode to IN_GUEST_MODE before
kvm_mips_vcpu_enter_exit(), and __kvm_mips_handle_exit() is the only
place in arch/mips/kvm/ that resets it to OUTSIDE_GUEST_MODE.  Skipping
vcpu->arch.vcpu_run(vcpu) returns to userspace still in IN_GUEST_MODE.

Later cross-vCPU requests such as KVM_REQ_TLB_FLUSH see vcpu->mode !=3D
OUTSIDE_GUEST_MODE in kvm_request_needs_ipi() and send spurious IPIs
whenever the vCPU is loaded, along with bogus guest timing and trace
events.

Checking before local_irq_disable() and smp_store_mb(vcpu->mode,
IN_GUEST_MODE) in kvm_arch_vcpu_ioctl_run() (for example using
cpu_guest_has_fpu && !cpu_guest_has_dyn_fpu) avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223123830.1376=
3-1-kaloz@kernel.org?part=3D1
