Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797840004;
	b=z01G9AXUV7oE/uMUBLK+hhJ4SrYoAWGPKK5eWGaM7VP+G8TemlVnE/0F42z4b+/0Zl75
	 rRLnwhJ1+vra0+d8+IbsVClPW3k4tglh54sAMvh9tbQbt23575C0PLrm264iODkv8dzp6
	 22VUKYNcO/SvJ9nNEdItiJQOn7yn8rpBgL39bXIphw17iKfpMeHIQrzyYtbKjc6gASRz8
	 0Hd7QnuN9OA3RRywazIr4TmorcDn1PltyGlmxoqKod1JyYQo9uak6unnJGOmCY+GcvSQ2
	 pWMuIQNCNl8E1jRqfx+z+Ge3usv1+lrasT3GjlfDMxIEVyT8J890F6Z/qT4P+PLP2gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840004;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZpK1Zau671rFJLIV4abV9qmjvgzwzUf0tkDyVadcRrw=;
	b=Olj4uWKFSwmg74sDX+4aa1WAUGAdQ7CI+xK7KT2MqVlxXsAkYR7RMqV/z+/fvMdhpnmG
	 VEMuFUGgtvBfh1+0DDVldU7IEyHBLD0ZVbTAEOzdXZfm87cNcbk05ZLXWOLVuLKWKN47Y
	 YB6U06IMSYwWn8EoF9VlND+HqnK5nBWr6uwFocY2Q2LXqWWNgnHFTGiXDJwe1O23pSZ8y
	 pEMlIHLunu389NCSZ6650gClaW93l8TBx++g1p/oSZm2BgcWepwdr7epjTGI7Zeiui2nF
	 N724tBhKhUQLIRBh2acb5WBOlV42iJ1PEDjnlzd0xKePg0SrotUtxcbD63lX4y6JDfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e8x5iXzD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D063D606A31A
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 08:00:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e8x5iXzD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 623691F000DC;
	Mon, 21 Dec 2026 08:00:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797840004;
	bh=ZpK1Zau671rFJLIV4abV9qmjvgzwzUf0tkDyVadcRrw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=e8x5iXzDkNNGqef4trpok41evStyBhk0TFoIR9y5Rn87M4hs8hnI1U1ssp8+8KCGv
	 oK9OT1imrfxZOqLxpFFpJFvzPxYc30qi8CSrf7GggX+txSt4Cebcgt2FB8uERoHkz+
	 XuEQyrSD9wzGzn8DH3e+JfvlV+bklHF6cpClBKr9ySmMVP2MYs60+y312iEVx/ISM8
	 Km8aTw9OmOL6qdzWShEFMsVigxhtFTE/KL/fQv1sNavzgKjfnRhxJBpr7Tit30NSsv
	 BSIJtOHz3SiO+kmL+cv+gVbLUv/bs+SF2ZP5uEI74nVEOLjGh3v5QAz3P5lrbf5WNZ
	 JHSgFRJmbsnPg==
Message-ID: <sashiko-outbox-281167@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 08/10] RISC-V: Add PVM guest memory layout
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruoqing He" <ruoqing.he@lingcage.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261221073308.3706469-9-ruoqing.he@lingcage.com>
References: <20261221073308.3706469-1-ruoqing.he@lingcage.com>
 <20261221073308.3706469-9-ruoqing.he@lingcage.com>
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
Date: Mon, 21 Dec 2026 08:00:04 +0000

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] riscv: fixmap enum order for FIX_PVCS overlaps FIX_PTE and
  crashes setup_vm()
- [High] riscv: virt_addr_valid() accepts non-linear addresses under
  CONFIG_PVM_GUEST
- [High] riscv: PVM BPF_JIT_REGION outside MODULES breaks
  is_vmalloc_or_module_addr()
- [High] riscv/mm: setup_bootmem() references MMU-only macros, breaking
  !CONFIG_MMU
- [High] riscv/mm: PAGE_END underflows below PAGE_OFFSET under
  CONFIG_PVM_GUEST
- [Medium] riscv/mm: PVM RAM panic runs before memory_limit and
  phys_ram_base alignment
- [Medium] riscv: mm: broken PAGE_END and 64 GiB DIRECT_MAP_PHYSMEM_END
  in PVM guest
- [Low] riscv: Kconfig PVM_GUEST depends on !KVM fails to exclude
  modular KVM=3Dm
- [Low] riscv/mm: print_vm_layout() prints kernel end as
  ADDRESS_SPACE_END under PVM
- [Low] riscv/mm: ptdump address_markers[] are non-monotonic under
  CONFIG_PVM_GUEST
--

commit e8b3bfb1f31078daa923cbc23c1d47bcfd368f58
Author: Ruoqing He <ruoqing.he@lingcage.com>

RISC-V: Add PVM guest memory layout

This commit adds CONFIG_PVM_GUEST, forces Sv39 paging for PVM guests,
and relocates the guest kernel virtual address layout into Sv39 PGD slots
256..267 with a 4 GiB RAM limit and a dedicated PVCS fixmap PMD.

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
Does !KVM exclude modular KVM=3Dm here?

KVM is tristate, so when KVM=3Dm, !KVM evaluates to m and Kconfig promotes
it to y for a bool symbol, allowing CONFIG_PVM_GUEST=3Dy alongside
CONFIG_KVM=3Dm.  Using KVM=3Dn instead of !KVM would exclude both built-in
and modular KVM.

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
Does declaring FIX_PVCS after FIX_PVCS_END make FIX_PTE overlap the PVCS
fixmap slots and crash setup_vm()?

Because FIX_PTE has no explicit initializer, it receives FIX_PVCS + 1
(1538 - NR_CPUS) instead of FIX_PVCS_END + 1 (1537).  On any SMP build
(NR_CPUS >=3D 2), FIX_PTE..FIX_EARLYCON_MEM_BASE fall inside
[FIX_PVCS, FIX_PVCS_END], so __set_fixmap() routes them into
fixmap_pvcs_pte and overwrites per-CPU PVCS mappings.

When 9 <=3D NR_CPUS <=3D 455 (including the default RV64 SMP configs),
FIX_BTMAP_END lands in the fixmap_pvcs_pte PMD while FIX_BTMAP_BEGIN
lands in the fixmap_pte PMD, tripping the BUG_ON() in setup_vm() during
early boot.  Defining FIX_PVCS before FIX_PVCS_END (so FIX_PTE follows
FIX_PVCS_END) avoids the overlap.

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
Does moving PAGE_OFFSET_L3 below the rest of the kernel regions cause
virt_addr_valid() to accept non-linear kernel addresses?

In arch/riscv/include/asm/page.h, virt_addr_valid() only checks
_addr >=3D PAGE_OFFSET && pfn_valid(virt_to_pfn(_addr)) without checking
is_linear_mapping(_addr).  For addresses above KERNEL_LINK_ADDR such as
MODULES or BPF_JIT, __va_to_pa_nodebug() falls through to
kernel_mapping_va_to_pa(), which maps +1 GiB..+4 GiB above
kernel_map.phys_addr into valid guest RAM on a 1.5..4 GiB guest so
pfn_valid() returns true.

With CONFIG_HARDENED_USERCOPY enabled, check_heap_object() then validates
module static/global buffers against an unrelated struct page and
triggers usercopy_abort().  Checking is_linear_mapping(_addr) in
virt_addr_valid() would prevent this.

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
> +#elif defined(CONFIG_64BIT)

[Severity: Low]
Does print_vm_layout() in arch/riscv/mm/init.c still print
ADDRESS_SPACE_END as the upper bound of the kernel image?

With KERNEL_LINK_ADDR relocated to slot 262, CONFIG_DEBUG_VM will report
a ~249 GiB kernel region overlapping modules, BPF JIT, fixmap, vmemmap,
and the PVM host slots.

[Severity: High]
Does lowering KERNEL_LINK_ADDR to 0xffffffc180000000 cause PAGE_END to
underflow below PAGE_OFFSET?

In arch/riscv/mm/init.c, PAGE_END is defined as KASAN_SHADOW_START, which
subtracts KASAN_SHADOW_SIZE (32 GiB in Sv39) from MODULES_LOWEST_VADDR
(KERNEL_LINK_ADDR - SZ_2G =3D 0xffffffc100000000), evaluating to
0xffffffb900000000 < PAGE_OFFSET.

Under CONFIG_MEMORY_HOTPLUG, pgtable_cache_init() then skips
preallocating direct-map PGD pages (risking kernel page faults in
existing tasks after hotplug), and arch_get_mappable_range() passes
0xffffffb8ffffffff to __pa(), warning under CONFIG_DEBUG_VIRTUAL and
wrapping mhp_range.end near ULONG_MAX.

[ ... ]

>  #define BPF_JIT_REGION_SIZE	(SZ_128M)
> -#ifdef CONFIG_64BIT
> +#ifdef CONFIG_PVM_GUEST
> +#define BPF_JIT_REGION_START	_AC(0xffffffc1e0000000, UL)
> +#define BPF_JIT_REGION_END	(BPF_JIT_REGION_START + BPF_JIT_REGION_SIZE)
> +#elif defined(CONFIG_64BIT)

[ ... ]

> +#ifdef CONFIG_PVM_GUEST
> +/* Modules in PGD slot 263, above the kernel image and below BPF/fixmap =
*/
> +#define MODULES_VADDR		_AC(0xffffffc1c0000000, UL)
> +#define MODULES_END		_AC(0xffffffc1e0000000, UL)
> +#else

[Severity: High]
Does placing BPF_JIT_REGION outside [MODULES_VADDR, MODULES_END) break
is_vmalloc_or_module_addr() for BPF JIT allocations?

In mm/vmalloc.c, is_vmalloc_or_module_addr() only checks
[MODULES_VADDR, MODULES_END) and is_vmalloc_addr(), so it returns 0 for
every EXECMEM_BPF allocation under CONFIG_PVM_GUEST.  This causes
flush_cache_vmap() to skip mark_new_valid_map() (risking stale TLB faults
on SMP), __set_memory() to skip updating the direct-map alias permissions
(leaving JIT pages writable via the linear map), and patch_map() ->
vmalloc_to_page() to hit VIRTUAL_BUG_ON() under CONFIG_DEBUG_VIRTUAL.

[ ... ]

> @@ -83,9 +107,15 @@
> =20
>  #define VMEMMAP_SHIFT \
>  	(VA_BITS - PAGE_SHIFT - 1 + STRUCT_PAGE_MAX_SHIFT)
> +#ifdef CONFIG_PVM_GUEST
> +#define VMEMMAP_SIZE	SZ_1G
> +#define VMEMMAP_START	VMEMMAP_START_PVM
> +#define VMEMMAP_END	(VMEMMAP_START + VMEMMAP_SIZE)
> +#else

[Severity: Medium]
With VMEMMAP_SIZE set to SZ_1G, does DIRECT_MAP_PHYSMEM_END allow
linear-mapped memory hotplug to overflow the 4 GiB PVM direct map?

Under CONFIG_SPARSEMEM_VMEMMAP, DIRECT_MAP_PHYSMEM_END spans 64 GiB for a
1 GiB vmemmap.  Because arch_get_mappable_range().end wraps near U64_MAX
from the PAGE_END underflow, mhp_get_pluggable_range(true) falls back to
DIRECT_MAP_PHYSMEM_END, letting add_memory_resource() ->
create_linear_mapping_range() map past 0xffffffc100000000 over VMALLOC,
the kernel image, and higher PGD slots.

[Severity: Low]
Does moving VMEMMAP, PCI_IO, and FIXMAP above PAGE_OFFSET, VMALLOC,
KERNEL, and MODULES make address_markers[] in
arch/riscv/mm/ptdump.c:ptdump_init() non-monotonic?

Because note_page() advances markers assuming strictly ascending
addresses, /sys/kernel/debug/kernel_page_tables will mislabel all regions
below FIXADDR_TOP under "Fixmap start" and dump the remaining
lower-addressed markers together at VMEMMAP_END.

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
Does this break all !CONFIG_MMU builds?

arch/riscv/mm/init.c is compiled unconditionally, and inside a C
if (IS_ENABLED(CONFIG_PVM_GUEST)) block the compiler still has to resolve
MODULES_END, BPF_JIT_REGION_START/END, FIXADDR_START/SIZE/TOP,
PCI_IO_END, and VMEMMAP_START, which are only defined when CONFIG_MMU is
enabled.  Guarding this block with #ifdef CONFIG_PVM_GUEST avoids the
undeclared identifier errors on NOMMU builds.

> +	if (IS_ENABLED(CONFIG_PVM_GUEST) &&
> +	    (memblock_phys_mem_size() > KERN_VIRT_SIZE ||
> +	     memblock_end_of_DRAM() - memblock_start_of_DRAM() > KERN_VIRT_SIZE=
))
> +		panic("PVM guest supports at most %lu MiB of RAM\n",
> +		      (unsigned long)(KERN_VIRT_SIZE >> 20));
> +
>  	memblock_enforce_memory_limit(memory_limit);

[Severity: Medium]
Does running this panic check before
memblock_enforce_memory_limit(memory_limit) break mem=3D overrides?

Passing mem=3D2G on a guest whose DTB advertises more than 4 GiB of RAM
will still panic here before the limit is applied.  Also, because
phys_ram_base is rounded down to PMD_MASK later in setup_bootmem(), a
non-PMD-aligned 4 GiB DRAM span passes this check and then has its tail
silently removed by memblock_cap_memory_range().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221073308.3706=
469-1-ruoqing.he@lingcage.com?part=3D8
