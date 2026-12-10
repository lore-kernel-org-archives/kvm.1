Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891724;
	b=hem3HWgXnvy5IDMTiFTYwspp6smHj7GLXUpuKCqoPPQbc8iytBpV/+1tgrakG0Fm5cD9
	 m2ZYn4urMG9vZIO4MMhyoYZOSbESVhS/dcITP/j69I5fp5kAyVOW1T/APNqn+r1zKYpyS
	 Ne44ZdxfaqdJ3Fiu+lVNK0Z1Xe4tu4Fnj0irh97NLEFltoEIECnEDMlZg6PqBv66zTdqK
	 uCWLQVeE3KhKdtyRhzCd1MDd9y9cL0o9lu753Qy8AQI2LrpFAVrBfDHeidkwmbHOuD/kL
	 hTkHJ9ayhukSm/FjOHT+8qJhNrVgDPCDWApwtxY4ZdMv25IK97p80SoJiJab/YxBuNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891724;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=bmeArr1QhWThBL7QN9Y8ElBcgLXKUD+LhBBZyn7fKEc=;
	b=bCKw/e+MAWIf/+XTet4LFYIsZCH4jLSLFiynLY8zSdCLGX40rXHlcsixaXC72xps0Vq2
	 JGoi6D8r9+uzH7wcQA66NiPrOZc9MfVvrz7U1+ToHiH94IAA3tXr8HDDIqVF+rysJz+TN
	 HNEiihIs+zPPLMWCvOLpRt43Z1KPtpYJ1aBAiH+kBYx5glxv80NjS8kkxCiFp05DSYeI7
	 jV7VuSVMLYfRluFOvoBckBkCv1gCEt6f5YAGTKHrChevWGahDPakxbUdWPN71lRItDurF
	 tAHXgruAS1O/x8/jwzqudCIBxmc9HnP2rddqLHWu5IKqIdQaeNf2KECD7zC1Ckzdqcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Itni712W;
	arc=none smtp.remote-ip=91.218.175.129
Received: from mta0.migadu.com (out-129.mta0.migadu.com [91.218.175.129])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5936606A327
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 08:35:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5936606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Itni712W
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=bwr+vCZYyb12UIsKNW17hmyWbq3RF4Jmm3E+QAsbRnc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796891720; v=1; x=1797496520;
 b=Itni712WJ6s36RnQZZtFtJX1Jj8GTmd7Xe+lok5/AFoIoJKMax1Ro9Qn8j2JkzRLbvqUFo6z
 s+egGz6e+vN7F9vvs5uiKWeYwYTWrLzTqODp3tDibDgmQmeoasR6oR3EKD2xvak8cBIaHaKK6+K
 Io/V7jVVYOVVfa24UPw1/Nus=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id aceabb657a3f6c6d;
	Thu, 10 Dec 2026 08:35:18 +0000
X-Mizu-Trace-ID: aceabb657a3f6c6d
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
Subject: [PATCH v3 00/18] KVM: arm64: selftests: Tests for protected VMs
Date: Thu, 10 Dec 2026 08:34:55 +0000
Message-ID: <20261210083513.2257593-1-fuad.tabba@linux.dev>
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

Changes since v2 [1]:
  - Debug cases no longer skip, and SVE cases skip only on a host
    without SVE, now that protected VMs support both [2].
  - Various fixes.
  - Collected Tested-by from Ștefania and Mihai. (thanks!)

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
support [2].

Cheers,
/fuad

[1] https://lore.kernel.org/all/20261109084854.840576-1-fuad.tabba@linux.dev/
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
 .../selftests/kvm/arm64/external_aborts.c     |  21 +
 .../selftests/kvm/arm64/pkvm_exceptions.c     | 227 +++++++
 .../selftests/kvm/arm64/pkvm_host_abi.c       | 435 ++++++++++++
 .../selftests/kvm/arm64/pkvm_id_regs.c        | 351 ++++++++++
 tools/testing/selftests/kvm/arm64/pkvm_irq.c  | 257 +++++++
 .../selftests/kvm/arm64/pkvm_isolation.c      | 224 +++++++
 .../selftests/kvm/arm64/pkvm_lifecycle.c      | 107 +++
 .../selftests/kvm/arm64/pkvm_mem_share.c      | 392 +++++++++++
 tools/testing/selftests/kvm/arm64/pkvm_psci.c | 625 ++++++++++++++++++
 .../testing/selftests/kvm/arm64/pkvm_smccc.c  | 116 ++++
 tools/testing/selftests/kvm/arm64/pkvm_sve.c  | 325 +++++++++
 .../selftests/kvm/arm64/pkvm_vcpu_regs.c      | 204 ++++++
 .../selftests/kvm/include/arm64/pkvm.h        |  90 +++
 .../testing/selftests/kvm/include/kvm_util.h  |   1 +
 tools/testing/selftests/kvm/lib/arm64/pkvm.c  | 254 +++++++
 .../selftests/kvm/lib/arm64/pvm-entry.S       |  56 ++
 tools/testing/selftests/kvm/lib/kvm_util.c    |   5 +-
 .../testing/selftests/kvm/lib/ucall_common.c  |   1 +
 20 files changed, 3724 insertions(+), 2 deletions(-)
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

