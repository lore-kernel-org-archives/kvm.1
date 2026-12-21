Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797872103;
	b=HurBxXXU75e/BzuBUnSZSZ7tB9e2RoSMsL0D524lYarNCgVWXwTiaGuLnGtOCNLJTfkh
	 IkQY7Y/u0D6z0kfbbogOVW8DLhI3hzRxqKE8Vel8PDEWYIc90Hv51d/9jFIrjDlXyf5E0
	 mk5ZCeZntxMal+gFhSOFFdqqrU3sZqNHUp6aH7s4+0TObFozyItU5KhQFid6/tqgPXShY
	 7pFbElT9opC/oc736VPlj9TrUCVydJm6+oHapr/Frl0JARx4SF6WlDpHnY+GNC1favWh6
	 /iQTOjuaPFlTklULKh+PzvzO7E0pP3YGzR9sC+M33G7b9l84sWvkhzMSuMp6B9O1yig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797872103;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vTHnu2FxfTWY40o8vJY+u3473iaDQCA441Sh43hMKh0=;
	b=ajIpkY6gXoDD8brfMM8LkkeAnrPiXI2ZhoqmAx71KYW3Z1l5kmbz2XJwGyzzyxHHvTOC
	 NkbqHf4QZRXzCZJCpJ4836iQnS/3winb4pFYXjAmgIzf0mWjwbHetlag51WP8OL0foUVi
	 r4l01lqWpzrH3MV02aHQMSZlQ3aVbDBpFh1VtaFUbCbtsonYQExEr0y24de+YRN+h9m9b
	 PVeiYNtdRT4t6Zp/BtrK5lTWCeuXKKrkFEv7qmj+Kk5tYc4qaaRzNoWqfpDr8ihwQx5z7
	 3ZDxOtYofHHPmdHMLggAuB/FHwTq9zFRKjUhtp6vpgTHM0S8GXCX4A00jM0W48dKt9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V4Uidf9X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49DB3606A31A
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 16:55:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V4Uidf9X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFAFE1F000D9;
	Mon, 21 Dec 2026 16:55:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797872102;
	bh=vTHnu2FxfTWY40o8vJY+u3473iaDQCA441Sh43hMKh0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=V4Uidf9X1oCtLTa/WyyxBB26PiRn1lRguBoYvpGgRViWVN+dl2hvpUoq0YE+HoUiE
	 m6do0OoKmJjSYCAbWKtJyf3/zJ4qmYuJ7XuSmDKFL7htzBAiq8XEHteB5K0zEcp6kG
	 uwVMozEbMJKgKs5I0xpChI6JgOYD7Bmy+zRldiU+J+xpnjRGiWkXtziKKEsRLT4Zeq
	 Mffa/dWz+WuWsAd8/rN9e2pPyOB/RvNTo4eHATE05ZMuwN22EMsh4bOornCaH1/9uP
	 mhqqHMEB8+S91JdeDzNEYsVkpD4aOSSJgMP9BDjRpm7YWIVOdGOD7Zw2JWQUllL7Aa
	 1eFtpOlquilUA==
Message-ID: <sashiko-outbox-281968@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 6/7] x86/virt/tdx: Re-initialize the extensions on
 runtime TDX module update
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xu Yilun" <yilun.xu@linux.intel.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261222-tdx-module-ext-v7-6-712075981c3c@linux.intel.com>
References: <20261222-tdx-module-ext-v7-0-712075981c3c@linux.intel.com>
 <20261222-tdx-module-ext-v7-6-712075981c3c@linux.intel.com>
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
Date: Mon, 21 Dec 2026 16:54:58 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] x86/virt/tdx: partial update state if
  reinit_tdx_module_extensions() fails
- [Medium] x86/virt/tdx: all-CPU IRQ-off stall from tdx_ext_init() in
  stop_machine()
--

commit d05989279d58d2c3a0eb171ed6fa97ea7c468383
Author: Xu Yilun <yilun.xu@linux.intel.com>

x86/virt/tdx: Re-initialize the extensions on runtime TDX module update

This commit drops __init from tdx_ext_init() and adds
reinit_tdx_module_extensions() to re-initialize TDX module extensions via
TDH.EXT.INIT during runtime updates in tdx_module_run_update().

> diff --git a/arch/x86/virt/vmx/tdx/tdx.c b/arch/x86/virt/vmx/tdx/tdx.c
> index 5e00a6f8d013a..c560dfb1d38d2 100644
> --- a/arch/x86/virt/vmx/tdx/tdx.c
> +++ b/arch/x86/virt/vmx/tdx/tdx.c

[ ... ]

> @@ -1558,6 +1571,10 @@ int tdx_module_run_update(void)
>  	if (ret)
>  		return ret;
> =20
> +	ret =3D reinit_tdx_module_extensions();
> +	if (ret)
> +		return ret;
> +
>  	ret =3D get_tdx_sys_info_version(&tdx_sysinfo.version);
>  	/*
>  	 * Only fails if there is something unexpected

[Severity: Medium]
Does returning early here leave the host and the TDX module in a diverged
state when reinit_tdx_module_extensions() fails?

By this point TDH_SYS_UPDATE has already succeeded, tdx_module_shutdown()
has cleared tdx_module_state.initialized, and tdx_fw_write() does no
rollback.  If an incompatible update image makes TDH.EXT.INIT fail,
tdx_sysinfo.version stays stale and tdx_module_state.initialized stays fals=
e.

KVM caches the tdx_sysinfo pointer once in tdx_hardware_setup() and keeps
issuing SEAMCALLs against the new module with uninitialized extensions,
while tdx_get_sysinfo() returns NULL and /sys/devices/faux/tdx_host/version
fails with -ENXIO, blocking userspace from checking the active version.

[Severity: Medium]
Can running TDH.EXT.INIT inside stop_machine_cpuslocked() stall all online
CPUs with hard IRQs disabled for hundreds of milliseconds?

Commit "x86/virt/tdx: Make TDX module initialize the extensions" notes that
TDH.EXT.INIT takes on the order of 100s of milliseconds, and
reinit_tdx_module_extensions() runs it on every runtime update whenever
TDX_FEATURES0_EXT is set.

While CPU 0 loops on TDX_INTERRUPTED_RESUMABLE in tdx_ext_init(), all other
online CPUs busy-spin in do_seamldr_install_module() with hard IRQs disabled
and without touch_nmi_watchdog() or rcu_momentary_eqs().

This freezes running TDs and host interrupt handling, conflicting with the
no-visible-impact requirement in Documentation/arch/x86/tdx.rst, and risks
NMI hardlockup or RCU stall warnings when those thresholds are tight.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-tdx-module=
-ext-v7-0-712075981c3c@linux.intel.com?part=3D6
