Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798192700;
	b=kU56FvqC4SeE9neYh1AH1T81r4KcfMXcK7ZlEVuKIioCz5H77WtEFkPBDixPxz+cx55U
	 D5gG4oZNJ1ioafg5HAI5Iz4LRnFn0QLuKynfZCOpOMMaStTAYb/isZmj9YGCUpSQHx5a6
	 unooYkrs4eAdezN8CFC9KP7hBbw6QdfYg5mx1rLEben+yUBs0qz8JTOlN/SWSTq5MjBLl
	 YDCsufq6OcBB8vWKpzZXqZuuDciqABzNiBw5RpaOAXMC6o7R8az7oJU/qyi9LeGgXq9fX
	 ek7Uq4OcDfa0il1muYsAbaHgOWF0URwGI85gw9SwXcfHP08TFXFJbqmnzXTY4LfosGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798192700;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4pf2w25iFHPtb/uRGouJZYfide+t3vNGJvh5MMLWvmo=;
	b=AIxsWP6fQZOcY4flx3fv7stnc564VLymEJu5mCx0n8QHfA6CPrebipOa0Se2KViCuacy
	 HR4/uifgC16JHb6gB/rzgMrK71pU+wTDdjRXouA5cQhWqtMQFd2oCm86oEakW7nu7BUTp
	 RPVHBIglbq3Zh+bVXaafLQkNwWr4UbxsqSz9NtVYCGQDIQpDk3zX/ad9TlpF+9T1zhNAn
	 ytOHAfBP+96ckVycPyb7zO+0eu6VcsTQlKNDP6JuWUHqbc2ndHgg6QNmlmeyPvUCO/w5H
	 6xvoFzV/rpkU6Bqbscr++l0Ax6ePMFJLXY2j5dZpBGrSGw3ge01ftcXd79bE+LUUQrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bleEjwQ+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B803606A327
	for <kvm@vger.kernel.org>; Fri, 25 Dec 2026 09:58:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bleEjwQ+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C907C1F000D9;
	Fri, 25 Dec 2026 09:58:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798192699;
	bh=4pf2w25iFHPtb/uRGouJZYfide+t3vNGJvh5MMLWvmo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bleEjwQ+unmc1Iyn+t/PEl7AkYnFv/wT5SMSD9r2pL+FTpnHGscQ5Ylr/6o1h5C6l
	 6Z4o7ZmG4/Y3snHRcq2AlsSL71iAytw5LiHVo39ZZTjvHJ6sNeA6Brzktjh5HSd9Cf
	 q6M0O7hrLPRBXmicMShq9sSa0jPd8XOKrzbn+AaOjj8zTWlLGtraHh/FWESQHz5cMb
	 DfDD06JbkdOMjejOmdmFAcHvKIbyeRTiubM9Cr5jJnbDPJZoPxITZkA4Hb3CoDsp/w
	 /fMuktlX/Akw1vv2/X96d81ZMb0nqRGw9CZ9VDkyg3RqGOvXGsVtfSC+ygciM0M1wC
	 YXQJmRkRGgbNQ==
Message-ID: <sashiko-outbox-288148@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] KVM: SEV: Don't trip the kvm->lock assertion if VM
 creation fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Amirmohammad Eftekhar" <amirmohammad.eftekhar@cispa.de>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261225094830.4023454-1-amirmohammad.eftekhar@cispa.de>
References: <20261225094830.4023454-1-amirmohammad.eftekhar@cispa.de>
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
Date: Fri, 25 Dec 2026 09:58:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: SEV: bypasses sev_guest() instead of fixing kvm_create_vm()
  users_count
--

commit 90b37bdca2f3101ac927cab639c7026ac3cca1c1
Author: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>

KVM: SEV: Don't trip the kvm->lock assertion if VM creation fails

This commit switches sev_vm_destroy() from sev_guest() to ____sev_guest()
so that tearing down a VM after a failed KVM_CREATE_VM does not trigger the
kvm->lock lockdep assertion while kvm->users_count is still non-zero.

> diff --git a/arch/x86/kvm/svm/sev.c b/arch/x86/kvm/svm/sev.c
> index f91a477fbbbbb..16850b6ef63f4 100644
> --- a/arch/x86/kvm/svm/sev.c
> +++ b/arch/x86/kvm/svm/sev.c
> @@ -3004,7 +3004,12 @@ void sev_vm_destroy(struct kvm *kvm)
>  	 */
>  	sev_free_have_run_cpus(sev);
> =20
> -	if (!sev_guest(kvm))
> +	/*
> +	 * Checking for SEV+ outside of kvm->lock is safe, nothing else can
> +	 * reach the VM.  Don't use sev_guest(), users_count is still elevated
> +	 * if VM creation failed.
> +	 */
> +	if (!____sev_guest(kvm))
>  		return;
> =20
>  	WARN_ON_ONCE(!list_empty(&sev->mirror_vms));

[Severity: Low]
As reported by Sean Christopherson on v1 [1], should this fix the
kvm->users_count teardown in kvm_create_vm() instead of bypassing
sev_guest() in sev_vm_destroy()?

Keeping the local ____sev_guest() waiver leaves kvm_arch_destroy_vm()
running with a non-zero kvm->users_count on KVM_CREATE_VM failure, unlike
normal teardown in kvm_destroy_vm(), which forces arch code to work around
the mismatch in lockdep assertions.

Deferring refcount_set(&kvm->users_count, 1) past kvm_arch_init_vm() alone
would break s390 ucontrol VM creation, where kvm_arch_init_vm() calls
kvm_set_internal_memslot() -> kvm_set_memory_region() and hits
WARN_ON_ONCE(!refcount_read(&kvm->users_count)).

Decrementing kvm->users_count before kvm_arch_destroy_vm() in the
kvm_create_vm() error unwind avoids that while fixing the root cause across
all architectures.

[1] https://lore.kernel.org/r/ayrtVxVdEcRNoHWx@seanjc-mac.roam.internal

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225094830.4023=
454-1-amirmohammad.eftekhar@cispa.de?part=3D1
