Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695978;
	b=0O7nGg1WSLrSgSiaNnv+b4A58Ifj1GfjVUxHf7omy1Yzr5b0UXHf05wsoascrAaMvBBA
	 laeyVe26R7hNbNzcbAg1YxwvnfRRJt9e7YoZ50PuHc4cMhkL6QE+3ddfZ/lP86IjjJVEM
	 HyjzuQh9m7AHCtf47MG8hXZFOlH73Q9T8BmXnbpVJxNh7t6rPzJKzA+IFAT/7MnT/uHq/
	 3AVzjSzy7KYvlZzPcysw3Hee8FbdkciAIomvKgvUugXnbSkKYkh0fNCKQJm+e1BCVm2K+
	 vKuBLix04tkWxnpeDqCvsVyRT/NT8LyGk1MvD5uNMkAtQbKl/s9ils0Jm1YXeL6Xz6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695978;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=O6oDd4jkYIYMYphUFUHm+KdiGfn71G3eA7WScaUDOWM=;
	b=0+Dit7uxsZZvdgpO2fMybTesUbTijEtOKXKadUyafsUabngqB9aB+J0mQ492qpHqOOeG
	 JSbZ+qp67v7gvbXXpUwK8csQeT48Uymx7vTAchOFECbwbiaUZ+6TDY3gwCFPVmuJvpCBW
	 TgbsluxV7MU3BI2rOuXKkRLyIXMPjI4MxDE4DI36jiu2Aomj/5bxGTJkHrsnlIDbMOe/O
	 1tM+QDACnoG7od9CHLR/4/KfXCXjGFGH/dfwzQ6QiFbu3wTC4lJC5Bz2Ue4JUUgw9Bmx1
	 cP0RvlddC0AuyPeZ2ajWyZZb2jypNn2xgfmVI9hWotU6EJgrSo8JFaWTWoNJr9Z5+lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WeS0ekfA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AC45606A32F
	for <kvm@vger.kernel.org>; Sat, 19 Dec 2026 15:59:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WeS0ekfA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22F3C1F000D9;
	Sat, 19 Dec 2026 15:59:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797695978;
	bh=O6oDd4jkYIYMYphUFUHm+KdiGfn71G3eA7WScaUDOWM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WeS0ekfAU0LDTCFDU7efVx16Rg9ryVwiTqVhqMMqLdoocrVsYvyv4yUkmqQJzwG7Q
	 HvAPM1ysCeD/RAtf8sMFCsff1YXiVOhxJtHHwlmRVX+bUNj8kPZdOh8H2nzGYaJbkb
	 AEJcNYavHVKZCa6cVnwFQKVHRP/N5LMCLQxn90yASvaNlGOExla9LiNh9zwKdAEf9j
	 fD/0cJzawrNFbbXbyuH75rVIAYACKopoeG1bSZ0uEzUfdgKEhS5t/0dEpjFSsQALlt
	 G+WN+jNBcIwyu0XpTPDQGuyW+E8fZP4AOxh1DMnoQV4zxnPKOfCUtGjVlGtLYnyT14
	 csjVTIPfNtCSQ==
Message-ID: <sashiko-outbox-279635@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] KVM: nVMX: Check SS.DPL and the injected event on
 nested VM-Entry into HLT
Reply-To: sashiko-reviews@lists.linux.dev
To: "Amirmohammad Eftekhar" <amirmohammad.eftekhar@cispa.de>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261219154622.4082832-2-amirmohammad.eftekhar@cispa.de>
References: <20261219154622.4082832-1-amirmohammad.eftekhar@cispa.de>
 <20261219154622.4082832-2-amirmohammad.eftekhar@cispa.de>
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
Date: Sat, 19 Dec 2026 15:59:37 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] kvm: nested_check_guest_non_reg_state() checks stale entry
  event on restore
--

commit ef81844cde39b9f1c42cf2dc3955124162582c46
Author: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>

KVM: nVMX: Check SS.DPL and the injected event on nested VM-Entry into HLT

This commit adds VM-entry consistency checks for GUEST_ACTIVITY_HLT in
nested_check_guest_non_reg_state(), rejecting non-zero SS.DPL and
injected events other than external interrupts, NMIs, #DB, #MC, and
pending MTF VM-exits.

> diff --git a/arch/x86/kvm/vmx/nested.c b/arch/x86/kvm/vmx/nested.c
> index ff677ff641084..9197d4e596bb3 100644
> --- a/arch/x86/kvm/vmx/nested.c
> +++ b/arch/x86/kvm/vmx/nested.c
> @@ -3269,6 +3269,28 @@ static int nested_check_guest_non_reg_state(struct=
 vmcs12 *vmcs12)
>  	    CC(vmcs12->vm_entry_intr_info_field & INTR_INFO_VALID_MASK))
>  		return -EINVAL;
> =20
> +	if (vmcs12->guest_activity_state =3D=3D GUEST_ACTIVITY_HLT) {
> +		u32 intr_info =3D vmcs12->vm_entry_intr_info_field;
> +		u32 type =3D intr_info & INTR_INFO_INTR_TYPE_MASK;
> +		u8 vector =3D intr_info & INTR_INFO_VECTOR_MASK;
> +
> +		/* HLT requires CPL0, i.e. SS.DPL must be 0. */
> +		if (CC(VMX_AR_DPL(vmcs12->guest_ss_ar_bytes)))
> +			return -EINVAL;
> +
> +		/*
> +		 * The only events that can be injected into HLT are external
> +		 * interrupts, NMIs, #DB, #MC and the pending MTF VM-Exit.
> +		 */
> +		if (CC((intr_info & INTR_INFO_VALID_MASK) &&
> +		       type !=3D INTR_TYPE_EXT_INTR &&
> +		       type !=3D INTR_TYPE_NMI_INTR &&
> +		       !(type =3D=3D INTR_TYPE_HARD_EXCEPTION &&
> +			 (vector =3D=3D DB_VECTOR || vector =3D=3D MC_VECTOR)) &&
> +		       !(type =3D=3D INTR_TYPE_OTHER_EVENT && vector =3D=3D 0)))
> +			return -EINVAL;

[Severity: Medium]
Can this reject a valid vmcs12 during KVM_SET_NESTED_STATE when
vm_entry_intr_info_field holds a stale, already-delivered event?

If L1 enters an active L2 with CPU_BASED_HLT_EXITING clear and injects
an event like #PF, vmx_vcpu_run() clears nested_run_pending after
delivery, while vm_entry_intr_info_field keeps INTR_INFO_VALID_MASK set
until prepare_vmcs12() runs on an L2-to-L1 exit.

If L2 then executes HLT before exiting to L1, L0 intercepts it and sets
KVM_MP_STATE_HALTED.  sync_vmcs02_to_vmcs12() exports GUEST_ACTIVITY_HLT
during KVM_GET_NESTED_STATE without clearing vm_entry_intr_info_field.

On restore, vmx_set_nested_state() clears nested_run_pending before
nested_vmx_check_restored_vmcs12() calls nested_vmx_check_guest_state().
Live migration then fails with -EINVAL even though prepare_vmcs02_early()
ignores vm_entry_intr_info_field when nested_run_pending is 0.

Should the vm_entry_intr_info_field check be gated on
nested_run_pending, like the VM_ENTRY_LOAD_IA32_EFER check in
nested_vmx_check_guest_state()?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219154622.4082=
832-1-amirmohammad.eftekhar@cispa.de?part=3D1
