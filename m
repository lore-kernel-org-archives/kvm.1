Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798571838;
	b=VXc92A/3H67neS1BOl8AVwB6BHXNmN4WqeL0Fai0mmB+gBGeqVLvQ9jBHd2v06Pe6jBl
	 pKkjGahRlj0cq5YAUK38+5V7/UJ1Mr7vN27ffQjqpw+C42UYU06/8NdFcT7lZRn1wcGmQ
	 zBP4S9LjLN/7dU3Rb/GXUF5mCeZ8YnjGyMK140ke08Z3LLUbw4WEhtC0Mzmh+1By9zxYA
	 cAllkks+PgXGN1/nJ/NaAoY+oTBbZ2M+SFWfpZPvAdP3hVXMA/v8vGfSIBdr4v3xrijpT
	 yB/8t6S+5221KOy1kSOCg5wa9HQog8xB3NweEjiqYSjFdwpi6pjy+MPi6Nt9DKv2dZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571838;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=sGOerXn+cwn2OXppuCMjEzydthFpX8MQ7Cd+oXBKleM=;
	b=Xfluqtt2DJNtyfEaSWmLalPJkPYSM+Apmm/Hby5Gbph9NF6wiJ1SXu9r+htKXFMxQ0X3
	 o+EeuSs+PAwpLqv6vqVbjoRxQn14v0bMjY+i22xj2NUYcPZVXFSnNrikqRE8f+bjXrI/x
	 rF3hGyRcA7se9BtJWJk174GY6TP8ut3uN2IZkpWo6jwe/Q0AaJwGV43SWvKsy7D3LgZsp
	 YEcWmhaDbQ9KsR3tAkvn2uZa4977r2DXfPVeFRWL7tivvCc4Zs3kc1L8Dk7Ftssi9HHuA
	 ydgZ4gw6SZH9YftEXVNfBF6HPh5r0TJzJyWBYieys3PBuQ8Rxhw+U/RY0VICfqpjQjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gg40t4e4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43322606CE9C;
	Tue, 29 Dec 2026 19:17:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gg40t4e4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99AFA1F00AC4;
	Tue, 29 Dec 2026 19:17:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798571838;
	bh=sGOerXn+cwn2OXppuCMjEzydthFpX8MQ7Cd+oXBKleM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gg40t4e4EY/Lesar5h3vk/hZgMRwUNdAGUGy+WQJQFqIHHYDUb8CTJf/wYg7Fsp0z
	 tKXWOWWxSqHm/0qi6k3POH4yegDwCgdSuRjIucgdITbfnFzrm3J5X8iHKLrs6M4ZD0
	 gL/ECPBU2naSZY/gr3aKWLZcditLynS//JcHv0VRsXxfM9jTrx7jhrRvpyloCgXZWn
	 ZIOqEIpdHAxUjxIUFQlw6bNZlNM2mlOpAjGC21HthClKpgMQK6E4A2amC2DCH1T1dN
	 AqIOOqtQ2tjf52hkYWxXVtcMyJ0j+t2hmt5g2nK9X4cBQ9w7uzkOEhppH62Lt5jwf+
	 Umt+GTImqd0Bg==
From: Yosry Ahmed <yosry@kernel.org>
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Jim Mattson <jmattson@google.com>,
	Zide Chen <zide.chen@intel.com>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>
Subject: [PATCH 28/28] KVM: selftests: Verify guest PMCs aren't leaked to userspace on VM-Exit
Date: Tue, 29 Dec 2026 19:16:44 +0000
Message-ID: <20261229191644.694646-29-yosry@kernel.org>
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

Extend pmu_host_events_test to verify that guest counters aren't leaked
to host userspace via RDPMC after VM-Exit.

If perf allows a task to use RDPMC, the task can read all counters, not
just the ones used by its events.  Perf clears stale counters to avoid
leaking them, but it only knows about counters used by host events, so
KVM has to clear the guest's counters.  Open a disabled perf event and
mmap it to enable userspace RDPMC without scheduling a host counter,
fill all of the guest's GP and fixed counters with a non-zero poison
value, and verify that userspace reads zeros from every counter after
VM-Exit.

Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 .../selftests/kvm/x86/pmu_host_events_test.c  | 80 +++++++++++++++++++
 1 file changed, 80 insertions(+)

diff --git a/tools/testing/selftests/kvm/x86/pmu_host_events_test.c b/tools/testing/selftests/kvm/x86/pmu_host_events_test.c
index 0aa1a02d7fc16..4bb24d51555b7 100644
--- a/tools/testing/selftests/kvm/x86/pmu_host_events_test.c
+++ b/tools/testing/selftests/kvm/x86/pmu_host_events_test.c
@@ -7,6 +7,7 @@
 #include <sys/ioctl.h>
 #include <sys/mman.h>
 #include <unistd.h>
+#include <x86intrin.h>
 
 #include "apic.h"
 #include "kvm_syscalls.h"
@@ -406,6 +407,84 @@ static void test_host_events_async(void)
 	__test_host_events(cpus[0], cpus[1]);
 }
 
+/*
+ * Bit 31 is clear so legacy 32-bit PERFCTR writes do not sign-extend when
+ * poisoning guest counters.
+ */
+#define PMC_POISON_VAL		0x12345678ul
+
+static void guest_poison_pmcs_code(void)
+{
+	u8 nr_fixed_counters = this_cpu_property(X86_PROPERTY_PMU_NR_FIXED_COUNTERS);
+	u8 nr_gp_counters = this_pmu_nr_gp_counters();
+	u8 i;
+
+	/*
+	 * KVM must zero non-zero guest counters when putting the guest PMU,
+	 * even if they're disabled.
+	 */
+	wrmsr(pmu_global_ctrl_msr(), 0);
+	for (i = 0; i < nr_gp_counters; i++)
+		wrmsr(guest_pmc_msr(i), PMC_POISON_VAL);
+	for (i = 0; i < nr_fixed_counters; i++)
+		wrmsr(guest_pmc_msr(PMU_FIXED_PMC(i)), PMC_POISON_VAL);
+
+	GUEST_DONE();
+}
+
+/*
+ * Verify that guest PMC values are scrubbed after VM-Exit so host userspace
+ * cannot read them via RDPMC.  Assumes no other host-wide perf user is active
+ * on this CPU.
+ */
+static void test_guest_pmc_scrub_on_exit(void)
+{
+	u8 nr_fixed_counters = kvm_cpu_property(X86_PROPERTY_PMU_NR_FIXED_COUNTERS);
+	u8 nr_gp_counters = kvm_pmu_nr_gp_counters();
+	struct perf_event_attr attr = {
+		.type = PERF_TYPE_HARDWARE,
+		.size = sizeof(attr),
+		.config = PERF_COUNT_HW_CPU_CYCLES,
+		.disabled = 1,
+		.exclude_guest = 1,
+		.exclude_kernel = 1,
+	};
+	struct perf_event_mmap_page *pc;
+	struct kvm_vcpu *vcpu;
+	struct kvm_vm *vm;
+	cpu_set_t orig_mask;
+	int task_fd;
+	u8 i;
+
+	kvm_sched_getaffinity(0, sizeof(orig_mask), &orig_mask);
+	pin_self_to_cpu(sched_getcpu());
+
+	/*
+	 * Open disabled so mmap() enables userspace RDPMC without scheduling a
+	 * host counter, leaving every hardware PMC expected to read back zero.
+	 */
+	task_fd = kvm_perf_event_open(&attr, 0, -1, -1, 0);
+	pc = kvm_mmap(PAGE_SIZE, PROT_READ, MAP_SHARED, task_fd);
+	if (!pc->cap_user_rdpmc) {
+		pr_info("Skipping %s: user RDPMC not supported\n", __func__);
+		goto out;
+	}
+
+	vm = vm_create_with_one_vcpu(&vcpu, guest_poison_pmcs_code);
+	TEST_ASSERT_EQ(run_vcpu(vcpu), UCALL_DONE);
+
+	for (i = 0; i < nr_gp_counters; i++)
+		TEST_ASSERT_EQ(_rdpmc(i), 0);
+	for (i = 0; i < nr_fixed_counters; i++)
+		TEST_ASSERT_EQ(_rdpmc(INTEL_RDPMC_FIXED | i), 0);
+
+	kvm_vm_free(vm);
+out:
+	kvm_munmap(pc, PAGE_SIZE);
+	kvm_close(task_fd);
+	kvm_sched_setaffinity(0, sizeof(orig_mask), &orig_mask);
+}
+
 int main(int argc, char *argv[])
 {
 	TEST_REQUIRE(kvm_is_pmu_enabled());
@@ -417,6 +496,7 @@ int main(int argc, char *argv[])
 
 	test_host_events();
 	test_host_events_async();
+	test_guest_pmc_scrub_on_exit();
 
 	return 0;
 }
-- 
2.98.0.rc2.307.g244b56dba8-goog

