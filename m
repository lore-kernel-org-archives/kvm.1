Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839830;
	b=DP5Kv8NHpkN7a9H7M0QrRkEBWkSEJUO5GTpd4apPkwlKjvb9XWIb+9YioCfCKP46fryP
	 cGNKrgIq3JQqpsc1rSreT+1qgQsxG1W0GUHimmBd+rWAIJcPEed2KVXPX11ppQD/K8IWV
	 fYGPUH/+UeVgBR1M5eI9l/7mKEZMp0yruSNwf614rLBolzrYpdVd5iB6blzu3d0CnbCdL
	 aLAoUkBYOQkwhYlW+iK70teBhTvo0hrx9pODTgLCmaLOsLukoYXuPfU4UqJm7ASQ2ZXUH
	 tjwcbGKLmjetoAHZoBrsiRjtNf+wTol/zT2GkfN+BqiD4gYs1/qrq2tMnfLnnIu1K9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839830;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ygge0V5cP/TDh/GemAd3uOnzTyDJHZb6Z3Hgp/KRSUc=;
	b=2rMoRQO0DO9wx4ThxpTvmRRgalv0yLU4VxA1SfvjbyJKkl9QNh1mN5X1lu1EwYAJRQyT
	 3UXGnU803xg/YIUqoqcUttUOzE8OU01mV8oKa3yIYtbN65NQIG/ptkXAKoQQ68cWr/Up0
	 gLCK/fYWMNcOcfc7VzZFg3EqhCLzbdEXriv4rAFqxCz4WkkGMLs+kDz8qgKl5zVtlSUDq
	 Hat0s1GXsO7x95mxcZD6ZHORG91gv/P570D6IpIqmXqJn84QeyFtJC52PVoYQO12fArQE
	 JeNOclGAOJg7NuNcFyjM4c8nrunHV/dgJBSLZrxi0/yakG2MGS049kJ7SIfu8ezqjyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YYGVKxl0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14767606A335
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 07:57:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YYGVKxl0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F9561F000D9;
	Mon, 21 Dec 2026 07:57:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797839829;
	bh=Ygge0V5cP/TDh/GemAd3uOnzTyDJHZb6Z3Hgp/KRSUc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YYGVKxl0p/f6aDQdYoeZ23749ih0V2GF/QnCra4NaHlz5QGcXRZUYL/b96sRqraYc
	 BZIdzSS3hdX3eBntBJ6+QUb6BNwgiCee8ANtxgnRhp40Qixr/0JKkXEd8SsAuHVQyZ
	 o7ogzun4aMr4JbSe8Ey57GP5csXilQr9UOC0INDtoTUSI7m7L6WSS7z563fMDVGG9Y
	 LEIMjyIbt4+xXJiMdztSofJNel+JnHMeX3HL7gg/gwAG4owuY9MBgpR0mLDnRFPTIK
	 GpPKAg1XwDK30j9ygGYG4EIpDCy3NVV++fO3MpG3/D91WfG9+zWlutHD5A0WotEuXO
	 8hztfSojctPdw==
Message-ID: <sashiko-outbox-281154@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 01/10] KVM: riscv: Introduce backend operations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruoqing He" <ruoqing.he@lingcage.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261221073645.3768556-2-ruoqing.he@lingcage.com>
References: <20261221073645.3768556-1-ruoqing.he@lingcage.com>
 <20261221073645.3768556-2-ruoqing.he@lingcage.com>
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
Date: Mon, 21 Dec 2026 07:57:09 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] KVM: riscv: missing module autoloading for kvm-riscv-h.ko
- [Medium] KVM: riscv: kvm_riscv_nacl_exit() leaves NaCl feature static
  keys enabled
- [Low] KVM: riscv: internal exports use EXPORT_SYMBOL_GPL not
  KVM_INTERNAL
- [Low] KVM: riscv: kvm_riscv_ops.h fails standalone compilation
- [Low] KVM: riscv: kvm.o built without backends violates kvm_types.h
  export gate
--

commit 9fe5ac59002c807b76f6e2835594f6861f6fdf57
Author: Ruoqing He <ruoqing.he@lingcage.com>

KVM: riscv: Introduce backend operations

This commit introduces struct kvm_riscv_ops to dispatch architecture hooks
from kvm.ko to a registered backend module, and moves the H-extension
implementation into kvm-riscv-h.ko while keeping shared dispatch, stats, AI=
A,
and NaCl code in kvm.ko.

> diff --git a/arch/riscv/include/asm/kvm_riscv_ops.h b/arch/riscv/include/=
asm/kvm_riscv_ops.h
> new file mode 100644
> index 0000000000000..9fd7229d490b2
> --- /dev/null
> +++ b/arch/riscv/include/asm/kvm_riscv_ops.h
> @@ -0,0 +1,104 @@
> +/* SPDX-License-Identifier: GPL-2.0 */
> +/*
> + * RISC-V KVM backend operations.
> + */
> +#ifndef __ASM_KVM_RISCV_OPS_H
> +#define __ASM_KVM_RISCV_OPS_H
> +
> +#include <linux/kvm_types.h>
> +#include <linux/mm_types.h>
> +
> +struct kvm;
> +struct kvm_vcpu;
> +struct file;
> +struct vm_fault;
> +struct kvm_memory_slot;
> +struct kvm_gfn_range;
> +struct kvm_enable_cap;
> +struct kvm_pre_fault_memory;
> +enum kvm_mr_change;

[ ... ]

> +	void (*commit_memory_region)(struct kvm *kvm,
> +				struct kvm_memory_slot *old,
> +				const struct kvm_memory_slot *new,
> +				enum kvm_mr_change change);
> +	int (*prepare_memory_region)(struct kvm *kvm,
> +				const struct kvm_memory_slot *old,
> +				struct kvm_memory_slot *new,
> +				enum kvm_mr_change change);

[ ... ]

> +	int (*vcpu_get_sregs)(struct kvm_vcpu *vcpu,
> +				  struct kvm_sregs *sregs);
> +	int (*vcpu_set_sregs)(struct kvm_vcpu *vcpu,
> +				  struct kvm_sregs *sregs);
> +	int (*vcpu_get_fpu)(struct kvm_vcpu *vcpu, struct kvm_fpu *fpu);
> +	int (*vcpu_set_fpu)(struct kvm_vcpu *vcpu, struct kvm_fpu *fpu);
> +	int (*vcpu_translate)(struct kvm_vcpu *vcpu,
> +				  struct kvm_translation *tr);
> +	int (*vcpu_get_regs)(struct kvm_vcpu *vcpu, struct kvm_regs *regs);
> +	int (*vcpu_set_regs)(struct kvm_vcpu *vcpu, struct kvm_regs *regs);
> +	int (*vcpu_get_mpstate)(struct kvm_vcpu *vcpu,
> +				    struct kvm_mp_state *mp_state);
> +	int (*vcpu_set_mpstate)(struct kvm_vcpu *vcpu,
> +				    struct kvm_mp_state *mp_state);
> +	int (*vcpu_set_guest_debug)(struct kvm_vcpu *vcpu,
> +					struct kvm_guest_debug *dbg);

[Severity: Low]
Can this header compile standalone or when included before linux/kvm_host.h?

It forward-declares enum kvm_mr_change and then passes it by value in
commit_memory_region and prepare_memory_region, which fails while the enum
is incomplete. It also references struct kvm_sregs, kvm_fpu, kvm_translatio=
n,
kvm_regs, kvm_mp_state, and kvm_guest_debug without including uapi/linux/kv=
m.h
or forward-declaring them, scoping them to the parameter lists and causing
-Wvisibility warnings and incompatible pointer types.

> diff --git a/arch/riscv/include/asm/kvm_types.h b/arch/riscv/include/asm/=
kvm_types.h
> index e15765f98d7ad..bb4591be26cc1 100644
> --- a/arch/riscv/include/asm/kvm_types.h
> +++ b/arch/riscv/include/asm/kvm_types.h
> @@ -2,6 +2,21 @@
>  #ifndef _ASM_RISCV_KVM_TYPES_H
>  #define _ASM_RISCV_KVM_TYPES_H
> =20
> +#if IS_MODULE(CONFIG_KVM_RISCV_H) && IS_MODULE(CONFIG_KVM_PVM)
> +#define KVM_SUB_MODULES kvm-riscv-h,kvm-pvm
> +#elif IS_MODULE(CONFIG_KVM_RISCV_H)
> +#define KVM_SUB_MODULES kvm-riscv-h
> +#elif IS_MODULE(CONFIG_KVM_PVM)
> +#define KVM_SUB_MODULES kvm-pvm
> +#else
> +#undef KVM_SUB_MODULES
> +/*
> + * Don't export symbols for KVM without backend modules, as kvm.ko is bu=
ilt
> + * only if at least one backend module is enabled.
> + */
> +#define EXPORT_SYMBOL_FOR_KVM(symbol)
> +#endif

[Severity: Low]
Does suppressing EXPORT_SYMBOL_FOR_KVM() here match how kvm.o is actually
built?

The #else branch assumes kvm.ko is built only when at least one backend
module is enabled, matching the precondition in include/linux/kvm_types.h,
but arch/riscv/kvm/Makefile unconditionally builds obj-$(CONFIG_KVM) +=3D k=
vm.o.
Enabling CONFIG_KVM with no backend selected still builds an unusable kvm.ko
(without /dev/kvm) or dead built-in code. Gating kvm.o behind an intermedia=
te
Kconfig symbol (like x86's KVM_X86) would align the build with this export
gate.

[ ... ]

> diff --git a/arch/riscv/kvm/backend.c b/arch/riscv/kvm/backend.c
> new file mode 100644
> index 0000000000000..deaf08eff9264
> --- /dev/null
> +++ b/arch/riscv/kvm/backend.c
> @@ -0,0 +1,628 @@

[ ... ]

> +	mutex_unlock(&riscv_kvm_backend_lock);
> +	return rc;
> +}
> +EXPORT_SYMBOL_GPL(kvm_riscv_backend_register);

[Severity: Low]
Should these internal RISC-V KVM exports use EXPORT_SYMBOL_FOR_KVM_INTERNAL=
()
instead of EXPORT_SYMBOL_GPL()?

This commit defines KVM_SUB_MODULES and uses EXPORT_SYMBOL_FOR_KVM_INTERNAL=
()
for the core exports in virt/kvm/, but all 45 newly exported internal symbo=
ls
across aia.c, aia_device.c, aia_imsic.c, backend.c, isa.c, and nacl.c use
EXPORT_SYMBOL_GPL(). That exposes private KVM state (such as internal static
keys and per-CPU kvm_riscv_nacl) to arbitrary GPL modules and adds unnecess=
ary
ksymtab entries when KVM and its backend are built-in.

[ ... ]

> diff --git a/arch/riscv/kvm/main.c b/arch/riscv/kvm/main.c
> index 0725c8e03c6ad..19024715c9a55 100644
> --- a/arch/riscv/kvm/main.c
> +++ b/arch/riscv/kvm/main.c

[ ... ]

> @@ -276,5 +284,9 @@ static void __exit riscv_kvm_exit(void)
>  		cpu_pm_unregister_notifier(&kvm_riscv_cpu_pm_nb);
> =20
>  	kvm_riscv_teardown();
> +	kvm_riscv_backend_unregister(&kvm_riscv_h_ops);
>  }
>  module_exit(riscv_kvm_exit);
> +
> +MODULE_LICENSE("GPL");
> +MODULE_DESCRIPTION("RISC-V Hypervisor extension KVM backend");

[Severity: Medium]
Will modular RISC-V KVM setups lose /dev/kvm autoloading after this split?

arch/riscv/configs/defconfig sets CONFIG_KVM=3Dm, and existing userspace and
boot flows expect modprobe kvm or /dev/kvm access to bring up KVM. After
moving kvm_init() into kvm-riscv-h.ko, modprobe kvm succeeds without exposi=
ng
/dev/kvm, and kvm-riscv-h.ko declares no MODULE_DEVICE_TABLE,
MODULE_ALIAS_MISCDEV(KVM_MINOR), or devname alias to autoload it.

[ ... ]

> diff --git a/arch/riscv/kvm/nacl.c b/arch/riscv/kvm/nacl.c
> index 87bcdc0c76ec5..de3e02b59f265 100644
> --- a/arch/riscv/kvm/nacl.c
> +++ b/arch/riscv/kvm/nacl.c

[ ... ]

> @@ -109,7 +118,9 @@ void kvm_riscv_nacl_exit(void)
>  		nacl->shmem =3D NULL;
>  		nacl->shmem_phys =3D 0;
>  	}
> +	static_branch_disable(&kvm_riscv_nacl_available);
>  }
> +EXPORT_SYMBOL_GPL(kvm_riscv_nacl_exit);

[Severity: Medium]
Does kvm_riscv_nacl_exit() leave the four NaCl feature static keys enabled
after freeing nacl->shmem?

kvm_riscv_nacl_init() enables kvm_riscv_nacl_sync_csr_available,
kvm_riscv_nacl_sync_hfence_available, kvm_riscv_nacl_sync_sret_available,
and kvm_riscv_nacl_autoswap_csr_available before allocating per-CPU shared
memory, whereas kvm_riscv_nacl_exit() only disables kvm_riscv_nacl_availabl=
e.

Because nacl.o now stays resident in kvm.ko after kvm-riscv-h.ko unloads (or
if alloc_pages() fails during init), those four keys remain enabled with
nacl->shmem set to NULL. Shared helpers in kvm.ko such as ncsr_write() and
kvm_riscv_vcpu_aia_load() test kvm_riscv_nacl_sync_csr_available() directly
without checking kvm_riscv_nacl_available(), so any subsequent call would
hit a NULL pointer dereference. Disabling all four feature static keys in
kvm_riscv_nacl_exit() would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221073645.3768=
556-1-ruoqing.he@lingcage.com?part=3D1
