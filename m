Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798571834;
	b=zIm8Poc8e6ekqTEvEzsTIQ3M86jZKHem2CRK6wOSJj0c+z5GilZgM7F11tFWLnEHIBUQ
	 LyVEYc0J2Qjnud06Ur90/8I/ihJBFQtcdWRlUZ25TCIbVPB6Mmmw2wEbIR7WWKnJkhXTM
	 aguCUiaUl90C9+G7WrgTIs/872Bq7FeYFN+Nprz6+m1LB1RZoGYRyoSqWAPxXpWgZhGZc
	 TA1MenQsLPtzlyvAz6OWlr6AcvlJy6Kv1oxTR3tfWDkFBLuXdKU9fqoSezGjuZ6PW3jiE
	 o4hi2k4bDMlKGjJVEa9RpSct7fyZRzg32Ktf4WfsyGnyBWSHD2bry4wLmXkXvZGyVDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571834;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=7OurNkrIS/R0oDght0Jq8zZncVvU+KSw95FOZh43BdY=;
	b=fOqj5ynN8lIZL63kPY/B/FOVJ4pXe0Hphgf2IG9bMQ12VlKC8b1Ds9v3BXXSgCYfOPnG
	 gVTzgrp7Fvyj5tllruvYpTHhVEQ3dQeyWb8sDxZiSxGrrBpzEoh6FUsuxFjiEnaFX6RjX
	 8/3U7FK+OkOsDkoGW9l91Qd/dnGYFfnMgackggh9/YITtKkFnXMZuPwX79LW/h3J6jZfK
	 XFHIhsCeKwpTz7bbI9zXN1WqcNtNXvKJSMUBz7buB26VhZabigoGuZs7bSyLC77trPGUQ
	 s2DOdz6aatB191pFWAUW1iGLi0O8bcvoIVBGnigtkKluU/OTluvQY8KE0Ip/rzxVNvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q7lxEHuN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2429F606A6B8;
	Tue, 29 Dec 2026 19:17:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q7lxEHuN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A63C91F000DD;
	Tue, 29 Dec 2026 19:17:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798571834;
	bh=7OurNkrIS/R0oDght0Jq8zZncVvU+KSw95FOZh43BdY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Q7lxEHuNSSgIa96oNDtL8h2UJvA/cdbWyMggaPoyN4Z2MMrUqfrry2NXRFL4EY9bX
	 sEVdnhFerD4FZwFTmKqF6gy+w1STXrNeC6Z7PpiP9Al6ItpFufmHga9qVxegieWVvN
	 lLesb+bRCFJUUrJnDew0rxTZs57+lSC4GRnzY3ycqUGMKLF82vT8rDygv9rN00oxeL
	 jBmxwABUormK19CyZvZj4jWiKHyS5u/yGaM4Dqw9xtQ9nMEV1aGU6Oowoz0bhKd++R
	 /nE4SKIt3Kp+JQFcAXC9qbe8H5tz+dmhbplHoz75fW/OHeziTAxzR8Humj1RmrOcO6
	 l/NXAfpdaKI4Q==
From: Yosry Ahmed <yosry@kernel.org>
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Jim Mattson <jmattson@google.com>,
	Zide Chen <zide.chen@intel.com>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>
Subject: [PATCH 20/28] KVM: selftests: Test full-width and legacy PMC writes in pmu_state_test
Date: Tue, 29 Dec 2026 19:16:36 +0000
Message-ID: <20261229191644.694646-21-yosry@kernel.org>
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

Extend pmu_state_test to test both with and without full-width writes on
Intel, and set upper bits (bits 32 and 33) on the guest-written and
host-written PMC values to verify full-width vs. legacy behavior.

Clearing PMU_CAP_FW_WRITES in MSR_IA32_PERF_CAPABILITIES causes the PMC
MSR helpers to select legacy MSR_IA32_PERFCTR0, while setting it selects
full-width MSR_IA32_PMC0.  On legacy MSR_IA32_PERFCTR0, guest writes
ignore bits 63:32 and sign-extend from bit 31, whereas host-initiated
KVM_SET_MSRS skips sign-extension and writes the full hardware counter
width (GP_COUNTER_BITS).  Verify that guest writes drop bit 32 on legacy
MSR_IA32_PERFCTR0 while preserving it on MSR_IA32_PMC0 and AMD, and that
host KVM_SET_MSRS writes preserve bit 33 through both legacy and
full-width MSRs.

Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 .../selftests/kvm/x86/pmu_state_test.c        | 49 +++++++++++++++----
 1 file changed, 39 insertions(+), 10 deletions(-)

diff --git a/tools/testing/selftests/kvm/x86/pmu_state_test.c b/tools/testing/selftests/kvm/x86/pmu_state_test.c
index 35fc845abd1e0..921e04553fe7e 100644
--- a/tools/testing/selftests/kvm/x86/pmu_state_test.c
+++ b/tools/testing/selftests/kvm/x86/pmu_state_test.c
@@ -28,8 +28,13 @@ static void guest_code(void)
 	wrmsr(pmu_global_ctrl_msr(), 0);
 	wrmsr(pmu_global_status_clr_msr(), rdmsr(pmu_global_status_msr()));
 
-	/* Stage 0: stopped counter with a known guest-written value. */
-	wrmsr(pmc_msr, GUEST_PMC_MAGIC);
+	/*
+	 * Stage 0: stopped counter with a known guest-written value.  Bit 32 is
+	 * set to test full-width guest writes on MSR_IA32_PMC0 and AMD, while
+	 * legacy MSR_IA32_PERFCTR0 ignores bits 63:32 and sign-extends bit 31
+	 * (which is 0).
+	 */
+	wrmsr(pmc_msr, BIT_ULL(32) | GUEST_PMC_MAGIC);
 
 	/* Host verifies the stopped counter's guest-written value. */
 	GUEST_SYNC(0);
@@ -39,6 +44,9 @@ static void guest_code(void)
 	 * first counted instruction wraps the counter and sets PMC's overflow
 	 * bit in GLOBAL_STATUS without generating a PMI (EVENTSEL_INT is
 	 * clear), leaving the counter active across GUEST_SYNC(1).
+	 *
+	 * Writing pmu_counter_mask(PMC) works on legacy MSR_IA32_PERFCTR0
+	 * too because bit 31 is set and sign-extends back to all-ones.
 	 */
 	wrmsr(pmc_msr, pmu_counter_mask(PMC));
 	wrmsr(eventsel_msr, active_pmc_eventsel());
@@ -47,15 +55,15 @@ static void guest_code(void)
 
 	/*
 	 * Host verifies active overflow state, clears controls/status, and
-	 * writes HOST_PMC_MAGIC.
+	 * writes BIT_ULL(33) | HOST_PMC_MAGIC.
 	 */
 	GUEST_SYNC(1);
 
 	GUEST_ASSERT_EQ(rdmsr(pmu_global_ctrl_msr()), 0);
 	GUEST_ASSERT_EQ(rdmsr(pmu_global_status_msr()), 0);
 	GUEST_ASSERT_EQ(rdmsr(eventsel_msr), 0);
-	GUEST_ASSERT_EQ(rdmsr(pmc_msr), HOST_PMC_MAGIC);
-	GUEST_ASSERT_EQ(_rdpmc(PMC), HOST_PMC_MAGIC);
+	GUEST_ASSERT_EQ(rdmsr(pmc_msr), BIT_ULL(33) | HOST_PMC_MAGIC);
+	GUEST_ASSERT_EQ(_rdpmc(PMC), BIT_ULL(33) | HOST_PMC_MAGIC);
 
 	/*
 	 * Stage 2: host sets PMC's overflow bit in GLOBAL_STATUS via
@@ -75,11 +83,20 @@ static void handle_sync(struct kvm_vcpu *vcpu, int stage)
 {
 	u32 pmc_msr = vcpu_pmc_msr(vcpu, PMC);
 	u32 eventsel_msr = vcpu_eventsel_msr(vcpu, PMC);
-	u64 val;
+	u64 expected_guest_val, val;
 
 	switch (stage) {
 	case 0:
-		TEST_ASSERT_EQ(vcpu_get_msr(vcpu, pmc_msr), GUEST_PMC_MAGIC);
+		/*
+		 * Guest writes to legacy MSR_IA32_PERFCTR0 ignore bits 63:32
+		 * and sign-extend bit 31 (0 here), so bit 32 must be dropped.
+		 */
+		if (pmc_msr == MSR_IA32_PERFCTR0)
+			expected_guest_val = GUEST_PMC_MAGIC;
+		else
+			expected_guest_val = BIT_ULL(32) | GUEST_PMC_MAGIC;
+
+		TEST_ASSERT_EQ(vcpu_get_msr(vcpu, pmc_msr), expected_guest_val);
 		break;
 	case 1:
 		TEST_ASSERT_EQ(vcpu_get_msr(vcpu, eventsel_msr),
@@ -104,7 +121,12 @@ static void handle_sync(struct kvm_vcpu *vcpu, int stage)
 		vcpu_set_msr(vcpu, pmu_global_ctrl_msr(), 0);
 		vcpu_set_msr(vcpu, pmu_global_status_msr(), 0);
 		vcpu_set_msr(vcpu, eventsel_msr, 0);
-		vcpu_set_msr(vcpu, pmc_msr, HOST_PMC_MAGIC);
+
+		/*
+		 * Bit 33 verifies host-initiated KVM_SET_MSRS writes full-width
+		 * values even through legacy MSR_IA32_PERFCTR0.
+		 */
+		vcpu_set_msr(vcpu, pmc_msr, BIT_ULL(33) | HOST_PMC_MAGIC);
 		break;
 	case 2:
 		vcpu_set_msr(vcpu, pmu_global_status_msr(), BIT_ULL(PMC));
@@ -114,7 +136,7 @@ static void handle_sync(struct kvm_vcpu *vcpu, int stage)
 	}
 }
 
-static void test_live_pmu_state(void)
+static void test_live_pmu_state(bool fw_writes)
 {
 	struct kvm_vcpu *vcpu;
 	struct kvm_vm *vm;
@@ -122,6 +144,9 @@ static void test_live_pmu_state(void)
 	int stage = 0;
 
 	vm = vm_create_with_one_vcpu(&vcpu, guest_code);
+	if (kvm_cpu_has(X86_FEATURE_PDCM))
+		vcpu_set_msr(vcpu, MSR_IA32_PERF_CAPABILITIES,
+			     fw_writes ? PMU_CAP_FW_WRITES : 0);
 
 	for (;;) {
 		vcpu_run(vcpu);
@@ -153,7 +178,11 @@ int main(int argc, char *argv[])
 	TEST_REQUIRE(kvm_pmu_has_global_ctrl());
 	TEST_REQUIRE(kvm_pmu_nr_gp_counters() >= 1);
 	TEST_REQUIRE(kvm_pmu_has_insns_retired());
+	TEST_REQUIRE(pmu_info.GP_COUNTER_BITS > 33);
+
+	test_live_pmu_state(false);
+	if (kvm_cpu_has(X86_FEATURE_PDCM))
+		test_live_pmu_state(true);
 
-	test_live_pmu_state();
 	return 0;
 }
-- 
2.98.0.rc2.307.g244b56dba8-goog

