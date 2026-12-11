Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985528;
	b=kWdGcU3HpPIhe+Dr0NY4i4QnxcFv7a0r62Sd51f/TQBnXAiB5emdg08QtZ5FUPH2RFaB
	 WZUnwcq/0MIQKV4Qw+QvPUQIwQ1vuN3spqgw3YAdS+cAfM/G1oyNnSelKdfLcWCKUCs8M
	 FhUOsVTquDF7lzvcR2RKT49/s4W5lfvmwuYKdg08EvxjWGSGLVbs4NxxecDrlKuSGoq+i
	 hIILzerTVDL+kVN0XGKj6rD5xT9fNFeSN81KkDZb0lc44WPFjGzgYaTN3LMHo5Zj5QPkG
	 lzwpe3SlsHF4xqlZ5nANjY3zchzWLPMk5sBkIZTXCQpNB63TMYZQcac1YAIRh4I40/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985528;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=M37UN9EeyhSrgIekcjl0h6cndlhhr/I8Kl2HuX1PAUo=;
	b=PxrPHVvjezJnrHhdTRemDrbZFqyWEm5mqWJ8oUDA845o++MttlRKCfTrqzGDlzP9gP9R
	 w/FBfQ9RzJsp4cKmMciPzMIcBOhz9nfhGZM4PjBZtIJ4EFXR2eG7nCmJ+Ed6W4pEFQzh0
	 I4On+S9GZcPqbSXxg6EvXYnTR1hJOPyDeB5R91iagntcH2Y70r8hOpVVFisSMaJGnOjjd
	 sHaIAp/DsCiNtOvcTdyLSddljjbBN9z4EcYTeVAeQkeM4rSrJmSGVyAuEe2wJnsWJcaW2
	 MwPdWkQvb/6+s3L5qtaZpztJkmifwUmoYJhhbPtREugZekyLZJrmJf4+gKMHal0aLyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fvHpruaX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CCA3606A334
	for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 10:38:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fvHpruaX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B0DF1F0092B;
	Fri, 11 Dec 2026 10:38:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796985528;
	bh=M37UN9EeyhSrgIekcjl0h6cndlhhr/I8Kl2HuX1PAUo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fvHpruaXnIQUgNHGD81BMzfg39qb0mAngpb9BGYulx6QsADbz4f8jUyolk1zvBT/K
	 m6joUSQPTY/8esACRPCVCmzZQ638MdPamv1kzDrm8qdk22tQGSmVskGhhxlFeZK9S3
	 q5pBd0ygVakDYDmaODlioEOcWORJzPfD0kvU4QcRFuU/cbDGK55eA96CRds+aY/xYq
	 BC+EWRmh0jJa9O2CI1AK3u6VQmjsT5JCt6q4dHnmw9RkMiTUIp27pP16kaBA65Enwn
	 SFL6ymqPEC1BMsoRk3TR+zjHQNBCeDVBWGffkGNlBUXEMQoq1I0XR3rUfizzlebdc3
	 w5BBgmu96uHOA==
Message-ID: <sashiko-outbox-263121@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] RISC-V: KVM: Add WFI trap policy control
Reply-To: sashiko-reviews@lists.linux.dev
To: Yuhang.Chen <yhchen312@gmail.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261211095217.604873-1-yhchen312@gmail.com>
References: <CAAhSdy2v1zL2e3o4m5ofkvby1N6hWLLVUirmz1_kY5+uoj=oWw@mail.gmail.com>
 <20261211095217.604873-1-yhchen312@gmail.com>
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
Date: Fri, 11 Dec 2026 10:38:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] RISC-V: KVM: clearing HSTATUS_VTW also disables Zawrs wrs.nto
  traps
--

commit 08523701cea50692646489658d093980b821f486
Author: Yuhang.Chen <yhchen312@gmail.com>

RISC-V: KVM: Add WFI trap policy control

This commit adds a wfi_trap_policy module parameter for RISC-V KVM with
"trap" and "auto" modes, and updates HSTATUS_VTW before each guest entry
based on single_task_running() when set to "auto".

> diff --git a/arch/riscv/kvm/vcpu.c b/arch/riscv/kvm/vcpu.c
> index 570b6864e94c0..4361216a8a7fe 100644
> --- a/arch/riscv/kvm/vcpu.c
> +++ b/arch/riscv/kvm/vcpu.c
> @@ -26,6 +28,69 @@

[ ... ]

> +static bool kvm_riscv_vcpu_wfi_should_trap(void)
> +{
> +	switch (kvm_riscv_wfi_trap_policy) {
> +	case KVM_RISCV_WFI_AUTO:
> +		return !single_task_running();
> +	case KVM_RISCV_WFI_TRAP:
> +	default:
> +		return true;
> +	}
> +}
> +
> +static void kvm_riscv_vcpu_update_wfi_trap(struct kvm_vcpu *vcpu)
> +{
> +	struct kvm_cpu_context *cntx =3D &vcpu->arch.guest_context;
> +
> +	if (kvm_riscv_vcpu_wfi_should_trap())
> +		cntx->hstatus |=3D HSTATUS_VTW;
> +	else
> +		cntx->hstatus &=3D ~HSTATUS_VTW;
> +}

[Severity: Medium]
Does clearing HSTATUS_VTW here also disable Zawrs wrs.nto trapping?

On RISC-V hardware with Zawrs, HSTATUS_VTW controls bounded-time traps for
both WFI and wrs.nto.  KVM relies on wrs.nto traps reaching wrs_insn() ->
kvm_vcpu_on_spin() -> yield_to() to boost a preempted lock-holding vCPU.

Even when the spinning vCPU is alone on its local host CPU, yield_to() still
boosts a preempted peer vCPU on a busy remote CPU (p_rq->nr_running > 1) via
yield_to_task() and resched_curr().

Clearing HSTATUS_VTW under kvm.wfi_trap_policy=3Dauto bypasses this directed
yield and wrs_exit_stat accounting, causing lock-holder preemption spinlock
stalls on partially oversubscribed SMP hosts.

Neither the parameter name nor Documentation/admin-guide/kernel-parameters.=
txt
mentions that clearing HSTATUS_VTW also suppresses Zawrs wrs.nto trapping.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211095217.6048=
73-1-yhchen312@gmail.com?part=3D1
