Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798192197;
	b=zDB5OqJ+g1/ubWJelO0OI67rBs07bmU6IJ8PKdJwTiKaRNulRstEePaCF5pmyV9mwMTm
	 S8I/oVd662NDpuyxz0+fp+ZHyGxDXz0HVci0LJ71wT0wTrn56fnxB+jVXmW/o9GvGS5Tm
	 rIrsuFQsP00WmOa32Y8oV7p8EEkI/7lQMF+s0GqU6cFC0rSbPU1LeEcFd64LGDYoB+frI
	 ocrP2itfgpXDTt/8P09JLMtFhArCStc4inmc6aOMUdbFAxs7DQolTQFCjPrzuHQ0PTin3
	 Uxs4MMUtkws/O6XPZ6Tx8rxIIlSDFTygpI+ItZQmTPd2AmqaidszwA+SwpAbT40fAgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798192197;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vju6b+RbwfiKTDmU+nYFKyRqQcvwRplR5PyJtVT/gPc=;
	b=Nu4OZr3hbLXX/E5nYZLhpM7UoeZiLjStm+cMHUokftw9N0XjfC+E10YLS+PIGo18iJa8
	 ErOk+eAKE7XcpLEEBzAE/jjsZ2lV3JcCTj3pUfHBg8T6DDQqeLHv9adGVKzaKdkZfyPrD
	 dUdJ8j2uf1EuXAcnurzlTUsfjTCPgQe0ZKtCvYuMpYsJrYNb2513XXZfbYiEYg/GmdBGP
	 eEA6i5F5Zvk1WCJrLg7k1pp1/OdlPs8EnKTyvSdETUL0XU395gRrAS4kHYBIcAKdD99HX
	 MyFImWYNMycK7fghx19E5hVoWf3PdhiEwLVgwVXdCJC67HNM24Kyv9tcUpXewtNkdNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b6iNjcbv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD8CB606A6A1
	for <kvm@vger.kernel.org>; Fri, 25 Dec 2026 09:49:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b6iNjcbv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E2CE1F000D9;
	Fri, 25 Dec 2026 09:49:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798192197;
	bh=vju6b+RbwfiKTDmU+nYFKyRqQcvwRplR5PyJtVT/gPc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=b6iNjcbvyUNgmj+r3GUSi3UagOr93U5vzZowa7qpDa+y3Ei02wrfoFVMlBRNr2etI
	 y1RtcZNtFGnASNP3OAto3oamKcoDBItlcMnGNBzgoNlfs2Hel5AS3bSLUYduwgzpuc
	 td24f1GPh9s5oLzxMaYe+AGfQv5+SLxOukA9GDL8vn33ALpN9NV+F6OhI5aWgE2FuX
	 vzdP69Kr2Db9268q80qDVQtysgUO2F73IerhugrEta0WVp4XyQiaVtt1cATgm24Inl
	 1jDlBBI+JyA/eA7h7eSH42A01Y1Hqfk5tZkvICzyZVEiTRtR+6aCDIQAZNEbm25r+8
	 WZpr8Cnml2Uyg==
Message-ID: <sashiko-outbox-288132@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] KVM: selftests: Test events that KVM only injects
 on behalf of L1
Reply-To: sashiko-reviews@lists.linux.dev
To: "Amirmohammad Eftekhar" <amirmohammad.eftekhar@cispa.de>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261225094123.4018057-4-amirmohammad.eftekhar@cispa.de>
References: <20261225094123.4018057-1-amirmohammad.eftekhar@cispa.de>
 <20261225094123.4018057-4-amirmohammad.eftekhar@cispa.de>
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
Date: Fri, 25 Dec 2026 09:49:56 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] KVM: selftests: missing Signed-off-by trailer in commit message
- [Low] KVM: selftests: missing MTF capability check before running
  TEST_MTF
- [Low] KVM: selftests: unchecked pthread_create() and pthread_join() in
  run_test()
--

commit 030385900d0a5a1646be96cfc586a28c6d81006c
Author: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>

> KVM: selftests: Test events that KVM only injects on behalf of L1
>
> Verify that INT1 and pending MTF VM-Exits injected by L1 arrive, even if
> KVM can't deliver them at the first attempt.  For INT1, use an IDT that
> isn't mapped yet in the page tables that KVM uses for L2.  For MTF, send
> signals to the vCPU so that KVM has to cancel VM-Enter every now and then.
>
> Also verify that the IDT-vectoring information has the event if the
> delivery of INT1 causes a VM-Exit to L1, due to a #GP that L1 intercepts.
>
> Test INT3 and a hardware exception as well, as a baseline.

[Severity: High]
This commit is missing a Signed-off-by trailer.

[ ... ]

> diff --git a/tools/testing/selftests/kvm/x86/vmx_nested_event_reinject_te=
st.c b/tools/testing/selftests/kvm/x86/vmx_nested_event_reinject_test.c
> new file mode 100644
> index 0000000000000..f2d388d57e294
> --- /dev/null
> +++ b/tools/testing/selftests/kvm/x86/vmx_nested_event_reinject_test.c

[ ... ]

> +static void run_test(enum test_type type)
> +{
> +	pthread_t vcpu_thread =3D pthread_self(), kicker;
> +	struct kvm_vcpu *vcpu;
> +	struct kvm_vm *vm;
> +	struct ucall uc;
> +	gva_t vmx_gva;
> +	int r;

[ ... ]

> +	if (type =3D=3D TEST_MTF) {
> +		WRITE_ONCE(stop_kicking, false);
> +		pthread_create(&kicker, NULL, kick_vcpu, &vcpu_thread);
> +	}
> +
> +	do {
> +		r =3D __vcpu_run(vcpu);
> +	} while (r =3D=3D -1 && errno =3D=3D EINTR);
> +
> +	if (type =3D=3D TEST_MTF) {
> +		WRITE_ONCE(stop_kicking, true);
> +		pthread_join(kicker, NULL);
> +	}

[Severity: Low]
What happens if pthread_create() fails here?  TEST_MTF would run without
kicking the vCPU and then pass an uninitialized kicker to pthread_join(),
which is undefined behavior.  Should this use kvm_pthread_create() and
kvm_pthread_join() from kvm_syscalls.h instead?

[ ... ]

> +int main(int argc, char *argv[])
> +{
> +	struct sigaction sa =3D {
> +		.sa_handler =3D sig_handler,
> +	};
> +	enum test_type type;
> +
> +	TEST_REQUIRE(kvm_cpu_has(X86_FEATURE_VMX));
> +	TEST_REQUIRE(kvm_cpu_has_ept());

[Severity: Low]
Can TEST_MTF fail on a host or nested hypervisor that exposes VMX and EPT
without Monitor Trap Flag support?

CPU_BASED_MONITOR_TRAP_FLAG is an optional VMX control in KVM, and
nested_check_vm_entry_controls() rejects INTR_TYPE_OTHER_EVENT with
-EINVAL when it is not supported, causing vmlaunch() to fail with VM-Fail.
Should TEST_MTF check for MTF support and skip with a reason when it is
unavailable?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225094123.4018=
057-1-amirmohammad.eftekhar@cispa.de?part=3D3
