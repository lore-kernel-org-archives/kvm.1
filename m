Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798571827;
	b=g/ocsiUR47gGqGHtwh5NxdD4UlDR+AIHNE5IF3JBUeQqxov/TI0I+DKnUIJ4w7voWQ6F
	 Zu/fa28DpUkIdi/ssOk/Op7AEqy3IMd9w36jjD9VV1lHcRzHGzZx22/o/TI6aWlLS1myd
	 ALw/eY9dd8iCYq3SaGhtl4DslJetlDDhsELk6L2awnshz8/KnUUIJ7XA5DwtP5v2f4sE9
	 n5ppfM+r1SBaPrZKQf/MGEkJWQvtd7VGKybVgvmZ+PBFxmy3PDK6sbybACM+6gmt+IE/H
	 LljaGmu6EwpFSKScoKVGIdsseq7f6hlt2TsoDkRxyXVNtyzXv0neEjivff+V1iMk7sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571827;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=449cw79usGGPgQW5fN3eJCrBRYMtXCiJdg29IuhQ9d0=;
	b=OHmLq+or96wWsUYn2D6RmXsa2x9soTibXSQanEkWpgFedemc1tTZ5e83dlheb+Dwd9E+
	 0/9uGlG9qNAUwhVYPPHJeFAb9Q1Wf82GQwJ/G2fne+w3y3LdkqHOmcrBxZb/qb4T0hzsx
	 5lhm6qQxYqrBoUOn8tqP57vtVsgdTrAxH0ryPKWhJCWTOweK6L+yjUy0DFYc3fqcErnyF
	 AYjHmep5cJKf2m34c+JVUsLf+L9fS5WuQvSzkloMM7oqnz3sT7yICd8YELcpFD8kYypog
	 P1NOXItDaFYIr8rji6UEmarcq3pAHHTy7udHx+WFDsMglgbAC3e2qUkKf6hPtVUQEkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m9vagqmU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4F4660A2636;
	Tue, 29 Dec 2026 19:17:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m9vagqmU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C48F1F00AE7;
	Tue, 29 Dec 2026 19:17:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798571827;
	bh=449cw79usGGPgQW5fN3eJCrBRYMtXCiJdg29IuhQ9d0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=m9vagqmUjJkell7i5WOKDr5UvnwG1Y6fgwZYt0Fh1cytABl+veM7dhGfMBKz4TC5W
	 hBPoXPAWCV1hkabqEye8HJOOtjikGzT6i8hXJAC5ai7welPP3qBg9FmZKga3bYYQMc
	 lqLg31usqp3BbkBnc6f2Fc/OUflHyjQaQMHC1GZX/vAKZqSHrd/RroMoWcLtHZmSUY
	 9fyqBuvNGRvKplTsK4fOWV6McRlTFTc3MCHKuKNudUPuaFdqOxJnNvzFoGuEoGQtdH
	 YCaBQF78jHxhzh/rz34r79ESP5Eky9NftpL27ApFRsv5gwjF95Cynch3sRS75fUFa3
	 9nl43M5VJqfNg==
From: Yosry Ahmed <yosry@kernel.org>
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Jim Mattson <jmattson@google.com>,
	Zide Chen <zide.chen@intel.com>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>
Subject: [PATCH 07/28] KVM: selftests: Program GP counters once in PMU event filter guest code
Date: Tue, 29 Dec 2026 19:16:23 +0000
Message-ID: <20261229191644.694646-8-yosry@kernel.org>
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

Stop toggling MSR_CORE_PERF_GLOBAL_CTRL on Intel and MSR_K7_EVNTSEL0 on
AMD on every iteration of the PMU event filter guest loop, and instead
program EVNTSEL0 and EVNTSEL1 once before the loop.

Originally, commit bef9a701f3eb ("selftests: kvm/x86: Add test for
KVM_SET_PMU_EVENT_FILTER") toggled MSR_CORE_PERF_GLOBAL_CTRL on Intel
and MSR_K7_EVNTSEL0 on AMD on every iteration, presumably because
KVM_SET_PMU_EVENT_FILTER did not force counter reprogramming and KVM
ignores same-value EVNTSEL writes.

Since commit f1c5651fda43 ("KVM: x86/pmu: Force reprogramming of all
counters on PMU filter change"), KVM forces reprogramming of all
counters on every filter update.  Toggling and reprogramming counters on
every iteration now hides bugs where filter updates fail to reprogram
active counters.  Note that test_masked_events() and
test_fixed_counter_bitmap() still reprogram counters inside their loops,
so guest WRMSR reprogramming under active filters remains covered.

Dropping MSR_CORE_PERF_GLOBAL_CTRL relies on KVM emulating the
architectural RESET value enabling all GP counters (nothing else on the
main GP-test vCPU writes it), and EVNTSEL0/PMC0 are already checked by
sanity_check_pmu() and test_pmu_config_disable().  Because dropping the
MSR_CORE_PERF_GLOBAL_CTRL check allows PMU v1 guests to pass
sanity_check_pmu(), guard creating the Intel masked-events vCPU (which
writes MSR_CORE_PERF_GLOBAL_CTRL) on PMU version >= 2.  This also
prepares for unifying the Intel and AMD guest code.

Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 .../selftests/kvm/x86/pmu_event_filter_test.c | 25 ++++++++-----------
 1 file changed, 11 insertions(+), 14 deletions(-)

diff --git a/tools/testing/selftests/kvm/x86/pmu_event_filter_test.c b/tools/testing/selftests/kvm/x86/pmu_event_filter_test.c
index e0a62a2e0e8e0..d04344145dcc7 100644
--- a/tools/testing/selftests/kvm/x86/pmu_event_filter_test.c
+++ b/tools/testing/selftests/kvm/x86/pmu_event_filter_test.c
@@ -102,19 +102,16 @@ static void run_and_measure_loop(u32 msr_base)
 
 static void intel_guest_code(void)
 {
-	check_msr(MSR_CORE_PERF_GLOBAL_CTRL, 1);
 	check_msr(MSR_P6_EVNTSEL0, 0xffff);
 	check_msr(MSR_IA32_PMC0, 0xffff);
 	GUEST_SYNC(0);
 
-	for (;;) {
-		wrmsr(MSR_CORE_PERF_GLOBAL_CTRL, 0);
-		wrmsr(MSR_P6_EVNTSEL0, ARCH_PERFMON_EVENTSEL_ENABLE |
-		      ARCH_PERFMON_EVENTSEL_OS | INTEL_ARCH_BRANCHES_RETIRED);
-		wrmsr(MSR_P6_EVNTSEL1, ARCH_PERFMON_EVENTSEL_ENABLE |
-		      ARCH_PERFMON_EVENTSEL_OS | INTEL_ARCH_INSTRUCTIONS_RETIRED);
-		wrmsr(MSR_CORE_PERF_GLOBAL_CTRL, 0x3);
+	wrmsr(MSR_P6_EVNTSEL0, ARCH_PERFMON_EVENTSEL_ENABLE |
+	      ARCH_PERFMON_EVENTSEL_OS | INTEL_ARCH_BRANCHES_RETIRED);
+	wrmsr(MSR_P6_EVNTSEL1, ARCH_PERFMON_EVENTSEL_ENABLE |
+	      ARCH_PERFMON_EVENTSEL_OS | INTEL_ARCH_INSTRUCTIONS_RETIRED);
 
+	for (;;) {
 		run_and_measure_loop(MSR_IA32_PMC0);
 		GUEST_SYNC(0);
 	}
@@ -131,13 +128,12 @@ static void amd_guest_code(void)
 	check_msr(MSR_K7_PERFCTR0, 0xffff);
 	GUEST_SYNC(0);
 
-	for (;;) {
-		wrmsr(MSR_K7_EVNTSEL0, 0);
-		wrmsr(MSR_K7_EVNTSEL0, ARCH_PERFMON_EVENTSEL_ENABLE |
-		      ARCH_PERFMON_EVENTSEL_OS | AMD_ZEN_BRANCHES_RETIRED);
-		wrmsr(MSR_K7_EVNTSEL1, ARCH_PERFMON_EVENTSEL_ENABLE |
-		      ARCH_PERFMON_EVENTSEL_OS | AMD_ZEN_INSTRUCTIONS_RETIRED);
+	wrmsr(MSR_K7_EVNTSEL0, ARCH_PERFMON_EVENTSEL_ENABLE |
+	      ARCH_PERFMON_EVENTSEL_OS | AMD_ZEN_BRANCHES_RETIRED);
+	wrmsr(MSR_K7_EVNTSEL1, ARCH_PERFMON_EVENTSEL_ENABLE |
+	      ARCH_PERFMON_EVENTSEL_OS | AMD_ZEN_INSTRUCTIONS_RETIRED);
 
+	for (;;) {
 		run_and_measure_loop(MSR_K7_PERFCTR0);
 		GUEST_SYNC(0);
 	}
@@ -868,6 +864,7 @@ int main(int argc, char *argv[])
 
 	if (use_intel_pmu() &&
 	    supports_event_mem_inst_retired() &&
+	    kvm_cpu_property(X86_PROPERTY_PMU_VERSION) >= 2 &&
 	    kvm_cpu_property(X86_PROPERTY_PMU_NR_GP_COUNTERS) >= 3)
 		vcpu2 = vm_vcpu_add(vm, 2, intel_masked_events_guest_code);
 	else if (use_amd_pmu())
-- 
2.98.0.rc2.307.g244b56dba8-goog

