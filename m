Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796777949;
	b=MqBorcwhwFAwCZtCBejp80l62XzrR15iZjaU93BOn9KdCKYEIXSQ40C2Irj6JIf9gxt4
	 NcROS8Zs4CV3OwqwbrMdXeA9ad38YbQITieromD9gVFPkihhNlK4Lu3HhFWUMjVzz7Wr1
	 rsl4DVWazkHAv20CsQThsxZ/CN2elOXHvS5gNiF/Ip/cCiNkgZRczJjO0ErZyy0jultGf
	 UgT8FTIWH3wGtlOBwgCxM4HMPoMXuUOGPdsYxi+L8cnPNFwmBtzwAAbtmQpFwAcgr2oyg
	 AKVrclg7DDLJHHazyjUND0LbU4+VS+MKv+hbZDzCZe9Dm+5TJVbdzODCR2ioNuVzc9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796777949;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YLk6WU4KDD8XxSdb9E9kIk/+QE9EZL1D/FinX+LlwAs=;
	b=HPDk0mYzgZMvrCoaQtMXpFqfBMsmeC1WkgXjbqEzlrLI6QM3k8rgcP5rWxzK/Xria9sP
	 6MAWh7POjuMjOIafUcO3kb0MSguvONmI+/pvTcUCxP3sKbju49fRBR1ahldRnVMxUNu76
	 nx66KfuX75xc5HAC5gSH0h+LIxzQaIi9F8Wmpu0mKd22GiBDJcTbETsBSWitc6E8DzC0X
	 mUMojZjoh/ueKyeR2hh42Yd+7N3PduLF3WUcRVov8OAezAjIYZZaaD9vGVpQlNMBm7fy4
	 2aBZwMh4sTlg12dfcoGCcnQ1v9/NVtEjmQTjXNflbctbKfo+NFL1YBrtXyVMcCvgu5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ZDtNQI3/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E632B606A32F;
	Wed,  9 Dec 2026 00:59:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZDtNQI3/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6834B1F00A06;
	Wed,  9 Dec 2026 00:59:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796777948;
	bh=YLk6WU4KDD8XxSdb9E9kIk/+QE9EZL1D/FinX+LlwAs=;
	h=From:To:Cc:Subject:Date;
	b=ZDtNQI3/NvKeQgYm8pnoxGfZUM69313b+VPmqemzJymc6W9iTxaw3cdqyjSUwzepC
	 L+KMVOqr6GAImzK1s5w/Xgnb5pOgc7d6wGGShcpg7Ybrf1GVxoiAEUg7B9P0geOoru
	 /ROn1iDFjjWVifldsuff3kGA3VAHs4Q7P5wo7ZTPDxQv6IWhk89MI+uqDM/+aDUpPY
	 z9SyGn696Mtu9+or1JbFmXyx/9yQufh/Lqmz2aWJQpZHCCAuLaI9puCkX79EvxGATj
	 d/zoKsM15WRgA1CPajfWbfHGIXbbmt4ZLqYqTBvrrRT0spgTqQOndWzXSaKqwZ+1OO
	 7Mrnhps3SFAog==
From: Yosry Ahmed <yosry@kernel.org>
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Jim Mattson <jmattson@google.com>,
	Maxim Levitsky <mlevitsk@redhat.com>,
	Vitaly Kuznetsov <vkuznets@redhat.com>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>
Subject: [PATCH v4 00/27] KVM: nSVM: Optimize nSVM TLB flushes
Date: Wed,  9 Dec 2026 00:58:35 +0000
Message-ID: <20261209005902.2515312-1-yosry@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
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

This series optimizes TLB flushes for nested SVM by using and maintaining
a separate ASID for L2 for each vCPU (similar to VMX's handling of VPIDs),
rather than sharing the same ASID and flushing everything on every nested
transition.

The series also drops the dynamic ASID allocation scheme and uses a
static ASID per vCPU (or two if using nested), bringing it closer to how
VMX handles VPIDs. Modern CPUs (Rome, Milan, Genoa, Turin) advertise 32K
ASIDs, so there is no need for dynamic allocation.

The Hyper-V bits only got build tested. The SEV bits were only tested
using the SEV selftests.

Otherwise, this series was tested in two ways:
1. A new selftest:
  - Tests most basic scenarios where L1 flushes the TLB for L2, as well
    as when KVM triggers a TLB flush for both L1 and L2.
  - On AMD, also tests that flushing (or changing) L2's ASID flushes
    nested NPT translations for all nCR3 roots, not just the current one.
  - Fails reliably when injecting manual TLB bugs (e.g. commenting out a
    flush).
  - Caught an actual bug when I was rebasing the series on top of
    Paolo's MMU structures rework.
  - Works for both SVM and VMX.
  - Was used to repro a separate nVMX TLB bug [1].

2. An AI generated script (now 1300 lines of bash that I still don't dare
   to read):
  - Runs 20 L1 VMs, split into two groups:
    - 10 L1 VMs with vCPUs pinned 1:1 to dedicated host CPUs, each
      running a single L2 VM with as many vCPUs as L1. This avoids TLB
      flushes on vCPU migration and L2 ASID switching, which would
      otherwise hide missed flushes.
    - 10 L1 VMs with vCPUs confined to half as many host CPUs, each
      running 4 L2 VMs. This overcommits CPU in both L0 and L1 to
      exercise TLB flushes on vCPU migration and L2 ASID switching.
  - Each L2 VM runs a workload that writes to most of its memory and then
    validates its content from a different vCPU.
  - L2 VMs overcommit memory in L1, and are periodically recycled to
    exercise ASID reallocation.
  - L0 periodically reclaims memory from L1 VMs proactively (exercise
    L0-induced TLB flushes).
  - The number of ASIDs is synthetically reduced (using a test-only
    patch) such that some L1 vCPUs use the fallback ASID for L2.
  - Runs with NPT enabled/disabled in L0 and L1.
  - Catches most manually injected TLB bugs, some only semi-reliably.
  - Caught an actual bug when testing the fallback ASID logic with
    synthetically reduced number of ASIDs (in v1).

Breakdown:
- Patch 1 is a bug fix that can be taken separately.
- Patches 2-11 implement the change to use static ASIDs per vCPU for
  SVM (including SEV-specific handling and fallback ASID optimization),
  and can also be taken separately if needed.
- Patches 12-26 add the L2 ASID and proper handling for it, leading to
  dropping the unconditional flushes on nested transitions.
- Patch 27 adds the nested TLB flush selftest.

v3 -> v4:
- Rebased on top of kvm-x86-next-2026.12.04 (including dropping commit
  d41766c45065 when switching to static ASIDs).
- Zero tlb_tags.nr and tlb_tags.start in kvm_destroy_tlb_tags() [Jim].
- Renamed vmcb_clr_flush_asid() to vmcb_set_no_flush() [Jim].
- Mark VMCB_ASID dirty in vmcb02 when updating L2's ASID during SEV VM
  migration [Sashiko].
- Always clear KVM_REQ_HV_TLB_FLUSH in __kvm_hv_purge_tlb_flush_fifo()
  even when hv_vcpu is NULL [Sashiko].
- Dropped the stale comment in svm_flush_tlb_asid() about not flushing
  both L1 and L2 ASIDs for kvm_flush_remote_tlbs() [Jim].
- Clear last_asid in svm_set_nested_state() to avoid reusing stale TLB
  entries when restoring nested state on an existing vCPU [Jim].
- Always flush L2's entire ASID via vmcb_set_flush_asid() when emulating
  INVLPGA for L2, instead of using hardware INVLPGA, to avoid the
  INVLPGA erratum with NPT.
- Added Fixes tag to patch 1 and collected Reviewed-by tags from Jim.
- Minor changelog, comment, and typo fixes.

v3: https://lore.kernel.org/kvm/20261012233638.2546339-1-yosry@kernel.org/

[1] https://lore.kernel.org/kvm/20260722230128.1587363-1-yosry@kernel.org/

Yosry Ahmed (27):
  KVM: nSVM: Flush the TLB after forcefully leaving nested
  KVM: SVM: Document number of ASIDs CPUID setting
  KVM: VMX: Generalize VPID allocation to be vendor-neutral
  KVM: x86/mmu: Support specifying reserved TLB tags
  KVM: SVM: Add helpers to set/clear ASID flush in VMCB
  KVM: SVM: Fallback to flush everything if FLUSHBYASID is not available
  KVM: SEV: Do ASID initialization at VMCB initialization
  KVM: SEV: Expose sev_get_asid() outside of sev.c
  KVM: SEV: Explicitly initialize the per vCPU ASID on SEV VM migration
  KVM: SVM: Use a static ASID per vCPU
  KVM: SVM: Only flush the fallback ASID when used by a different vCPU
  KVM: nSVM: Drop svm->nested.initialized
  KVM: nSVM: Add a placeholder ASID for L2
  KVM: x86: hyper-v: Rename kvm_hv_vcpu_purge_flush_tlb()
  KVM: x86: hyper-v: Allow purging all TLB flush FIFOs
  KVM: nSVM: Flush both L1 and L2 ASIDs on KVM_REQ_TLB_FLUSH
  KVM: nSVM: Always switch VMCB before leaving guest mode
  KVM: nSVM: Split nested_svm_transition_tlb_flush() into entry/exit fns
  KVM: nSVM: Service local TLB flushes before nested transitions
  KVM: x86: Add KVM_REQ_MMU_SYNC_ALL_ROOTS
  KVM: nSVM: Handle nested TLB flush requests through TLB_CONTROL
  KVM: nSVM: Flush the TLB if L1 changes L2's ASID in vmcb12
  KVM: nSVM: Do not reset TLB_CONTROL in vmcb02 on nested VM-Enter
  KVM: nSVM: Flush L2's ASID when emulating INVLPGA
  KVM: nSVM: Flush the ASID on nested transitions if shared by L1 and L2
  KVM: nSVM: Use different ASIDs for L1 and L2
  KVM: selftests: Add a test for nested TLB flushes

 Documentation/virt/kvm/api.rst                |  20 +
 arch/x86/include/asm/kvm_host.h               |   1 +
 arch/x86/kvm/cpuid.c                          |   4 +-
 arch/x86/kvm/hyperv.h                         |  33 +-
 arch/x86/kvm/mmu.h                            |  15 +
 arch/x86/kvm/mmu/mmu.c                        |  94 ++++
 arch/x86/kvm/svm/nested.c                     | 158 ++++--
 arch/x86/kvm/svm/sev.c                        |  38 +-
 arch/x86/kvm/svm/svm.c                        | 173 +++---
 arch/x86/kvm/svm/svm.h                        |  55 +-
 arch/x86/kvm/vmx/vmx.c                        |  40 +-
 arch/x86/kvm/vmx/vmx.h                        |  28 +-
 arch/x86/kvm/x86.c                            |  13 +-
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 .../selftests/kvm/include/x86/processor.h     |   1 +
 tools/testing/selftests/kvm/include/x86/svm.h |   5 +
 tools/testing/selftests/kvm/include/x86/vmx.h |  21 +
 .../testing/selftests/kvm/lib/x86/processor.c |  36 ++
 .../selftests/kvm/x86/nested_tlb_flush_test.c | 526 ++++++++++++++++++
 19 files changed, 1084 insertions(+), 178 deletions(-)
 create mode 100644 tools/testing/selftests/kvm/x86/nested_tlb_flush_test.c


base-commit: c1b9315f601c33327f94f1bd104b88265432421d
-- 
2.56.1.987.g2ec0ab4260-goog

