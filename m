Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798571824;
	b=ftvQwQmhiY0ukHf0JEcBrMF7y6Iq/knOsSPc5/IRgqhE+EAmXk8hdAT7bCCbCv9dEY6r
	 AzPt5PDXCVuiYqWRdQK9cLjq7L0X3Ie8s3hYsJyhIs2fhlgZ0d5Cj0Cs3QY8MzQ7qw/GV
	 BcTe7//NdWxYD4X+TksTrG1vUuSq2ClN+zqcbjAB7gArPOc76cxFs664hSDT5W5DUFKCT
	 IfExfdnAkA0T9CMKlizm8Vd5RBVOKRbgOaEgNugRCWjgVlo2kkKPJyvtcHERL8sRZ6MZn
	 O9w3OzjEqUcFgugUjZWE5GfJhvh7s/azw+JCd6UmnfNmFA/IVYmNJ2eiIMOUZfUYK1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571824;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=khMC429f69GTbORvKVhkvPy9J0VU9Mo4vdHcixL5Eso=;
	b=nFzfR5HYChYDcB1wkmt/lV+GBBpUP2lPmgjeZTvDzvAbUk0J74DtYeCOJMQiDrdIxowA
	 nZbzZjFftZTwuAqkfZMZl2soR0ZSQGROBvlWc2n8r2FxMxnzaY2ffr4Pi5lo2XDw2Q1nt
	 j6wUqAv0m+kInucfqM5bnCm23Pg/7SQiON5fognIGbFWjk1QzwoZhp63X5s89AwN7SOwd
	 VgFvS5ZtKFaE3UHZslyFyHiqnzdRWv7ECwu7b3IxtWd/j2PtoQJ1FxzmTn2nW9pJ9MViG
	 JZx3HF9lpRJq4I8TmbZPOF1UaA6NOWzjhtqHNr8AYndyqua5o4OHHS6OArxFuYnJ7VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ec4GXwDJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56F69606A683;
	Tue, 29 Dec 2026 19:17:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ec4GXwDJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C24811F000DB;
	Tue, 29 Dec 2026 19:17:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798571824;
	bh=khMC429f69GTbORvKVhkvPy9J0VU9Mo4vdHcixL5Eso=;
	h=From:To:Cc:Subject:Date;
	b=Ec4GXwDJg6vDaZlW5ZQtUF6bOSXoEmaXPB8enUAUpWF3sXOWscwUd4LebGcCQuyD3
	 dHbbv463eWJ7vsqhdQgOR/VV0ERR+b7zSXUS8pJbc3oUq4a6ibfqeRBFl1aNYFz+cj
	 O5mRXN/pwkwA6V3+PSvudu6Q4aY5GfMDyLmSjBPekX8k9jkIGrBWdUf7r5yc1iSZGy
	 avCVs6ivOUwXNtwGL4tX2ztopdG/pN6D1jzeywVU1IhdJ+MMsCt4zzJJkQXBRdfAuR
	 Td/GqfNbqpDCngplFUoOMr4bytl7zuJS40KH0QgXd9hock4rZ3lxL6UST15/I3+fXr
	 MocNQWfReP4Dw==
From: Yosry Ahmed <yosry@kernel.org>
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Jim Mattson <jmattson@google.com>,
	Zide Chen <zide.chen@intel.com>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>
Subject: [PATCH 00/28] KVM: selftests: Expand x86 PMU and mediated vPMU coverage
Date: Tue, 29 Dec 2026 19:16:16 +0000
Message-ID: <20261229191644.694646-1-yosry@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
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

Add cross-vendor (Intel and AMD) KVM x86 PMU selftests covering counting
across VM-Exits, live userspace PMU state accesses, PMI delivery, and
coexistence with host perf events, while cleaning up and extending
existing PMU selftests along the way.

All new tests run on both Intel and AMD (requiring PMU v2 / PerfMonV2)
and exercise both mediated and legacy vPMUs where applicable, with only
the host perf coexistence / RDPMC leak test gated on mediated vPMU
support.

Patches 1-5 fix minor pre-existing issues and refactor x86 PMU library
code into vendor-specific files backed by struct x86_pmu_info, renaming
pmu_counters_test to vmx_pmu_counters_test to reflect its VMX-only
scope.

Patches 6-12 simplify pmu_event_filter_test by unifying its Intel and
AMD guest code, add emulated-instruction coverage to both
pmu_event_filter_test and svm_pmu_host_guest_test, tighten
svm_pmu_host_guest_test bounds, and allow bounded overcounting on AMD
Zen CPUs.

Patches 13-18 add pmu_exits_test to verify accurate instruction and
branch counting across hardware-executed instructions, KVM emulated
instructions (both fastpath and slowpath), as well as userspace exits.

Patches 19-21 add pmu_state_test to verify userspace reads and writes
of stopped and live/overflowed PMU state, full-width vs legacy 32-bit
sign-extending PMC writes, etc.

Patches 22-25 add pmu_pmi_test to verify hardware and KVM-emulated PMI
delivery on GP and fixed counters, LVTPC auto-masking, explicit LVTPC
masking, local APIC software disable, etc.

Patches 26-28 add pmu_host_events_test to verify coexistence between a
mediated vPMU and host perf events (per-task, CPU-wide, and NMI
sampling), as well as verifying that guest PMCs are scrubbed before
returning to host userspace (via RDPMC).

Testing:
Ran all modified and new PMU selftests with both mediated and legacy
vPMUs on Intel (Skylake, Ice Lake, Sapphire Rapids, Emerald Rapids,
Granite Rapids) and AMD (Genoa, Turin), with zero failures and zero
kernel warnings.

Note: AI was used to create and test this series, but I spent more time
reshaping and reworking it (also using AI!) than I would have if I wrote
it from scratch. It's all about the journey though, right?

Yosry Ahmed (28):
  KVM: selftests: Check max CPUID leaf in this_cpu_has()
  KVM: selftests: Run test_without_filter() before test_amd_deny_list()
  KVM: selftests: Rename pmu_counters_test to vmx_pmu_counters_test
  KVM: selftests: Split vendor-specific PMU code into separate files
  KVM: selftests: Introduce x86_pmu_info for vendor-specific PMU init
  KVM: selftests: Add a helper to get a PMC's MSR in guest code
  KVM: selftests: Program GP counters once in PMU event filter guest
    code
  KVM: selftests: Unify Intel and AMD guest code in PMU event filter
    test
  KVM: selftests: Test emulated instructions in PMU event filter test
  KVM: selftests: Tighten instruction count assertion in
    svm_pmu_host_guest_test
  KVM: selftests: Test emulated instructions in svm_pmu_host_guest_test
  KVM: selftests: Allow overcounting instructions retired on AMD Zen
    CPUs
  KVM: selftests: Add a test for counting instructions retired across
    VM-Exits
  KVM: selftests: Verify user-only PMCs don't count at CPL0 across
    VM-Exits
  KVM: selftests: Test PMU exits with an intercepted global control MSR
  KVM: selftests: Verify guest writes to reserved GLOBAL_CTRL bits
  KVM: selftests: Replace kvm_pick_random_cpu() with
    kvm_pick_random_cpus()
  KVM: selftests: Test vCPU migration across CPUs in pmu_exits_test
  KVM: selftests: Add a test for userspace accesses to live PMU state
  KVM: selftests: Test full-width and legacy PMC writes in
    pmu_state_test
  KVM: selftests: Verify userspace writes to reserved GLOBAL_CTRL bits
  KVM: selftests: Add a test for PMI delivery
  KVM: selftests: Verify emulated PMIs arrive right after the WRMSR
  KVM: selftests: Verify LVTPC masking behavior on PMI delivery
  KVM: selftests: Test PMIs with intercepted global status/ctrl MSRs
  KVM: selftests: Add a test for host perf events with a mediated vPMU
  KVM: selftests: Test adding host perf events while the vCPU is running
  KVM: selftests: Verify guest PMCs aren't leaked to userspace on
    VM-Exit

 tools/testing/selftests/kvm/Makefile.kvm      |   8 +-
 .../selftests/kvm/hardware_disable_test.c     |  14 +-
 .../selftests/kvm/include/kvm_syscalls.h      |  26 +
 .../testing/selftests/kvm/include/kvm_util.h  |   9 +-
 .../testing/selftests/kvm/include/x86/apic.h  |   1 +
 tools/testing/selftests/kvm/include/x86/pmu.h | 146 ++++-
 .../selftests/kvm/include/x86/processor.h     |  29 +-
 tools/testing/selftests/kvm/lib/kvm_util.c    |  31 +-
 tools/testing/selftests/kvm/lib/x86/pmu.c     |  89 +---
 tools/testing/selftests/kvm/lib/x86/pmu_amd.c | 103 ++++
 .../testing/selftests/kvm/lib/x86/pmu_intel.c | 154 ++++++
 .../testing/selftests/kvm/lib/x86/processor.c |   3 +-
 .../selftests/kvm/x86/pmu_event_filter_test.c |  87 ++-
 .../selftests/kvm/x86/pmu_exits_test.c        | 294 ++++++++++
 .../selftests/kvm/x86/pmu_host_events_test.c  | 502 ++++++++++++++++++
 .../testing/selftests/kvm/x86/pmu_pmi_test.c  | 328 ++++++++++++
 .../selftests/kvm/x86/pmu_state_test.c        | 216 ++++++++
 .../kvm/x86/svm_pmu_host_guest_test.c         |  70 ++-
 ...ounters_test.c => vmx_pmu_counters_test.c} |  24 +-
 19 files changed, 1972 insertions(+), 162 deletions(-)
 create mode 100644 tools/testing/selftests/kvm/lib/x86/pmu_amd.c
 create mode 100644 tools/testing/selftests/kvm/lib/x86/pmu_intel.c
 create mode 100644 tools/testing/selftests/kvm/x86/pmu_exits_test.c
 create mode 100644 tools/testing/selftests/kvm/x86/pmu_host_events_test.c
 create mode 100644 tools/testing/selftests/kvm/x86/pmu_pmi_test.c
 create mode 100644 tools/testing/selftests/kvm/x86/pmu_state_test.c
 rename tools/testing/selftests/kvm/x86/{pmu_counters_test.c => vmx_pmu_counters_test.c} (97%)


base-commit: 692aec42b44998269c8c70b6160b127308bc9114
-- 
2.98.0.rc2.307.g244b56dba8-goog

