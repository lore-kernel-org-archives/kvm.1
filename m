Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240990;
	b=KvNQKj9ky/NPfaWbZgjvt3MZz8r4sVRSmwbqHAYzCIYDdc30cUwMZ+Y3AXlrxNWdNVV5
	 KH9cW4dh+uTgMuXhR4dYeCrRXJ6OWHV7O33oOlogWHIHk8lz+A2yAOn2GHHis/dk43HO0
	 Y8y7CW8poovvwcaknauM58F0uzGeI2c8A/KFCHi9U+//3bhr7ap5u8OFmipWxBpgKguaQ
	 XMohrKHG2XyO4Jkww190phqtvC8b/ZuA0xbrNDjel3scCIaIb8t4e7clfWKhYkJiQi4fO
	 T09U3czMWUM+n0dFN5uHWpuPv2fVogM75YAM0114iScihTN1AGVTbAwrC0MS06KrZHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240990;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=CyMeq8vO9aTIHFV+xSlk6v5hH6nF0q1SG7Kcwf8F7yY=;
	b=jJwxQLZa6p2Ofrv7zoO09ZyAEZlAFG+m2PeG1+gCg5QOYiFVghtW4MfhYZe9quyYUisQ
	 wH66A6GIRPJ2d9HD4D4CcVgdmvjLxwJV2jHUWeyrHimL1/5o18A1qzWn5a6Ht+Irde08N
	 pbA+4UdzGPph+Y3iK/tPJUBpeGzFPMEDwezskzXFFc/YJqKS1vSeP+2rjVL+hwZ9QBqGw
	 qDD/JemUK/gAqMfX6zLFn9DfAnEZDkrc0qqu5u16DUhJRaLDuzzQyDi0k/iaGS5HjnoSN
	 vd+UkOqxsrm2YVAuAcX8hUN++kpnCHlrZ/mL8TchWbT6zObsLJCCJg1m1FR/Eyt97AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SZbOvumM;
	arc=none smtp.remote-ip=91.218.175.118
Received: from mta0.migadu.com (out-118.mta0.migadu.com [91.218.175.118])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A338C606A329
	for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 09:36:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A338C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SZbOvumM
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Us6Xalm7rtpbZ6kTowXwXJcOATjJvELneqIPrJ1Z+Js=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797240986; v=1; x=1797845786;
 b=SZbOvumMGdVz6jgmE7jE4BusBe3MF5ljTtx0G2VpTtBkYvM8RPJeHiBh3NLCEtP1LbFgwlXb
 78q0mrG0mXEcbZDoH+yhI6R9kS6ZJpVzbEaueGaxRN/MdZPcYGzEXjragkIcqQd0Xo16211R009
 IYXYq/ukh5nNF3iRmsvs3bqQ=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3513483ae311ae8a;
	Mon, 14 Dec 2026 09:36:25 +0000
X-Mizu-Trace-ID: 3513483ae311ae8a
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: Will Deacon <will@kernel.org>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Vincent Donnefort <vdonnefort@google.com>,
	Quentin Perret <qperret@google.com>,
	=?UTF-8?q?=C8=98tefania=20Ion?= <stefion@google.com>,
	Mihai Moldovanu <mmol@google.com>,
	Fuad Tabba <tabba@google.com>,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 00/18] KVM: arm64: selftests: Tests for protected VMs
Date: Mon, 14 Dec 2026 09:36:06 +0000
Message-ID: <20261214093625.3652669-1-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi folks,

Since v3 [1], various fixes thanks to Sashiko's sharp eyes.

This series adds selftests for protected VMs. A test skips on a host
without pKVM, and a case skips where the host doesn't have the feature
it tests, e.g., PtrAuth, SVE or hugetlb pages.

Each group of related features gets its own test, rather than cases in
existing tests such as psci_test, hypercalls or set_id_regs. A
protected guest has its own boot path, has to share the ucall pool
before its first ucall, and gets the opposite result for many of those
tests' checks.

The series is structured as follows:

  01:     external_aborts: an abort injected before a vCPU's first run.
  02-04:  Generic selftest changes: creating a protected VM, the pKVM
          function IDs and the ucall pool's address.
  05-06:  Protected-VM library: boot trampoline and helpers.
  07-17:  The tests.
  18:     MOPS, PIE, POE and FPMR checks in pkvm_id_regs.

Tested on QEMU in protected mode, under hVHE and nVHE.

Based on kvmarm/next (2d3be14a28820), which has the debug and SVE
support [2]. By the way, Sean, patches 2 and 4 are the only changes to
the common selftest library.

Cheers,
/fuad

[1] https://lore.kernel.org/all/20261210083513.2257593-1-fuad.tabba@linux.dev/
[2] https://lore.kernel.org/all/20261125153911.106793-1-fuad.tabba@linux.dev/

Fuad Tabba (17):
  KVM: arm64: selftests: Inject an abort before a vCPU's first run
  KVM: selftests: Allow arm64 tests to create protected VMs
  tools: arm-smccc: Add the pKVM memory sharing function IDs
  KVM: selftests: Record the ucall pool's guest physical address
  KVM: arm64: selftests: Add protected-VM library helpers
  KVM: arm64: selftests: Add pkvm_host_abi host-interface test
  KVM: arm64: selftests: Add pkvm_psci multi-vCPU PSCI test
  KVM: arm64: selftests: Add pkvm_mem_share hypercall test
  KVM: arm64: selftests: Add pkvm_smccc hypercall test
  KVM: arm64: selftests: Add pkvm_id_regs register and trap test
  KVM: arm64: selftests: Add pkvm_vcpu_regs register-state test
  KVM: arm64: selftests: Add pkvm_irq interrupt test
  KVM: arm64: selftests: Add pkvm_isolation host-access test
  KVM: arm64: selftests: Add pkvm_lifecycle teardown test
  KVM: arm64: selftests: Add pkvm_exceptions debug and SError test
  KVM: arm64: selftests: Add pkvm_sve vector-length test
  KVM: arm64: selftests: Check MOPS, PIE, POE and FPMR in a protected VM

Will Deacon (1):
  KVM: arm64: selftests: Add protected-VM boot trampoline

 tools/include/linux/arm-smccc.h               |  22 +
 tools/testing/selftests/kvm/Makefile.kvm      |  13 +
 .../selftests/kvm/arm64/external_aborts.c     |  22 +
 .../selftests/kvm/arm64/pkvm_exceptions.c     | 227 +++++++
 .../selftests/kvm/arm64/pkvm_host_abi.c       | 435 ++++++++++++
 .../selftests/kvm/arm64/pkvm_id_regs.c        | 366 ++++++++++
 tools/testing/selftests/kvm/arm64/pkvm_irq.c  | 257 +++++++
 .../selftests/kvm/arm64/pkvm_isolation.c      | 231 +++++++
 .../selftests/kvm/arm64/pkvm_lifecycle.c      | 107 +++
 .../selftests/kvm/arm64/pkvm_mem_share.c      | 394 +++++++++++
 tools/testing/selftests/kvm/arm64/pkvm_psci.c | 625 ++++++++++++++++++
 .../testing/selftests/kvm/arm64/pkvm_smccc.c  | 116 ++++
 tools/testing/selftests/kvm/arm64/pkvm_sve.c  | 331 ++++++++++
 .../selftests/kvm/arm64/pkvm_vcpu_regs.c      | 207 ++++++
 .../selftests/kvm/include/arm64/pkvm.h        |  90 +++
 .../testing/selftests/kvm/include/kvm_util.h  |   1 +
 tools/testing/selftests/kvm/lib/arm64/pkvm.c  | 255 +++++++
 .../selftests/kvm/lib/arm64/pvm-entry.S       |  56 ++
 tools/testing/selftests/kvm/lib/kvm_util.c    |   5 +-
 .../testing/selftests/kvm/lib/ucall_common.c  |   1 +
 20 files changed, 3759 insertions(+), 2 deletions(-)
 create mode 100644 tools/testing/selftests/kvm/arm64/pkvm_exceptions.c
 create mode 100644 tools/testing/selftests/kvm/arm64/pkvm_host_abi.c
 create mode 100644 tools/testing/selftests/kvm/arm64/pkvm_id_regs.c
 create mode 100644 tools/testing/selftests/kvm/arm64/pkvm_irq.c
 create mode 100644 tools/testing/selftests/kvm/arm64/pkvm_isolation.c
 create mode 100644 tools/testing/selftests/kvm/arm64/pkvm_lifecycle.c
 create mode 100644 tools/testing/selftests/kvm/arm64/pkvm_mem_share.c
 create mode 100644 tools/testing/selftests/kvm/arm64/pkvm_psci.c
 create mode 100644 tools/testing/selftests/kvm/arm64/pkvm_smccc.c
 create mode 100644 tools/testing/selftests/kvm/arm64/pkvm_sve.c
 create mode 100644 tools/testing/selftests/kvm/arm64/pkvm_vcpu_regs.c
 create mode 100644 tools/testing/selftests/kvm/include/arm64/pkvm.h
 create mode 100644 tools/testing/selftests/kvm/lib/arm64/pkvm.c
 create mode 100644 tools/testing/selftests/kvm/lib/arm64/pvm-entry.S


base-commit: 2d3be14a288207e28386fccef2d5eae2dde8e082
-- 
2.47.3

