Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798571831;
	b=iz1ssqsR4pOCsr1EC1VGZnllOc+zc11Bv+5vGpySmyJUE2FqXzH/D0Wu3EjfPlJcCZkt
	 BJ/bkLIIPcFqb6gO8+/xxgO5yQHLc+5FZ2Ed6CAKYItVPEj1dm694HJwts1BSTOlxd0BA
	 mmLJr+kUlph2NoxLnrbIGwPOilRuUY8TOwA6JIVRUZR0APJTHCSV68r4rqgoVDNcwAg0S
	 O+H35pWusAFiR9yU6gITMEr+IDqOG+b5lq5q+SW4XUxyobQcM8XOxt4zuZfNMJM9zknvJ
	 lFX56hopDevaCXRZknbtOZ3kk+/FxtZ8KYVHNgfEVcXMz4ctzo8hU3yhVzGr4NVOCHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571831;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=16lLG0PQ8nBrGFwTQ3qUTpPbxZo/EZ5TWvlwDQroa/0=;
	b=tLUGAFXpvLnd3b8g/+4lma5d/ezSWVyKS8ZCdxlZobQqEg52Y2gNta+vpq9IkcyvfRJK
	 ob2SFlkVzSlf0690Vu4Qtq61JlvynUmtUDeJmfAyOzqOP3g+NtzeAjppVcvkYVj9JGEq0
	 4DjSyy9njJFiWFwzlr6zS1q24+Im9UdDhv4k4ozwn5OjppZiBLZHboXoyfuw9PWvtO+oz
	 bHct5aIv7sEyLs9W7pU+ittxQkRXCvhQTyOTK5P5Awxhju0UC6wj8jAVQgogD50c8iAO/
	 lMh6DIwcQ/CIdDnXa3VM1egPXdmzVIj3lN8+PuE07F9qp1Niynk5Dwz5aMCDmIIPgLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nhES5TJl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E7EC60A6F62;
	Tue, 29 Dec 2026 19:17:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nhES5TJl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFDFB1F000E4;
	Tue, 29 Dec 2026 19:17:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798571831;
	bh=16lLG0PQ8nBrGFwTQ3qUTpPbxZo/EZ5TWvlwDQroa/0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nhES5TJlYUny7ZjobgNlwI+FPfn7ILGn7M9pi//l0odo2hESP5FF9C8H6sE74F+zA
	 +OmgdLU9RwWFK9I1F4RwDzu1hxegqJCHOuZZe4rqHvWaxjKcTolDIk5yyjtYo2e140
	 SNVU/eRIst+Hb2pWlWcS1JCBxDxaTxzWA+Jm5Hq197e39ecELzj+JYsjU597dT57R5
	 lr19SLqjvgjjQJl2EKESnd0NeAzmq1h4NnqkBmsCF97cYGkEBHKmQy/lYeordyrtQV
	 1Klq7fDJezHCvTL9ohCr7bGdjqLyIhMd3ERkPwxF2RpPcZaIbEEKLSVL5r0VuiDNlW
	 y4agcjV/rVm2A==
From: Yosry Ahmed <yosry@kernel.org>
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Jim Mattson <jmattson@google.com>,
	Zide Chen <zide.chen@intel.com>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>
Subject: [PATCH 14/28] KVM: selftests: Verify user-only PMCs don't count at CPL0 across VM-Exits
Date: Tue, 29 Dec 2026 19:16:30 +0000
Message-ID: <20261229191644.694646-15-yosry@kernel.org>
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

Rerun the PMU exits test with counters that only count user
instructions, and verify that they stay at zero, as the guest only runs
at CPL0.  KVM has to check the guest's CPL when counting the
instructions it emulates, instead of relying on hardware to do so.

Expect exactly zero even on CPUs that may overcount, and on AMD CPUs,
which count VMRUN at the guest's CPL.

Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 .../selftests/kvm/x86/pmu_exits_test.c        | 48 +++++++++++++++----
 1 file changed, 40 insertions(+), 8 deletions(-)

diff --git a/tools/testing/selftests/kvm/x86/pmu_exits_test.c b/tools/testing/selftests/kvm/x86/pmu_exits_test.c
index f183e556f66ca..08f68638691a4 100644
--- a/tools/testing/selftests/kvm/x86/pmu_exits_test.c
+++ b/tools/testing/selftests/kvm/x86/pmu_exits_test.c
@@ -17,6 +17,13 @@
 #define BRANCHES_GP_PMC		1
 #define MIN_GP_COUNTERS		2
 
+enum pmu_count_mode {
+	COUNT_KERNEL,
+	COUNT_USER,
+};
+
+static enum pmu_count_mode count_mode;
+
 /*
  * Run NUM_LOOPS iterations of @_insn, enabling and disabling the counters via
  * the global control MSR.  Zero EAX and ECX before @_insn so CPUID always
@@ -83,6 +90,14 @@ do {										\
 	__expected_insns = GUEST_MEASURE_LOOP(_insn, _mask);			\
 	__counted_branches = rdmsr(__branches_msr);				\
 										\
+	if (count_mode == COUNT_USER) {						\
+		GUEST_ASSERT_EQ(__counted_branches, 0);				\
+		GUEST_ASSERT_EQ(rdmsr(__insns_msr), 0);				\
+		if (this_pmu_has(X86_PMU_FEATURE_INSNS_RETIRED_FIXED))		\
+			GUEST_ASSERT_EQ(rdmsr(MSR_CORE_PERF_FIXED_CTR0), 0);	\
+		break;								\
+	}									\
+										\
 	if (pmu_info.counts_vmentry_in_guest ||					\
 	    this_pmu_has_errata(BRANCHES_RETIRED_OVERCOUNT))			\
 		__GUEST_ASSERT(__counted_branches >= NUM_LOOPS,			\
@@ -112,25 +127,37 @@ do {										\
 } while (0)
 
 /*
- * Verify that instructions retired are counted accurately when the measured
- * loop repeatedly exits to KVM or to userspace, i.e. that KVM correctly merges
- * its emulated instructions retired with the hardware count.
+ * Verify that instructions and branches retired are counted accurately when the
+ * measured loop repeatedly exits to KVM or to userspace (COUNT_KERNEL), and
+ * that CPL0 execution and KVM emulation do not bleed into user-only counters
+ * (COUNT_USER).
  */
-static void guest_code(void)
+static void guest_run_pmu_exit_tests(enum pmu_count_mode mode)
 {
 	u64 mask = BIT_ULL(INSNS_GP_PMC) | BIT_ULL(BRANCHES_GP_PMC);
+	u64 gp_cpl, fixed_cpl;
+
+	count_mode = mode;
+
+	if (count_mode == COUNT_KERNEL) {
+		gp_cpl = ARCH_PERFMON_EVENTSEL_OS;
+		fixed_cpl = FIXED_PMC_KERNEL;
+	} else {
+		gp_cpl = ARCH_PERFMON_EVENTSEL_USR;
+		fixed_cpl = FIXED_PMC_USER;
+	}
 
 	wrmsr(pmu_global_ctrl_msr(), 0);
 	wrmsr(guest_eventsel_msr(INSNS_GP_PMC),
-	      ARCH_PERFMON_EVENTSEL_ENABLE | ARCH_PERFMON_EVENTSEL_OS |
+	      ARCH_PERFMON_EVENTSEL_ENABLE | gp_cpl |
 	      pmu_info.INSTRUCTIONS_RETIRED);
 	wrmsr(guest_eventsel_msr(BRANCHES_GP_PMC),
-	      ARCH_PERFMON_EVENTSEL_ENABLE | ARCH_PERFMON_EVENTSEL_OS |
+	      ARCH_PERFMON_EVENTSEL_ENABLE | gp_cpl |
 	      pmu_info.BRANCHES_RETIRED);
 
 	if (this_pmu_has(X86_PMU_FEATURE_INSNS_RETIRED_FIXED)) {
 		wrmsr(MSR_CORE_PERF_FIXED_CTR_CTRL,
-		      FIXED_PMC_CTRL(0, FIXED_PMC_KERNEL));
+		      FIXED_PMC_CTRL(0, fixed_cpl));
 		mask |= FIXED_PMC_GLOBAL_CTRL_ENABLE(0);
 	}
 
@@ -146,7 +173,12 @@ static void guest_code(void)
 	/* PIO instruction exiting all the way to userspace. */
 	GUEST_TEST_PMU_EXITS(mask, "OUT",
 			     "outb %%al, $" __stringify(TEST_PIO_PORT));
+}
 
+static void guest_code(void)
+{
+	guest_run_pmu_exit_tests(COUNT_KERNEL);
+	guest_run_pmu_exit_tests(COUNT_USER);
 	GUEST_DONE();
 }
 
@@ -186,7 +218,7 @@ int main(int argc, char *argv[])
 	}
 
 done:
-	TEST_ASSERT_EQ(nr_pio_exits, NUM_LOOPS);
+	TEST_ASSERT_EQ(nr_pio_exits, 2 * NUM_LOOPS);
 	kvm_vm_free(vm);
 	return 0;
 }
-- 
2.98.0.rc2.307.g244b56dba8-goog

