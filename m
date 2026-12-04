Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796375370;
	b=LgovDdHRSVGvj9SUyiIRgtr2QbPZZ54Or3466WmIXr/GPmjW+fRv6frA95bX5Sw88OaG
	 EfAKJ9tSvbST932HUsqg8b10j83Tb3Q1WsT4z6C5G9DzkxzQvGxrTif4EcPLQxRnCQ77C
	 6GzvIVtUwxodqCLJGSrvH1XIcAACjyo4TPj+sVIetIkoedwGjGgQHI6mfaJGV04uT3SD6
	 oK3lMA8+UbYWwK31WaGDbrOiVUy3WTNefJx8bHtSSur6NylBeNuA/Qo3Kr7zQ0vDmk0Pc
	 aFpvVzzleRU4h7760QKVtgKFyM4mcL4O1ioqQIa9daLfMdQfIru0jvs6fU5UWbRfAlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796375370;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Dqf3TZ9MTZmDfVeH0LaZfe00JbwVICL7gv+2YdLjrv8=;
	b=fypRsvTZBvDfYdAF6N9F2t1E/0d6GD7cHyv6zVaOCVgvSHNZYR5ctRM+0yI7XZL698A3
	 tfSfzjHCE0d9cfNo9bns5dxizEXb79FVDTfH6AOK1hBDTjbwVkjioBUvLLfIZcxKshOgT
	 80wCBDI/jJh1skQXh2RW5clXsu+xcytoPF5+Kcnz0GLF1NtixjSy/HAR5cl7CrS0dXOj9
	 rfD3TcNkOh0G2THzwRb8GA84yFO6n7ivJQsLDUwxBjRUx8AJTZgj8STud15iMDsRPAL0s
	 dYnT9eepk1yOStzfr/pBGuUwBgZSbFAwPc8e+8mcQr4amtHXlmjrGy/wtewYxyfRHIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="t7O/pS5i";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 28A15606A32C;
	Fri,  4 Dec 2026 09:09:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28A15606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=t7O/pS5i
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 7A8BA14BF;
	Fri,  4 Dec 2026 01:09:26 -0800 (PST)
Received: from entos-yitian-01.Arm.com (unknown [10.168.196.233])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 9B4603F632;
	Fri,  4 Dec 2026 01:09:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796375369; bh=VHHa3b8JfR9bou5aBWqoOGruS1FpiCmn352lEMjc928=;
	h=From:To:Cc:Subject:Date:From;
	b=t7O/pS5iiZ3hQ0+WarESXXT1xaYggWLuaoXjXfLwc6eTP9USGlUdEO7vtU7e2C4jr
	 Cryp7sNdhzN/oXfLTxakUjJnXij8Gi4V7tCc++5ZJKyorZIhPL7zS3fdoJUXlb6YX3
	 3bHc0bjYkjhJ6VzPobCGMiUov5F6hTl7y9mrpHRQ=
From: Jia He <justin.he@arm.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>
Cc: Jia He <justin.he@arm.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Sascha Bischoff <Sascha.Bischoff@arm.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Dan Carpenter <dan@pereq.eu>,
	Yao Yuan <yaoyuan@linux.alibaba.com>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH v2 0/2] KVM: arm64: Don't load hardware vCPU state before first run
Date: Fri,  4 Dec 2026 09:09:12 +0000
Message-Id: <20261204090914.459990-1-justin.he@arm.com>
X-Mailer: git-send-email 2.34.1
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

KVM_PRE_FAULT_MEMORY and KVM_SET_VCPU_EVENTS call vcpu_load() before
the first KVM_RUN, while arm64 only finalises VM and vCPU state on the
first KVM_RUN. On NV, this lets userspace queue KVM_REQ_MAP_L1_VNCR_EL2
without a vncr_tlb and dereference NULL in kvm_map_l1_vncr() on the
first KVM_RUN. With 5651590be08a ("KVM: arm64: Load the vcpu in
KVM_SET_VCPU_EVENTS"), an all-zero KVM_SET_VCPU_EVENTS before the first
KVM_RUN is enough, even with pre-faulting disabled.

Patch 1 skips the arch vcpu_load()/vcpu_put() callbacks until the vCPU
has run once, and switches VHE enter_vmid_context() to
__hyp_running_vcpu. Patch 2 extends nv_pre_fault_memory_test.

KVM_SET_VCPU_EVENTS before the first run still evaluates injection
against unfinalised state; that is left for a separate change.

Tested on a Neoverse-N2 host (with lockdep enabled):
- With pre-faulting disabled, an all-zero KVM_SET_VCPU_EVENTS before
  the first KVM_RUN reproduces the NULL vncr_tlb dereference.
- With this series applied, neither KVM_PRE_FAULT_MEMORY nor
  KVM_SET_VCPU_EVENTS triggers the oops (10 runs each), and
  nv_pre_fault_memory_test passes.

Based on kvmarm/fixes (kvmarm-fixes-7.4-3).

Changes since v1:
- Rebased on kvmarm/fixes.
- Patch 1: cover KVM_SET_VCPU_EVENTS as well.
- Patch 1: keep the VHE enter_vmid_context() change and explain the
  MMU notifier/reclaim case (Marc, Lorenzo).
- Patch 1: drop the vgic_maintenance_handler() change (Marc, Lorenzo).
- Patch 1: tighten commit message and move test notes to cover letter.
- Drop v1 patch 2 (Marc).
- Patch 2: list the test cases in the commit message, fix two comments
  and a message (Yao Yuan).

v1: https://lore.kernel.org/r/20261123150917.2679600-1-justin.he@arm.com

Jia He (2):
  KVM: arm64: Don't load hardware vCPU state before first run
  KVM: selftests: arm64: Test KVM_PRE_FAULT_MEMORY before first KVM_RUN

 arch/arm64/kvm/arm.c                          |  17 +-
 arch/arm64/kvm/hyp/vhe/tlb.c                  |   3 +-
 .../kvm/arm64/nv_pre_fault_memory_test.c      | 338 ++++++++++++++++--
 3 files changed, 318 insertions(+), 40 deletions(-)

-- 
2.34.1

