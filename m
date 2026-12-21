Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.121
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797838654;
	b=hDHxZmVtAJ2N2C1k6RKJfpKxtxyM2O7opFtqcPV8e4wJWlfVrMAvC33tQE0VvPSmH2Sh
	 K79oxUNrnCGJMr87IsmSr3jVyM9IHl/6tJsbtHX088FoDcQCtxRpUXyDPkBspKRSwD8Q8
	 JnojAS1m0aBrG3B8UKJzUxNR8sUpt/Di902UtXfKYXUgiOOwicdFWQ/XkL1GgANleUv29
	 t7l2e19xV8PzOt0kt2a0QPJAqc9Og1nGhBZpcvQYvCfXyLSK8BsR9wE34dgszF2EJa/Vo
	 bgVgucJ3DzG1yBLLwBcY7GqlQgMb2FrUDHw4RGZMBvWY8TyDuHNqhcG/lmDtw76yXKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797838654;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9IVuvYZHiQpJCvhbhaiKGF821gYdDuIvo+mVNhdfypE=;
	b=IWA3P/518X2w5C4kj9HHzcNTFaoCsS/jMjo++UUjOzAl+xkVGnBna3gica718yYnqMjf
	 GFErPPGUly5AV6AFVOEi7qpvXX7Ec9SO0RvU+MCPf2FTZYI+4z1U9uqHiLPmO9qP74UNF
	 zWQIJgXagE/zceNBoc6Oz7r3/07Bl/4S0TzbLEr2T+m1BvRLhZdhZZhzQklSEjMDiD3d1
	 /+kS1VWs1hRBuAQ69LV9ag+UVwPaEX2bqgkiDvkm5uVeade5H5bJMYkH4Lw04xr5LQOk2
	 cyhQqVHgszuOebUBzUbOfTveTBlNufed1E2+C25fF9PMS409pK7B5q8tzvn3GJvOzzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=lingcage.com;
	spf=pass smtp.mailfrom=lingcage.com;
	arc=none smtp.remote-ip=115.124.28.121
Received: from out28-121.mail.aliyun.com (out28-121.mail.aliyun.com [115.124.28.121])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ECA6606A333
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 07:37:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0ECA6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=lingcage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lingcage.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.06893431|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.228605-0.00178816-0.769606;FP=11946494767816859388|4|2|7|0|-1|-1|-1;HT=maildocker-contentspam033068002237;MF=ruoqing.he@lingcage.com;NM=1;PH=DS;RN=8;RT=8;SR=0;TI=SMTPD_---.kSknxM2_1797838650;
Received: from ubuntu..(mailfrom:ruoqing.he@lingcage.com fp:SMTPD_---.kSknxM2_1797838650 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 21 Dec 2026 15:37:30 +0800
From: Ruoqing He <ruoqing.he@lingcage.com>
To: kvm-riscv@lists.infradead.org
Cc: kvm@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	anup@brainfault.org,
	atish.patra@linux.dev,
	palmer@dabbelt.com,
	andrew.jones@linux.dev,
	Ruoqing He <ruoqing.he@lingcage.com>
Subject: [RFC PATCH 03/10] Documentation: KVM: Add RISC-V PVM specification
Date: Mon, 21 Dec 2026 07:36:38 +0000
Message-ID: <20261221073645.3768556-4-ruoqing.he@lingcage.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221073645.3768556-1-ruoqing.he@lingcage.com>
References: <20261221073645.3768556-1-ruoqing.he@lingcage.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add Documentation/virt/kvm/riscv/pvm-spec.rst to describe the RISC-V PVM
design: guest memory layout, dual Sv39 shadow page tables, in-kernel AIA
and SBI mediation, the per-CPU PVCS structure, and the hypercalls
between host and guest.

Signed-off-by: Ruoqing He <ruoqing.he@lingcage.com>
---
 Documentation/virt/kvm/index.rst          |   1 +
 Documentation/virt/kvm/riscv/index.rst    |  10 +
 Documentation/virt/kvm/riscv/pvm-spec.rst | 220 ++++++++++++++++++++++
 MAINTAINERS                               |   1 +
 4 files changed, 232 insertions(+)
 create mode 100644 Documentation/virt/kvm/riscv/index.rst
 create mode 100644 Documentation/virt/kvm/riscv/pvm-spec.rst

diff --git a/Documentation/virt/kvm/index.rst b/Documentation/virt/kvm/index.rst
index 9ca5a45c21..8b4dc322ea 100644
--- a/Documentation/virt/kvm/index.rst
+++ b/Documentation/virt/kvm/index.rst
@@ -11,6 +11,7 @@ KVM
    devices/index
 
    arm/index
+   riscv/index
    s390/index
    ppc-pv
    x86/index
diff --git a/Documentation/virt/kvm/riscv/index.rst b/Documentation/virt/kvm/riscv/index.rst
new file mode 100644
index 0000000000..d5e5b341bb
--- /dev/null
+++ b/Documentation/virt/kvm/riscv/index.rst
@@ -0,0 +1,10 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+===========
+RISC-V KVM
+===========
+
+.. toctree::
+   :maxdepth: 2
+
+   pvm-spec
diff --git a/Documentation/virt/kvm/riscv/pvm-spec.rst b/Documentation/virt/kvm/riscv/pvm-spec.rst
new file mode 100644
index 0000000000..70b6baefdb
--- /dev/null
+++ b/Documentation/virt/kvm/riscv/pvm-spec.rst
@@ -0,0 +1,220 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+========================
+RISC-V PVM Specification
+========================
+
+Overview
+--------
+
+PVM (Pagetable-based Virtual Machine) on RISC-V runs guests without the
+Hypervisor (H) extension. Both the guest supervisor (paravirtualized guest
+kernel) and guest user processes execute on the CPU in U-mode
+(``sstatus.SPP == 0`` on trap), while the host hypervisor runs in S-mode on
+top of M-mode firmware such as OpenSBI.
+
+Underlying states
+-----------------
+
+While the vCPU runs in U-mode, the underlying hardware state is:
+
+- Privilege mode: U-mode. The switcher enters U-mode with
+  ``sstatus.SIE = 0`` and ``sstatus.SPIE = 1`` so ``sret`` sets
+  ``sstatus.SIE = 1`` in U-mode; hardware interrupts are always enabled in
+  U-mode regardless of ``SIE``. Guest interrupt masking is virtualized via
+  PVCS ``IF`` (and ``v_sstatus.SR_SIE`` before PVCS is enabled).
+- ``satp``: points to one of two per-vCPU shadow page tables,
+  ``sup_root`` (guest supervisor mode) or ``user_root`` (guest user mode).
+- ``sscratch``: holds the top of the per-vCPU switcher stack in U-mode and
+  0 in host S-mode.
+- Host ``gp`` and ``tp`` are saved in the per-vCPU switcher context on U-mode
+  entry and restored on trap entry before running host C code.
+- ``sstatus.FS`` isolates host, guest supervisor, and guest user FPU state.
+
+Virtual address layout (Sv39)
+-----------------------------
+
+The guest and the host share the upper half of the Sv39 address space, so
+each vCPU uses a fixed PGD slot partition:
+
+- Slots 0..255: guest user mappings. ``user_root`` maps user pages with
+  ``PTE_U = 1``. ``sup_root`` maps user pages with ``PTE_X = 0`` (SMEP)
+  only while ``sstatus.SUM = 1``; clearing ``SUM`` drops user mappings
+  from ``sup_root`` to enforce SMAP. Loads from execute-only pages require
+  ``sstatus.MXR``.
+- Slots 256..267: guest supervisor mappings. ``sup_root`` mirrors
+  supervisor leaf PTEs with ``PTE_U = 1`` so U-mode can access them.
+  ``user_root`` leaves these slots empty. Under ``CONFIG_PVM_GUEST``, the
+  linear map occupies slots 256..259 (up to 4 GiB of RAM), ``VMALLOC`` is
+  in slots 260..261, the kernel image is linked in slot 262
+  (``KERNEL_LINK_ADDR = 0xffffffc180000000``), modules and BPF JIT occupy
+  slot 263, and PCI IO, fixmap (including a dedicated PVCS PMD), and
+  vmemmap occupy slots 264..265.
+- Slots 268..274: reserved gap.
+- Slots 275..511: host kernel PGD entries aliased from ``active_mm->pgd``
+  with ``PTE_U = 0``, inaccessible from U-mode.
+
+The host translates guest GPAs through KVM memslots and pins mapped host
+pages before installing shadow PTEs. GPAs not backed by a RAM memslot are
+left unmapped and exit to the VMM as MMIO on access; read-only RAM memslots
+are mapped without write permission, and guest stores to them exit to the
+VMM as MMIO writes. Read and instruction-fetch faults install writable
+guest pages read-only first so the first guest store pins the host page
+with ``FOLL_WRITE``, resolving host COW or KSM sharing before writing.
+
+Paging and dirty tracking
+-------------------------
+
+The host kernel must run with Sv39 paging so its upper-half PGD entries can
+be aliased directly into the shadow roots; ``kvm-pvm`` refuses to load on
+hosts running with Sv48 or Sv57. Only one RISC-V KVM backend module
+(``kvm-riscv-h`` or ``kvm-pvm``) can be registered at a time, and
+``KVM_PVM`` cannot be built into a ``CONFIG_PVM_GUEST`` kernel.
+
+The PVM shadow MMU supports Sv39 guests (virtual ``satp`` mode 8, plus bare
+mode 0 for early bootstrap):
+
+- Host pages mapped by shadow leaves are pinned and indexed by reverse
+  mappings (rmap) for page-granular ``mmu_notifier`` invalidation.
+- Clean pages in a dirty-logged memslot and guest page-table pages are
+  write-protected in the shadow. The first guest store faults to the host,
+  which marks the GFN dirty in the KVM dirty bitmap and upgrades the PTE.
+- Detached shadow pages and host-page pins are reclaimed after all running
+  vCPUs acknowledge a TLB shootdown or leave ``KVM_RUN``.
+- 2 MiB guest mappings backed by contiguous 2 MiB host memory are mapped as
+  2 MiB shadow leaves and split on demand for 4 KiB invalidations or
+  write-protection.
+
+PVCS (PVM VCPU Structure)
+-------------------------
+
+The guest registers one page per CPU via ``PVM_HC_SET_PVCS``. The host
+validates that the page lies in the guest supervisor slots and pins it for
+the lifetime of the registration. The page is mapped read/write in
+``sup_root`` and unmapped in ``user_root``.
+
+- ``event_flags``: bit 9 is ``IF`` (virtual interrupt enable in supervisor
+  mode) and bit 8 is ``IP`` (host-maintained mirror of ``sip & sie``, so
+  the guest can check for pending interrupts without trapping when
+  enabling ``IF``).
+- ``scause``, ``stval``, ``event_vector``, ``event_origin``: cause, trap
+  value, ``PVM_PVCS_EVENT_VECTOR_STD``, and origin of the latest event.
+- User-return state (``sepc``, ``sstatus``, ``sp``, ``tp``, ``ra``, ``gp``,
+  ``t0-t6``, ``a0-a7``, ``s0-s11``): written by the host when an event
+  originates in guest user mode, and restored by ``PVM_HC_ERETU``.
+- ``kernel_sp`` and ``kernel_tp``: supervisor stack pointer and thread
+  pointer written by the guest before ``PVM_HC_ERETU``, used to enter the
+  guest kernel on events from user mode.
+
+Events and hypercalls
+---------------------
+
+Boot detection
+~~~~~~~~~~~~~~
+
+The guest probes for PVM by issuing ``ecall`` with
+``a7 = PVM_HC_FEATURES`` (``0x1708827f``), outside the allocated SBI EID
+ranges. A PVM host returns ``PVM_RISCV_MAGIC`` in ``a0`` and
+``PVM_RISCV_ABI_VERSION`` (currently ``1``) in ``a1``.
+
+Traps from U-mode
+~~~~~~~~~~~~~~~~~
+
+- ``ecall`` from U-mode (``scause = 8``) traps directly to S-mode ``stvec``
+  when delegated by M-mode firmware.
+- Privileged S-mode instructions executed in U-mode (S-CSR accesses,
+  ``sret``, ``sfence.vma``, ``wfi``) raise an illegal instruction exception
+  (``scause = 2``) and are emulated by the host.
+- Page faults (``scause = 12/13/15``) and interrupts trap to S-mode. Traps
+  originating in host S-mode (``sstatus.SPP == 1``) are forwarded to the
+  host kernel ``stvec`` and are not delivered to the guest.
+
+Hypercalls
+~~~~~~~~~~
+
+The guest issues ``ecall`` with ``a7`` in
+``[PVM_HC_SPECIAL_BASE, PVM_HC_SPECIAL_MAX)``. Hypercalls return ``0`` in
+``a0`` on success or a negative Linux errno on failure (with ``a1 = 0``),
+except ``PVM_HC_FEATURES``, ``PVM_HC_ERETU``, and ``PVM_HC_SRET``:
+
+.. list-table::
+   :header-rows: 1
+
+   * - Hypercall
+     - Inputs
+     - Returns / effect
+   * - ``PVM_HC_FEATURES``
+     - none
+     - ``a0 = PVM_RISCV_MAGIC``, ``a1 = PVM_RISCV_ABI_VERSION``
+   * - ``PVM_HC_SET_PVCS``
+     - ``a0``: PVCS page VA
+     - Pin and map the PVCS page in ``sup_root``
+   * - ``PVM_HC_SET_EVENT_ENTRY``
+     - ``a0``: user event entry VA
+     - Register user (+0) and supervisor (+512) entries
+   * - ``PVM_HC_SET_SYSCALL_ENTRY``
+     - ``a0``: syscall entry VA
+     - Register the ``ecall`` entry from user mode
+   * - ``PVM_HC_LOAD_PGTBL``
+     - ``a0``: flags (``PVM_LOAD_PGTBL_FLAGS_TLB``), ``a1``: new ``satp``
+     - Validate ``satp`` and rebuild shadow roots on next entry
+   * - ``PVM_HC_TLB_FLUSH``
+     - none
+     - Invalidate shadow mappings and rebuild on next entry
+   * - ``PVM_HC_TLB_INVLPG``
+     - ``a0``: guest VA
+     - Zap shadow entries for the guest VA (host slots ignored)
+   * - ``PVM_HC_IRQ_WIN``
+     - none
+     - Clear ``IP`` and deliver a pending interrupt if ``IF == 1``
+   * - ``PVM_HC_ERETU``
+     - user state in PVCS
+     - Restore user GPRs, switch to ``user_root``, set ``IF = 1``
+   * - ``PVM_HC_SRET``
+     - ``a0``: supervisor ``pt_regs`` VA
+     - Restore supervisor GPRs and ``IF`` from ``pt_regs``
+
+Guest ``ecall``s outside the PVM hypercall range are SBI calls and are
+virtualized by the host (BASE, TIME, IPI, RFENCE, HSM, SRST). HSM and SRST
+operate on virtual harts and exit to the VMM without affecting physical
+harts or resetting the host.
+
+Event delivery
+~~~~~~~~~~~~~~
+
+1. From guest user mode: the host writes a standard Linux ``struct pt_regs``
+   frame at ``kernel_sp - sizeof(struct pt_regs)``, saves the user return
+   state into PVCS, switches to ``sup_root``, clears ``IF``, and enters
+   ``syscall_entry`` (for ``ecall``) or ``event_entry``.
+2. From guest supervisor mode (when ``IF == 1``): the host writes a
+   ``struct pt_regs`` frame onto the interrupted supervisor stack, clears
+   ``IF``, and enters ``event_entry + PVM_EVENT_ENTRY_SUP_OFFSET`` (512)
+   while staying on ``sup_root``. When ``IF == 0``, the host sets ``IP``.
+
+Return paths
+~~~~~~~~~~~~
+
+- ``PVM_HC_ERETU`` (supervisor to user): restore user GPRs and
+  ``sepc``/``sstatus`` from PVCS, switch to ``user_root``, set ``IF = 1``,
+  and deliver any pending virtual interrupt as a user-origin event before
+  entering U-mode. The guest keeps ``IF == 0`` until ``PVM_HC_ERETU`` so an
+  interrupt cannot preempt or migrate the task while its user registers
+  reside in the per-CPU PVCS page.
+- ``PVM_HC_SRET`` (supervisor to supervisor): restore supervisor GPRs,
+  ``sepc``, ``sp``, and ``IF`` from ``pt_regs`` on the guest stack, and
+  resume on ``sup_root``.
+
+Interrupt controller and SBI mediation
+--------------------------------------
+
+The shared in-kernel AIA (APLIC + IMSIC) runs in emulated mode
+(``nr_hgei = 0``). The PVM backend emulates the S-mode AIA CSRs
+``siselect``, ``sireg``, ``stopei``, and ``stopi`` against the per-vCPU
+software IMSIC file and mirrors external interrupts into virtual
+``sip.SEIP`` (cause 9). ``SSAIA`` is advertised when the in-kernel AIA is
+initialized.
+
+SBI TIME, IPI, RFENCE, HSM, and BASE calls from guest supervisor mode are
+mediated by the host kernel. HSM ``hart_start`` / ``hart_stop`` are handled
+in the kernel; SRST and legacy shutdown exit to the VMM with
+``KVM_EXIT_SYSTEM_EVENT``.
diff --git a/MAINTAINERS b/MAINTAINERS
index 630d052083..06176e966d 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -14731,6 +14731,7 @@ L:	kvm-riscv@lists.infradead.org
 L:	linux-riscv@lists.infradead.org
 S:	Maintained
 T:	git https://github.com/kvm-riscv/linux.git riscv_kvm_next
+F:	Documentation/virt/kvm/riscv/
 F:	arch/riscv/include/asm/kvm*
 F:	arch/riscv/include/uapi/asm/kvm*
 F:	arch/riscv/include/uapi/asm/pvm*.h
-- 
2.43.0

