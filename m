Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236603;
	b=qB1clMVpBtwxXZCMld0IbhDKwrgRS+ySjmZbSkRayZxY2ct63YMIcXxQHQ7l2jOKLUB0
	 h7qGlyfOqrULhzkiul/uox6ui7K8/99xxldtMoZJ0mkdeLYwtt+UX/1vQqBy2Y3gbe7kh
	 xI+Kw09BnKVoaGqsBpGDjKSkfPhBkr0AYTDPyVibfDv6x76rcFumn47vOGWRbzEFEkaKg
	 OMYoBQyv2DZ9Z5+2S6XM4yxIXenGItji/Wt2uOqiykXJfYhcBrLJgSunpm2IhGYM3n4nI
	 NtPTenoCodVEFqD77CUMRoNmDSMInB/IBFEXw+59FUgBOo8iBgrlPl3t2DujLwS1svQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236603;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dYzZBVLl/WPhP7lMGC4UT8UHV46N5DRkgB+fk4P82Fg=;
	b=WMWFKM+BVrC5G6IYYiTg05MxYjrhv+Fb9eznZk45Z6qLxbOtuCyCP5aqSL58vFF3mrwG
	 HTPNmmVQ0+KlFg03ZLn0Qsx4wjwwYBnYMMc/G9naxR/aWBzDEcQqxqpNb06Np8OE+yQJp
	 84El6hogb9IyvBJspOBR/6tOOxWZWquienHyoM3Ec8/1HUPFebOm68CbhjXHXC0nhx1YI
	 uPNSVv/N+nQTn5tdS/QyGzs6jPggBKkVgVB3zh99QoSufrBfjUKYWjFoCBZRhooZRIbMl
	 ZeJ0A/DAVRofUnXL4EktPslen7YXFE4hLWNaRegPa4y/p8IUBwC5FSZvxSF0sWwxjug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=abXcoB0c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81253606A32C;
	Mon, 14 Dec 2026 08:23:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=abXcoB0c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02C6E1F01563;
	Mon, 14 Dec 2026 08:23:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797236603;
	bh=dYzZBVLl/WPhP7lMGC4UT8UHV46N5DRkgB+fk4P82Fg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=abXcoB0cpIiqetQzS3uyVn37pPFAg2IqIuW9BuVeToM5V69tr4O8TjRxEXMCnleqB
	 cwwOB9x7fDkcRxa9Y48CveOdS7/CE0j7RpGT2dZDG17NW3jy6fAO9iXiAGPRgk+6Db
	 gvo/L3qgVjhaVpv61pNYmWkoJSr97ilhlTFrM4GoEajMzCvPZvOodT//1qk67CGZlV
	 K0B9kYEeJ3GcwU2Nt8xlgy8ncmTBt1mCXl/pDn1V910H3a6otBMeNUpI0PORYnKnvC
	 BKhTSwPqkCpYsd3wzlI5T7EA+Nxdi4fnogVUsMhqO+HcMaNFKdpC+wFKB0UGu0tpmS
	 KmIxOBMS5gW/g==
Message-ID: <sashiko-outbox-268092@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] KVM: x86/xen: Fix IRQs left disabled in runstate update
 on PREEMPT_RT
Reply-To: sashiko-reviews@lists.linux.dev
To: "Deepanshu Kartikey" <kartikey406@gmail.com>
Cc: kvm@vger.kernel.org, linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <20261214081221.34097-1-kartikey406@gmail.com>
References: <20261214081221.34097-1-kartikey406@gmail.com>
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
Date: Mon, 14 Dec 2026 08:23:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] KVM: x86/xen: kvm_xen_gpc_read_unlock() unlocks RT rwlock with
  IRQs disabled
--

commit b69fd24564b597670d9ebb0d90e3175f31e93d88
Author: Deepanshu Kartikey <kartikey406@gmail.com>

KVM: x86/xen: Fix IRQs left disabled in runstate update on PREEMPT_RT

This commit adds kvm_xen_gpc_read_unlock() to pair local_irq_save() and
read_trylock() with read_unlock() and local_irq_restore() on the atomic path
of kvm_xen_update_runstate_guest(), while keeping read_unlock_irqrestore()
on the non-atomic path.

> diff --git a/arch/x86/kvm/xen.c b/arch/x86/kvm/xen.c
> index d113bd0f1c3d2..92203c62fc58b 100644
> --- a/arch/x86/kvm/xen.c
> +++ b/arch/x86/kvm/xen.c

[ ... ]

> @@ -317,6 +316,22 @@ static void kvm_xen_stop_timer(struct kvm_vcpu *vcpu)
>  	atomic_set(&vcpu->arch.xen.timer_pending, 0);
>  }
> =20
> +static void kvm_xen_gpc_read_unlock(struct gfn_to_pfn_cache *gpc,
> +				    unsigned long flags, bool atomic)
> +{
> +	/*
> +	 * The atomic path took the lock with a manual local_irq_save() +
> +	 * read_trylock(), so it must be released the same way. On PREEMPT_RT
> +	 * read_unlock_irqrestore() ignores @flags and would leave IRQs off.
> +	 */
> +	if (atomic) {
> +		read_unlock(&gpc->lock);
> +		local_irq_restore(flags);
> +	} else {
> +		read_unlock_irqrestore(&gpc->lock, flags);
> +	}
> +}
> +
>  static void kvm_xen_update_runstate_guest(struct kvm_vcpu *v, bool atomi=
c)
>  {
>  	struct kvm_vcpu_xen *vx =3D &v->arch.xen;

[Severity: High]
Is it safe to call read_unlock(&gpc->lock) with hard IRQs disabled and
rq->__lock held on CONFIG_PREEMPT_RT?

On CONFIG_PREEMPT_RT, rwlock_t is backed by rt_mutex.  When a concurrent
writer such as gfn_to_pfn_cache_invalidate_start() blocks in
write_lock_irq(&gpc->lock), read_unlock() enters the contended slow path:

kernel/locking/rwbase_rt.c:__rwbase_read_unlock() {
    ...
	raw_spin_lock_irq(&rtm->wait_lock);
	owner =3D rt_mutex_owner(rtm);
	if (owner)
		rt_mutex_wake_q_add_task(&wqh, owner, state);

	/* Pairs with the preempt_enable in rt_mutex_wake_up_q() */
	preempt_disable();
	raw_spin_unlock_irq(&rtm->wait_lock);
	rt_mutex_wake_up_q(&wqh);
    ...
}

raw_spin_unlock_irq() unconditionally re-enables hard IRQs before
local_irq_restore(flags) runs, and rt_mutex_wake_up_q() wakes the waiting
writer via try_to_wake_up().

When kvm_xen_update_runstate_guest(v, true) runs from prepare_task_switch()
-> kvm_sched_out() -> kvm_arch_vcpu_put() -> kvm_xen_runstate_set_preempted=
()
with rq->__lock held, re-enabling IRQs breaks rq->__lock IRQ-safety and
try_to_wake_up() causes an ABBA or self-deadlock on rq->__lock.

The split-page read_unlock(&gpc2->lock) calls in
kvm_xen_update_runstate_guest() hit the same slow path while IRQs are
disabled by local_irq_save(flags).

Avoiding manual local_irq_save() around rwlock_t and not taking a sleeping
rwlock_t under rq->__lock on CONFIG_PREEMPT_RT would fix the underlying
lock-nesting problem rather than only restoring flags on the uncontended
path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214081221.3409=
7-1-kartikey406@gmail.com?part=3D1
