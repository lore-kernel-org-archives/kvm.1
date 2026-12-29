Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798571837;
	b=bGBw+W3s3i2GDgl+QyFbfM94HPv1Bg0jaxxlsCZvmuGQkvzZt4uGFtILnumK1LeT3avG
	 lrO5PZPsBB+lw/aOldRjP1t+YtyDYZF/e9aZqoPY7YMW+KYWWePC+frvYW+z+WSEmLz9a
	 jQiMX6rguSj+gt6M2+xGv3+RnrP1Ij12DURLSnbsHTSAKRHlowJ7n459tOwkxxcosd0Mt
	 zRizIf9zQIDd9WCoNd5UYi0mr/4imQF/LHqNiyKej/lz6M0ii0ixFKSAxb6m1NTrcEb/R
	 9ZFzpwM3H94rAHvaC4YjS7yJeIC82XtToaofJBb0SGoTSuw88SkpgAqflRYPal+tK9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571837;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=lPnQI9/i4CgvPoNTTyrGJ6XgeqhasVLD88iqzDp4q0w=;
	b=O8NQu6XAlKH28R+EkMNvJONoQoyZqQqX6IzfXw0DoHuBlvNFhin84p4wlxx9u74ve0a/
	 O43+36pIcMQdDwnDKRkE7fN0UhbVw//85NCCrgXU1bRiUu5g5h+rjnKiPtm+ETN3RH/IM
	 bPoL1wnL9PFzLyQrmBqkg++zHtCjoMjaGTt+6i39noi9HTTcp8hgV09zxMbjJ/oqXDXfU
	 kNq0hhwaWADyxkgRRqfuwrTBKV5Jk3HDoY1xr7Y263gOFL2ghQNHju4po9VH4sJ21NpvA
	 v+D1VR4jHgW79OcjMsM5Lk+dV3TsynbCb5rWIUpTSCikeVPWJeNZawqcKIZ3ysC+FTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DNtoiLux;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60506606C3AA;
	Tue, 29 Dec 2026 19:17:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DNtoiLux
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D13C1F00936;
	Tue, 29 Dec 2026 19:17:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798571837;
	bh=lPnQI9/i4CgvPoNTTyrGJ6XgeqhasVLD88iqzDp4q0w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DNtoiLux+zGjgzwtsE8mDwHwPzZqia4b/vBIv9AceOETowo0sDGVg/tKI+fg5ueJk
	 R592LjNCIZUj3WPWX0oRgpu1TkvENvf52K2pgPbijVZqO29nZJLByCA6m8HGr5NpVq
	 mRLx96p4GvVqPWCV/GCf9trdA5FzrRpUi/7gN4wDn+OR4ywbgtel+QzYyNbgnE+yUw
	 87fK/zkAdnCl3KVL6Z143/KRgbsdNLj9BzTlb/M3IOCgQTSAHTVGve5cBxJKV3h1Hm
	 wZhl2JC3RrqPOR00rXHm/Jun57dYVBgLuIlD34IKcycUXIA0fOjwQJnZAi0EC2X4Lb
	 znQ4/QwTd0ohA==
From: Yosry Ahmed <yosry@kernel.org>
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Jim Mattson <jmattson@google.com>,
	Zide Chen <zide.chen@intel.com>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>
Subject: [PATCH 26/28] KVM: selftests: Add a test for host perf events with a mediated vPMU
Date: Tue, 29 Dec 2026 19:16:42 +0000
Message-ID: <20261229191644.694646-27-yosry@kernel.org>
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

Add a test to verify that host perf events and a mediated vPMU don't
corrupt each other.  The guest owns the PMU while it's running, so host
events (which must exclude the guest) are scheduled out before entering
the guest, and scheduled back in after VM-Exit.

Verify that the guest's counters and PMIs work with per-task and
CPU-wide host events across exits to KVM to deliver PMIs and exits to
userspace, and that the guest counter stays within an expected upper
bound rather than being clobbered by host state.  For the host, verify
that both per-task instructions and CPU-wide cycles accurately count
host execution on every exit and after guest PMIs without being
clobbered by guest state, and that sampling works after the guest used
PMIs, i.e. that the host's LVTPC is restored.

Add __kvm_perf_event_open(), kvm_perf_event_open(), and kvm_read()
syscall wrappers to kvm_syscalls.h, and add host_can_open_perf_event()
to x86 PMU library code so upcoming PMU tests can share them.

Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 .../selftests/kvm/include/kvm_syscalls.h      |  26 ++
 tools/testing/selftests/kvm/include/x86/pmu.h |   1 +
 tools/testing/selftests/kvm/lib/x86/pmu.c     |  21 ++
 .../selftests/kvm/x86/pmu_host_events_test.c  | 317 ++++++++++++++++++
 5 files changed, 366 insertions(+)
 create mode 100644 tools/testing/selftests/kvm/x86/pmu_host_events_test.c

diff --git a/tools/testing/selftests/kvm/Makefile.kvm b/tools/testing/selftests/kvm/Makefile.kvm
index c4cc7be6c1f50..0266a2ab82c45 100644
--- a/tools/testing/selftests/kvm/Makefile.kvm
+++ b/tools/testing/selftests/kvm/Makefile.kvm
@@ -121,6 +121,7 @@ TEST_GEN_PROGS_x86 += x86/pic_lvt0_extint_test
 TEST_GEN_PROGS_x86 += x86/platform_info_test
 TEST_GEN_PROGS_x86 += x86/pmu_event_filter_test
 TEST_GEN_PROGS_x86 += x86/pmu_exits_test
+TEST_GEN_PROGS_x86 += x86/pmu_host_events_test
 TEST_GEN_PROGS_x86 += x86/pmu_pmi_test
 TEST_GEN_PROGS_x86 += x86/pmu_state_test
 TEST_GEN_PROGS_x86 += x86/private_mem_conversions_test
diff --git a/tools/testing/selftests/kvm/include/kvm_syscalls.h b/tools/testing/selftests/kvm/include/kvm_syscalls.h
index dc7461894aef0..442b59593e7f1 100644
--- a/tools/testing/selftests/kvm/include/kvm_syscalls.h
+++ b/tools/testing/selftests/kvm/include/kvm_syscalls.h
@@ -90,6 +90,32 @@ static inline pid_t kvm_gettid(void)
 	return syscall(__NR_gettid);
 }
 
+struct perf_event_attr;
+
+static inline int __kvm_perf_event_open(struct perf_event_attr *attr, pid_t pid,
+					int cpu, int group_fd,
+					unsigned long flags)
+{
+	return syscall(__NR_perf_event_open, attr, pid, cpu, group_fd, flags);
+}
+
+static inline int kvm_perf_event_open(struct perf_event_attr *attr, pid_t pid,
+				      int cpu, int group_fd,
+				      unsigned long flags)
+{
+	int fd = __kvm_perf_event_open(attr, pid, cpu, group_fd, flags);
+
+	TEST_ASSERT(fd >= 0, __KVM_SYSCALL_ERROR("perf_event_open()", fd));
+	return fd;
+}
+
+static inline void kvm_read(int fd, void *buf, size_t count)
+{
+	ssize_t r = read(fd, buf, count);
+
+	TEST_ASSERT(r == (ssize_t)count, __KVM_SYSCALL_ERROR("read()", (int)r));
+}
+
 __KVM_SYSCALL_DEFINE(munmap, 2, void *, mem, size_t, size);
 __KVM_SYSCALL_DEFINE(close, 1, int, fd);
 __KVM_SYSCALL_DEFINE(fallocate, 4, int, fd, int, mode, loff_t, offset, loff_t, len);
diff --git a/tools/testing/selftests/kvm/include/x86/pmu.h b/tools/testing/selftests/kvm/include/x86/pmu.h
index d3a9ffc5925ec..78df56f82104f 100644
--- a/tools/testing/selftests/kvm/include/x86/pmu.h
+++ b/tools/testing/selftests/kvm/include/x86/pmu.h
@@ -154,6 +154,7 @@ extern const struct x86_pmu_info amd_pmu_info;
 extern const struct x86_pmu_info intel_pmu_info;
 
 void kvm_init_pmu(void);
+bool host_can_open_perf_event(int cpu);
 
 static inline bool this_pmu_has_errata(enum pmu_errata errata)
 {
diff --git a/tools/testing/selftests/kvm/lib/x86/pmu.c b/tools/testing/selftests/kvm/lib/x86/pmu.c
index 3cec7550978aa..e6b2a4dbda98f 100644
--- a/tools/testing/selftests/kvm/lib/x86/pmu.c
+++ b/tools/testing/selftests/kvm/lib/x86/pmu.c
@@ -3,6 +3,9 @@
  * Copyright (C) 2023, Tencent, Inc.
  */
 
+#include <linux/perf_event.h>
+
+#include "kvm_syscalls.h"
 #include "kvm_util.h"
 #include "processor.h"
 #include "pmu.h"
@@ -20,3 +23,21 @@ void kvm_init_pmu(void)
 	if (pmu_info.init)
 		pmu_info.init();
 }
+
+bool host_can_open_perf_event(int cpu)
+{
+	struct perf_event_attr attr = {
+		.type = PERF_TYPE_HARDWARE,
+		.size = sizeof(attr),
+		.config = PERF_COUNT_HW_CPU_CYCLES,
+		.disabled = 1,
+		.exclude_guest = 1,
+	};
+	int fd = __kvm_perf_event_open(&attr, -1, cpu, -1, 0);
+
+	if (fd < 0)
+		return false;
+
+	kvm_close(fd);
+	return true;
+}
diff --git a/tools/testing/selftests/kvm/x86/pmu_host_events_test.c b/tools/testing/selftests/kvm/x86/pmu_host_events_test.c
new file mode 100644
index 0000000000000..84be40fb86815
--- /dev/null
+++ b/tools/testing/selftests/kvm/x86/pmu_host_events_test.c
@@ -0,0 +1,317 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (C) 2026, Google LLC.
+ */
+#include <linux/perf_event.h>
+#include <sched.h>
+#include <sys/ioctl.h>
+#include <sys/mman.h>
+#include <unistd.h>
+
+#include "apic.h"
+#include "kvm_syscalls.h"
+#include "kvm_util.h"
+#include "pmu.h"
+#include "processor.h"
+#include "test_util.h"
+
+#define PMI_VECTOR		0xe2
+
+#define TEST_GP_PMC		0
+#define TEST_FIXED_PMC		0
+
+#define HOST_LOOP_ITERS		20000
+
+/*
+ * Incremented by guest_pmi_handler() and polled by the main guest loop;
+ * READ_ONCE/WRITE_ONCE prevents compiler hoisting across wait loops.
+ */
+static u32 guest_nr_pmis;
+
+/* Each iteration retires 1 instruction and takes >= 1 cycle. */
+static __always_inline void run_loop(u64 iters)
+{
+	__asm__ __volatile__("loop ." : "+c"(iters));
+}
+
+static void guest_wait_for_pmi(void)
+{
+	unsigned int i;
+
+	for (i = 0; i < PMI_WAIT_USEC; i++) {
+		if (READ_ONCE(guest_nr_pmis) >= 1)
+			break;
+		udelay(1);
+	}
+}
+
+static void guest_pmi_handler(struct ex_regs *regs)
+{
+	u64 global_ctrl, status;
+
+	global_ctrl = rdmsr(pmu_global_ctrl_msr());
+	wrmsr(pmu_global_ctrl_msr(), 0);
+
+	/* Intel auto-masks LVTPC on PMI delivery; AMD leaves it unmasked. */
+	GUEST_ASSERT_EQ(!!(x2apic_read_reg(APIC_LVTPC) & APIC_LVT_MASKED),
+			pmu_info.lvtpc_masked_on_pmi);
+
+	status = rdmsr(pmu_global_status_msr());
+	wrmsr(pmu_global_status_clr_msr(), status);
+	GUEST_ASSERT_EQ(status, global_ctrl);
+
+	/* Unmask LVTPC for subsequent PMIs. */
+	if (pmu_info.lvtpc_masked_on_pmi)
+		x2apic_write_reg(APIC_LVTPC, PMI_VECTOR);
+
+	WRITE_ONCE(guest_nr_pmis, READ_ONCE(guest_nr_pmis) + 1);
+	x2apic_write_reg(APIC_EOI, 0);
+}
+
+/* Retire instructions across exits to userspace (GUEST_SYNC). */
+static void guest_test_exit_counting(u32 pmc)
+{
+	const u64 count_base = 0x10000ul;
+	const unsigned int sync_iters = 8;
+	u32 pmc_msr = guest_pmc_msr(pmc);
+	unsigned int i;
+	u64 delta;
+
+	wrmsr(pmu_global_ctrl_msr(), 0);
+	wrmsr(pmc_msr, count_base);
+	wrmsr(pmu_global_ctrl_msr(), BIT_ULL(pmc));
+
+	for (i = 0; i < sync_iters; i++)
+		GUEST_SYNC(0);
+
+	wrmsr(pmu_global_ctrl_msr(), 0);
+
+	delta = rdmsr(pmc_msr) - count_base;
+	__GUEST_ASSERT(delta >= sync_iters && delta < count_base,
+		       "Expected delta in [%u, %lu), got %lu",
+		       sync_iters, count_base, delta);
+}
+
+/*
+ * Each hardware PMI triggers a VM-Exit and full mediated-PMU context switch
+ * while host events are open.
+ */
+static void guest_test_pmis(u32 pmc)
+{
+	const unsigned int nr_pmis = 8;
+	const u64 preload = 64;
+	const u64 loops = 128;
+	u32 pmc_msr = guest_pmc_msr(pmc);
+	unsigned int i;
+
+	for (i = 0; i < nr_pmis; i++) {
+		WRITE_ONCE(guest_nr_pmis, 0);
+		wrmsr(pmu_global_ctrl_msr(), 0);
+		wrmsr(pmu_global_status_clr_msr(), rdmsr(pmu_global_status_msr()));
+		wrmsr(pmc_msr, -preload & pmu_counter_mask(pmc));
+
+		wrmsr(pmu_global_ctrl_msr(), BIT_ULL(pmc));
+		run_loop(loops);
+
+		guest_wait_for_pmi();
+		wrmsr(pmu_global_ctrl_msr(), 0);
+
+		GUEST_ASSERT_EQ(READ_ONCE(guest_nr_pmis), 1);
+		GUEST_ASSERT_EQ(rdmsr(pmu_global_status_msr()), 0);
+	}
+}
+
+static void guest_test_counter(u32 pmc)
+{
+	guest_test_exit_counting(pmc);
+	guest_test_pmis(pmc);
+}
+
+static void guest_code(void)
+{
+	wrmsr(pmu_global_ctrl_msr(), 0);
+	wrmsr(pmu_global_status_clr_msr(), rdmsr(pmu_global_status_msr()));
+
+	wrmsr(guest_eventsel_msr(TEST_GP_PMC),
+	      ARCH_PERFMON_EVENTSEL_ENABLE | ARCH_PERFMON_EVENTSEL_OS |
+	      ARCH_PERFMON_EVENTSEL_INT | pmu_info.INSTRUCTIONS_RETIRED);
+	if (this_pmu_has(X86_PMU_FEATURE_INSNS_RETIRED_FIXED))
+		wrmsr(MSR_CORE_PERF_FIXED_CTR_CTRL,
+		      FIXED_PMC_CTRL(TEST_FIXED_PMC,
+				     FIXED_PMC_KERNEL | FIXED_PMC_ENABLE_PMI));
+
+	x2apic_enable();
+	x2apic_write_reg(APIC_LVTPC, PMI_VECTOR);
+	sti();
+
+	guest_test_counter(TEST_GP_PMC);
+	if (this_pmu_has(X86_PMU_FEATURE_INSNS_RETIRED_FIXED))
+		guest_test_counter(PMU_FIXED_PMC(TEST_FIXED_PMC));
+
+	GUEST_DONE();
+}
+
+static int __open_host_event(u64 config, pid_t pid, int cpu,
+			     bool exclude_kernel)
+{
+	struct perf_event_attr attr = {
+		.type = PERF_TYPE_HARDWARE,
+		.size = sizeof(attr),
+		.config = config,
+		.exclude_guest = 1,
+		.exclude_kernel = exclude_kernel ? 1 : 0,
+	};
+
+	return kvm_perf_event_open(&attr, pid, cpu, -1, 0);
+}
+
+static int open_host_task_event(u64 config)
+{
+	return __open_host_event(config, 0, -1, true);
+}
+
+static int open_host_cpu_event(u64 config, int cpu)
+{
+	return __open_host_event(config, -1, cpu, false);
+}
+
+static u64 read_count(int fd)
+{
+	u64 count = 0;
+
+	kvm_read(fd, &count, sizeof(count));
+	return count;
+}
+
+static void host_verify_counts(int task_fd, int cpu_fd)
+{
+	u64 insns_before, insns_after, insns_delta;
+	u64 cycles_before, cycles_after, cycles_delta;
+
+	insns_before = read_count(task_fd);
+	cycles_before = read_count(cpu_fd);
+	run_loop(HOST_LOOP_ITERS);
+	insns_after = read_count(task_fd);
+	cycles_after = read_count(cpu_fd);
+
+	/*
+	 * Userspace-only per-task instructions counts only run_loop() plus the
+	 * read() wrappers, so [HOST_LOOP_ITERS, 2 * HOST_LOOP_ITERS) catches
+	 * both undercounting and counter clobbering.
+	 */
+	insns_delta = insns_after - insns_before;
+	TEST_ASSERT(insns_after >= insns_before &&
+		    insns_delta >= HOST_LOOP_ITERS &&
+		    insns_delta < 2 * HOST_LOOP_ITERS,
+		    "Host task instructions delta %lu out of [%u, %u) (before %lu, after %lu)",
+		    insns_delta, HOST_LOOP_ITERS, 2 * HOST_LOOP_ITERS,
+		    insns_before, insns_after);
+
+	cycles_delta = cycles_after - cycles_before;
+	TEST_ASSERT(cycles_after >= cycles_before &&
+		    cycles_delta >= HOST_LOOP_ITERS,
+		    "Host CPU cycles delta %lu < %u (before %lu, after %lu)",
+		    cycles_delta, HOST_LOOP_ITERS, cycles_before, cycles_after);
+}
+
+/*
+ * Verify that host NMI sampling still fires on @cpu after the guest used its
+ * LVTPC, i.e. that restoring the host PMU restored the host's LVTPC.
+ */
+static void host_verify_sampling(int cpu)
+{
+	const u64 sample_period = 100000;
+	const u64 iters = 500000;
+	struct perf_event_attr attr = {
+		.type = PERF_TYPE_HARDWARE,
+		.size = sizeof(attr),
+		.config = PERF_COUNT_HW_CPU_CYCLES,
+		.sample_period = sample_period,
+		.sample_type = PERF_SAMPLE_IP,
+		.disabled = 1,
+		.exclude_kernel = 1,
+		.exclude_guest = 1,
+	};
+	int fd = kvm_perf_event_open(&attr, -1, cpu, -1, 0);
+	struct perf_event_mmap_page *pc;
+
+	/*
+	 * Start disabled and exclude kernel execution so samples only fire
+	 * during run_loop(), after the ring buffer is mapped.  Otherwise NMIs
+	 * firing during kvm_mmap() are missed and can throttle the event before
+	 * any samples reach the ring buffer.
+	 */
+	pc = kvm_mmap(2 * PAGE_SIZE, PROT_READ, MAP_SHARED, fd);
+	TEST_ASSERT_EQ(ioctl(fd, PERF_EVENT_IOC_ENABLE, 0), 0);
+	run_loop(iters);
+
+	/*
+	 * Each hardware PMI NMI writes a sample record and advances data_head,
+	 * proving the host's LVTPC was restored after the guest used PMIs.
+	 */
+	TEST_ASSERT(READ_ONCE(pc->data_head) > 0,
+		    "Host sampling event recorded no samples after VM-Exit");
+
+	kvm_munmap(pc, 2 * PAGE_SIZE);
+	kvm_close(fd);
+}
+
+/* Run @vcpu until an exit to userspace on UCALL_SYNC or UCALL_DONE. */
+static unsigned long run_vcpu(struct kvm_vcpu *vcpu)
+{
+	struct ucall uc;
+
+	vcpu_run(vcpu);
+	TEST_ASSERT_KVM_EXIT_REASON(vcpu, KVM_EXIT_IO);
+
+	switch (get_ucall(vcpu, &uc)) {
+	case UCALL_SYNC:
+	case UCALL_DONE:
+		return uc.cmd;
+	case UCALL_ABORT:
+		REPORT_GUEST_ASSERT(uc);
+		break;
+	default:
+		TEST_FAIL("Unexpected ucall: %lu", uc.cmd);
+	}
+	return 0;
+}
+
+static void test_host_events(int cpu)
+{
+	struct kvm_vcpu *vcpu;
+	struct kvm_vm *vm;
+	int cpu_fd, task_fd;
+	unsigned long cmd;
+
+	pin_self_to_cpu(cpu);
+	task_fd = open_host_task_event(PERF_COUNT_HW_INSTRUCTIONS);
+	cpu_fd = open_host_cpu_event(PERF_COUNT_HW_CPU_CYCLES, cpu);
+
+	vm = vm_create_with_one_vcpu(&vcpu, guest_code);
+	vm_install_exception_handler(vm, PMI_VECTOR, guest_pmi_handler);
+
+	do {
+		cmd = run_vcpu(vcpu);
+		host_verify_counts(task_fd, cpu_fd);
+		host_verify_sampling(cpu);
+	} while (cmd != UCALL_DONE);
+
+	kvm_vm_free(vm);
+	kvm_close(task_fd);
+	kvm_close(cpu_fd);
+}
+
+int main(int argc, char *argv[])
+{
+	TEST_REQUIRE(kvm_is_pmu_enabled());
+	TEST_REQUIRE(kvm_is_mediated_pmu_enabled());
+	TEST_REQUIRE(kvm_pmu_has_global_ctrl());
+	TEST_REQUIRE(kvm_pmu_nr_gp_counters() >= 3);
+	TEST_REQUIRE(kvm_pmu_has_insns_retired());
+	TEST_REQUIRE(host_can_open_perf_event(sched_getcpu()));
+
+	test_host_events(sched_getcpu());
+
+	return 0;
+}
-- 
2.98.0.rc2.307.g244b56dba8-goog

