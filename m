Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798571832;
	b=Zus72Hs9UxmNe+yZeGsel/VQn7OoJkDlexNIGbIQ9A8SYiZxqet0hMBiXkqVpkeaoQcv
	 DAT6EMt+oNvbXeuqpdt0m9Muwfsgd++yqGmJO5gN8krEbF89NmJ64DRK1A2pkCtUWbGXG
	 Bz00GSYuTERIBxC54vBfhZWh/WpE8CskD3A3qlBkuE2alpNP/7ysFXcvVnJJp/OmYJqQr
	 NvY63wdLt81IaCWwWsOa6jmSolmxENHGyF/Rl1BxPMWKtkGNNDUVKe7V1ClUN6UhHCuOL
	 /bGUfPCxQUtk9xmmESmC9WCr9CclTgakgzHQPs/WaToun1uZJDYJgCxJQAefJf9v6Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571832;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=RyS82RZFMqFqDz1MXv5llluVA8W5iNlfkV1wZ6rFlek=;
	b=x8HzDu8nnPuy+wXaGniLmHeVbaYPsAgsYP0yYDr8UH3H805FkyhI+kKJa6XGi3v+yn4D
	 dsDg5wfAQeY6V+B65wm7g1WLc6w9WVuVOCga4yuw1tSTa/i6Q+oqnD7EOmxDvN3bMANgI
	 B5fIPKPXuYgWDjYzEaTGRMiU/6ii8MX1ysEmdwwTI8ZxjWVTRt5U01bMF+q4748j5dzFI
	 YWBzNorVJ5dTps1/LWoqemLKxATY4s03fGhCeJ4vwL+JF7KB1y2SrUgvstbXzKhSdCMYg
	 pYVjJMVv2bb5EnSMR0p/PMArVthsJHZ2UDXNkF5XqYke7mosLO2uqGoxkw++ykI7J6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Unb+IxKT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29EE1607F6C3;
	Tue, 29 Dec 2026 19:17:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Unb+IxKT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC7561F000DA;
	Tue, 29 Dec 2026 19:17:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798571832;
	bh=RyS82RZFMqFqDz1MXv5llluVA8W5iNlfkV1wZ6rFlek=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Unb+IxKTGr/5iTDwKeCwY82//svpg5Nk9iNrlF2W0U/qT8n6HKsuCWfXO7Y3l9YsR
	 W1TQ00hUklY8yXzZzsm7Ajz2bscpqJbgGuin5Nl32qAOIeTml+vfCNS/3ToyP97Bc+
	 wt+wpxb3M+IVqEQWvnR9LdSQ6UdtXmTyVy54jCdIwLCW6/OhNiJYxmrNCWFEi3f4if
	 +z8UNzD3G7DAXvP3wdt3NnKSjb5aKLYtR11xcp2gqlWJWlLgdekziLbxKYseB9oOUV
	 Ojx/RRJeQm/yy2yX16hQSNTdNJLVvFbe8YqOI09x0C+wycxBrVN8AJG5fLcOuWeC4u
	 33owG1feLodmQ==
From: Yosry Ahmed <yosry@kernel.org>
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Jim Mattson <jmattson@google.com>,
	Zide Chen <zide.chen@intel.com>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>
Subject: [PATCH 16/28] KVM: selftests: Verify guest writes to reserved GLOBAL_CTRL bits
Date: Tue, 29 Dec 2026 19:16:32 +0000
Message-ID: <20261229191644.694646-17-yosry@kernel.org>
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

When the PMU exits test runs with fewer GP counters than hardware,
verify that KVM actually intercepts writes to the global control MSR by
trying to set BIT_ULL(nr_guest_gp_counters), which exists in hardware
but isn't exposed to the vCPU.

Clear GLOBAL_CTRL first since post-RESET it enables the vCPU's GP
counters, and assert that writing the reserved bit raises #GP on Intel,
is ignored on AMD, and leaves GLOBAL_CTRL reading back 0 on both.

Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 tools/testing/selftests/kvm/include/x86/pmu.h |  7 ++++++
 tools/testing/selftests/kvm/lib/x86/pmu_amd.c |  1 +
 .../testing/selftests/kvm/lib/x86/pmu_intel.c |  1 +
 .../selftests/kvm/x86/pmu_exits_test.c        | 25 ++++++++++++++++++-
 4 files changed, 33 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/kvm/include/x86/pmu.h b/tools/testing/selftests/kvm/include/x86/pmu.h
index e2795b4ccd1fb..5acdc88e766a2 100644
--- a/tools/testing/selftests/kvm/include/x86/pmu.h
+++ b/tools/testing/selftests/kvm/include/x86/pmu.h
@@ -126,6 +126,7 @@ struct x86_pmu_info {
 	u64 BRANCHES_RETIRED;
 
 	bool counts_vmentry_in_guest;
+	bool global_ctrl_rsvd_gp;
 
 	struct kvm_x86_cpu_property nr_gp_counters_prop;
 
@@ -201,6 +202,12 @@ static inline void vcpu_set_pmu_nr_gp_counters(struct kvm_vcpu *vcpu, u8 nr)
 	vcpu_set_cpuid_property(vcpu, pmu_info.nr_gp_counters_prop, nr);
 }
 
+static inline u8 this_pmu_nr_gp_counters(void)
+{
+	GUEST_ASSERT(this_cpu_has_p(pmu_info.nr_gp_counters_prop));
+	return this_cpu_property(pmu_info.nr_gp_counters_prop);
+}
+
 static inline bool kvm_pmu_has_global_ctrl(void)
 {
 	return pmu_info.kvm_has_global_ctrl();
diff --git a/tools/testing/selftests/kvm/lib/x86/pmu_amd.c b/tools/testing/selftests/kvm/lib/x86/pmu_amd.c
index 352a772d63fbc..84f0c73125ec3 100644
--- a/tools/testing/selftests/kvm/lib/x86/pmu_amd.c
+++ b/tools/testing/selftests/kvm/lib/x86/pmu_amd.c
@@ -65,6 +65,7 @@ const struct x86_pmu_info amd_pmu_info = {
 	.BRANCHES_RETIRED = AMD_ZEN_BRANCHES_RETIRED,
 
 	.counts_vmentry_in_guest = true,
+	.global_ctrl_rsvd_gp = false,
 
 	.guest_gp_pmc_msr = amd_guest_gp_pmc_msr,
 	.guest_eventsel_msr = amd_guest_eventsel_msr,
diff --git a/tools/testing/selftests/kvm/lib/x86/pmu_intel.c b/tools/testing/selftests/kvm/lib/x86/pmu_intel.c
index 2cc510dc44e51..bcd366382d64a 100644
--- a/tools/testing/selftests/kvm/lib/x86/pmu_intel.c
+++ b/tools/testing/selftests/kvm/lib/x86/pmu_intel.c
@@ -104,6 +104,7 @@ const struct x86_pmu_info intel_pmu_info = {
 	.BRANCHES_RETIRED = INTEL_ARCH_BRANCHES_RETIRED,
 
 	.counts_vmentry_in_guest = false,
+	.global_ctrl_rsvd_gp = true,
 
 	.guest_gp_pmc_msr = intel_guest_gp_pmc_msr,
 	.guest_eventsel_msr = intel_guest_eventsel_msr,
diff --git a/tools/testing/selftests/kvm/x86/pmu_exits_test.c b/tools/testing/selftests/kvm/x86/pmu_exits_test.c
index 139b6d4b72f6b..fb3e52ce3a3fa 100644
--- a/tools/testing/selftests/kvm/x86/pmu_exits_test.c
+++ b/tools/testing/selftests/kvm/x86/pmu_exits_test.c
@@ -175,8 +175,29 @@ static void guest_run_pmu_exit_tests(enum pmu_count_mode mode)
 			     "outb %%al, $" __stringify(TEST_PIO_PORT));
 }
 
-static void guest_code(void)
+static void guest_test_global_ctrl_rsvd_bit(void)
 {
+	u8 expected_vector = pmu_info.global_ctrl_rsvd_gp ? GP_VECTOR : 0;
+	u8 nr_gp_counters = this_pmu_nr_gp_counters();
+	u8 vector;
+
+	/*
+	 * Enabling a counter beyond the vCPU's counters must fail even though
+	 * the counter exists in hardware, proving KVM intercepts writes to the
+	 * global control MSR.  Intel raises #GP on writes to reserved bits,
+	 * whereas AMD ignores them (reads back 0).
+	 */
+	wrmsr(pmu_global_ctrl_msr(), 0);
+	vector = wrmsr_safe(pmu_global_ctrl_msr(), BIT_ULL(nr_gp_counters));
+	GUEST_ASSERT_EQ(vector, expected_vector);
+	GUEST_ASSERT_EQ(rdmsr(pmu_global_ctrl_msr()), 0);
+}
+
+static void guest_code(u8 nr_host_gp_counters)
+{
+	if (this_pmu_nr_gp_counters() < nr_host_gp_counters)
+		guest_test_global_ctrl_rsvd_bit();
+
 	guest_run_pmu_exit_tests(COUNT_KERNEL);
 	guest_run_pmu_exit_tests(COUNT_USER);
 	GUEST_DONE();
@@ -184,6 +205,7 @@ static void guest_code(void)
 
 static void test_pmu_exits(u8 nr_guest_gp_counters)
 {
+	u8 nr_host_gp_counters = kvm_pmu_nr_gp_counters();
 	unsigned int nr_pio_exits = 0;
 	struct kvm_vcpu *vcpu;
 	struct kvm_vm *vm;
@@ -191,6 +213,7 @@ static void test_pmu_exits(u8 nr_guest_gp_counters)
 
 	vm = vm_create_with_one_vcpu(&vcpu, guest_code);
 	vcpu_set_pmu_nr_gp_counters(vcpu, nr_guest_gp_counters);
+	vcpu_args_set(vcpu, 1, nr_host_gp_counters);
 
 	for (;;) {
 		vcpu_run(vcpu);
-- 
2.98.0.rc2.307.g244b56dba8-goog

