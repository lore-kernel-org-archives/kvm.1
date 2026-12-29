Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798571831;
	b=1l9eE09V23UgdVOTFJM8pqGgcNPBNDqTMotcDp2ihTXs1hrzr90MEeFm58LJDh/o+y20
	 8sfbBpMZairdwlaJDHoT8nFj3gl5sDTPltudgRiHl6/BuGj84VA/3LGtRldMm+gl+da1X
	 RgPSBwCiPnEoExSqhOV1l+qHlekcJrEOtO1+UGypwJxXeE+r3RvKpk+9EOV7BtVuByS7s
	 Scqsv4eQV01/GgQ5Djh3j24DXJr7q8SJ2Igi0lvCiMkrixfPVgvm0JXbJJPcAjo5g2WIs
	 beGHyGoF4giQdWHr6yojCwZCK4le2PQNOUvvZ6HqVR23QkZ0Ax8jYC6kdr0P3SsQMFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571831;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=4oiPiDhFKRV0hMci3KTh1kULh8e7o5vo1zZJHXMPZlg=;
	b=3ks+/PMnHVQzDUPqOYLFw1CLl6vILOXwY/NjLspooAWu8lli1mxPf2mG1Bfn/DOiLVIl
	 s41KnkNoEMKV+RPJu69p7yVJ3LmfdmEgD0fRgOoUHcKTAQ4Uc+CONM0q2Fo+JqN3QmBMP
	 txi5rdn8DlOzTpedSKfy6/J8zFhqLT9qcSd6SW2Snuz9p6RQZUp3sHGmkj/lFGv/WnyRG
	 n/jmqrW6otdVOd8BfVk9cC8t1tp1TXqzlangW9wccu8Ie7vdkkLnxrhdSSkvgJjgnrJQP
	 Mc12YR5YLpSwRw2QGIo8aNTS6GEh1Sc9KjHEPzZtQV2hKF4pdSplsjqmgDXhzTJN5UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mjhU82Sf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5EA360A6F6C;
	Tue, 29 Dec 2026 19:17:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mjhU82Sf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 345911F000DC;
	Tue, 29 Dec 2026 19:17:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798571831;
	bh=4oiPiDhFKRV0hMci3KTh1kULh8e7o5vo1zZJHXMPZlg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mjhU82Sf5Mi9QmJWicGS+DQfbJrC18rHFwBz94diYf5ZW/kBbBk/sPU2COCK/sBlj
	 QzU7Wkq+np//jBBVgsi0Rnd6KroA+KdC5FZY7+L36sD6ANDMvbFvxv9TfALgzk/68P
	 poHtQZNAdN8Q1tqulQlWp5qm+wCg9/h7QFMZfcF96pjsR7NdktSVWPYdoIUN1G+TbH
	 UiytrcKQMtlNegSUFfPIQXNjBH6dXyIERl8mOUWAMfbVwYHYuyzOUvE6mxzh/Vclg9
	 yzP5erfP3dn2rPdcV78V219k2dcIEZ48OhVVUPQjbwicVKn4DFeNUmBndhhDauKWSg
	 ye+7ATUwYKBxQ==
From: Yosry Ahmed <yosry@kernel.org>
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Jim Mattson <jmattson@google.com>,
	Zide Chen <zide.chen@intel.com>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>
Subject: [PATCH 15/28] KVM: selftests: Test PMU exits with an intercepted global control MSR
Date: Tue, 29 Dec 2026 19:16:31 +0000
Message-ID: <20261229191644.694646-16-yosry@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261229191644.694646-1-yosry@kernel.org>
References: <20261229191644.694646-1-yosry@kernel.org>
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

Rerun the PMU exits test with fewer GP counters than what KVM supports.
With a mediated PMU, KVM passes through PERF_GLOBAL_CTRL when the vCPU
exposes all host GP and fixed counters, and must intercept writes when
exposing fewer counters than hardware so that the guest can't enable
counters that it doesn't have.  This covers starting and stopping the
counters by emulating WRMSR, in addition to doing so in hardware.

Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 tools/testing/selftests/kvm/include/x86/pmu.h |  7 +++++
 .../selftests/kvm/x86/pmu_exits_test.c        | 31 ++++++++++++++-----
 2 files changed, 31 insertions(+), 7 deletions(-)

diff --git a/tools/testing/selftests/kvm/include/x86/pmu.h b/tools/testing/selftests/kvm/include/x86/pmu.h
index 2e283c6e30391..e2795b4ccd1fb 100644
--- a/tools/testing/selftests/kvm/include/x86/pmu.h
+++ b/tools/testing/selftests/kvm/include/x86/pmu.h
@@ -194,6 +194,13 @@ static inline u8 kvm_pmu_nr_gp_counters(void)
 	return kvm_cpu_property(pmu_info.nr_gp_counters_prop);
 }
 
+static inline void vcpu_set_pmu_nr_gp_counters(struct kvm_vcpu *vcpu, u8 nr)
+{
+	TEST_ASSERT(kvm_cpu_has_p(pmu_info.nr_gp_counters_prop),
+		    "GP counter count CPUID property unavailable");
+	vcpu_set_cpuid_property(vcpu, pmu_info.nr_gp_counters_prop, nr);
+}
+
 static inline bool kvm_pmu_has_global_ctrl(void)
 {
 	return pmu_info.kvm_has_global_ctrl();
diff --git a/tools/testing/selftests/kvm/x86/pmu_exits_test.c b/tools/testing/selftests/kvm/x86/pmu_exits_test.c
index 08f68638691a4..139b6d4b72f6b 100644
--- a/tools/testing/selftests/kvm/x86/pmu_exits_test.c
+++ b/tools/testing/selftests/kvm/x86/pmu_exits_test.c
@@ -182,20 +182,15 @@ static void guest_code(void)
 	GUEST_DONE();
 }
 
-int main(int argc, char *argv[])
+static void test_pmu_exits(u8 nr_guest_gp_counters)
 {
 	unsigned int nr_pio_exits = 0;
 	struct kvm_vcpu *vcpu;
 	struct kvm_vm *vm;
 	struct ucall uc;
 
-	TEST_REQUIRE(kvm_is_pmu_enabled());
-	TEST_REQUIRE(kvm_pmu_has_global_ctrl());
-	TEST_REQUIRE(kvm_pmu_nr_gp_counters() >= MIN_GP_COUNTERS);
-	TEST_REQUIRE(kvm_pmu_has_insns_retired());
-	TEST_REQUIRE(kvm_pmu_has_branches_retired());
-
 	vm = vm_create_with_one_vcpu(&vcpu, guest_code);
+	vcpu_set_pmu_nr_gp_counters(vcpu, nr_guest_gp_counters);
 
 	for (;;) {
 		vcpu_run(vcpu);
@@ -220,5 +215,27 @@ int main(int argc, char *argv[])
 done:
 	TEST_ASSERT_EQ(nr_pio_exits, 2 * NUM_LOOPS);
 	kvm_vm_free(vm);
+}
+
+int main(int argc, char *argv[])
+{
+	u8 nr_host_gp_counters;
+
+	TEST_REQUIRE(kvm_is_pmu_enabled());
+	TEST_REQUIRE(kvm_pmu_has_global_ctrl());
+	TEST_REQUIRE(kvm_pmu_nr_gp_counters() >= MIN_GP_COUNTERS);
+	TEST_REQUIRE(kvm_pmu_has_insns_retired());
+	TEST_REQUIRE(kvm_pmu_has_branches_retired());
+
+	nr_host_gp_counters = kvm_pmu_nr_gp_counters();
+	test_pmu_exits(nr_host_gp_counters);
+
+	/*
+	 * Rerun with fewer GP counters than are supported, which forces a
+	 * mediated PMU to intercept writes to the global control MSR.
+	 */
+	if (nr_host_gp_counters > MIN_GP_COUNTERS)
+		test_pmu_exits(MIN_GP_COUNTERS);
+
 	return 0;
 }
-- 
2.98.0.rc2.307.g244b56dba8-goog

