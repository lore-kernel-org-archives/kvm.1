Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839841;
	b=K0viAZfvnREjVDQZ0fZjq5rYcDXPwKFUlDqBykXQ/fDYUUyit+fJ6EGsroSAoZt5Ykef
	 w5H+1sybKjAEDJM9nPiPU05Ryp32b0suG6zRRGI7mijsn32RRM+U7S8XRo4n3O+geDAgu
	 fpLLLNrBjFpyaQqp93cZampQTuUqZkwqjv7dmcb9lQeiR1prXSXzIMO4lUIJkfChe36hl
	 3HZWWeVNFlrDVrq2sj30uCtWLWogeyKrS7NRJ7pGru7xgmabqJUVDcOa73zTr7ip6dxVr
	 F7HqbS95qIgMfqJ/HpZ6fvn4/vxZ7QaGKQH/AJhpG7nypswsawgCg7ZZA/LiHfVmOzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839841;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=v0nerrcCOW7maRyymKRUXr029yxAD1OFcEBnINvlAk0=;
	b=klH4dBlNLOsNkJRrpc/6bayYeYw4AMpBo6e/yaieUEcfjQPsrZCjaNNgCZ5HGvjsfSE2
	 h4MroJjGT7zG7lYlPCz/a3u9brmwN3anudvBgKpUal53o+Ge4J2J3+XJFTK/RxnbTO6MG
	 7/dIOlAEKP+gRrcdp5QkeToou+huC45SqqcplAmdgy5SecLQXgEWQ3sxzJBtCFIYbHb8W
	 APwT1pQ2DvSe7PCvUCPkDdJUkMBVhcTyKGf44Sb1MCZSAG9FvJKRf578LHSbL7B5erdAQ
	 UQnMBJYxfT9mU6Vyig2w4G5WQ/qdGmjPG0a8MxdiNqWIH34TxsrJ3kaY2ObmRaiox1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VTlN04O9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D74AC606A335
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 07:57:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VTlN04O9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54D681F000D9;
	Mon, 21 Dec 2026 07:57:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797839841;
	bh=v0nerrcCOW7maRyymKRUXr029yxAD1OFcEBnINvlAk0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VTlN04O9dwwpf4/nimiPQwpOfod1aumEFEG9/l5ZhD7gSjK3+kJbsdg9YpWHpAlAE
	 1sALIHFzbU4StSKJdG4Cgp46Xo6xUn+UTThL4EHUoSuVnDrkEm1XCvT3GFxbPtiSB2
	 IpH4o6SAp56x//xPxqGSygcR6NGgq71bJdb1BKQ3N9YU4KDxqLi0jBE+axbEUJRMwx
	 8ltUh7sHNM3iIn1HZc9SeDfcWlkuAhhuwbOI95oNG0xCWmoJfnzKgnOvctOxrJakrR
	 EULRVrPuq+WTfgEVtjx6sKV/2F+hFKHeopR4bu376/JC256PFfnHZA8zO60WL9Q3AN
	 RaSjdNbQenCnA==
Message-ID: <sashiko-outbox-281155@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 01/10] KVM: riscv: Introduce backend operations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruoqing He" <ruoqing.he@lingcage.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261221073308.3706469-2-ruoqing.he@lingcage.com>
References: <20261221073308.3706469-1-ruoqing.he@lingcage.com>
 <20261221073308.3706469-2-ruoqing.he@lingcage.com>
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
Date: Mon, 21 Dec 2026 07:57:20 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] KVM: riscv: stats fds fail to pin kvm-riscv-h.ko, causing UAF
  on unload
- [Medium] KVM: riscv: missing module autoloading for kvm-riscv-h breaks
  modprobe kvm
- [Medium] KVM: riscv: kvm_riscv_nacl_exit() leaves four NACL feature
  static keys enabled
- [Low] KVM: riscv: missing forward declarations in asm/kvm_riscv_ops.h
- [Low] KVM: riscv: asm/kvm_types.h suppresses EXPORT_SYMBOL_FOR_KVM
  while kvm.ko builds
- [Low] KVM: riscv: use EXPORT_SYMBOL_FOR_KVM_INTERNAL instead of
  EXPORT_SYMBOL_GPL
- [Low] KVM: riscv: duplicate MODULE_LICENSE and MODULE_DESCRIPTION in
  backend.c
--

commit 7aac5f6b8f06d2fca18f61b5494e05385dc8653e
Author: Ruoqing He <ruoqing.he@lingcage.com>

KVM: riscv: Introduce backend operations

This commit introduces struct kvm_riscv_ops so kvm.ko dispatches
architecture hooks to a registered backend module, and moves the
H-extension implementation into a separate kvm-riscv-h.ko module.

> diff --git a/arch/riscv/include/asm/kvm_riscv_ops.h b/arch/riscv/include/=
asm/kvm_riscv_ops.h
> new file mode 100644
> index 0000000000000..9fd7229d490b2
> --- /dev/null
> +++ b/arch/riscv/include/asm/kvm_riscv_ops.h
> @@ -0,0 +1,104 @@

[ ... ]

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
Is this header missing forward declarations for struct kvm_sregs,
struct kvm_fpu, struct kvm_translation, struct kvm_regs,
struct kvm_mp_state, and struct kvm_guest_debug?

Including asm/kvm_riscv_ops.h standalone or before linux/kvm_host.h scopes
those struct tags to the parameter lists and causes incompatible function
pointer type errors.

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
Is it safe to suppress EXPORT_SYMBOL_FOR_KVM() here when arch/riscv/kvm/Mak=
efile
unconditionally builds kvm.o via obj-$(CONFIG_KVM) +=3D kvm.o?

Unlike x86, where KVM_X86 gates building kvm.o on at least one backend being
enabled, CONFIG_KVM=3Dm with CONFIG_KVM_RISCV_H=3Dn still builds kvm.ko.  T=
his
contradicts the comment and the contract in include/linux/kvm_types.h, and
will break modular kvm.ko builds as soon as core KVM code calls any
EXPORT_SYMBOL_FOR_KVM() symbol.

[ ... ]

> diff --git a/arch/riscv/kvm/backend.c b/arch/riscv/kvm/backend.c
> new file mode 100644
> index 0000000000000..deaf08eff9264
> --- /dev/null
> +++ b/arch/riscv/kvm/backend.c
> @@ -0,0 +1,628 @@

[ ... ]

> +EXPORT_SYMBOL_GPL(kvm_riscv_backend_register);

[Severity: Low]
Should this and the other 44 newly exported KVM-internal RISC-V symbols
across aia.c, aia_device.c, aia_imsic.c, backend.c, isa.c, and nacl.c use
EXPORT_SYMBOL_FOR_KVM_INTERNAL() instead of EXPORT_SYMBOL_GPL()?

This patch already sets up KVM_SUB_MODULES and uses
EXPORT_SYMBOL_FOR_KVM_INTERNAL() for the generic symbols in virt/kvm/.
Using EXPORT_SYMBOL_GPL() here exposes internal hooks, static keys, and
per-CPU NaCl state globally and keeps ksymtab entries even when built-in.

[ ... ]

> +MODULE_LICENSE("GPL");
> +MODULE_DESCRIPTION("RISC-V KVM core and backend dispatcher");

[Severity: Low]
Are these MODULE_LICENSE and MODULE_DESCRIPTION tags redundant?
virt/kvm/kvm_main.c is linked into the same kvm.ko module and already emits
both, resulting in duplicate license and conflicting description modinfo
entries.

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

[Severity: High]
Can kvm-riscv-h.ko be unloaded while a VM is still alive via a stats fd,
causing a use-after-free?

kvm_init() sets .owner to the backend module on kvm_chardev_ops,
kvm_vm_fops, kvm_vcpu_fops, and kvm_device_fops, but kvm_vm_stats_fops,
kvm_vcpu_stats_fops, and stat_fops_per_vm in virt/kvm/kvm_main.c keep
.owner =3D THIS_MODULE (kvm.ko, or NULL when built-in) even though they hold
a kvm->users_count reference.  If userspace keeps a KVM_GET_STATS_FD fd open
and closes /dev/kvm, VM, and vCPU fds, kvm-riscv-h.ko's refcount drops to 0:

CPU0 (rmmod kvm-riscv-h)          CPU1 (stats fd close)
riscv_kvm_exit()
  kvm_exit()
    kmem_cache_destroy(...)
  kvm_riscv_teardown()            kvm_vm_stats_release()
                                    kvm_put_kvm()
                                      kvm_destroy_vm()
                                        kvm_arch_destroy_vm()
                                          ops =3D READ_ONCE(riscv_kvm_ops)
  kvm_riscv_backend_unregister()
    WRITE_ONCE(riscv_kvm_ops, NULL)
<unmap kvm-riscv-h.ko>                    ops->destroy_vm(kvm)
                                            <-- use-after-free

Even without racing, rmmod destroys kvm_vcpu_cache while vCPUs are still
allocated, frees per-CPU NaCl shared memory and the SGEI IRQ while active,
and causes a later kvm_arch_destroy_vm() to see NULL and leak VM resources.
Assigning the backend module to those three stats file_operations structs
in kvm_init() (and synchronizing readers before unmapping) would keep the
backend pinned until the VM is destroyed.

> +
> +MODULE_LICENSE("GPL");
> +MODULE_DESCRIPTION("RISC-V Hypervisor extension KVM backend");

[Severity: Medium]
Does splitting kvm-riscv-h.ko without any module autoloading alias break
existing modular setups (including arch/riscv/configs/defconfig, where
CONFIG_KVM=3Dm)?

With riscv_kvm_init() moved here, modprobe kvm now succeeds silently
without creating /dev/kvm, and unlike other architectures with split KVM
modules, kvm-riscv-h.ko declares neither MODULE_ALIAS_MISCDEV(KVM_MINOR)
nor MODULE_ALIAS("devname:kvm") (nor a softdep from kvm.ko).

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
Does kvm_riscv_nacl_exit() leave the four NACL sub-feature static keys
enabled in kvm.ko after freeing and NULLing nacl->shmem?

kvm_riscv_nacl_init() enables kvm_riscv_nacl_sync_csr_available,
kvm_riscv_nacl_sync_hfence_available, kvm_riscv_nacl_sync_sret_available,
and kvm_riscv_nacl_autoswap_csr_available, which now persist in kvm.ko
after kvm-riscv-h.ko unloads or fails initialization.  Helpers such as
ncsr_write() and kvm_riscv_vcpu_aia_load() test
kvm_riscv_nacl_sync_csr_available() directly without checking
kvm_riscv_nacl_available(), so any call after teardown would dereference a
NULL nacl_shmem() pointer.  Disabling all four sub-feature static keys
before freeing nacl->shmem avoids leaving stale keys enabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221073308.3706=
469-1-ruoqing.he@lingcage.com?part=3D1
