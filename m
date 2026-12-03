Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796282164;
	b=necOUKA0bR0kd01fY8++7xZ9yUQCSGuMYrlGhsx3Cp9xxD9KRxLnUCh1FxFIbO00jlPn
	 XTuu3r5JuujLnSwE2IBlG9wPx9M5FC2TvQ/tDZuSObArtyoXBnnD2B8u2/5p5rKwz/Sow
	 Z2SrxTBT+JbCy/BSVMKB54db+BPzcq0096zce7fAZKAVx6yOz0eL8WCW1Yk5gy9OwwUzn
	 4sVSFvEHUKSQEKFUCUCTSs5RdIxF4p/J62DioezL63eG/ypvb73bvZXTHOYCSu9/Qczuz
	 XG3qWU3MF01xoiGsNiBTO4NU4hYrXgIiQweCH34XbirP6ySsiqwB3rb8DGnqwK8CRyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796282164;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=dlUMsY47xmaF9k9MP2XG6i3WJYFrdNb1PelwWd1iD7Y=;
	b=LY4Bad1egLjX+Njuo7h/CucRZ0teB1YuFy0DueBAXTfZ0dJzKeDcI4Q1J7QcncNMcC5g
	 UNzZGUMKs1Vn/znyA4wBI6/QmPVzqXwVlkIS4VbjRvuirpLzSo1V8R5FeZCjG97CwIYSc
	 Kbs05pj4BuxPc7WvXEfLxcuVx076ST4LK2QWtdrIjlPfJBFhOYoDCaX/RuueoTKvhpn4R
	 gdylS4cYHzuIVWQCjyYVrXLomWHT8Db8DShrgQDkH0PAjFb1rBCr/Xbx5ICmWPPyHWo9O
	 nLUsKuC0NSmHNZbuCDVKN+wr0QYxVKCLFdH2g0Pp8SxW0DU/9DzhQw0rjH6xlslvwPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Or4uReWw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6717B606A322
	for <kvm@vger.kernel.org>; Thu,  3 Dec 2026 07:16:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Or4uReWw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D900F1F000C1;
	Thu,  3 Dec 2026 07:16:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796282164;
	bh=dlUMsY47xmaF9k9MP2XG6i3WJYFrdNb1PelwWd1iD7Y=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Or4uReWwJ1/1rRnhj8KrxMiM+gtC3c2XtvxF6VI4vhsIBVxhZpyV6+GxdCsjbiaWL
	 t9yj+6xMd0fPGu1a6kz7bsnvKRZM9v22X7seeQIfmYobkXvKstZNwVV9PlMpLwiJ2O
	 jx5QGL2LZ3vSaS8CyHXPJDTb44M9s+/cIjNA2vtZ+VdZtobBtOQ0Agnf5/YkQh1cDF
	 z8KrF+BWb/5HSt61ZpGq777h1WXesPAo0PF/p1dls69m2IA4bgyxmz0QXn93hS0YxC
	 8nrm98Vh1fzqktJMqZj6meLFegSalpEC5rkQI86SzMEA5XxAkzRHgfvn9IwadAJFqb
	 r4C3BX8kW0lZw==
Message-ID: <sashiko-outbox-247271@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] KVM: VMX: Support the secondary VM-exit controls
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sohil Mehta" <sohil.mehta@intel.com>, kvm@vger.kernel.org
In-Reply-To: <20261203065149.2952509-2-sohil.mehta@intel.com>
References: <20261203065149.2952509-1-sohil.mehta@intel.com>
 <20261203065149.2952509-2-sohil.mehta@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 07:16:03 +0000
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
- [Low] KVM: VMX: evmcs_sanitize_exec_ctrls() omits
  vmcs_conf->vmexit_2nd_ctrl
--

commit c3fad2255d445005d76a89541e2fce2975f5ba30
Author: Xin Li (Intel) <xin@zytor.com>

KVM: VMX: Support the secondary VM-exit controls

This commit adds the VMCS field, controls shadow, and vmcs_config plumbing
for the 64-bit secondary VM-exit controls, activating them in vmcs01 when
supported and copying them into vmcs02.

> diff --git a/arch/x86/kvm/vmx/vmx.c b/arch/x86/kvm/vmx/vmx.c
> index 68fa251dda600..3752a86c3fca6 100644
> --- a/arch/x86/kvm/vmx/vmx.c
> +++ b/arch/x86/kvm/vmx/vmx.c

[ ... ]

> @@ -2935,6 +2951,7 @@ static int setup_vmcs_config(struct vmcs_config *vm=
cs_conf,
>  	vmcs_conf->cpu_based_2nd_exec_ctrl =3D _cpu_based_2nd_exec_control;
>  	vmcs_conf->cpu_based_3rd_exec_ctrl =3D _cpu_based_3rd_exec_control;
>  	vmcs_conf->vmexit_ctrl         =3D _vmexit_control;
> +	vmcs_conf->vmexit_2nd_ctrl     =3D _vmexit_2nd_control;
>  	vmcs_conf->vmentry_ctrl        =3D _vmentry_control;
>  	vmcs_conf->misc	=3D misc_msr;

[Severity: Low]
Should evmcs_sanitize_exec_ctrls() also sanitize vmcs_conf->vmexit_2nd_ctrl?

setup_vmcs_config() calls evmcs_sanitize_exec_ctrls() right after this when
enlightened_vmcs is enabled.  In arch/x86/kvm/vmx/vmx_onhyperv.c, it strips
VM_EXIT_ACTIVATE_SECONDARY_CONTROLS from vmcs_conf->vmexit_ctrl, but leaves
vmcs_conf->vmexit_2nd_ctrl untouched.

KVM_OPTIONAL_VMX_SECONDARY_VM_EXIT_CONTROLS is 0 today, so this is latent.
Once a feature sets a bit there, Hyper-V eVMCSv1 leaves vmexit_2nd_ctrl
non-zero despite lacking SECONDARY_VM_EXIT_CONTROLS, so capability checks
on vmcs_config.vmexit_2nd_ctrl would falsely report support.

Adding a 0ULL mask in arch/x86/kvm/vmx/hyperv_evmcs.h and sanitizing
vmexit_2nd_ctrl in evmcs_sanitize_exec_ctrls(), matching
EVMCS1_SUPPORTED_3RDEXEC for cpu_based_3rd_exec_ctrl, would keep vmcs_config
consistent under eVMCS.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203065149.2952=
509-1-sohil.mehta@intel.com?part=3D1
