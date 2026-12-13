Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797139381;
	b=u5kLTCOg6VU9A/3PGFWIAyobCzFgQUuiKVeKGuKB+nADjtR+zDuZC9vQ+3XMzcLlS6Ns
	 Y2dTuvjTQKdQWTZezNIuVwZ+DxDiJCItspzQ9xnbLzxx4Z/E12bxBiFFFfH+lzY8Y7THN
	 RyFkWfkrRL808Id/OigPBOxktuiYJ/oCO4StF8TfhtsROOJhYxGJ80Im9iA8Z6kCbZ97w
	 XqsEFV7Fmq+DRVUVg5sL4hzAPPQrKbnfVIPB6Cmqi/5i7wfKnufZTK0B+69C9DnDqCgbC
	 hIFNfQUGpvvV+Tuz4sQ+ukWERvxQw3/wmISiqm2cQQKAQ9e4YLTW2+4dpqq67l9b13Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797139381;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bVEneDaW/OpyFoUx/Lg1pHRIx0iLdtPOAL92M09Kzn8=;
	b=IZ4x5pN8rPfQe9ZTgeh2k7/0Nv3FdkfC+J6rZir7Iy4j1G+veO93aED0KUa3MQqQ6zrG
	 1iWXi0rt0kksOXLIWItEXShhkyGTC9UAzSlAyMi7TFX+LqXW4Y6R3PVWRZNgmo1DoXOd+
	 /Nb2SR2UN4R99VN8qe6xNxsExGlfuJCGn6K16rIfCY3SoihOK4Jy6zeWKZjUBtKPast1S
	 8l25yz5XF/dfRZht+fiQJn2ROyNXdgU8N385YMUBvF0C4Wl2diZcdP0P2TbvdajNH7tct
	 UCWjfbNbfxW6rXknT/LROLqsuV9XKrtMx0+Cwb5LAneLitbq9NEPKgSs2MV7AMrJRFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HQfBX+x2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B644606A31D;
	Sun, 13 Dec 2026 05:23:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HQfBX+x2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C2471F00936;
	Sun, 13 Dec 2026 05:23:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797139380;
	bh=bVEneDaW/OpyFoUx/Lg1pHRIx0iLdtPOAL92M09Kzn8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HQfBX+x2WTINRBWeAEqW8XdSK3g1chUgBhzaxvZ223IBnfcEOpRTNre6cf/nTDizM
	 gjpam+eeu7bC8WOpeEUEAtOQjdlCkzHVlo/nI5Sd555dXimKkbJT6tDg2Z+gm8BNjh
	 3dwwp1cL9/UKUdlBI0P70FDZMJ3yBNNjzORjRZyB9jNupQv4QZTPT5naxQiKC2gkZC
	 OAqN9rNpTsQb5guSEE2LM6foz1Bu3iXISTmA7kCEJ7G0sAe4QlWW9i+/TvRog4xSFa
	 vUBFy4+Ep1o1TgFFyIfjTm0sRwTNH7P5YInjWGG8kEREDAyIsd4Hg+WgKAqfB/IMoQ
	 SxaJ8oESoXocw==
Message-ID: <sashiko-outbox-266311@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] KVM: x86/xen: Don't use the fast path for timer
 delivery on PREEMPT_RT
Reply-To: sashiko-reviews@lists.linux.dev
To: YuKun.Song <rkun422@gmail.com>
Cc: kvm@vger.kernel.org, linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <20261213050834.89030-1-rkun422@gmail.com>
References: <20261213050834.89030-1-rkun422@gmail.com>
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
Date: Sun, 13 Dec 2026 05:23:00 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] KVM: x86/xen: xen_timer_callback() still triggers lockdep on
  non-RT kernels
- [Medium] KVM: x86/xen: deferred timer dropped without INTERCEPT_HCALL
  on PREEMPT_RT
--

commit f6c04559f37025c9007674ec038433d0e4b1a951
Author: YuKun.Song <rkun422@gmail.com>

KVM: x86/xen: Don't use the fast path for timer delivery on PREEMPT_RT

This commit skips kvm_xen_set_evtchn_fast() in xen_timer_callback() on
CONFIG_PREEMPT_RT builds, treating it as -EWOULDBLOCK so timer delivery
falls back to the deferred vCPU path instead of taking gpc->lock in
hardirq context.

> diff --git a/arch/x86/kvm/xen.c b/arch/x86/kvm/xen.c
> index d113bd0f1c3d2..2cabb6f6129e5 100644
> --- a/arch/x86/kvm/xen.c
> +++ b/arch/x86/kvm/xen.c
> @@ -136,7 +136,9 @@ static enum hrtimer_restart xen_timer_callback(struct=
 hrtimer *timer)
>  	e.port =3D vcpu->arch.xen.timer_virq;
>  	e.priority =3D KVM_IRQ_ROUTING_XEN_EVTCHN_PRIO_2LEVEL;
> =20
> -	rc =3D kvm_xen_set_evtchn_fast(&e, vcpu->kvm);
> +	/* gpc->lock is a sleeping lock on PREEMPT_RT; defer to the vCPU. */
> +	rc =3D IS_ENABLED(CONFIG_PREEMPT_RT) ? -EWOULDBLOCK :
> +	     kvm_xen_set_evtchn_fast(&e, vcpu->kvm);
>  	if (rc !=3D -EWOULDBLOCK) {
>  		vcpu->arch.xen.timer_expires =3D 0;
>  		return HRTIMER_NORESTART;

[Severity: Medium]
Does xen_timer_callback() still trigger lockdep's invalid wait context
warning on non-RT kernels with CONFIG_PROVE_LOCKING enabled?

vcpu->arch.xen.timer is set up and armed with HRTIMER_MODE_ABS_HARD,
which sets timer->is_hard so lockdep_hrtimer_enter() keeps the callback
in LD_WAIT_SPIN context even when CONFIG_PREEMPT_RT is off.

Because x86 selects ARCH_SUPPORTS_RT, CONFIG_PROVE_LOCKING enables
CONFIG_PROVE_RAW_LOCK_NESTING, so acquiring rwlock_t gpc->lock
(LD_WAIT_CONFIG) in kvm_xen_set_evtchn_fast() still reports an invalid
wait context on non-RT builds.

Switching vcpu->arch.xen.timer from HRTIMER_MODE_ABS_HARD to
HRTIMER_MODE_ABS would keep hardirq expiry on non-RT kernels with
timer->is_hard cleared, and move expiry to softirq on PREEMPT_RT so the
fast path stays usable.

[Severity: Medium]
Can bypassing the fast path on PREEMPT_RT silently drop Xen vCPU timers
when KVM_XEN_HVM_CONFIG_INTERCEPT_HCALL is not enabled?

Userspace can arm a Xen timer via KVM_XEN_VCPU_SET_ATTR without enabling
hypercall interception, for example when supplying hypercall blobs.
Previously, kvm_xen_set_evtchn_fast() delivered these timers directly
whenever shinfo_cache was valid.

With PREEMPT_RT forcing -EWOULDBLOCK, delivery relies on the deferred
path in vcpu_run() -> kvm_cpu_has_pending_timer() ->
kvm_xen_has_pending_timer(), which returns 0 unless
kvm_xen_hypercall_enabled() is true.

As a result, vcpu_run() skips kvm_inject_pending_timer_irqs(), leaving
timer_pending stuck at 1 and timer_expires non-zero while a halted vCPU
returns to sleep without ever receiving the timer event.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213050834.8903=
0-1-rkun422@gmail.com?part=3D1
