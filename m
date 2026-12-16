Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797395133;
	b=4Q7qgzAVoN8GT4131jwfkO7QS1sBxMKfWeovnq7rG4S7b11GpcN21tZpB76vKqFCD859
	 7C3ryAXoX9KU2gHrlJN0RVCuIeRfqK2zwHQLNHYSCI0yo5Xe3a9CRcxJWfKo0c+FZ6MpR
	 XJi4cilSajJbvvB7i8D6gwT6aVhZfcXIwTNubu/4NoWRzheRBRe6ZXtlE+/ClLt6UEBwp
	 M92cez9OEIRId/daMvPa179GD6QGV+QJhpg3DMfWK6FKDhC/cEGMYf038tg04b+j5Cjj6
	 WZaMiEbmgxDCwLt/MWTD4IYJToECrsKGzPX+5xmTbQ4zm9X6uLCBotFD9wZMXWSIuUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797395133;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Reply-To:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=8HnL+ipWUBenGDQ4c/bNC9D+EbL4+1x9dICnM45Zkyg=;
	b=fjVCTK7KDvSuesmuf5nPvv3NIzsOeWqFgZxxDVQbmDDn2sb7GQyfsTHwPc7umCKJ7inu
	 MXWBBf7QVwhjKtSX3ZOCdCrlEceOBMHuQipLxBMAghGukh3bEMmfzpMWvEw++i5fX9D2R
	 Oy7We9uBtm3L1bqr5zzGtFaAyx5BKd1L9c8PxMCdWruggKwT8USs716jYb4YYEKYXx+6p
	 gv4gVHsE52WdsXQfaeHmJR+eG7Tsq9Kl+xM4uhzpRhTKJjzXr3G2RQmpHPqhB5X0PGxny
	 eKyULl3bzntkfAsII6Nnea3YOoZtdJlzjcH5gBCNKtl1zJVmJXbYBnRTjg3Hwy0jaZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mVnMtLXT;
	arc=none smtp.remote-ip=209.85.210.70
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65B6E606A337
	for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 04:25:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65B6E606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mVnMtLXT
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-865e37ecebaso1445579a34.2
        for <kvm@vger.kernel.org>; Tue, 15 Dec 2026 20:25:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797395132; x=1797999932; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:reply-to:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8HnL+ipWUBenGDQ4c/bNC9D+EbL4+1x9dICnM45Zkyg=;
        b=mVnMtLXTvV/q+Ff0MGevkVDA4cVG0O3AB2WaKQ61g7Irf8b+D1zkwFcVX5T8FBhwN2
         b6pvxBPmfUbsBAeChM0faOLwqrMf7w33tkh6ar/gILL5XGeTdUhzQi3y8WlIXwpmjV/N
         dV25RbfxjrEB/fa2af1x7xZneJ5Sa1wfTrjuNkm524kLvCisKMFH3WXZVycvVibBk1ht
         wgBn3DPJ5KhOSFFoZwBQ5GnC8YZxkHqgM9WaJvaEqKB960IwH7D4PE6cHoyMyswFzkae
         uLLqIP772Dwzh74ptayupBOQPxSmgST8KIjNLh9zBatAylOV+AzcVIhsZDv24ydbRP7a
         dl3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797395132; x=1797999932;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:reply-to:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8HnL+ipWUBenGDQ4c/bNC9D+EbL4+1x9dICnM45Zkyg=;
        b=HSdP7iC5G8NXfAg2lG80KaJ/N0ntqlUlbLCXU0EQUNtpsfcftdvWJ3fdLu80djZtYX
         wpEDu42qp2BKkaWQYHK5igpP3zjBrEqVkOtaUoNVRk0wxM58T6tcKmsHoC59LFYePT7j
         7G8eW55XQX+oHoVNLO6OKnfU/1s37C166tQB4eSj1JGQg7y55KYhb3DOGUCeW31ffQAr
         4z9M+uINi6XzkpFRIbjVAKt7CMC270J6Tv7DaNFZ5XEYAiZ1+seA8gFh2VpFfvq8vSHn
         ePUddMAMSzDDPFwHI5Nc+qcF2B3ZKADXrgJGhZ84EDuVp+dpbB5dVO/k2LgKw9Z+qs8X
         Eafg==
X-Gm-Message-State: AB4q+uHMzwAXPSboqWTZKmLl/cT/HHtjiozK/MjjXzhF5Iwm//7xaZQU
	3vZVccP/nqIg1we69qe1BqbRi768CVMOKY3tk53LxpykXqlhqimFFfhOXuMUjaNOfgsKSW/mlzT
	EPdRP8w==
X-Received: from oicva5-n2.prod.google.com ([2002:a05:6809:645:20b0:539:5d2c:f2f2])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:4f4f:b0:57e:ddb4:328f
 with SMTP id 5614622812f47-581dd4b7e00mr2144902b6e.7.1797395132134; Tue, 15
 Dec 2026 20:25:32 -0800 (PST)
Reply-To: Sean Christopherson <seanjc@google.com>
Date: Tue, 15 Dec 2026 20:25:20 -0800
In-Reply-To: <20261216042525.65520-1-seanjc@google.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216042525.65520-1-seanjc@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216042525.65520-3-seanjc@google.com>
Subject: [GIT PULL] KVM: x86: Misc changes for x86
From: Sean Christopherson <seanjc@google.com>
To: Paolo Bonzini <pbonzini@redhat.com>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Sean Christopherson <seanjc@google.com>
Content-Type: text/plain; charset="UTF-8"

I know I said "we probably don't need to do a fixes only cycle like arm64", but
as I was typing up these pull requests, I realized I basically ended up doing
that this cycle.  Doh.  On the bright side, it's kinda neat having so many
unique contributors.

Anyways.  Fixes.  Lots of them.

This will conflict with the 'mmu' and 'vmx' requests due to the
s/WARN_ON/WARN_ON_ONCE.  Details in those requests, though the conflicts should
be straightforward.

The following changes since commit 7475ea8b58616b33c04afb976cf0fbaad9dd63fb:

  Linux 7.4-rc2 (2026-11-08 16:22:20 -0800)

are available in the Git repository at:

  https://github.com/kvm-x86/linux.git tags/kvm-x86-misc-7.5

for you to fetch changes up to 6aadc7e0642e1d8355eff8d9f2cc43e9b5261312:

  KVM: x86: Validate all KVM_SET_VCPU_EVENTS inputs before mutating state (2026-12-03 09:46:14 -0800)

----------------------------------------------------------------
KVM x86 misc changes for 7.5

 - Fix an off-by-one goof when handling KVM_CAP_MAX_VCPU_ID.

 - Fix even more EFER LMA and SVME issues.  Most notably, inject a #GP if the
   guest attempts to illegally clear SVME instead of synthesizing a SHUTDOWN,
   which proved to be woefully insufficient.

 - Guard all runtime WARNs with ONCE, and ratelimit all runtime printks.

 - Fix a flaw in KVM's x2APIC hotplug hack where KVM would fail to apply the
   hack to a vCPU with a lower numeric vCPU ID than its alias.

 - Fix several bugs in KVM's handling of CR3 loads on nested transitions.

 - Add support for virtualizing Linear Address Space Separation (LASS).

 - Fix a pile of misc bugs.

----------------------------------------------------------------
Alejandro Jimenez (2):
      KVM: x86: Prefer exact vCPU ID matches for physical APIC map aliases
      KVM: selftests: Test exact vCPU ID matching for aliased xAPIC IDs

Amirmohammad Eftekhar (1):
      KVM: x86: Ratelimit all I/O APIC and local APIC kernel log messages

Binbin Wu (1):
      KVM: x86: Add an emulator flag to differentiate branch targets from fetches

Bruno Produit (1):
      KVM: x86: Cancel PIT timer on failed creation

Daolong Zhang (1):
      KVM: x86: Validate all KVM_SET_VCPU_EVENTS inputs before mutating state

David Woodhouse (1):
      KVM: x86/xen: Don't block memslot updates while halted in SCHEDOP_poll

Dmytro Maluka (4):
      KVM: selftests: Fix treating KVM_CAP_MAX_VCPU_ID as inclusive
      KVM: x86: Fix off-by-one in max_vcpu_ids bounds checks
      KVM: selftests: Improve bsp_vcpu_id and max_vcpu_ids out-of-bound tests
      Documentation: KVM: Clarify that KVM_CAP_MAX_VCPU_ID is exclusive

Ingyu Jang (1):
      KVM: x86: Move PIT existence checks into the PIT ioctl helpers

Jiaming Fan (2):
      KVM: x86: Reevaluate pending interrupts when hardware-disabling the local APIC
      KVM: selftests: Add a test for ExtINT latched while LVT0 is masked

Laurian Iacob (1):
      KVM: x86: Fix spelling typo 'RECIEVED' to 'RECEIVED'

Matthew Leach (1):
      KVM: x86: Reevaluate pending interrupts when unmasking an LVT entry

Pablo Azuaje (1):
      KVM: x86: Initialize the PIO bounce buffer on PIT control-port reads

Paolo Bonzini (1):
      KVM: nVMX/nSVM: check unconditionally whether CR3 is valid

Peng Hao (1):
      KVM: x86: Reject KVM_CREATE_VCPU when the host TSC frequency is unknown

Sasha Levin (1):
      KVM: x86: Compute the max guest TSC frequency from the current tsc_khz

Sean Christopherson (19):
      KVM: x86: Reset MMU back to the root MMU when leaving guest mode
      Revert "KVM: x86: Skip EFER vs. guest CPUID checks for host-initiated writes"
      KVM: x86: Treat EFER.LMA, not EFER.LMA, as an EFER MMU role bit
      KVM: x86: Reject clearing EFER.SVME via KVM_SYNC_X86_SREGS if L2 is active
      KVM: nSVM: Synthesize #GP instead of SHUTDOWN if L2 attempts to clear EFER.SVME
      KVM: x86: Recompute EFER.LMA instead of inheriting the current value on EFER writes
      KVM: selftests: Update nSVM EFER test to expect #GP when clearing SVME in L2
      KVM: selftests: Expect failure when trying to set EFER that violates vCPU model
      KVM: x86: Convert WARN_ON(preemptible()) to lockdep assertion
      KVM: x86: Convert all runtime WARNs to ONCE variants
      KVM: VMX: Update EOI bitmaps even if APICv is (temporarily) inhibited
      KVM: x86: Switch to vmcs01 to update EOI exiting bitmap on-demand if L2 is active
      KVM: x86: Consolidate invocations of kvm_x86_ops.load_eoi_exitmap()
      KVM: x86/hyperv: Explicitly reject VP Assist Page reads if cache was clobbered
      KVM: nSVM: Pre-check current (L2's) CR3 during KVM_SET_NESTED_STATE
      KVM: nSVM: Mark CR3 as dirty when loading CR3 on nested transitions
      KVM: x86: Consolidate nVMX vs. nSVM logic for loading CR3 on nested xfer
      KVM: x86: Initialize MMU+PGD before loading PDPTRs on nested transitions
      KVM: x86: Acquire SRCU read lock in KVM_SET_SREGS[2]

Shivansh Dhiman (1):
      Documentation: KVM: x86: Update nested live migration status on AMD

Sohil Mehta (2):
      KVM: x86: Use linear_read_system() to read the TSS I/O bitmap
      KVM: selftests: Extend set_sregs_test to cover LASS

Yosry Ahmed (3):
      KVM: x86/pmu: Recalc PMC emulation when deferring counter reprogramming
      KVM: x86/pmu: Always defer PMU reprogramming on SVM nested transitions
      KVM: selftests: Set EFER.SVME via KVM_SET_SREGS in svm_pmu_host_guest_test

Zeng Guang (3):
      KVM: x86: Add LASS violation checks during instruction emulation
      KVM: VMX: Implement LASS violation check
      KVM: x86: Virtualize LASS and advertise support to userspace

 Documentation/virt/kvm/api.rst                     |  13 +-
 Documentation/virt/kvm/x86/errata.rst              |   9 +-
 .../virt/kvm/x86/running-nested-guests.rst         |  16 +-
 arch/x86/include/asm/kvm-x86-ops.h                 |   1 +
 arch/x86/include/asm/kvm_host.h                    |   7 +-
 arch/x86/kvm/cpuid.c                               |   1 +
 arch/x86/kvm/emulate.c                             |  28 ++-
 arch/x86/kvm/hyperv.c                              |  11 +-
 arch/x86/kvm/i8254.c                               |  29 ++-
 arch/x86/kvm/ioapic.c                              |   4 +-
 arch/x86/kvm/irq.c                                 |   4 +-
 arch/x86/kvm/kvm_emulate.h                         |   4 +-
 arch/x86/kvm/lapic.c                               |  35 +--
 arch/x86/kvm/mmu.h                                 |   2 +-
 arch/x86/kvm/mmu/mmu.c                             |   2 -
 arch/x86/kvm/mmu/tdp_mmu.c                         |   4 +-
 arch/x86/kvm/msrs.c                                |  55 +++--
 arch/x86/kvm/pmu.c                                 |   1 -
 arch/x86/kvm/pmu.h                                 |  32 ++-
 arch/x86/kvm/regs.c                                |  48 +++-
 arch/x86/kvm/regs.h                                |  14 +-
 arch/x86/kvm/svm/avic.c                            |   2 +-
 arch/x86/kvm/svm/nested.c                          |  66 ++----
 arch/x86/kvm/svm/sev.c                             |   2 +-
 arch/x86/kvm/svm/svm.c                             |  27 +--
 arch/x86/kvm/svm/svm.h                             |  18 +-
 arch/x86/kvm/vmx/main.c                            |   1 +
 arch/x86/kvm/vmx/nested.c                          |  66 ++----
 arch/x86/kvm/vmx/posted_intr.c                     |   2 +-
 arch/x86/kvm/vmx/sgx.c                             |   3 +-
 arch/x86/kvm/vmx/vmx.c                             |  80 ++++++-
 arch/x86/kvm/vmx/vmx.h                             |   3 +
 arch/x86/kvm/x86.c                                 | 136 ++++++------
 arch/x86/kvm/x86.h                                 |   2 +-
 arch/x86/kvm/xen.c                                 |   8 +
 tools/testing/selftests/kvm/Makefile.kvm           |   2 +
 tools/testing/selftests/kvm/include/x86/apic.h     |   1 +
 .../testing/selftests/kvm/include/x86/processor.h  |   2 +
 .../selftests/kvm/x86/apic_id_routing_test.c       | 217 +++++++++++++++++++
 .../selftests/kvm/x86/max_vcpuid_cap_test.c        |  17 +-
 .../selftests/kvm/x86/pic_lvt0_extint_test.c       | 241 +++++++++++++++++++++
 tools/testing/selftests/kvm/x86/set_boot_cpu_id.c  |   4 +-
 tools/testing/selftests/kvm/x86/set_sregs_test.c   |   3 +
 .../selftests/kvm/x86/svm_nested_efer_test.c       |  94 ++++----
 .../selftests/kvm/x86/svm_pmu_host_guest_test.c    |  31 ++-
 45 files changed, 963 insertions(+), 385 deletions(-)
 create mode 100644 tools/testing/selftests/kvm/x86/apic_id_routing_test.c
 create mode 100644 tools/testing/selftests/kvm/x86/pic_lvt0_extint_test.c
