Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796624956;
	b=CFEpyrMp0z54TorbcpsPpnBvutmBxjYIewHDmvBItF8EhrsD1ZTVeq9zCRz5PGvXZJkh
	 EPbttC8IOl/cO/98GfLCZl2aw8rX9dgNkIjeE7VeQFepbxgL3wXSO27T2id3JIYC1rTjA
	 eVdbeTistqoQgMn18I5XK7jrF5nvgNYzaZJ46kOa2T29UFszHsxyU4iyYULFLp/x7UOtg
	 ozjGsLF2nUsiBobJ1G8651nVchU76EAq85145rVvwfrwYb6M03X81FzoIv1DKndVoGUdD
	 SvVK3DHbMeNko/t8ZsODqPwruX8GyitrqiBANWRetOC+01feox/N23nu3UC1eb+1s9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796624956;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=6zxy5tsyvxsD9wguIMV5KUE+fPnQ2n7ygnIf26FAh4Q=;
	b=KeAEmvBhtNRqZxxrA3/+Jbvm8YbXR8yXvQ5R8bRVTFGbkYGJy8gzArf/exwtOFN5ckob
	 kAtn5dFx+yV/hio8ivlxZyQ8uCeuDeFWAVtMA4R+GdMB7t2YUIlr5eL0M7nMaV07Zopn0
	 cD6Rf96hW6jiaP9+vVlVxcnih0mREQLZLAJW8vYPfAbf3SopGvmkuBeS6LZsP8NUznUd9
	 jAwdI05Hw31qCCk1HYrYQ6fQRLGGvEaR+UAOg90AXJC/26ujb/X5gt0o6PqlRwJ7Bu10n
	 iVDkulvAPfwRUzDkQPUPRIe7EJ1Ugk1w5DyYeqLTESMiMZjcAVVx6d83o7jCoAeZryw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fsqyUroj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD588606A31D
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 06:29:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fsqyUroj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F3DC1F0093B;
	Mon,  7 Dec 2026 06:29:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796624956;
	bh=6zxy5tsyvxsD9wguIMV5KUE+fPnQ2n7ygnIf26FAh4Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fsqyUrojXnLH2iVCPQjDaxDvAWfNIBI2z2JjaEQyQqcg2hGRrqB30UowI3oATNcEx
	 I35edlxF5lrZTcHswwM4oZ6wPvISb95sZy5hOuTVNX5l8NOSMDSUeHaDx+agY+/eQg
	 wl/kGD5nMLpUD+hjRs+VxpSRRxhyqbf4eaOQQMpzZVer5uc0zTgaYLu+jP8N4q/ozs
	 xTPmtvJD3kZiFza7GiQozbLTMfJ5ppM69brMQnumjrE/covDmM5ya809IqY6VRGJXz
	 77kYE2TKht0T/bfD8viIST8yEd5d9F7lcH0Bn9HOwy2+IU3pV0BwlAZct2xDjDUQd8
	 PNB1dtu9Tjgig==
Message-ID: <sashiko-outbox-253403@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] KVM: x86: Reject invalid DR7 values in
 KVM_SET_GUEST_DEBUG
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daolong Zhang" <dlzhangak@isoftstone.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <1796624047.6B164EAE.005.4jjWyQ5vCgz6KRR@fangwg01>
References: <1796624047.6B164EAE.005.4jjWyQ5vCgz6KRR@fangwg01>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 06:29:15 +0000
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: x86: commit message misidentifies
  nested_vmx_restore_host_state()
--

commit d28e1c15ff957b5c3ef81ce9826800af297546ed
Author: Daolong Zhang <dlzhangak@isoftstone.com>

KVM: x86: Reject invalid DR7 values in KVM_SET_GUEST_DEBUG

This commit validates dbg->arch.debugreg[7] with kvm_dr7_valid() in
kvm_arch_vcpu_ioctl_set_guest_debug() when KVM_GUESTDBG_ENABLE and
KVM_GUESTDBG_USE_HW_BP are set, returning -EINVAL if invalid.

> Under nested VMX, leaving an invalid DR7 in vmcs01.GUEST_DR7
> can also trigger WARN_ON(kvm_set_dr(vcpu, 7, vmcs_readl(GUEST_DR7))) in
> load_vmcs12_host_state().

[Severity: Low]
Should this cite nested_vmx_restore_host_state() instead of
load_vmcs12_host_state()?

In arch/x86/kvm/vmx/nested.c, load_vmcs12_host_state() unconditionally
calls kvm_set_dr(vcpu, 7, 0x400).  The WARN_ON(kvm_set_dr(vcpu, 7,
vmcs_readl(GUEST_DR7))) is in nested_vmx_restore_host_state(), which
__nested_vmx_vmexit() calls on an early L2 VM-entry failure.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/1796624047.6B164EAE=
.005.4jjWyQ5vCgz6KRR@fangwg01?part=3D1
