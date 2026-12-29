Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798571837;
	b=oWyQfmPxvtDU5ejh1nJJnga88ETXTtspnmYUCcvm24UYfHwWlSKkqTcDAu4jLXMaJBDe
	 tZO9dQGIDurdCshgeicqvi8BEY+R+Ii6PMrsyb9uYnis1+r4Ji1eOSXcJF5PxyJY1dVg1
	 RJhLycWBxxdEsI7WAk5nLaEHGS1GXJuSggFbaF3fLfdOjmGG12I0+223jfsUvrJzj9IbC
	 I8P8AhEhCBLOVDv2pTJlUThLnKZ8WLxASHU6cuFdZn+a11bBh9NXViHhLzPnD03WY/U00
	 hnSGtZ31TZ++97wl0QveymHksySxM3BVc0mD9yqNvj1sRO9NY9TTBR8Uym54lqIbwew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571837;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=uaHLEyVLRF3/pa5Qp7e1NnvrDy9f94qGE32mgxjL8WU=;
	b=J/UKYCvYfAPjDui2wx+8jCP1f70aJD4CLResex/5FWtIcHrpNYgXUlSbAHI8OT5jpKT5
	 wJ8lqV9hRCC4b5lHuk+WdKkIdw/fYyCjrzO2AopDmgm9KxMkTJhjUN4Qn1osXOFJDzZ9+
	 /2aU5jpV27BmkJQb2n1+fWiSYBcaGJAg+xj9bTjlnXlRSIZucmdKPq389tbcFcm+ujsEA
	 +JN/5VovlMcLgAULqaGeQoSsAOpHn4dbxRKgH6LCK1DwKex038gmXA9jKFctmb+7lj/Uv
	 6UHnRi8/pje4EfkVF+Agw2A3QMVn3LPwv7w9c7Bh4WHCpxVfkfGfE8J2NwFpkwuEZKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="oynXP/Cj";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93A85606C3B8;
	Tue, 29 Dec 2026 19:17:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oynXP/Cj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 216E51F000DD;
	Tue, 29 Dec 2026 19:17:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798571837;
	bh=uaHLEyVLRF3/pa5Qp7e1NnvrDy9f94qGE32mgxjL8WU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oynXP/Cj3XyxTuc3p0Y79CZStin1KXpabeeTCJ9vi5RUdm7rL5EhCY8phv0CLZs5c
	 2zUkW0VEHsgrgVkUOGJB/4UrVTolgGd8xq6sww9SdQTQcq28NIyZ+0oFKdJYR43de9
	 IDjzYUtpFi6NT9hjplM5R/OV6XZcVVf89eQuDnMDnoQR0mbDaZ7IrBvvb2DDHAAm67
	 xXHyi+ao1yDSIjVorHNffQ2ZoWlivnYTHj0Zk5Hr7bRk6s1x3DFzerehccDGWmGs71
	 sl+OSOSMSZMMVk+Z5Gu5zyUFjA6cETo6Vjc9605JwXucIc4AFC/aXPd+5UT8uxIKt8
	 cxhGEggytVVDA==
From: Yosry Ahmed <yosry@kernel.org>
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Jim Mattson <jmattson@google.com>,
	Zide Chen <zide.chen@intel.com>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>
Subject: [PATCH 27/28] KVM: selftests: Test adding host perf events while the vCPU is running
Date: Tue, 29 Dec 2026 19:16:43 +0000
Message-ID: <20261229191644.694646-28-yosry@kernel.org>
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

Extend the host perf events test to open enabled CPU-wide and per-task
hardware events from a helper thread on another CPU while the vCPU is
running with a mediated PMU.  In this case, perf has to kick the CPU out
of the guest to schedule the events in, instead of the events already
being there when the vCPU starts running.

Unify synchronous and asynchronous event opening so the mid-run case
runs the full guest_code() (spin, exit counting, and PMIs) and host
count/sampling verification once the helper opens the events.  Skip the
async subtest if fewer than two online CPUs are available.

Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 .../selftests/kvm/x86/pmu_host_events_test.c  | 131 ++++++++++++++++--
 1 file changed, 118 insertions(+), 13 deletions(-)

diff --git a/tools/testing/selftests/kvm/x86/pmu_host_events_test.c b/tools/testing/selftests/kvm/x86/pmu_host_events_test.c
index 84be40fb86815..0aa1a02d7fc16 100644
--- a/tools/testing/selftests/kvm/x86/pmu_host_events_test.c
+++ b/tools/testing/selftests/kvm/x86/pmu_host_events_test.c
@@ -27,6 +27,9 @@
  * READ_ONCE/WRITE_ONCE prevents compiler hoisting across wait loops.
  */
 static u32 guest_nr_pmis;
+static bool guest_wait_for_host_events;
+static bool guest_in_spin;
+static bool guest_stop_spin;
 
 /* Each iteration retires 1 instruction and takes >= 1 cycle. */
 static __always_inline void run_loop(u64 iters)
@@ -127,6 +130,24 @@ static void guest_test_counter(u32 pmc)
 	guest_test_pmis(pmc);
 }
 
+static void guest_spin_until_stopped(u32 pmc)
+{
+	u32 pmc_msr = guest_pmc_msr(pmc);
+	u64 iters = 0, insns;
+
+	wrmsr(pmc_msr, 0);
+	wrmsr(pmu_global_ctrl_msr(), BIT_ULL(pmc));
+	WRITE_ONCE(guest_in_spin, true);
+	while (!READ_ONCE(guest_stop_spin))
+		iters++;
+	wrmsr(pmu_global_ctrl_msr(), 0);
+
+	insns = rdmsr(pmc_msr);
+	__GUEST_ASSERT(insns >= iters,
+		       "Expected >= %lu instructions during spin, got %lu",
+		       iters, insns);
+}
+
 static void guest_code(void)
 {
 	wrmsr(pmu_global_ctrl_msr(), 0);
@@ -144,6 +165,9 @@ static void guest_code(void)
 	x2apic_write_reg(APIC_LVTPC, PMI_VECTOR);
 	sti();
 
+	if (READ_ONCE(guest_wait_for_host_events))
+		guest_spin_until_stopped(TEST_GP_PMC);
+
 	guest_test_counter(TEST_GP_PMC);
 	if (this_pmu_has(X86_PMU_FEATURE_INSNS_RETIRED_FIXED))
 		guest_test_counter(PMU_FIXED_PMC(TEST_FIXED_PMC));
@@ -165,9 +189,9 @@ static int __open_host_event(u64 config, pid_t pid, int cpu,
 	return kvm_perf_event_open(&attr, pid, cpu, -1, 0);
 }
 
-static int open_host_task_event(u64 config)
+static int open_host_task_event(u64 config, pid_t pid)
 {
-	return __open_host_event(config, 0, -1, true);
+	return __open_host_event(config, pid, -1, true);
 }
 
 static int open_host_cpu_event(u64 config, int cpu)
@@ -277,29 +301,109 @@ static unsigned long run_vcpu(struct kvm_vcpu *vcpu)
 	return 0;
 }
 
-static void test_host_events(int cpu)
+struct host_events {
+	struct kvm_vm *vm;
+	int vcpu_cpu;
+	pid_t vcpu_tid;
+	int task_fd;
+	int cpu_fd;
+	pthread_t thr;
+};
+
+static void __open_host_events(struct host_events *ev)
+{
+	ev->cpu_fd = open_host_cpu_event(PERF_COUNT_HW_CPU_CYCLES,
+					 ev->vcpu_cpu);
+	ev->task_fd = open_host_task_event(PERF_COUNT_HW_INSTRUCTIONS,
+					   ev->vcpu_tid);
+}
+
+static void *open_host_events_thread(void *arg)
+{
+	struct host_events *ev = arg;
+
+	while (!SYNC_FROM_GUEST_AND_READ(ev->vm, guest_in_spin))
+		cpu_relax();
+
+	__open_host_events(ev);
+	write_guest_global(ev->vm, guest_stop_spin, true);
+	return NULL;
+}
+
+static void open_host_events(struct host_events *ev, struct kvm_vm *vm,
+			     int vcpu_cpu, int setup_cpu)
 {
+	*ev = (struct host_events){
+		.vm = vm,
+		.vcpu_cpu = vcpu_cpu,
+		.vcpu_tid = kvm_gettid(),
+	};
+
+	if (setup_cpu < 0) {
+		__open_host_events(ev);
+	} else {
+		/*
+		 * Pin to setup_cpu before spawning the helper so it inherits
+		 * setup_cpu rather than vcpu_cpu (where it could preempt the
+		 * vCPU before migrating).
+		 */
+		pin_self_to_cpu(setup_cpu);
+		write_guest_global(vm, guest_wait_for_host_events, true);
+		kvm_pthread_create(&ev->thr, NULL, open_host_events_thread, ev);
+	}
+	pin_self_to_cpu(vcpu_cpu);
+}
+
+static void wait_host_events(struct host_events *ev)
+{
+	if (ev->thr) {
+		kvm_pthread_join(ev->thr, NULL);
+		ev->thr = 0;
+	}
+}
+
+static void __test_host_events(int vcpu_cpu, int setup_cpu)
+{
+	struct host_events ev;
 	struct kvm_vcpu *vcpu;
 	struct kvm_vm *vm;
-	int cpu_fd, task_fd;
+	cpu_set_t orig_mask;
 	unsigned long cmd;
 
-	pin_self_to_cpu(cpu);
-	task_fd = open_host_task_event(PERF_COUNT_HW_INSTRUCTIONS);
-	cpu_fd = open_host_cpu_event(PERF_COUNT_HW_CPU_CYCLES, cpu);
-
+	kvm_sched_getaffinity(0, sizeof(orig_mask), &orig_mask);
 	vm = vm_create_with_one_vcpu(&vcpu, guest_code);
 	vm_install_exception_handler(vm, PMI_VECTOR, guest_pmi_handler);
 
+	open_host_events(&ev, vm, vcpu_cpu, setup_cpu);
+
 	do {
 		cmd = run_vcpu(vcpu);
-		host_verify_counts(task_fd, cpu_fd);
-		host_verify_sampling(cpu);
+		wait_host_events(&ev);
+		host_verify_counts(ev.task_fd, ev.cpu_fd);
+		host_verify_sampling(vcpu_cpu);
 	} while (cmd != UCALL_DONE);
 
 	kvm_vm_free(vm);
-	kvm_close(task_fd);
-	kvm_close(cpu_fd);
+	kvm_close(ev.task_fd);
+	kvm_close(ev.cpu_fd);
+	kvm_sched_setaffinity(0, sizeof(orig_mask), &orig_mask);
+}
+
+static void test_host_events(void)
+{
+	__test_host_events(sched_getcpu(), -1);
+}
+
+static void test_host_events_async(void)
+{
+	int cpus[2];
+
+	if (kvm_pick_random_cpus(cpus, 2) < 2) {
+		pr_info("Skipping %s: < 2 online CPUs\n", __func__);
+		return;
+	}
+
+	__test_host_events(cpus[0], cpus[1]);
 }
 
 int main(int argc, char *argv[])
@@ -311,7 +415,8 @@ int main(int argc, char *argv[])
 	TEST_REQUIRE(kvm_pmu_has_insns_retired());
 	TEST_REQUIRE(host_can_open_perf_event(sched_getcpu()));
 
-	test_host_events(sched_getcpu());
+	test_host_events();
+	test_host_events_async();
 
 	return 0;
 }
-- 
2.98.0.rc2.307.g244b56dba8-goog

