Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798571833;
	b=KrWfHU/Yc4vnMc4jjRam1bbu2BBQ+VO5TPyWaftGpxasGFQLvVp0pxUgXdYoEsecHrKe
	 3bBBRhY7LTHDzPZsznLXBbggJ5vcNrhrcnkA3gK4W52kOkEZ+TT6y4elVfRbWmUF0vvpg
	 EdRPs2cv3RbcVjb4Jd9kVuy0C0d93bTDhIcqVo1V4FmueECU/Fjw7+/m+OoX03KTeDUOM
	 AcQsctRBqfZulerqXFLtEQAaDh2CC7hHFY+OkR+aA39Pu/Dy77s2BCUiv0iYLB/WUeMoo
	 XIuue3F9hvGxrV9yVqqZkhnReRXXJVAG3M+ph2doNj9ONeS+X7INinTscQ2lZjkJY9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571833;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=FJsr70EWMx6MlaGhV/3QaKAlAOTZk+5fu7EW+LM18M4=;
	b=HRPAIfgz59GNSP/rYo2VOJjIr62xFazWd544gkoYyUzAuumgpvAIU9QYVeKajgqm3BOr
	 y5bhVEj5cpRRH8tbdRWNGrLmZ/HZEjJHhS0K1iScymzjGWOo8uOzGY0ZQPtYTO1g15bfB
	 GcQIW0kzA42yyP79DYWMNn0m7/fZow90lwNCa5Vjm6PfeGiNtc71ul3Rk9amwV3LgyELy
	 JC4lLsa+KwyKROW3fm5EiYUlqBqja3K9FmJ9WsHyWTYoXcWH3Yf0IDV4WUZSjMQ/ong7d
	 UNpfR/2SnWPAq0NwqoQMog3O3bKyEoS0oaLwjjVUriwS2JDLRT4OL7gq3GY1X79uMNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LLvJn0es;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3496B607F6F4;
	Tue, 29 Dec 2026 19:17:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LLvJn0es
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A90F01F000D9;
	Tue, 29 Dec 2026 19:17:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798571833;
	bh=FJsr70EWMx6MlaGhV/3QaKAlAOTZk+5fu7EW+LM18M4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LLvJn0esJMGtcReo+U6afd8EW6VRF8JTHLvb6o7kY43FqbWMEbsLFC94nBdLYUUhC
	 oajrJFsSikcupejDvxCPe/Mg2Bo4k0C3Jqdb6Z46DzqsJtG0qwQuDH05DTqcYo9YlL
	 eaQZJPJCGNUjToc5q2JTE8eSNK9fbsVEThZ7O9sghJS4xyX42Xn9/MB605/7cg3COA
	 iiikkJyD7YWtC9uoYOF0YytnjkdLEQT1WIS/uC4BErwCwf2wAbH2KJKSTenrohpCrt
	 0izgz4kmmIV1sBGNu3ZkSaw5NOF8j7R5J0PvjuHdbJ4so8KFW53Qz5+WMh6h+bRcDh
	 mCcHtn+UcddzQ==
From: Yosry Ahmed <yosry@kernel.org>
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Jim Mattson <jmattson@google.com>,
	Zide Chen <zide.chen@intel.com>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>
Subject: [PATCH 18/28] KVM: selftests: Test vCPU migration across CPUs in pmu_exits_test
Date: Tue, 29 Dec 2026 19:16:34 +0000
Message-ID: <20261229191644.694646-19-yosry@kernel.org>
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

Extend pmu_exits_test to verify that vCPU migration across physical CPUs
preserves live guest PMU state across PIO exits, for both mediated and
legacy vPMUs.

Pin the vCPU to alternating CPUs on every PIO exit while guest counters
are actively counting instructions and branches retired, and verify that
the guest's counts remain accurate across migrations.  Skip the migration
subtest if fewer than two online CPUs are available.

Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 .../selftests/kvm/x86/pmu_exits_test.c        | 32 ++++++++++++++++++-
 1 file changed, 31 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/kvm/x86/pmu_exits_test.c b/tools/testing/selftests/kvm/x86/pmu_exits_test.c
index fb3e52ce3a3fa..cdbd192534f75 100644
--- a/tools/testing/selftests/kvm/x86/pmu_exits_test.c
+++ b/tools/testing/selftests/kvm/x86/pmu_exits_test.c
@@ -2,6 +2,9 @@
 /*
  * Copyright (C) 2026, Google LLC.
  */
+#include <sched.h>
+
+#include "kvm_syscalls.h"
 #include "kvm_util.h"
 #include "pmu.h"
 #include "processor.h"
@@ -203,7 +206,7 @@ static void guest_code(u8 nr_host_gp_counters)
 	GUEST_DONE();
 }
 
-static void test_pmu_exits(u8 nr_guest_gp_counters)
+static void __test_pmu_exits(u8 nr_guest_gp_counters, const int *cpus)
 {
 	u8 nr_host_gp_counters = kvm_pmu_nr_gp_counters();
 	unsigned int nr_pio_exits = 0;
@@ -215,12 +218,17 @@ static void test_pmu_exits(u8 nr_guest_gp_counters)
 	vcpu_set_pmu_nr_gp_counters(vcpu, nr_guest_gp_counters);
 	vcpu_args_set(vcpu, 1, nr_host_gp_counters);
 
+	if (cpus)
+		pin_self_to_cpu(cpus[0]);
+
 	for (;;) {
 		vcpu_run(vcpu);
 		TEST_ASSERT_KVM_EXIT_REASON(vcpu, KVM_EXIT_IO);
 
 		if (vcpu->run->io.port == TEST_PIO_PORT) {
 			nr_pio_exits++;
+			if (cpus)
+				pin_self_to_cpu(cpus[nr_pio_exits & 1]);
 			continue;
 		}
 
@@ -240,6 +248,26 @@ static void test_pmu_exits(u8 nr_guest_gp_counters)
 	kvm_vm_free(vm);
 }
 
+static void test_pmu_exits(u8 nr_guest_gp_counters)
+{
+	__test_pmu_exits(nr_guest_gp_counters, NULL);
+}
+
+static void test_pmu_exits_migration(u8 nr_guest_gp_counters)
+{
+	cpu_set_t orig_mask;
+	int cpus[2];
+
+	if (kvm_pick_random_cpus(cpus, 2) < 2) {
+		pr_info("Skipping %s: < 2 online CPUs\n", __func__);
+		return;
+	}
+
+	kvm_sched_getaffinity(0, sizeof(orig_mask), &orig_mask);
+	__test_pmu_exits(nr_guest_gp_counters, cpus);
+	kvm_sched_setaffinity(0, sizeof(orig_mask), &orig_mask);
+}
+
 int main(int argc, char *argv[])
 {
 	u8 nr_host_gp_counters;
@@ -260,5 +288,7 @@ int main(int argc, char *argv[])
 	if (nr_host_gp_counters > MIN_GP_COUNTERS)
 		test_pmu_exits(MIN_GP_COUNTERS);
 
+	test_pmu_exits_migration(nr_host_gp_counters);
+
 	return 0;
 }
-- 
2.98.0.rc2.307.g244b56dba8-goog

