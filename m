Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798052854;
	b=WeA1DC4L2dZjoWxB5N/7RfufuFYpMcaz+gpBlOxBlAK8Mn0GT6PZvOv34+xfuR3Jm3L/
	 qR84MXBy22nqyaSSgV9EpbbzJRQHEoi3nwpRil8GulvXtAWFl1Rrwx6QKccRyBEzJwhdA
	 T3iv7F/tx0abq+X0+K5frXwX58yNEVPSjS88wvwj+LqkK3GcIZMT7zt0wLqLLmvwjiGsy
	 /V2+BYII7FEBMp1qxP2nXDvFY7MemhDX9sTfTHlutraxjYGnEDj2YczFtjQWzg/hciORs
	 o/lIeWDQuyhHUuKUHh2XutR+HWWL3M6cbtCW0uQNsT+PTgR3TMoDdoOEZWxNDt01PHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798052854;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=GfDxh47LkwZyDnTJ+8L5mHxreA876ZNoFTKsY++rlvg=;
	b=OtFfn55HRLdKRpN/3tTlkLYbAZJkfoA04WT4rc4AuQ0UrPpDMB0iSeJOzPHZQZ8r+huh
	 iX+Ye1M8hUcw4Rqzlx/P+5jxv9tN7jm3aACs2qhBD/HEAR91xwak6YF5II/d6ary2NVB+
	 AlqwMmfKqeL3zmSbcvgm6tHaVdBYIu/cZ7ArFO50149tTIv1BjnUa9Cf8CHn5sgDcp62O
	 6xDs3u9A8tyC0CSbAJoqDmDi2WMk3U4kdsOiDqiook8DCJCVYiug4PzzyIimKNKa/Zvx4
	 8g4lQ5m/CMlwWDuX/U5YLLPVIHWc92xpC+PCO6vSuMitvHFPlQwQJohr1I9gawzhn/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LFhnkEi3;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 856D8606A333
	for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 19:07:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 856D8606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LFhnkEi3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798052852;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=GfDxh47LkwZyDnTJ+8L5mHxreA876ZNoFTKsY++rlvg=;
	b=LFhnkEi3gdE6qM9zSY+0G8ieEMWylfugqPq01t4cYcy7lrQAgqn71rK3z0m12U8uoR2bJ9
	cgAx6SdF95s5dVX64vKdKO+KtXOOreK93Stgy4Mes0Hl+v0DwBgQc6L1bFt5HN9kn7Tji8
	2/l+9rcDFsnbfi4ybQrQrmM8a1I9cII=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-490-HpkSzk8vM-uKycuN47NwHw-1; Wed,
 23 Dec 2026 19:07:27 +0000
X-MC-Unique: HpkSzk8vM-uKycuN47NwHw-1
X-Mimecast-MFC-AGG-ID: HpkSzk8vM-uKycuN47NwHw_1798052846
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 96A1A195608F;
	Wed, 23 Dec 2026 19:07:26 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 3F945180034C;
	Wed, 23 Dec 2026 19:07:24 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: torvalds@linux-foundation.org
Cc: linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org
Subject: [GIT PULL] KVM changes for Linux 7.5 merge window
Date: Wed, 23 Dec 2026 20:07:23 +0100
Message-ID: <20261223190723.560259-1-pbonzini@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93

Linus,

The following changes since commit ea0a7cfb015be119b1ba9cf47ce30ca2509bbeb6:

  KVM: x86: Cancel the HV timer when updating the divide count (2026-12-18 16:57:59 +0100)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/virt/kvm/kvm.git tags/for-linus

for you to fetch changes up to dac9b004693f68b02a2848ead4a70c190233fdb2:

  Merge branch 'kvm-multivcpu-ipi-fixes' into HEAD (2026-12-21 19:30:20 +0100)

Relatively small, as x86 focused on fixes this time.  The really bad stuff
seems mostly past us, but there's still some ugliness being found, especially
in architecture-independent code.

Paolo
----------------------------------------------------------------
Arm:

- Expand the set of CPU features exposed to protected VMs, adding
  support for self-hosted debug and SVE alongside a laundry list of
  previously hidden features that already have hypervisor support

- Minor restructuring of KVM/arm64's sysreg emulation and associated
  headers so they can be shared with the arm64 variant of KVM on s390

- Optimize hugepage splitting by allowing page table walks to limit
  how far down the hierarchy they descend, avoiding unnecessary visits
  of level-3 PTEs and improving dirty log ioctl latency

- Additional stage-2 MMU optimizations, resuming page table teardown
  at the next valid IPA and fast-failing PMD promotion for non-PMD
  folios to avoid an unnecessary host stage-1 walk

- Improvements to pKVM hyp tracing, adding tracepoints for guest and
  host HVCs along with ESR exception class reporting in hyp_enter

- Various fixes across KVM/arm64, including stricter enforcement of
  disallowed AArch32 execution, clearing VDISR_EL2 when FEAT_RAS is
  hidden, skipping empty TLBIs on unmap, enforcing the 16-bit INTID
  limit on the GICv5 IRS, topping up the MMU memcache on stage-2
  faults, and always trapping MPAM registers

- Debugging improvements to the set_id_regs selftest

LoongArch KVM changes for v7.5

- When an IPI interrupt is asserted, the vCPU should not enter the idle
  state, otherwise the secondary core will fail to start.

- Delete kvm_is_ifetch_fault() usage.  Treat code fetches as MMIO;
  VM exit occurs during the secondary MMU fault, at which point BADV
  is a GPA while PC is a GVA, and it is not possible to ascertain
  whether page table mappings exist for the GVA and GPA.

- Remove unused macros and declaration.

- Small changes in selftests and MAINTAINERS.

RISC-V:

- Age G-stage PTEs locklessly

- XArray based hart-to-vCPU mapping for faster MSI injection

- Redirect misaligned MMIO fault to guest

- Reduce steal time update overhead

- Only fast-path dirty-log write faults if leaf PTEs are host-writable

- Account G-stage page table memory

- Sanitize TLB on both previous and next host CPU

- Introduce gstage TLB flush and yield callbacks

- PREEMPT_RT fixes:

  - Convert IMSIC vsfile_lock to a raw spinlock

  - Run vCPU timer callbacks in hardirq context

s390:

- Selftests for fixes that went into 7.4-rc: vsie ESA mode,
  ESSA migration PGM_ADDRESSING, vsie validity

- Enable huge pages by default

- Arm on s390 system registers

- Arm on s390 host interrupt handling

- Arm on s390 feature handling

- Fixes

s390 changes outside of KVM, routed via kvms390 as agreed with
the s390 maintainers:

- Machine check handling for guests

- Host interrupt handling for arm on s390

- Perf for guests

x86, joining the club of 100% (or 99%) bugfix releases:

- Add support for virtualizing Linear Address Space Separation (LASS).

- Guard all runtime WARNs with ONCE, and ratelimit all runtime printks.

- Fix an off-by-one goof when handling KVM_CAP_MAX_VCPU_ID.

- Fix even more EFER LMA and SVME issues.  Most notably inject a #GP if the
  guest attempts to illegally clear SVME, instead of synthesizing a SHUTDOWN
  (which proved to be woefully insufficient).

- Fix a flaw in KVM's x2APIC hotplug hack where KVM would fail to apply the
  hack to a vCPU with a lower numeric vCPU ID than its alias.

- Fix several bugs in KVM's handling of CR3 loads on nested transitions.

- Gracefully handle the scenario where KVM replaces a shadow-present SPTE
  with an MMIO SPTE.  Which should be impossible but currently isn't, gory
  details at https://lore.kernel.org/all/20260219002241.2908563-1-seanjc@google.com

- Synchronize RCU to wait for TDP MMU pages to be fully freed only during
  module unload, so that destroying a VM doesn't need to wait on RCU.

- Prevent hugepage recovery on non-gmem GFNs (a misbehaving userspace can
  coerce KVM into attempting recovery).

- Don't try to sync shadow pages from previous roots when when emulating a
  TLB invalidation of some kind, as KVM assumes that previous roots were
  created for the current MMU context.

- Fix a pile of misc bugs.

x86 (AMD):

- Drop KVM's completely broken emulation of MSR_VM_CR and simply treat it as
  locked at all times.

- Sync CR8 from the VMCB to the local APIC after marking the VMCB clean so
  that KVM doesn't clobber the dirty bit if the sync itself updates the VMCB.

- Add missing VMRUN consistency checks for CET, and actually disable
  interception of CET shadow stack MSRs for L2 (when appropriate/safe).

- Fix a number of minor bugs.

x86 (Intel):

- Double down on open coding nVMX's vCPU teardown by tearing down the vCPU
  "as-is", instead of forcing a switch to L1 and then doing teardown.  This
  avoids calling vcpu_load() on a dying vCPU, which was necessary due to
  the architectural constraint of VMPTRLD-ing the vCPU's VMCS.

- Fix bugs in KVM's emulation of LMSW for L2.

- Fix a handful of misc TDX bugs.

- Validate the CPUID info from userspace for TDX VMs, so that KVM doesn't
  inadvertantly let userspace enable KVM-unsupported features in the
  TDX-Module.

- Fix misc bugs all over the place.

- Guard against writing to guest memory during kvm_arch_destroy_vm()
  without going through uaccess, and disallow updating memslots from
  that point forward.

- Add checks on the validity of uaccesses before the memslot check, so
  that accesses to a dying VM are detected and blocked even if they do not
  land on a memslot.

- WARN if KVM does memory access on an mm that isn't the one that is
  associated to the VM file descriptor.

Generic:

- Fix a longstanding flaw where KVM would incorrectly trigger async #PF
  handling on fatal GUP errors, e.g. on -EFAULT.

- Allocate memslot metadata with semi-custom usage of kvzalloc() so that
  creating small memslots doesn't burn 8KiB of data just to store a few
  bytes (literally, in some cases).

- Skip VMA-based mmu_notifiers for gmem-only memslots now that GPCs have
  their own invalidation mechanism, i.e. don't rely on the common flow to
  detect memslot.

- Add support for posted writes for I/O eventfds, e.g. so that KVM can
  forward NVMe doorbell writes to userspace without a full exit.

- Don't send IPIs to offline CPUs when sending a request to multiple vCPUs,
  as it's obviously unnecessary and sending a reschedule IPI to an offline CPU
  will trigger a WARN in x86's native_smp_send_reschedule().

- When kicking multiple vCPUs for a non-waiting request, send a reschedule
  IPI to each vCPU instead of batching IPIs via a single SMP function call.
  This allows KVM to make multi-vCPU non-waiting requests with IRQs disabled,
  which was previously possible only for single-vCPU kicks.

  The bug had a pretty bad consequence on arm64, as KVM could fail to wait
  (e.g. on a remote TLB flush), if an IRQ triggered a multi-vCPU kick in the
  middle of another waiting kick.

- Fix a number of dirty ring bugs.

- Fix a variety of minor bugs and documentation/comment goofs.

Selftests:

- Override mmemove() to prevent the compiler from generating a reference to
  the built-in memcpy() when linking against musl.

- Add support for TDX VMs in KVM selftests.

- Fix a goof in xen_shinfo_test where it would set GFN 0 as the shared_info
  page, and cause the test to hang if the "right" bits where set in the page.

- Fix selftests that interact with NUMA APIs to not assume node0 and node1
  exist if there are multiple NUMA nodes.

- Fix a handful of minor bugs.

----------------------------------------------------------------
Ackerley Tng (2):
      KVM: selftests: Add helpers to init TDX memory and finalize VM
      KVM: x86/mmu: Prevent hugepage recovery on non-guest_memfd private GFNs

Alejandro Jimenez (2):
      KVM: x86: Prefer exact vCPU ID matches for physical APIC map aliases
      KVM: selftests: Test exact vCPU ID matching for aliased xAPIC IDs

Alexandru Elisei (1):
      KVM: Skip gfn-based MMU notifier invalidations for guest_memfd-only memslots

Amirmohammad Eftekhar (2):
      KVM: nVMX: Nullify cached vmcs12 pointers if entering VMX operation fails
      KVM: x86: Ratelimit all I/O APIC and local APIC kernel log messages

Andreas Grapentin (2):
      KVM: s390: arm64: Stub kvm_vgic_put/load to prepare for kvm_vcpu_wfi
      s390/perf: Recognize SAE guests

Anup Patel (4):
      RISC-V: KVM: Convert IMSIC vsfile_lock to a raw spinlock
      RISC-V: KVM: Sanitize TLB on both previous and next host CPU
      RISC-V: KVM: Introduce gstage TLB flush and yield callbacks
      RISC-V: KVM: Use cond_resched_rwlock_write() in kvm_riscv_gstage_unmap_all()

Atish Patra (1):
      KVM: arm64: Skip deferred TLB invalidation for empty unmaps

BillXiang (1):
      riscv: KVM: Add hart-to-vCPU mapping for faster MSI injection

Binbin Wu (6):
      KVM: TDX: Charge misc cgroup before allocating HKID
      KVM: TDX: Track configurable CPUID bits allowed by KVM
      KVM: TDX: Add CORE_CAPABILITIES to the allowlist
      KVM: TDX: Report only KVM-allowed CPUID bits in KVM_TDX_CAPABILITIES
      KVM: TDX: Validate userspace CPUID input for KVM_TDX_INIT_VM
      KVM: x86: Add an emulator flag to differentiate branch targets from fetches

Bruno Produit (1):
      KVM: x86: Cancel PIT timer on failed creation

Changyuan Lyu (1):
      KVM: TDX: Set SIGNIFCANT_INDEX flag as appropriate when filling CPUID entries

Chris Oo (1):
      KVM: SVM: Sync CR8 to the local APIC after marking the VMCB clean

Christian Borntraeger (8):
      KVM: Set up async page faults only for faults that need to wait
      KVM: selftests: Test that KVM_RUN fails for unresolvable host faults
      Merge branch 'kvm-arm64/sysregs-s390' of ssh://gitolite.kernel.org/pub/scm/linux/kernel/git/oupton/linux into kvms390/next
      KVM: s390: selftests: vsie_esa_test: add r0 to clobber list
      KVM: selftests: Use UCALL_EXIT_REASON in ioeventfd_posted_write_test
      KVM: selftests: Test ioeventfd posted writes with virtio-ccw notify on s390
      s390/nmi: Do not forward service-processor damage to guests
      s390/perf: Do not dereference cpum_sf sample register

Claudio Imbrenda (2):
      KVM: s390: Enable 1M pages by default
      KVM: s390: Fix stale comments

Daolong Zhang (1):
      KVM: x86: Validate all KVM_SET_VCPU_EVENTS inputs before mutating state

David Woodhouse (3):
      KVM: x86/xen: Don't block memslot updates while halted in SCHEDOP_poll
      KVM: selftests: Make the x86 SSE register helpers volatile
      KVM: selftests: Actually deactivate the HVA-based shared_info cache in xen_shinfo_test

Dmytro Maluka (4):
      KVM: selftests: Fix treating KVM_CAP_MAX_VCPU_ID as inclusive
      KVM: x86: Fix off-by-one in max_vcpu_ids bounds checks
      KVM: selftests: Improve bsp_vcpu_id and max_vcpu_ids out-of-bound tests
      Documentation: KVM: Clarify that KVM_CAP_MAX_VCPU_ID is exclusive

Erdem Aktas (2):
      KVM: selftests: Add TDX boot code
      KVM: selftests: Add a helper to issue TDVMCALLs from the TDX vm

Fred Griffoul (2):
      KVM: Add helpers to allocate memslot metadata
      KVM: Use kvzalloc() for memslot metadata that fits in a slab bucket

Friedrich Welter (1):
      KVM: s390: arm64: Implement SVE for arm guests

Fuad Tabba (38):
      KVM: arm64: Resume stage-2 teardown where the walk stopped
      KVM: arm64: Resume a pKVM stage-2 teardown at the next mapping
      KVM: arm64: Only allow ptrauth for a pVM on a system with full ptrauth
      KVM: arm64: Don't advertise the host's MTE_frac to protected VMs
      KVM: arm64: Add support for self-hosted debug in protected guests
      KVM: arm64: Remove redundant kern_hyp_va() calls from the pKVM FP sync
      KVM: arm64: Allocate a protected vCPU's SVE state at EL2
      KVM: arm64: Advertise ID_AA64ZFR0_EL1 to protected VMs
      KVM: arm64: Allow protected VMs to use SVE
      KVM: arm64: Move the VM's FGU initialisation into config.c
      KVM: arm64: Report an incomplete feature map with WARN_ON()
      KVM: arm64: Advertise the GICv3 CPU interface to protected VMs on GICv5
      KVM: arm64: Compute a protected vCPU's fine-grained traps at EL2
      KVM: arm64: Advertise TCR2, SCTLR2, S1PIE and S1POE to protected VMs
      KVM: arm64: Advertise MOPS to protected VMs
      KVM: arm64: Advertise FPMR to protected VMs
      KVM: arm64: Advertise HBC, CLRBHB, RPRFM, CSSC and LUT to protected VMs
      KVM: arm64: Advertise FAMINMAX, LSFE, LSUI and FPRCVT to protected VMs
      KVM: arm64: Advertise AFP and RPRES to protected VMs
      KVM: arm64: Advertise ECBHB, TIDCP1, TTST and LVA to protected VMs
      KVM: arm64: Advertise FP8 and F16MM to protected VMs
      KVM: arm64: Advertise ECV, HAFT and ETS3 to protected VMs
      Documentation: KVM: Fix references to non-existent identifiers
      Documentation: KVM: Fix lock names and a lock type in locking.rst
      Documentation: KVM: Fix the function that implements halt polling
      Documentation: KVM: Drop the stale number of vCPU request flags
      KVM: Fix comments that refer to non-existent identifiers
      KVM: Fix the range of reserved arch-independent request bits
      KVM: Fix typos in comments
      KVM: Stop KVM_PRE_FAULT_MEMORY when the vCPU's dirty ring is full
      KVM: Warn userspace against ioctls while an exit is pending
      KVM: selftests: Test KVM_PRE_FAULT_MEMORY against a full dirty ring
      KVM: arm64: Trap guest MPAM accesses whenever MPAM is implemented
      KVM: arm64: gic-v5: Limit IRS_IDR2.ID_BITS to 16 bits
      KVM: arm64: Kill the VM if a guest enters AArch32 when it isn't allowed
      KVM: arm64: Remove AArch32 from the host's view of protected VMs
      KVM: arm64: Update the host's copy of a protected vCPU's mode on every exit
      KVM: arm64: Use the VM's ID_AA64PFR0_EL1 to check if AArch32 is allowed

Gautam Gala (4):
      KVM: s390: selftests: Add ESSA migration mode PGM_ADDRESSING regression test
      KVM: s390: pv: Remove misleading gaddr output from KVM_PV_DUMP_CONFIG_STOR_STATE
      KVM: s390: make kvm_s390_vm_stop_migration() void
      KVM: s390: selftests: Add vsie validity interception tests

Gokul K (2):
      KVM: LoongArch: selftests: Free the VM when the PMU test skips
      MAINTAINERS: Add the LoongArch KVM selftests directory

Hang Nan (1):
      KVM: coalesced_mmio: reject zone sizes that don't fit in an int

Ingyu Jang (1):
      KVM: x86: Move PIT existence checks into the PIT ioctl helpers

Isaku Yamahata (1):
      KVM: selftests: Update kvm_init_vm_address_properties() for TDX

James Houghton (4):
      KVM: Don't reset dirty ring entries that KVM hasn't pushed
      KVM: Use smp_store_release() to mark dirty ring entries as dirtied
      KVM: Annotate concurrent accesses to dirty ring indices
      KVM: selftests: Verify KVM doesn't reset unused dirty ring entries

Javid Rzayev (1):
      KVM: selftests: Use __vmread() for the optional HOST_IA32_PERF_GLOBAL_CTRL field

Jens Remus (1):
      s390: Add range check asm macro

Jiaming Fan (2):
      KVM: x86: Reevaluate pending interrupts when hardware-disabling the local APIC
      KVM: selftests: Add a test for ExtINT latched while LVT0 is masked

Jim Mattson (9):
      KVM: SVM: Stub out MSR_VM_CR to return VM_CR.LOCK and ignore writes
      KVM: nSVM: Mark all of vmcb01 dirty when restoring nested state
      KVM: nSVM: Set NMI_VECTOR in synthesized NMI exit_int_info
      KVM: SVM: Set NMI_VECTOR in event_inj in svm_inject_nmi()
      KVM: nSVM: Gate CET state copy in svm_copy_vmrun_state() on guest SHSTK
      KVM: nSVM: Mark VMCB_CET dirty on active VMCB in svm_set_msr()
      KVM: nSVM: Add CET shadow stack MSRs to merge_msrs[]
      KVM: nSVM: Add missing CET VMRUN consistency checks
      KVM: SVM: Set V_IGN_TPR when enabling a dummy V_IRQ for an IRQ window

Koichiro Den (4):
      RISC-V: KVM: Order writes to the SBI STA shared structure
      RISC-V: KVM: Batch user accesses when updating steal time
      RISC-V: KVM: Skip steal-time updates when run_delay is unchanged
      RISC-V: KVM: Run vCPU timer callbacks in hardirq context on RT

Laurian Iacob (1):
      KVM: x86: Fix spelling typo 'RECIEVED' to 'RECEIVED'

Leonardo Bras (3):
      KVM: arm64: Avoid re-testing walk_continue
      KVM: arm64: Add support for early termination of table walk recursion
      KVM: arm64: Make stage2_split_walker() skip unnecessary walks

Lisa Wang (1):
      KVM: selftests: Require guest_memfd for TDX VMs

Lorenzo Stoakes (ARM) (1):
      KVM: arm64: Unconditionally top up the mmu memcache on user fault

Mahmoud Abumandour (3):
      KVM: nVMX: Honor L1-owned CR0 bits when emulating intercepted LMSW for L2
      KVM: nVMX: Synthesize #GP if L2 writes a "bad" CR0 value via LMSW
      KVM: selftests: Verify KVM handling of L1-owned CR0 bits on writes from L2

Marc Zyngier (1):
      KVM: arm64: Mandate CONFIG_ARM64_RAS_EXTN for KVM support

Mark Brown (3):
      KVM: selftests: arm64: Report set_id_reg reads of test registers as tests
      KVM: selftests: arm64: Report register reset tests individually
      KVM: selftests: arm64: Make set_id_regs bitfield validity checks non-fatal

Matthew Leach (1):
      KVM: x86: Reevaluate pending interrupts when unmasking an LVT entry

Minhang Zhang (2):
      KVM: arm64: Clear the guest's view of DISR_EL1 when RAS is hidden
      KVM: arm64: Only clamp MTE_frac when the VM has MTE

Mushahid Hussain (1):
      KVM: nVMX: Clear stale vmcs02 sync flag in free_nested()

Oliver Upton (7):
      Merge branch 'kvm-arm64/mmu-misc-7.5' into kvmarm/next
      Merge branch 'kvm-arm64/pkvm-cpu-features' into kvmarm/next
      Merge branch 'kvm-arm64/hyp-trace-7.5' into kvmarm/next
      Merge branch 'kvm-arm64/selftests-7.5' into kvmarm/next
      Merge branch 'kvm-arm64/sysregs-s390' into kvmarm/next
      Merge branch 'kvm-arm64/fixes-7.5' into kvmarm/next
      Merge branch 'kvm-arm64/optimize-pagesplit' into kvmarm/next

Pablo Azuaje (1):
      KVM: x86: Initialize the PIO bounce buffer on PIT control-port reads

Paolo Bonzini (13):
      KVM: nVMX/nSVM: check unconditionally whether CR3 is valid
      Merge tag 'kvm-riscv-7.5-1' of https://github.com/kvm-riscv/linux into HEAD
      Merge tag 'loongarch-kvm-7.5' of git://git.kernel.org/pub/scm/linux/kernel/git/chenhuacai/linux-loongson into HEAD
      Merge tag 'kvm-s390-next-7.5-1' of https://git.kernel.org/pub/scm/linux/kernel/git/kvms390/linux into HEAD
      Merge tag 'kvmarm-7.5' of https://git.kernel.org/pub/scm/linux/kernel/git/kvmarm/kvmarm into HEAD
      Merge tag 'kvm-x86-generic-7.5' of https://github.com/kvm-x86/linux into HEAD
      Merge tag 'kvm-x86-mmu-7.5' of https://github.com/kvm-x86/linux into HEAD
      Merge tag 'kvm-x86-selftests-7.5' of https://github.com/kvm-x86/linux into HEAD
      Merge tag 'kvm-x86-svm-7.5' of https://github.com/kvm-x86/linux into HEAD
      Merge tag 'kvm-x86-vmx-7.5' of https://github.com/kvm-x86/linux into HEAD
      Merge tag 'kvm-x86-misc-7.5' of https://github.com/kvm-x86/linux into HEAD
      Merge tag 'kvm-x86-uaccess-7.5' of https://github.com/kvm-x86/linux into HEAD
      Merge branch 'kvm-multivcpu-ipi-fixes' into HEAD

Peng Hao (2):
      KVM: VMX: Remove redundant CPU_BASED_TPR_SHADOW check in nested_vmx_check_tpr_shadow_controls()
      KVM: x86: Reject KVM_CREATE_VCPU when the host TSC frequency is unknown

Priyanka Mani (2):
      KVM: selftests: Fix ndata size check in test_mmio_during_vectoring
      KVM: nSVM: Check full nested state size before writing to user buffer

Qiliang Yuan (1):
      KVM: x86/mmu: Wait for freed TDP MMU pages only before destroying caches

Sagi Shahar (12):
      KVM: selftests: Initialize the TDX VM
      KVM: selftests: Expose segment definitions to assembly files
      tools: include: Add kbuild.h for assembly structure offsets
      KVM: selftests: Introduce structures for TDX guest boot parameters
      KVM: selftests: Expose functions to get default sregs values
      KVM: selftests: Set up TDX boot code region
      KVM: selftests: Set up TDX boot parameters region
      KVM: selftests: Call KVM_TDX_INIT_VCPU when creating a new TDX vcpu
      KVM: selftests: Load per-vCPU guest stack in TDX boot parameters
      KVM: selftests: Set entry point for TDX guest code
      KVM: selftests: Load private memory and finalize TDX VM in kvm_arch_vm_finalize_vcpus()
      KVM: selftests: Add TDX lifecycle test

Sasha Levin (1):
      KVM: x86: Compute the max guest TSC frequency from the current tsc_khz

Sean Christopherson (65):
      KVM: TDX: Ratelimit the "EPT Violation on pending acceptance page" warning
      KVM: x86: Add a helper to prepare vcpu->run for a SHUTDOWN exit to userspace
      KVM: TDX: Synthesize SHUTDOWN instead of returning -EIO on unhandled EPT violation
      KVM: x86: Reset MMU back to the root MMU when leaving guest mode
      Revert "KVM: x86: Skip EFER vs. guest CPUID checks for host-initiated writes"
      KVM: x86: Treat EFER.LMA, not EFER.LMA, as an EFER MMU role bit
      KVM: x86: Reject clearing EFER.SVME via KVM_SYNC_X86_SREGS if L2 is active
      KVM: nSVM: Synthesize #GP instead of SHUTDOWN if L2 attempts to clear EFER.SVME
      KVM: x86: Recompute EFER.LMA instead of inheriting the current value on EFER writes
      KVM: selftests: Update nSVM EFER test to expect #GP when clearing SVME in L2
      KVM: selftests: Expect failure when trying to set EFER that violates vCPU model
      KVM: nVMX: Preserve L1-owned bits in CR{0,4} read shadows
      KVM: nVMX: Take full ownership of the post-VMXON CR{0,4} must-be-1 bits
      KVM: VMX: Re-pend KVM_REQ_APIC_PAGE_RELOAD if getting backing pfn fails
      KVM: nVMX: Do eVMCS consistency check on secondary controls iff they're enable
      KVM: nVMX: Do eVMCS consistency check on VMFUNC controls iff they're enable
      KVM: selftests: Undef musl's PAGE_SIZE on x86 to avoid type differences
      KVM: selftests: Override memmove() to prevent "magic" references to memcpy()
      KVM: selftests: Add macros to simplify creating VM shapes for non-default types
      KVM: x86: Convert WARN_ON(preemptible()) to lockdep assertion
      KVM: x86: Convert all runtime WARNs to ONCE variants
      KVM: VMX: Update EOI bitmaps even if APICv is (temporarily) inhibited
      KVM: x86: Switch to vmcs01 to update EOI exiting bitmap on-demand if L2 is active
      KVM: x86: Consolidate invocations of kvm_x86_ops.load_eoi_exitmap()
      KVM: TDX: Reject KVM_TDX_INIT_VM if indexed CPUID functions don't match
      KVM: SEV: Ratelimit all #VMGEXIT-induced info and error messages
      KVM: VMX: Clear vmx->fail before exiting to userspace on failed VM-Enter
      KVM: VMX: Dedup VM-Enter error handling for VM-Fail and VM-Exit
      KVM: x86/mmu: WARN and flush TLBs if TDP MMU replaces present SPTE with MMIO SPTE
      KVM: Don't WARN on -EIO return from kvm_arch_vcpu_pre_fault_memory()
      KVM: nVMX: Save shadow VMCS when getting nested state iff L2 is active
      KVM: selftests: Add support for TDX ucalls, via TDVMCALL_REPORT_FATAL_ERROR
      KVM: x86/hyperv: Explicitly reject VP Assist Page reads if cache was clobbered
      s390/smp: Export arch_smp_send_reschedule() for KVM
      KVM: Add struct and helpers to handle kicking multiple (v)CPUs
      KVM: Add dedicated flag to track if multi-vCPU request needs at least one kick
      KVM: Don't kick offline CPUs when making a multi-vCPU request
      KVM: Send reschedule IPIs instead of SMP function calls for non-waiting requests
      KVM: Extract and dedup the kick code to check if a CPU needs an IPI
      KVM: x86: Drop dead check on an existing memslot not having any pages
      KVM: WARN and error out if memslot update encounters existing slot with no pages
      KVM: x86: Unmap VMAs for KVM-internal memslots when the memslot is freed
      KVM: x86: Delete non-SMM internal memslot if creating SMM memslot fails
      KVM: x86: Process all address spaces when deleting internal memslot
      KVM: x86: Re-queue APICv update request if inhibiting APIC access page fails
      KVM: x86: Map a separate VMA for each address space for internal memslots
      KVM: Disallow setting memslots when the VM is being destroyed
      KVM: Destroy memslots immediately after mmu_notifiers are unregistered
      KVM: WARN if KVM attempts to do guest-related uaccess with "wrong" process
      KVM: WARN and reject guest-based uaccess if VM is dying
      KVM: Pre-check uaccesses in KVM's APIs to read/write guest memory
      KVM: VMX: Explicility free vmcs01, not the current VMCS, in vCPU free paths
      KVM: nVMX: Don't explicitly VMCLEAR+free() vmcs01's shadow VMCS when freeing vCPU
      KVM: nVMX: Cancel the nested VMX Preemption Timer's hrtimer in free_nested()
      KVM: Add lockdep-only APIs to query and assert that a vCPU is unreachable
      KVM: VMX: Explicitly remove dying vCPUs from the PI wakeup list
      KVM: nVMX: Don't switch to vmcs01 when freeing a vCPU
      KVM: nVMX: Don't load+put the vCPU when freeing nested state for a dying vCPU
      KVM: x86: Rename __x86_set_memory_region() => x86_set_internal_memslot()
      KVM: nSVM: Pre-check current (L2's) CR3 during KVM_SET_NESTED_STATE
      KVM: nSVM: Mark CR3 as dirty when loading CR3 on nested transitions
      KVM: x86: Consolidate nVMX vs. nSVM logic for loading CR3 on nested xfer
      KVM: x86: Initialize MMU+PGD before loading PDPTRs on nested transitions
      KVM: Disallow prefetching PFNs (for SPTEs) via VMAs for gmem-only memslots
      KVM: x86: Acquire SRCU read lock in KVM_SET_SREGS[2]

SeungJu Cheon (6):
      KVM: riscv: Age all G-stage PTEs in a GFN range
      KVM: riscv: Read G-stage PTEs once when walking page tables
      KVM: riscv: Write-protect G-stage PTEs atomically
      KVM: riscv: Free G-stage page tables after an RCU grace period
      KVM: riscv: Age G-stage PTEs locklessly
      KVM: riscv: Only fast-path dirty-log write faults on host-writable leaves

Shivank Garg (4):
      KVM: selftests: Prepare guest_memfd_test for arbitrary NUMA nodes
      KVM: selftests: Use an allowed memory node in test_mbind()
      KVM: selftests: Use allowed memory nodes in test_numa_allocation()
      KVM: selftests: Drop unused sysfs NUMA helpers

Shivansh Dhiman (1):
      Documentation: KVM: x86: Update nested live migration status on AMD

Shu Takahashi (Velcore Consulting Inc.) (1):
      KVM: Account dirty ring backing pages to the active memcg

Siddharth Mishra (1):
      KVM: Disable preemption while pushing to the dirty ring

Sohil Mehta (2):
      KVM: x86: Use linear_read_system() to read the TSS I/O bitmap
      KVM: selftests: Extend set_sregs_test to cover LASS

Steffen Eiden (32):
      s390: Guard emitting assembler macros for insn-common-asm.h
      KVM: arm64: Route VM ID register accesses through helpers
      KVM: arm64: Refactor idreg caching into dedicated structure
      KVM: arm64: Extract number of sys_reg_desc into a constant
      arm64: sysreg: Convert OSLSR to automatic register generation
      arm64: vdso: Define ARM64_S390_COMMON=1 for all vdso builds
      arm64: Prepare headers for sysreg sharing with s390
      arm64: Share system register related headers and functions with s390
      KVM: s390: arm64: Prepare for sharing arm64 SVE and ftr-reg code
      KVM: arm64: Prepare sys_regs.c for sharing with s390
      KVM: arm64: Share system register code with s390
      s390: tools: Share arm64/kvm headers
      s390: Read/write ARM system registers
      KVM: arm64: Remove unused gicv5 include
      s390: Query arm guest time
      KVM: s390: arm64: Query Available Arm features
      KVM: s390: arm64: Verify machine feature set before loading
      KVM: s390: arm64: Implement feature sanitisation
      KVM: s390: arm64: Implement arm system register managing infrastructure
      KVM: s390: arm64: Integrate system registers into the host
      KVM: s390: arm64: Use QAAF init save area
      KVM: s390: arm64: Implement exception injection
      KVM: s390: arm64: Finalize page fault handling
      KVM: s390: arm64: Promote PTRAUTH capability
      s390: Report AEF features to sysfs
      s390/sae: Prepare handling host interrupts during SAE execution
      s390/sae: Add sae_entry and sae_exit symbols
      KVM: s390: Share mcck_volatile_info between KVMs
      s390: Rename CIF_MCCK_GUEST to CIF_MCCK_SIE
      s390/nmi: Handle MCCKs for SAE guests
      KVM: s390: arm64: Enable SError injection
      KVM: s390: arm64: Enable mcck forwarding

Sven Schnelle (2):
      s390/irq: Add kvm_exit callback for arm-on-s390
      KVM: s390: arm64: Enable host irq

Tan Chi (1):
      RISC-V: KVM: Account G-stage page table memory

Thanos Makatos (3):
      KVM: Extract logic to get a maybe-unaligned ioeventfd value to a macro
      KVM: Add support for posting writes to userspace on ioeventfd writes
      KVM: selftests: Add testcases for ioeventfd posted writes

Vincent Donnefort (6):
      KVM: arm64: Fast fail transparent_hugepage_adjust() for non-PMD folios
      KVM: arm64: Add missing exception classes to kvm_arm_exception_class
      KVM: arm64: Use HYP_REASON_ERET_HOST on trace_hyp_exit from PSCI_CPU_ON
      KVM: arm64: Add ESR class to the hyp_enter hyp event
      KVM: arm64: Add guest_hvc hyp event
      KVM: arm64: Add host_hvc hyp event

Xianglai Li (2):
      LoongArch: KVM: Add a vCPU block check condition
      LoongArch: KVM: Delete kvm_is_ifetch_fault() usage

Yi Lu (1):
      s390/vfio-ccw: Fix NULL workqueue destroy on init failure

Yicong Yang (1):
      RISC-V: KVM: Redirect misaligned MMIO fault to guest

Yosry Ahmed (7):
      KVM: x86/pmu: Recalc PMC emulation when deferring counter reprogramming
      KVM: x86/pmu: Always defer PMU reprogramming on SVM nested transitions
      KVM: selftests: Set EFER.SVME via KVM_SET_SREGS in svm_pmu_host_guest_test
      KVM: x86/mmu: WARN, don't BUG, when walking a cached root with a PAE MMU
      KVM: x86/mmu: Drop for_each_shadow_entry_using_root()
      KVM: x86/mmu: Don't sync cached roots created for a different MMU context
      KVM: nVMX: Drop the TODO to sync only the affected SPTEs for INVVPID

Yvan Janssens (1):
      KVM: s390: selftests: Add a test for nested guests in ESA mode

Zeng Guang (3):
      KVM: x86: Add LASS violation checks during instruction emulation
      KVM: VMX: Implement LASS violation check
      KVM: x86: Virtualize LASS and advertise support to userspace

Zenghui Yu (1):
      LoongArch: KVM: Remove unused macros and declaration

 Documentation/ABI/testing/sysfs-firmware-aef       |  51 ++
 Documentation/admin-guide/cgroup-v2.rst            |   4 +-
 Documentation/arch/arm64/asymmetric-32bit.rst      |   4 +-
 Documentation/filesystems/proc.rst                 |   2 +-
 Documentation/virt/kvm/api.rst                     |  96 ++-
 Documentation/virt/kvm/arm/pkvm.rst                |  13 +-
 Documentation/virt/kvm/halt-polling.rst            |   2 +-
 Documentation/virt/kvm/locking.rst                 |  10 +-
 Documentation/virt/kvm/review-checklist.rst        |   2 +-
 Documentation/virt/kvm/vcpu-requests.rst           |   3 +-
 Documentation/virt/kvm/x86/errata.rst              |  18 +-
 .../virt/kvm/x86/running-nested-guests.rst         |  16 +-
 MAINTAINERS                                        |   2 +-
 arch/arm64/include/asm/cache.h                     |   3 +
 arch/arm64/include/asm/cputype.h                   |   3 +
 arch/arm64/include/asm/kvm_arm.h                   |  13 +-
 arch/arm64/include/asm/kvm_emulate.h               |   5 +-
 arch/arm64/include/asm/kvm_host.h                  | 105 ++-
 arch/arm64/include/asm/kvm_hyp.h                   |   6 +
 arch/arm64/include/asm/kvm_hypevents.h             |  55 +-
 arch/arm64/include/asm/kvm_pgtable.h               |  11 +-
 arch/arm64/include/asm/kvm_pkvm.h                  |  16 +-
 arch/arm64/include/asm/spectre.h                   |  13 +-
 arch/arm64/include/asm/sysreg.h                    |  12 +-
 arch/arm64/kernel/vdso32/Makefile                  |   2 +
 arch/arm64/kvm/Kconfig                             |   1 +
 arch/arm64/kvm/arm.c                               |  34 +-
 arch/arm64/kvm/config.c                            |  36 +-
 arch/arm64/kvm/guest.c                             |  11 +-
 arch/arm64/kvm/hyp/include/hyp/switch.h            |  10 +-
 arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h         |  17 +-
 arch/arm64/kvm/hyp/include/nvhe/pkvm.h             |   1 +
 arch/arm64/kvm/hyp/nvhe/Makefile                   |   4 +-
 arch/arm64/kvm/hyp/nvhe/hyp-main.c                 |  31 +-
 arch/arm64/kvm/hyp/nvhe/pkvm.c                     |  73 +-
 arch/arm64/kvm/hyp/nvhe/psci-relay.c               |   2 +-
 arch/arm64/kvm/hyp/nvhe/switch.c                   |  18 +-
 arch/arm64/kvm/hyp/nvhe/sys_regs.c                 | 355 ++++++++-
 arch/arm64/kvm/hyp/pgtable.c                       |  73 +-
 arch/arm64/kvm/hyp_trace.c                         |  52 +-
 arch/arm64/kvm/mmu.c                               |  67 +-
 arch/arm64/kvm/pkvm.c                              |  11 +-
 arch/arm64/kvm/reset.c                             |   2 +
 arch/arm64/kvm/sys_regs.c                          | 144 ++--
 arch/arm64/kvm/sys_regs.h                          |   1 +
 arch/arm64/kvm/vgic/vgic-irs-v5.c                  |   4 +
 arch/arm64/tools/sysreg                            |  14 +
 arch/loongarch/include/asm/kvm_host.h              |  12 -
 arch/loongarch/include/asm/kvm_vcpu.h              |   9 -
 arch/loongarch/kvm/exit.c                          |  13 +-
 arch/loongarch/kvm/vcpu.c                          |  11 +-
 arch/riscv/include/asm/kvm_aia.h                   |   4 +
 arch/riscv/include/asm/kvm_gstage.h                |  17 +-
 arch/riscv/include/asm/kvm_host.h                  |   4 +
 arch/riscv/include/asm/kvm_vcpu_insn.h             |   4 +-
 arch/riscv/kvm/Kconfig                             |   1 +
 arch/riscv/kvm/aia_device.c                        |  54 +-
 arch/riscv/kvm/aia_imsic.c                         |  82 ++-
 arch/riscv/kvm/gstage.c                            | 159 +++-
 arch/riscv/kvm/mmu.c                               | 132 ++--
 arch/riscv/kvm/tlb.c                               |  29 +-
 arch/riscv/kvm/vcpu.c                              |   2 +
 arch/riscv/kvm/vcpu_exit.c                         |   4 +-
 arch/riscv/kvm/vcpu_insn.c                         |  38 +-
 arch/riscv/kvm/vcpu_sbi_sta.c                      |  62 +-
 arch/riscv/kvm/vcpu_timer.c                        |   8 +-
 arch/riscv/kvm/vm.c                                |   3 +
 arch/s390/include/arm64/kvm_emulate.h              |   2 +
 arch/s390/include/arm64/kvm_hyp.h                  |  18 +
 arch/s390/include/arm64/kvm_nested.h               |   5 +
 arch/s390/include/arm64/sys_regs.h                 |   9 +
 arch/s390/include/asm/aef.h                        |  12 +
 arch/s390/include/asm/fpu-insn.h                   |   2 +-
 arch/s390/include/asm/insn-common-asm-emit.h       |   8 +
 arch/s390/include/asm/insn-common-asm.h            |  28 +
 arch/s390/include/asm/irq.h                        |   2 +
 arch/s390/include/asm/kvm_host.h                   |   3 +
 arch/s390/include/asm/kvm_host_arm64.h             | 240 +++++-
 arch/s390/include/asm/kvm_host_arm64_types.h       | 115 +++
 arch/s390/include/asm/kvm_host_s390.h              |   5 +-
 arch/s390/include/asm/kvm_host_s390_types.h        |  14 -
 arch/s390/include/asm/kvm_host_types.h             |  14 +
 arch/s390/include/asm/nmi.h                        |  15 +-
 arch/s390/include/asm/processor.h                  |   6 +-
 arch/s390/include/asm/ptrace.h                     |   3 +
 arch/s390/include/asm/sae-asm.h                    |  45 ++
 arch/s390/include/asm/sae.h                        |  95 ++-
 arch/s390/include/asm/stacktrace.h                 |   3 +
 arch/s390/include/asm/thread_info.h                |   8 +-
 arch/s390/include/asm/timex.h                      |  53 ++
 arch/s390/kernel/Makefile                          |   2 +-
 arch/s390/kernel/aef.c                             | 192 +++++
 arch/s390/kernel/asm-offsets.c                     |   6 +-
 arch/s390/kernel/dis.c                             |   1 +
 arch/s390/kernel/entry.S                           |  68 +-
 arch/s390/kernel/irq.c                             |   9 +
 arch/s390/kernel/nmi.c                             |  64 +-
 arch/s390/kernel/perf_event.c                      |  82 ++-
 arch/s390/kernel/smp.c                             |   1 +
 arch/s390/kvm/arm64/Makefile                       |   7 +-
 arch/s390/kvm/arm64/Makefile.gen                   |   3 +-
 arch/s390/kvm/arm64/arm.c                          | 201 +++++-
 arch/s390/kvm/arm64/arm.h                          |  14 +-
 arch/s390/kvm/arm64/exception.c                    | 109 +++
 arch/s390/kvm/arm64/feature.c                      | 178 +++++
 arch/s390/kvm/arm64/feature.h                      |  97 +++
 arch/s390/kvm/arm64/guest.c                        | 268 ++++++-
 arch/s390/kvm/arm64/handle_exit.c                  |   1 +
 arch/s390/kvm/arm64/inject_fault.c                 |  80 +-
 arch/s390/kvm/arm64/mmu.c                          |  74 +-
 arch/s390/kvm/arm64/qaaf.c                         |  85 +++
 arch/s390/kvm/arm64/qaaf.h                         |  12 +
 arch/s390/kvm/arm64/reset.c                        |  75 ++
 arch/s390/kvm/arm64/spectre.c                      |  51 ++
 arch/s390/kvm/arm64/sys_regs.c                     | 804 +++++++++++++++++++++
 arch/s390/kvm/arm64/trace.h                        |  50 ++
 arch/s390/kvm/gmap/dat.c                           |   2 +-
 arch/s390/kvm/gmap/kvm_mmu.c                       |   3 +-
 arch/s390/kvm/s390/pv.c                            |  16 +-
 arch/s390/kvm/s390/s390.c                          |  21 +-
 arch/s390/kvm/s390/s390.h                          |   4 +-
 arch/s390/tools/Makefile.arm64h                    |  11 +-
 arch/s390/tools/opcodes.txt                        |   3 +
 arch/x86/include/asm/kvm-x86-ops.h                 |   1 +
 arch/x86/include/asm/kvm_host.h                    |   7 +-
 arch/x86/kvm/cpuid.c                               |   1 +
 arch/x86/kvm/emulate.c                             |  28 +-
 arch/x86/kvm/hyperv.c                              |  11 +-
 arch/x86/kvm/i8254.c                               |  29 +-
 arch/x86/kvm/ioapic.c                              |   4 +-
 arch/x86/kvm/irq.c                                 |   4 +-
 arch/x86/kvm/kvm_emulate.h                         |   4 +-
 arch/x86/kvm/lapic.c                               |  77 +-
 arch/x86/kvm/mmu.h                                 |   2 +-
 arch/x86/kvm/mmu/mmu.c                             |  91 ++-
 arch/x86/kvm/mmu/page_track.c                      |   6 +-
 arch/x86/kvm/mmu/tdp_mmu.c                         |  12 +-
 arch/x86/kvm/msrs.c                                |  55 +-
 arch/x86/kvm/pmu.c                                 |   1 -
 arch/x86/kvm/pmu.h                                 |  32 +-
 arch/x86/kvm/regs.c                                |  54 +-
 arch/x86/kvm/regs.h                                |  15 +-
 arch/x86/kvm/svm/avic.c                            |   2 +-
 arch/x86/kvm/svm/nested.c                          | 101 ++-
 arch/x86/kvm/svm/sev.c                             |  30 +-
 arch/x86/kvm/svm/svm.c                             |  79 +-
 arch/x86/kvm/svm/svm.h                             |  19 +-
 arch/x86/kvm/vmx/hyperv.c                          |  12 +-
 arch/x86/kvm/vmx/main.c                            |   1 +
 arch/x86/kvm/vmx/nested.c                          | 162 ++---
 arch/x86/kvm/vmx/posted_intr.c                     |  70 +-
 arch/x86/kvm/vmx/posted_intr.h                     |   1 +
 arch/x86/kvm/vmx/sgx.c                             |   3 +-
 arch/x86/kvm/vmx/tdx.c                             | 321 ++++++--
 arch/x86/kvm/vmx/vmx.c                             | 176 +++--
 arch/x86/kvm/vmx/vmx.h                             |   3 +
 arch/x86/kvm/x86.c                                 | 259 +++----
 arch/x86/kvm/x86.h                                 |   6 +-
 arch/x86/kvm/xen.c                                 |   8 +
 drivers/s390/cio/vfio_ccw_drv.c                    |   3 +-
 include/kvm/arm_arch_timer.h                       |   2 -
 include/linux/kvm_dirty_ring.h                     |   9 +-
 include/linux/kvm_host.h                           |  48 +-
 include/linux/kvm_irqfd.h                          |   4 +-
 include/trace/events/kvm.h                         |   4 +-
 include/uapi/linux/kvm.h                           |  17 +-
 tools/arch/arm64/include/asm/sysreg.h              |  12 +-
 tools/include/linux/kbuild.h                       |  11 +
 tools/testing/selftests/kvm/.gitignore             |   3 +-
 tools/testing/selftests/kvm/Makefile.kvm           |  41 +-
 tools/testing/selftests/kvm/arm64/set_id_regs.c    | 152 ++--
 tools/testing/selftests/kvm/dirty_log_test.c       |  25 +
 tools/testing/selftests/kvm/faultin_efault_test.c  | 168 +++++
 tools/testing/selftests/kvm/guest_memfd_test.c     |  53 +-
 tools/testing/selftests/kvm/include/kvm_util.h     |  27 +-
 tools/testing/selftests/kvm/include/numaif.h       |  52 --
 .../testing/selftests/kvm/include/s390/processor.h |   7 +
 tools/testing/selftests/kvm/include/x86/apic.h     |   1 +
 .../testing/selftests/kvm/include/x86/processor.h  |  89 ++-
 .../selftests/kvm/include/x86/processor_asm.h      |  12 +
 tools/testing/selftests/kvm/include/x86/sev.h      |   2 -
 .../selftests/kvm/include/x86/tdx/td_boot.h        |  79 ++
 tools/testing/selftests/kvm/include/x86/tdx/tdx.h  |  16 +
 .../selftests/kvm/include/x86/tdx/tdx_util.h       |  85 +++
 tools/testing/selftests/kvm/include/x86/ucall.h    |   6 +-
 .../selftests/kvm/ioeventfd_posted_write_test.c    | 694 ++++++++++++++++++
 tools/testing/selftests/kvm/lib/kvm_util.c         |   2 +-
 tools/testing/selftests/kvm/lib/string_override.c  |  14 +
 tools/testing/selftests/kvm/lib/x86/processor.c    | 105 ++-
 tools/testing/selftests/kvm/lib/x86/sev.c          |  16 -
 tools/testing/selftests/kvm/lib/x86/tdx/td_boot.S  |  71 ++
 .../selftests/kvm/lib/x86/tdx/td_boot_offsets.c    |  21 +
 tools/testing/selftests/kvm/lib/x86/tdx/tdx.S      |  39 +
 tools/testing/selftests/kvm/lib/x86/tdx/tdx_util.c | 298 ++++++++
 tools/testing/selftests/kvm/lib/x86/ucall.c        |  53 +-
 tools/testing/selftests/kvm/lib/x86/vmx.c          |   6 +-
 tools/testing/selftests/kvm/loongarch/pmu_test.c   |   3 +-
 .../testing/selftests/kvm/pre_fault_memory_test.c  | 102 +++
 tools/testing/selftests/kvm/s390/cmma_test.c       |  69 ++
 tools/testing/selftests/kvm/s390/vsie_esa_test.c   | 180 +++++
 .../selftests/kvm/s390/vsie_validity_test.c        | 435 +++++++++++
 .../testing/selftests/kvm/set_memory_region_test.c |   2 +-
 .../selftests/kvm/x86/apic_id_routing_test.c       | 217 ++++++
 .../testing/selftests/kvm/x86/feature_msrs_test.c  |   2 +-
 .../selftests/kvm/x86/max_vcpuid_cap_test.c        |  17 +-
 .../selftests/kvm/x86/nested_exceptions_test.c     |  73 ++
 .../selftests/kvm/x86/pic_lvt0_extint_test.c       | 241 ++++++
 tools/testing/selftests/kvm/x86/set_boot_cpu_id.c  |   4 +-
 tools/testing/selftests/kvm/x86/set_sregs_test.c   |   3 +
 tools/testing/selftests/kvm/x86/sev_dbg_test.c     |  13 +-
 tools/testing/selftests/kvm/x86/sev_smoke_test.c   |  40 +-
 .../selftests/kvm/x86/svm_nested_efer_test.c       |  96 +--
 .../selftests/kvm/x86/svm_pmu_host_guest_test.c    |  31 +-
 tools/testing/selftests/kvm/x86/tdx_vm_test.c      |  33 +
 tools/testing/selftests/kvm/x86/xen_shinfo_test.c  |   2 +-
 virt/kvm/binary_stats.c                            |   4 +-
 virt/kvm/coalesced_mmio.c                          |  15 +-
 virt/kvm/dirty_ring.c                              |  38 +-
 virt/kvm/eventfd.c                                 | 100 ++-
 virt/kvm/guest_memfd.c                             |   2 +-
 virt/kvm/kvm_main.c                                | 222 ++++--
 221 files changed, 9365 insertions(+), 1888 deletions(-)
 create mode 100644 Documentation/ABI/testing/sysfs-firmware-aef
 create mode 100644 arch/s390/include/arm64/kvm_hyp.h
 create mode 100644 arch/s390/include/arm64/sys_regs.h
 create mode 100644 arch/s390/include/asm/aef.h
 create mode 100644 arch/s390/include/asm/insn-common-asm-emit.h
 create mode 100644 arch/s390/include/asm/sae-asm.h
 create mode 100644 arch/s390/kernel/aef.c
 create mode 100644 arch/s390/kvm/arm64/exception.c
 create mode 100644 arch/s390/kvm/arm64/feature.c
 create mode 100644 arch/s390/kvm/arm64/feature.h
 create mode 100644 arch/s390/kvm/arm64/qaaf.c
 create mode 100644 arch/s390/kvm/arm64/qaaf.h
 create mode 100644 arch/s390/kvm/arm64/spectre.c
 create mode 100644 arch/s390/kvm/arm64/sys_regs.c
 create mode 100644 tools/include/linux/kbuild.h
 create mode 100644 tools/testing/selftests/kvm/faultin_efault_test.c
 create mode 100644 tools/testing/selftests/kvm/include/x86/processor_asm.h
 create mode 100644 tools/testing/selftests/kvm/include/x86/tdx/td_boot.h
 create mode 100644 tools/testing/selftests/kvm/include/x86/tdx/tdx.h
 create mode 100644 tools/testing/selftests/kvm/include/x86/tdx/tdx_util.h
 create mode 100644 tools/testing/selftests/kvm/ioeventfd_posted_write_test.c
 create mode 100644 tools/testing/selftests/kvm/lib/x86/tdx/td_boot.S
 create mode 100644 tools/testing/selftests/kvm/lib/x86/tdx/td_boot_offsets.c
 create mode 100644 tools/testing/selftests/kvm/lib/x86/tdx/tdx.S
 create mode 100644 tools/testing/selftests/kvm/lib/x86/tdx/tdx_util.c
 create mode 100644 tools/testing/selftests/kvm/s390/vsie_esa_test.c
 create mode 100644 tools/testing/selftests/kvm/s390/vsie_validity_test.c
 create mode 100644 tools/testing/selftests/kvm/x86/apic_id_routing_test.c
 create mode 100644 tools/testing/selftests/kvm/x86/pic_lvt0_extint_test.c
 create mode 100644 tools/testing/selftests/kvm/x86/tdx_vm_test.c

