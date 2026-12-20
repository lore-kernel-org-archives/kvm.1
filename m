Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.207
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797775655;
	b=kDthmpBlA/6LdWC5WD3dkHpsw0eAsk2PpCWxO+itlDky2qf4PGqKu+/lK79PWy08j7ai
	 ExLX8eynUxFfT3wSsueQbdYFXiRN5F52NYRefHasn/++djAJQwfRgxt5qzZJRzVygQhyH
	 hdnSvXhFL99eBGDSXDrZwoDHytEydNTKpWncxwyKK/qEIp6jD7eqVvmwXjSJZvdGJmqvk
	 1G4u6RlSJ567s8yZgS4P+KDGxsZjukNvdVG00rjbDo129ydhyf13EoaK5eQo6er5foiIA
	 PmfURUUTivpVJoWM1nCtvtG1Xry4F2K5PuCgbr+LltR+jQlDFBAQJsovQ1O1wjj6ThQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797775655;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=wohqYtjhaIQT5p9RCO/YZdIpv91jUcEkfIjOP51Q9ps=;
	b=AG+rWf/vxaHnOIC6+gsoB9U8SHlYe4CCaNcxFZWx2Mew5VUnwgKQXwG2AXft+7D2TnCI
	 myNmQD/IlkbM2BFNVPLSnu0b+j3JGFJi6ZFDHlC7Q+6O2A7Uz4rRdojsrxt7ijxv/BtJC
	 QHnXAwY5k8YrjbYTK8YC1EeSXtSqYnLtLz6qTYxnCE0hC/s1UQkK87RQ3c1KL5edhUJmp
	 jbetk2er/UznurYGHVvC+ZLJ+Wg9wg53DlXmtsgP+0gKG5ndtEbOzKgBvHm1XKOwo+6HB
	 X4RmC8eMHO8XRQpMxPMylea3nQjFZtL81e37WN4Sse04gaVjYEF739szNVSdI/Y6AFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=O17QKrg8;
	arc=none smtp.remote-ip=95.215.58.207
Received: from mta1.migadu.com (out-207.mta1.migadu.com [95.215.58.207])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF6B7606A325
	for <kvm@vger.kernel.org>; Sun, 20 Dec 2026 14:07:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF6B7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=O17QKrg8
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=UbHNWtF24q5WA6uhxzQBPnO8tQaEQBF5ENJQGl6374U=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797775652; v=1; x=1798380452;
 b=O17QKrg80My5EPUv4v27f8BkNhalr3eoF7haIgo1broYrYstt4msvWHc6DZvM4G9Kxxa/56b
 zv70psxVw8lUDOlEKClnBeI9XDSFCm3NaPTtIPsYl8ZsX++zNk+uscqSoEyeBCwx+IgxbDV84ZR
 /3q9eyQTlfktlBiH69MGtbHA=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 33cad3b293ea22e9;
	Sun, 20 Dec 2026 14:07:32 +0000
X-Mizu-Trace-ID: 33cad3b293ea22e9
X-Migadu-Flow: FLOW_OUT
From: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>
To: linux-riscv@lists.infradead.org,
	kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Anup Patel <anup@brainfault.org>
Cc: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Atish Patra <atish.patra@linux.dev>,
	Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
Subject: [PATCH 0/7] RISCV: KVM: add SBI SSE extension support
Date: Sun, 20 Dec 2026 15:07:18 +0100
Message-ID: <20261220140727.1258131-1-clement.leger@linux.dev>
X-Mailer: git-send-email 2.55.0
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

This series adds support for the SBI SSE (Supervisor Software Events)
extension to RISC-V KVM. The first five patches prepare for the
support of SSE:

- Patch 1 fixes a bug in the vCPU reset path. The reset ran with
  preemption disabled, but some reset steps can sleep (the PMU reset
  releases perf events and the SBI reset hooks take locks). The reset
  now runs in a sleepable context. This is needed as well for SSE
  which calls sleeping function in the reset path.

- Patches 2 and 3 add new hooks to the KVM SBI framework: global and
  per-VM init/exit hooks, and a vcpu_post_init hook that runs once the
  vCPU configuration is resolved completely. That needed for SSE
  to check event support. Some events needs specific hardware
  features and that must be resolved before evaluating that.

- Patch 4 allows SBI extensions handler to resume the guest without
  any register update, which is needed to return from an SSE handler.

- Patch 5 factors the common vCPU running check into a helper since
  this is used as well for SSE support to determine if a vCPU is
  runnable.

Finally, patch 6 adds the SSE extension itself and patch 7 delivers PMU
counter overflows to the guest as LOCAL_PMU_OVERFLOW SSE events when the
guest enabled that event.

This series applies on top of the Linux RISC-V SBI SSE support [1] since
it uses defines from it. it was tested using both kvm-unit-tests SSE
tests and a Linux kernel running the SSE test module. Additionnal tests
have been added to kvm-unit-tests to validate KVM specific support [2].

Link: https://lore.kernel.org/linux-riscv/20261202070003.42491-12-zhangzhanpeng.jasper@bytedance.com/#t [1]
Link: https://github.com/clementleger/kvm-unit-tests/tree/dev/cleger/sse_enhanced [2]

Clément Léger (7):
  RISCV: KVM: run vcpu reset in sleepable process context
  RISCV: KVM: add global and per-VM init/exit hooks for SBI extensions
  RISCV: KVM: add vcpu_post_init hook for SBI extensions
  RISCV: KVM: allow returning to guest without updating registers
  RISCV: KVM: add kvm_riscv_vcpu_running() helper
  RISCV: KVM: add SBI SSE extension support
  RISCV: KVM: add SBI SSE PMU overflow event support

 arch/riscv/include/asm/csr.h              |    3 +-
 arch/riscv/include/asm/kvm_host.h         |    8 +
 arch/riscv/include/asm/kvm_vcpu_pmu.h     |    2 +
 arch/riscv/include/asm/kvm_vcpu_sbi.h     |   33 +
 arch/riscv/include/asm/kvm_vcpu_sbi_sse.h |   72 ++
 arch/riscv/include/uapi/asm/kvm.h         |    1 +
 arch/riscv/kvm/Makefile                   |    1 +
 arch/riscv/kvm/main.c                     |   23 +-
 arch/riscv/kvm/vcpu.c                     |   47 +-
 arch/riscv/kvm/vcpu_config.c              |    1 +
 arch/riscv/kvm/vcpu_pmu.c                 |   37 +-
 arch/riscv/kvm/vcpu_sbi.c                 |  110 +-
 arch/riscv/kvm/vcpu_sbi_sse.c             | 1313 +++++++++++++++++++++
 arch/riscv/kvm/vm.c                       |    8 +
 14 files changed, 1625 insertions(+), 34 deletions(-)
 create mode 100644 arch/riscv/include/asm/kvm_vcpu_sbi_sse.h
 create mode 100644 arch/riscv/kvm/vcpu_sbi_sse.c

-- 
Clément Léger
