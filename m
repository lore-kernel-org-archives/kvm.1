Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797840242;
	b=pwSDZ8kSoHijhgVFwpBLt7g6eJIZpNMdzqW2kFof5cI9R8GXBzsPI1NcX49VslYGFSQn
	 4i4nhUM5lHIiJZoc5gEUNN7gFlg3zT8Cb1E76ltaIGv++wHMJpUxkunfVTi01u7QKUcPd
	 Ep3pKGx5AegIuP9wd3/A1ja3mI30c6fWQXUKp0RDgH2zRZnh2dKMa3xYYtCSE8AhDzg34
	 E+FsCi1b58zUsBZe1lX9cyKJ0WV5hYR8Dt1L01qnmAEwSIvaxlFfJ+DHfa+g/2WVeCOm9
	 8CIOTsaX+MHbhpwFBe5yhy9jj3B4g9tHh4AbkJYee3TvweHTK0Y6/hwrDExmoTrZRZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840242;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=68NpFqV+CiwRHUQ4NL3Pkil/OVzqftA4BbiAKMp0kv0=;
	b=1SOFZepaKpF3mmPoqTPsgTiv77u7NZ3nQYCnm3Oscqfta7DrFNFFvT0AJvklVBMpHL6F
	 4VlwIdR8fTMzyiBfxqQtrYEIzBE8eH1048NNxnglSAmtmYa00rDqgoo7diDfTj6x55MM4
	 7vJ1sD60UzmVJZxLJ4cWKlDQCJFr/L7hgSb97c6+FxCrW0tIqcg1QezTqNqG5IltPHR5d
	 k1LdswEbTp8rVebIzQIxqhIUuZRRg4nINl7xZkD3DfAwOYaJrk88EAMJi5xz1tHauVD6s
	 itsNEclfnfhgldTnLl4BGbJim24MW1tDuLvhKVv7cSgUdtRrRIKJ1jRxf3Ure+YHEFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cbdHmrlc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 917F2606A31A
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 08:04:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cbdHmrlc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 185DE1F000D9;
	Mon, 21 Dec 2026 08:04:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797840242;
	bh=68NpFqV+CiwRHUQ4NL3Pkil/OVzqftA4BbiAKMp0kv0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cbdHmrlc3wxOmEvyCai7963GLjaasNHhlVedSO0uSnw7j1tFPBWL+BeeSnPvTsDWW
	 sp5lgru7uQG8RD9YjsrtcuqbaKAvqkQLUm61Nofc4iBLQoutsBHEErM+2FtoLvemMH
	 IyoopPrbHSr+TVkW8nCwvsUZsNGpERIff/fCH0EEyoxZfhluMryLrujxHCNXOFpjdT
	 AuU9H2eYLtfLmlz+FAPAROukgDiRVKnfnf4TdHq90+zZH+vmM7A8ZazEke/oWJn498
	 je42t9ZGzzxTLGyi6SqM2S5Cap2fI8dx80ZVnqMYAmQgf7kXEY1uVo4D4CU5thDMz0
	 nXTJrj5ue2jXA==
Message-ID: <sashiko-outbox-281176@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 08/10] RISC-V: Add PVM guest memory layout
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruoqing He" <ruoqing.he@lingcage.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261221073645.3768556-9-ruoqing.he@lingcage.com>
References: <20261221073645.3768556-1-ruoqing.he@lingcage.com>
 <20261221073645.3768556-9-ruoqing.he@lingcage.com>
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
Date: Mon, 21 Dec 2026 08:04:01 +0000

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [High] riscv: reversed FIX_PVCS_END/FIX_PVCS enum overlaps fixmap and
  panics
- [High] riscv: virt_addr_valid() lacks upper bound after PVM
  PAGE_OFFSET move
- [High] riscv: PVM BPF_JIT_REGION outside MODULES/VMALLOC breaks BPF
  JIT
- [High] riscv: mm: PAGE_END underflow and DIRECT_MAP_PHYSMEM_END break
  PVM hotplug
- [High] riscv: mm: IS_ENABLED(CONFIG_PVM_GUEST) in setup_bootmem()
  breaks !MMU build
- [Medium] riscv: PVM DIRECT_MAP_PHYSMEM_END exceeds 4 GiB linear map
  under vmemmap
- [Medium] riscv: mm: PVM RAM panic in setup_bootmem() runs before mem=3D
  limit applies
- [Low] riscv: PVM_GUEST depends on !KVM instead of KVM=3Dn, permitting
  KVM=3Dm
- [Low] riscv: mm: print_vm_layout() prints ADDRESS_SPACE_END for PVM
  kernel end
- [Low] riscv: mm: ptdump_init() address_markers[] unsorted under PVM
  guest layout
- [Low] riscv: mm: print_vm_layout() misreports PVM guest kernel end
  address
--

commit 275ba6afb495e408a055d9e583319813f566a9ec
Author: Ruoqing He <ruoqing.he@lingcage.com>

RISC-V: Add PVM guest memory layout

This commit adds CONFIG_PVM_GUEST, defines a dedicated Sv39 virtual
memory layout in PGD slots 256..267 with a per-CPU PVCS fixmap PMD,
forces Sv39 paging, and panics at boot if guest RAM exceeds 4 GiB.

> diff --git a/arch/riscv/Kconfig b/arch/riscv/Kconfig
> index d2db8f40c6167..ab5b074b6945a 100644
> --- a/arch/riscv/Kconfig
> +++ b/arch/riscv/Kconfig
> @@ -1158,6 +1158,17 @@ config PARAVIRT
>  	  under a hypervisor, potentially improving performance significantly
>  	  over full virtualization.
> =20
> +config PVM_GUEST
> +	bool "PVM Guest support (EXPERIMENTAL)"
> +	depends on 64BIT && MMU && RELOCATABLE && !KVM && !KASAN

[Severity: Low]
Does !KVM actually prevent enabling PVM_GUEST when KVM=3Dm?

KVM is a tristate symbol (set to m in arch/riscv/configs/defconfig), so
!KVM evaluates to mod, which Kconfig promotes to yes for bool symbols.
Using KVM=3Dn would exclude both KVM=3Dy and KVM=3Dm.

[ ... ]

> diff --git a/arch/riscv/include/asm/fixmap.h b/arch/riscv/include/asm/fix=
map.h
> index a81823c5ee4af..7c8488eb0a342 100644
> --- a/arch/riscv/include/asm/fixmap.h
> +++ b/arch/riscv/include/asm/fixmap.h
> @@ -29,6 +29,12 @@ enum fixed_addresses {
>  	FIX_FDT_END,
>  	FIX_FDT =3D FIX_FDT_END + FIX_FDT_SIZE / PAGE_SIZE - 1,
> =20
> +#ifdef CONFIG_PVM_GUEST
> +	/* PVCS occupies its own PMD below FIX_FDT, mapped using fixmap_pvcs_pt=
e */
> +	FIX_PVCS_END =3D FIX_FDT + (PMD_SIZE / PAGE_SIZE),
> +	FIX_PVCS =3D FIX_PVCS_END - NR_CPUS + 1,
> +#endif
> +
>  	/* Below fixmaps will be mapped using fixmap_pte */
>  	FIX_PTE,

[Severity: High]
Does declaring FIX_PVCS after FIX_PVCS_END rewind the enum counter so
FIX_PTE and later fixmap entries overlap [FIX_PVCS, FIX_PVCS_END]?

Because FIX_PVCS is smaller than FIX_PVCS_END whenever NR_CPUS > 1,
FIX_PTE through FIX_BTMAP_END receive indices <=3D FIX_PVCS_END and get
routed to fixmap_pvcs_pte[] in __set_fixmap().  For 9 <=3D NR_CPUS <=3D 455
(including the default NR_CPUS=3D256 and 64), FIX_BTMAP_END and
FIX_BTMAP_BEGIN straddle the PMD boundary and trigger the BUG_ON in
setup_vm().

For 456 <=3D NR_CPUS <=3D 512 (and 2 <=3D NR_CPUS <=3D 8), boot succeeds but
FIX_TEXT_POKE0/1 and other fixmap slots silently alias live per-CPU PVCS
PTEs in fixmap_pvcs_pte[], so runtime text patching via patch_map()
overwrites and unmaps active PVCS pages.  Declaring FIX_PVCS before
FIX_PVCS_END avoids the overlap.

[ ... ]

> diff --git a/arch/riscv/include/asm/page.h b/arch/riscv/include/asm/page.h
> index b4bbae55e9311..64278b6949c7d 100644
> --- a/arch/riscv/include/asm/page.h
> +++ b/arch/riscv/include/asm/page.h
> @@ -28,7 +28,11 @@
>  #ifdef CONFIG_64BIT
>  #define PAGE_OFFSET_L5		_AC(0xff60000000000000, UL)
>  #define PAGE_OFFSET_L4		_AC(0xffffaf8000000000, UL)
> +#ifdef CONFIG_PVM_GUEST
> +#define PAGE_OFFSET_L3		_AC(0xffffffc000000000, UL)
> +#else
>  #define PAGE_OFFSET_L3		_AC(0xffffffd600000000, UL)
> +#endif

[Severity: High]
Does moving PAGE_OFFSET_L3 below VMALLOC, modules, BPF JIT, fixmap, PCI
IO, and vmemmap break virt_addr_valid()?

In arch/riscv/include/asm/page.h, virt_addr_valid() only checks
_addr >=3D PAGE_OFFSET && pfn_valid(virt_to_pfn(_addr)).  With non-linear
kernel regions now above PAGE_OFFSET, passing any of those pointers to
virt_addr_valid() calls virt_to_pfn(), triggering a WARN in
__virt_to_phys() under CONFIG_DEBUG_VIRTUAL.

Because __va_to_pa_nodebug() falls back to kernel_mapping_va_to_pa() for
non-linear addresses, pointers in modules or other higher regions can
alias valid guest RAM PFNs and make virt_addr_valid() return true,
causing callers such as check_heap_object() to inspect unrelated struct
page metadata.  Guarding with is_linear_mapping(_addr) instead of
_addr >=3D PAGE_OFFSET would fix this.

[ ... ]

> diff --git a/arch/riscv/include/asm/pgtable.h b/arch/riscv/include/asm/pg=
table.h
> index 07ccacd51ab54..881a6d799b3c3 100644
> --- a/arch/riscv/include/asm/pgtable.h
> +++ b/arch/riscv/include/asm/pgtable.h
> @@ -22,7 +22,13 @@
> =20
>  #define ADDRESS_SPACE_END	(UL(-1))
> =20
> -#ifdef CONFIG_64BIT
> +#ifdef CONFIG_PVM_GUEST
> +/*
> + * PVM guest kernel occupies Sv39 PGD slots 256..267, leaving slots 275.=
.511
> + * free for the PVM host Linux kernel on shared shadow page tables.
> + */
> +#define KERNEL_LINK_ADDR	_AC(0xffffffc180000000, UL)

[Severity: High]
Can relocating KERNEL_LINK_ADDR to 0xffffffc180000000 cause PAGE_END to
underflow below PAGE_OFFSET and break CONFIG_MEMORY_HOTPLUG?

In arch/riscv/mm/init.c, PAGE_END is KASAN_SHADOW_START, which subtracts
KASAN_SHADOW_SIZE (32 GiB under Sv39) from MODULES_LOWEST_VADDR
(KERNEL_LINK_ADDR - SZ_2G), yielding non-canonical 0xffffffb900000000.
In pgtable_cache_init(), preallocate_pgd_pages_range(PAGE_OFFSET,
PAGE_END, "direct map") then runs zero iterations, leaving pre-existing
user tasks without direct-map PGD slots for later hotplugged memory.

In arch_get_mappable_range(), __pa(PAGE_END - 1) also warns under
CONFIG_DEBUG_VIRTUAL and underflows mhp_range.end to near U64_MAX.
Combined with DIRECT_MAP_PHYSMEM_END computing ~64 GiB from VMEMMAP_SIZE
under CONFIG_SPARSEMEM_VMEMMAP, hotplug or ZONE_DEVICE mappings beyond
4 GiB can overwrite VMALLOC, kernel, and host PGD slots.

[Severity: Low]
Does print_vm_layout() in arch/riscv/mm/init.c still print
ADDRESS_SPACE_END as the upper bound of the kernel mapping?

With KERNEL_LINK_ADDR moved to Sv39 PGD slot 262, CONFIG_DEBUG_VM logs
the kernel region as extending up to 0xffffffffffffffff (~249 GiB)
across modules, fixmap, vmemmap, and host slots.

[Severity: Low]
Should print_vm_layout() also be updated for the relocated
KERNEL_LINK_ADDR so it reports the PVM kernel slot upper bound instead
of ADDRESS_SPACE_END under CONFIG_DEBUG_VM?

[ ... ]

>  #define BPF_JIT_REGION_SIZE	(SZ_128M)
> -#ifdef CONFIG_64BIT
> +#ifdef CONFIG_PVM_GUEST
> +#define BPF_JIT_REGION_START	_AC(0xffffffc1e0000000, UL)
> +#define BPF_JIT_REGION_END	(BPF_JIT_REGION_START + BPF_JIT_REGION_SIZE)

[Severity: High]
Does placing BPF_JIT_REGION outside both [MODULES_VADDR, MODULES_END)
and [VMALLOC_START, VMALLOC_END) break is_vmalloc_or_module_addr() for
BPF JIT allocations?

In mm/vmalloc.c, is_vmalloc_or_module_addr() only covers MODULES and
VMALLOC, so it returns 0 for every PVM BPF JIT address.  During BPF JIT
compilation, bpf_arch_text_copy() -> patch_map() -> vmalloc_to_page()
then hits VIRTUAL_BUG_ON under CONFIG_DEBUG_VIRTUAL.

In addition, flush_cache_vmap() skips mark_new_valid_map(), leaving
remote CPUs without sfence.vma retry handling in entry.S, and
__set_memory() skips linear-mapping alias permission updates, leaving
executable BPF JIT backing pages writable in the linear map.

[ ... ]

> +#ifdef CONFIG_PVM_GUEST
> +/* Modules in PGD slot 263, above the kernel image and below BPF/fixmap =
*/
> +#define MODULES_VADDR		_AC(0xffffffc1c0000000, UL)
> +#define MODULES_END		_AC(0xffffffc1e0000000, UL)

[Severity: Low]
Does reordering the PVM virtual address layout leave address_markers[]
in arch/riscv/mm/ptdump.c unsorted?

note_page() advances markers monotonically as it walks init_mm upward,
so ptdump_init() populating markers in the non-PVM order mislabels the
sections in /sys/kernel/debug/kernel_page_tables.

[ ... ]

> +#ifdef CONFIG_PVM_GUEST
> +#define VMEMMAP_SIZE	SZ_1G
> +#define VMEMMAP_START	VMEMMAP_START_PVM
> +#define VMEMMAP_END	(VMEMMAP_START + VMEMMAP_SIZE)

[Severity: Medium]
Under CONFIG_SPARSEMEM_VMEMMAP, does DIRECT_MAP_PHYSMEM_END exceed the
4 GiB PVM direct mapping?

DIRECT_MAP_PHYSMEM_END is derived from VMEMMAP_SIZE / sizeof(struct page)
* PAGE_SIZE (~64 GiB for a 1 GiB vmemmap), rather than capping at
phys_ram_base + KERN_VIRT_SIZE - 1.  Callers such as
mhp_get_pluggable_range() and get_free_mem_region() can therefore accept
physical addresses whose linear-map VAs overflow into VMALLOC, kernel,
and host PGD slots.

[ ... ]

> diff --git a/arch/riscv/mm/init.c b/arch/riscv/mm/init.c
> index bbc2d8cb4627e..c86183170b2bd 100644
> --- a/arch/riscv/mm/init.c
> +++ b/arch/riscv/mm/init.c
> @@ -226,6 +226,20 @@ static void __init setup_bootmem(void)
> =20
>  	vmlinux_start =3D __pa_symbol(&_start);
> =20
> +	if (IS_ENABLED(CONFIG_PVM_GUEST)) {
> +		BUILD_BUG_ON(VMALLOC_END > KERNEL_LINK_ADDR);
> +		BUILD_BUG_ON(MODULES_END > BPF_JIT_REGION_START);
> +		BUILD_BUG_ON(BPF_JIT_REGION_END > FIXADDR_START);
> +		BUILD_BUG_ON(FIXADDR_START + FIXADDR_SIZE > FIXADDR_TOP);
> +		BUILD_BUG_ON(PCI_IO_END > VMEMMAP_START);
> +		BUILD_BUG_ON(NR_CPUS > PMD_SIZE / PAGE_SIZE);
> +	}

[Severity: High]
Does using IS_ENABLED(CONFIG_PVM_GUEST) here break !CONFIG_MMU builds?

arch/riscv/mm/init.c is compiled unconditionally and setup_bootmem() is
outside #ifdef CONFIG_MMU, but MODULES_END, BPF_JIT_REGION_START/END,
FIXADDR_START/SIZE/TOP, PCI_IO_END, and VMEMMAP_START are only defined
under CONFIG_MMU in arch/riscv/include/asm/pgtable.h.  Using #ifdef
CONFIG_PVM_GUEST avoids undeclared identifier errors on NOMMU configs.

> +	if (IS_ENABLED(CONFIG_PVM_GUEST) &&
> +	    (memblock_phys_mem_size() > KERN_VIRT_SIZE ||
> +	     memblock_end_of_DRAM() - memblock_start_of_DRAM() > KERN_VIRT_SIZE=
))
> +		panic("PVM guest supports at most %lu MiB of RAM\n",
> +		      (unsigned long)(KERN_VIRT_SIZE >> 20));
> +
>  	memblock_enforce_memory_limit(memory_limit);

[Severity: Medium]
Does panicking before memblock_enforce_memory_limit(memory_limit) break
booting with a mem=3D parameter when the DTB advertises more than 4 GiB?

early_mem() records the user-supplied mem=3D cap in memory_limit during
parse_early_param(), before setup_bootmem() runs, so passing mem=3D4G or
mem=3D2G still panics on the raw DTB memblock size.  Applying an explicit
mem=3D limit before this check would preserve both mem=3D and the default
panic when no mem=3D is given.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221073645.3768=
556-1-ruoqing.he@lingcage.com?part=3D8
