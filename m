Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797776355;
	b=WjnMvz8w76gOzMnhkDj1u9AsoZceWSFCSvXxijj+hfBaLGWItahoN11/KdqUQevli5eN
	 SqxJUcirpujNmo7riGUfn1YmfMjxNiH3/HJf7LL+yi5k6vCgzFhAvVWTVuS6S6iVATxz8
	 MTBGEOMnMLZpO9wKAOIn7Woct98/zpx0bGV+KvKGyl/DzW/iWRTKyW5Act0klMtaNgW2W
	 QAHD3HjOMhp/RcGKjdnCzr2Ff79BAssJZo5Oj4FN0BASGxxGD1cQ+YDDQLtmHbeY2mFgd
	 0OElIDZ8u9QXnSW/+rj7SWxsIV/redSsY+6C8eretlJDVGkYutTTOan4lgIBHCnT5bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797776355;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ldE1WkKPebDqd78NNfL9F1LXbEJyYURV/87efRrEFFg=;
	b=VIax6u9AsPXZstaGtTcOqCLZ/VYteu27B0CanhD10sm9ikZ0bzpo4Jn1UL+Y2WkyYYRr
	 Uob9d4z67310GVZk2EY4L//FVfLUVmhQKNucfPQB+2osbFNx80WHsoLVWcP3xx7s9i8pc
	 qD5ujRKxb+GiRXTbyqyH9VVK+66gyxywBWrjfSLJAaVSIvXLowCMZy0/Rpz7ukBlSkKFx
	 2X53fR5Lb/ZCjyGJxuqSkvsW+lwpm02gV/pEtTbsSPC/8R3++q7yNwYOtmdZKIdmnqups
	 yzSjNV2RHUpJtQPpP3OvAAuWzDRwYROE6DuD1fnJW4v2og0Mp6bujG5nAWbA/C2HVmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j9A3Yf5e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A444606A31A
	for <kvm@vger.kernel.org>; Sun, 20 Dec 2026 14:19:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j9A3Yf5e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 908131F000D9;
	Sun, 20 Dec 2026 14:19:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797776354;
	bh=ldE1WkKPebDqd78NNfL9F1LXbEJyYURV/87efRrEFFg=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=j9A3Yf5edrUJx3KPkBxi7fL47yZN/+U5hCbTSdHdUmSrRu4orU1F7cz/NW/NPVOJp
	 Yp5Bqp6YVlH3HQajVIYoZjdvCj6HjgoV6QMhhABCM0hLqFxDHrePR1Xn4BKUJLqQD/
	 3EYBDWf0kDRJhFzyw51c+Wtn4LqwisTzGco+Zk+qIgR4NbHrWbB9eOiJWWajWTH6+R
	 BK1Ji14vkw0oC9cWmipwmlC7uQyYP1rzWOWCcC1iBPuPJmXreYWK41pfcd50tEajBO
	 SomLbwbyP3TJcmSv2qbJbMMTrPaMnbAmGe7sR7YUOBgWFVXIZ+ZfAe9GCgvNUVWTQo
	 0m3HAGTKKRcZQ==
Message-ID: <sashiko-outbox-280420@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/7] RISCV: KVM: run vcpu reset in sleepable process
 context
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?Q2zDqW1lbnQgTMOpZ2Vy?= <clement.leger@linux.dev>, kvm@vger.kernel.org
In-Reply-To: <20261220140727.1258131-2-clement.leger@linux.dev>
References: <20261220140727.1258131-1-clement.leger@linux.dev>
 <20261220140727.1258131-2-clement.leger@linux.dev>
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
Date: Sun, 20 Dec 2026 14:19:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] RISC-V: KVM: missing Fixes trailers for sleep-in-atomic bug
  fixes
--

commit 4971db970bbf4ed3053ec0fdee80aa1da0b6e547
Author: Cl=C3=A9ment L=C3=A9ger <clement.leger@linux.dev>

> RISCV: KVM: run vcpu reset in sleepable process context
>
> kvm_riscv_reset_vcpu() ran the whole reset with preemption disabled to
> avoid racing with kvm_sched_out()/kvm_sched_in(). Some reset steps can
> sleep though: the PMU reset releases perf events, which takes a mutex,
> and the SBI SSE reset will use locks as well.
>
> Use vcpu_put()/vcpu_load() instead. They also unregister and register
> the preempt notifier, so the reset can now sleep safely. No other
> thread can run the vcpu while it is detached: KVM_RUN and the vcpu
> ioctls hold vcpu->mutex, and KVM_CREATE_VCPU holds kvm->lock until the
> vcpu is visible.
>
> Also handle KVM_MP_STATE_INIT_RECEIVED outside of mp_state_lock in
> kvm_arch_vcpu_ioctl_set_mpstate(). The reset may sleep now, and this
> path does not read or write vcpu->arch.mp_state so it is safe to move
> it outside of the locked section.
>
> With CONFIG_DEBUG_ATOMIC_SLEEP=3Dy, the kernel before this patch reports
> the following when the reset runs and a PMU counter is initialized:
>
>   BUG: sleeping function called from invalid context at kernel/locking/mu=
tex.c:316
>   in_atomic(): 1, irqs_disabled(): 0, non_block: 0, pid: 125, name: kvm-v=
cpu-1
>   preempt_count: 1, expected: 0
>   CPU: 0 UID: 0 PID: 125 Comm: kvm-vcpu-1 Not tainted 7.4.0-rc6-00011-g1d=
c6c6dd0568 #124 PREEMPT(lazy)
>   Hardware name: riscv-virtio,qemu (DT)
>   Call Trace:
>   [<ffffffff8007fa52>] __might_resched+0x11e/0x12a
>   [<ffffffff8007fa8e>] __might_sleep+0x30/0x66
>   [<ffffffff80c75e26>] mutex_lock+0x20/0x5c
>   [<ffffffff8021d014>] perf_event_ctx_lock_nested.isra.0+0x60/0xca
>   [<ffffffff8021dad8>] perf_event_disable+0x12/0x70
>   [<ffffffff80040a5a>] kvm_riscv_vcpu_pmu_deinit.part.0+0x6c/0x132
>   [<ffffffff80041bc6>] kvm_riscv_vcpu_pmu_reset+0x16/0x40
>   [<ffffffff8003cd46>] kvm_riscv_reset_vcpu+0x11e/0x18c
>   [<ffffffff8003d272>] kvm_arch_vcpu_ioctl_run+0x38a/0x6b0
>   [<ffffffff8002a8f0>] kvm_vcpu_ioctl+0x288/0x846
>
> Signed-off-by: Cl=C3=A9ment L=C3=A9ger <clement.leger@linux.dev>

[Severity: Low]
This fixes sleeping-in-atomic bugs in kvm_riscv_reset_vcpu() and
kvm_arch_vcpu_ioctl_set_mpstate().  Should this include Fixes: tags for
stable backporting:

  Fixes: 0cb74b65d2e5 ("RISC-V: KVM: Implement perf support without samplin=
g")
  Fixes: 5b9db9c16f42 ("RISC-V: KVM: add KVM_CAP_RISCV_MP_STATE_RESET")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220140727.1258=
131-1-clement.leger@linux.dev?part=3D1
