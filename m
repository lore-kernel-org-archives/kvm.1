Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797838666;
	b=hLkJ5DT5BUUkoKf/EVyUJX7vm3jvwDAQPPdtwHQaiz7GzqTnNeoWlw8bfOJX6BEUPah9
	 O5ECTlGxZaPb2Cav8TWR18hoeW+CL3INWh+xKeWhZ38ugY6GZtD0m1JFlxiwhqUyAe6rl
	 6fjGO5MLF0Prh5uYn16AbNhEmffWPPKz+soZ1C1phkmn9jg2NgNSaNSwM2ynsqZtY+xFC
	 4wNY8ZX1hsLteUhQujUrcO/RxJyn1t/jyJOBeciylBEmVNaDTax8bvU6Tecl4uE9x75yr
	 hgMQxIr2CgK5u7Zr7tuK6gtqCXgbdUcVTHdi+i9twMzjbZJfjPCI8j/f0zB2ONtrUhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797838666;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TNR67F3grz1os1INO3WT6QJEVo/5UUEBkBBFcZEM05w=;
	b=CZQW4NKok2nMhGiVa9bqt5fnGq9bkxBz7Ol7neziLFLUipkcnh1K2oySzG29beuFiG5u
	 F1vbyWf4CNdh+zLpltGVL8KQxpDw1jrUdmd5HGaFbYId3GsNJjZC56Pk4kekZ+ncEkDbi
	 QRDxlCE67DfPHhE3nMtwzQQa3ib0Pr++T5C53i8hokV0OZW5qbm+2Xg4V8aFTPTLw3Bhs
	 YSFrTUWW4+qXf8B/Rk8kXZyEcvUASCpnWL9d34DGxs5CGsw7CMoGGFWDyQAo5v3ArU6W6
	 CGkcACVEUNbrszpVWTxbiy36P+fMq1yy6K+ZQxESxd+GKM/DjTf36oZFiiFktNw4qSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=lingcage.com;
	spf=pass smtp.mailfrom=lingcage.com;
	arc=none smtp.remote-ip=115.124.28.170
Received: from out28-170.mail.aliyun.com (out28-170.mail.aliyun.com [115.124.28.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBF6B606A6B2
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 07:37:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBF6B606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=lingcage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lingcage.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07436259|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_alarm|0.0157591-0.00124436-0.982996;FP=9359325368693573318|4|2|7|0|-1|-1|-1;HT=maildocker-contentspam033071069091;MF=ruoqing.he@lingcage.com;NM=1;PH=DS;RN=8;RT=8;SR=0;TI=SMTPD_---.kSknxR9_1797838655;
Received: from ubuntu..(mailfrom:ruoqing.he@lingcage.com fp:SMTPD_---.kSknxR9_1797838655 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 21 Dec 2026 15:37:35 +0800
From: Ruoqing He <ruoqing.he@lingcage.com>
To: kvm-riscv@lists.infradead.org
Cc: kvm@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	anup@brainfault.org,
	atish.patra@linux.dev,
	palmer@dabbelt.com,
	andrew.jones@linux.dev,
	Ruoqing He <ruoqing.he@lingcage.com>
Subject: [RFC PATCH 10/10] KVM: riscv: Add PVM selftests
Date: Mon, 21 Dec 2026 07:36:45 +0000
Message-ID: <20261221073645.3768556-11-ruoqing.he@lingcage.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221073645.3768556-1-ruoqing.he@lingcage.com>
References: <20261221073645.3768556-1-ruoqing.he@lingcage.com>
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

Add pvm_test, pvm_huge_test, and pvm_race_test for hosts running
kvm-pvm.ko. They cover virtual S-CSR access, dirty logging, mmu_notifier
invalidation, SMEP and SUM fault delivery, SMP HSM and IPI, 2 MiB shadow
hugepages, PVCS bounds checks, ONE_REG listing, host COW isolation, and
concurrent TLB shootdowns.

Signed-off-by: Ruoqing He <ruoqing.he@lingcage.com>
---
 tools/testing/selftests/kvm/Makefile.kvm      |   3 +
 .../selftests/kvm/riscv/pvm_huge_test.c       | 316 ++++++++
 .../selftests/kvm/riscv/pvm_race_test.c       | 735 ++++++++++++++++++
 tools/testing/selftests/kvm/riscv/pvm_test.c  | 495 ++++++++++++
 4 files changed, 1549 insertions(+)
 create mode 100644 tools/testing/selftests/kvm/riscv/pvm_huge_test.c
 create mode 100644 tools/testing/selftests/kvm/riscv/pvm_race_test.c
 create mode 100644 tools/testing/selftests/kvm/riscv/pvm_test.c

diff --git a/tools/testing/selftests/kvm/Makefile.kvm b/tools/testing/selftests/kvm/Makefile.kvm
index b109eb4cc0..aaf4dfc185 100644
--- a/tools/testing/selftests/kvm/Makefile.kvm
+++ b/tools/testing/selftests/kvm/Makefile.kvm
@@ -237,6 +237,9 @@ TEST_GEN_PROGS_s390 += s390/irq_injection
 TEST_GEN_PROGS_riscv = $(TEST_GEN_PROGS_COMMON)
 TEST_GEN_PROGS_riscv += riscv/sbi_pmu_test
 TEST_GEN_PROGS_riscv += riscv/ebreak_test
+TEST_GEN_PROGS_riscv += riscv/pvm_test
+TEST_GEN_PROGS_riscv += riscv/pvm_huge_test
+TEST_GEN_PROGS_riscv += riscv/pvm_race_test
 TEST_GEN_PROGS_riscv += access_tracking_perf_test
 TEST_GEN_PROGS_riscv += arch_timer
 TEST_GEN_PROGS_riscv += coalesced_io_test
diff --git a/tools/testing/selftests/kvm/riscv/pvm_huge_test.c b/tools/testing/selftests/kvm/riscv/pvm_huge_test.c
new file mode 100644
index 0000000000..508c7f2fb2
--- /dev/null
+++ b/tools/testing/selftests/kvm/riscv/pvm_huge_test.c
@@ -0,0 +1,316 @@
+// SPDX-License-Identifier: GPL-2.0
+#define _GNU_SOURCE
+/*
+ * Verify 2 MiB PVM shadow hugepages: creation on THP-backed memory,
+ * on-demand 4 KiB splitting for dirty logging, and page-granular
+ * mmu_notifier invalidation of a 2 MiB shadow leaf.
+ */
+#include "kselftest.h"
+#include <stdio.h>
+#include <stdlib.h>
+#include <stdint.h>
+#include <stddef.h>
+#include <string.h>
+#include <unistd.h>
+#include <fcntl.h>
+#include <errno.h>
+#include <sys/mman.h>
+#include <sys/ioctl.h>
+#include <linux/kvm.h>
+
+#define RAM_SIZE	(16UL << 20)
+#define RAM_BASE	0x80000000UL
+#define CODE_OFF	0x100000UL
+#define RES_OFF		0x200000UL
+#define DATA_OFF	0x400000UL
+
+static int kvm_fd, vmfd, vfd, stats_fd;
+static uint8_t *ram;
+static struct kvm_run *run;
+
+static uint32_t rv_lui(int rd, uint32_t imm20)
+{
+	return (imm20 << 12) | (rd << 7) | 0x37;
+}
+
+static uint32_t rv_addi(int rd, int rs1, int imm)
+{
+	return ((uint32_t)(imm & 0xfff) << 20) | (rs1 << 15) | (rd << 7) | 0x13;
+}
+
+static uint32_t rv_ld(int rd, int rs1, int imm)
+{
+	return ((uint32_t)(imm & 0xfff) << 20) | (rs1 << 15) | (3 << 12) | (rd << 7) | 0x03;
+}
+
+static uint32_t rv_sd(int rs2, int rs1, int imm)
+{
+	uint32_t u = (uint32_t)imm & 0xfff;
+
+	return ((u >> 5) << 25) | (rs2 << 20) | (rs1 << 15) | (3 << 12) |
+	       ((u & 0x1f) << 7) | 0x23;
+}
+
+static void li32(uint32_t *c, int *n, int rd, uint32_t val)
+{
+	int32_t lo = (int32_t)(val << 20) >> 20;
+	uint32_t hi = (uint32_t)((int32_t)(val - lo)) >> 12;
+
+	c[(*n)++] = rv_lui(rd, hi);
+	c[(*n)++] = rv_addi(rd, rd, lo);
+	/* Zero-extend the 32-bit value sign-extended by lui on RV64 */
+	c[(*n)++] = (32U << 20) | (rd << 15) | (1 << 12) | (rd << 7) | 0x13;
+	c[(*n)++] = (32U << 20) | (rd << 15) | (5 << 12) | (rd << 7) | 0x13;
+}
+
+/* s1 = t0 + offset, built with 12-bit signed immediates */
+static void emit_add_off(uint32_t *c, int *n, unsigned int offset)
+{
+	while (offset >= 2048) {
+		c[(*n)++] = rv_addi(9, 9, 0x7ff);
+		c[(*n)++] = rv_addi(9, 9, 1);
+		offset -= 2048;
+	}
+	if (offset)
+		c[(*n)++] = rv_addi(9, 9, offset);
+}
+
+static void emit_srst(uint32_t *c, int *n)
+{
+	li32(c, n, 17, 0x53525354);
+	c[(*n)++] = rv_addi(16, 0, 0);
+	c[(*n)++] = rv_addi(10, 0, 0);
+	c[(*n)++] = rv_addi(11, 0, 0);
+	c[(*n)++] = 0x00000073;
+}
+
+static int one_reg(int reg_id, uint64_t val, int set)
+{
+	struct kvm_one_reg r = {
+		.id = KVM_REG_RISCV | KVM_REG_SIZE_U64 | reg_id,
+		.addr = (uint64_t)&val,
+	};
+
+	return ioctl(vfd, set ? KVM_SET_ONE_REG : KVM_GET_ONE_REG, &r);
+}
+
+static void run_guest(void)
+{
+	if (ioctl(vfd, KVM_RUN, 0) < 0) {
+		perror("KVM_RUN");
+		exit(1);
+	}
+	if (run->exit_reason != KVM_EXIT_SYSTEM_EVENT) {
+		fprintf(stderr, "unexpected exit reason %d\n", run->exit_reason);
+		exit(1);
+	}
+}
+
+static void read_vm_stats(int stats_fd, const char *key_mapped, const char *key_split,
+			  long long *mapped, long long *split)
+{
+	struct kvm_stats_header hdr;
+	struct kvm_stats_desc descs[64];
+	uint64_t values[64];
+	size_t desc_sz;
+
+	*mapped = *split = 0;
+	if (stats_fd < 0)
+		return;
+	if (pread(stats_fd, &hdr, sizeof(hdr), 0) != sizeof(hdr))
+		return;
+	if (hdr.num_desc > 64)
+		return;
+	desc_sz = sizeof(struct kvm_stats_desc) + hdr.name_size;
+	if (pread(stats_fd, descs, hdr.num_desc * desc_sz, hdr.desc_offset) < 0)
+		return;
+	if (pread(stats_fd, values, hdr.num_desc * sizeof(uint64_t), hdr.data_offset) < 0)
+		return;
+	for (unsigned int i = 0; i < hdr.num_desc; i++) {
+		const char *name = (const char *)descs + i * desc_sz +
+				   offsetof(struct kvm_stats_desc, name);
+
+		if (!strcmp(name, key_mapped))
+			*mapped = values[i];
+		else if (!strcmp(name, key_split))
+			*split = values[i];
+	}
+}
+
+static void setup_vm(void)
+{
+	struct kvm_userspace_memory_region mr = {0};
+	int mmap_sz;
+
+	vmfd = ioctl(kvm_fd, KVM_CREATE_VM, 0);
+	ram = mmap(NULL, RAM_SIZE, PROT_READ | PROT_WRITE,
+		   MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
+	madvise(ram, RAM_SIZE, MADV_HUGEPAGE);
+	memset(ram, 0, RAM_SIZE);
+	/* Synchronously collapse into THPs so the test does not depend on defrag */
+	(void)madvise(ram, RAM_SIZE, MADV_COLLAPSE);
+	memset(ram + DATA_OFF, 0x11, 2UL << 20);
+	mr.slot = 0;
+	mr.guest_phys_addr = RAM_BASE;
+	mr.memory_size = RAM_SIZE;
+	mr.userspace_addr = (uint64_t)ram;
+	if (ioctl(vmfd, KVM_SET_USER_MEMORY_REGION, &mr)) {
+		perror("KVM_SET_USER_MEMORY_REGION");
+		exit(1);
+	}
+	stats_fd = ioctl(vmfd, KVM_GET_STATS_FD, 0);
+	vfd = ioctl(vmfd, KVM_CREATE_VCPU, 0);
+	mmap_sz = ioctl(kvm_fd, KVM_GET_VCPU_MMAP_SIZE, 0);
+	run = mmap(NULL, mmap_sz, PROT_READ | PROT_WRITE, MAP_SHARED, vfd, 0);
+	one_reg(KVM_REG_RISCV_CORE | KVM_REG_RISCV_CORE_REG(regs.pc),
+		RAM_BASE + CODE_OFF, 1);
+}
+
+static void teardown_vm(void)
+{
+	close(stats_fd);
+	close(vfd);
+	close(vmfd);
+	munmap(ram, RAM_SIZE);
+}
+
+/* Emit guest code reading DATA_OFF + read_off into res[res_idx] */
+static void emit_read(uint32_t *c, int *n, unsigned int read_off, int res_idx)
+{
+	li32(c, n, 5, RAM_BASE + DATA_OFF);
+	li32(c, n, 6, RAM_BASE + RES_OFF);
+	c[(*n)++] = rv_addi(9, 5, 0);
+	emit_add_off(c, n, read_off);
+	c[(*n)++] = rv_ld(7, 9, 0);
+	c[(*n)++] = rv_sd(7, 6, res_idx * 8);
+	emit_srst(c, n);
+}
+
+static void test_huge_dirty_split(long long m0, long long s0)
+{
+	struct kvm_userspace_memory_region mr = {
+		.slot = 0,
+		.flags = KVM_MEM_LOG_DIRTY_PAGES,
+		.guest_phys_addr = RAM_BASE,
+		.memory_size = RAM_SIZE,
+		.userspace_addr = (uint64_t)ram,
+	};
+	uint64_t dwords[64] = {0};
+	struct kvm_dirty_log log = { .slot = 0, .dirty_bitmap = dwords };
+	volatile uint64_t *res;
+	long long m1, s1;
+	uint32_t *c;
+	int n = 0, total_dirty = 0;
+	int data_word = (DATA_OFF + 0x1000) >> 18;
+	int data_bit = ((DATA_OFF + 0x1000) >> 12) & 63;
+
+	setup_vm();
+	mr.userspace_addr = (uint64_t)ram;
+	res = (volatile uint64_t *)(ram + RES_OFF);
+	c = (uint32_t *)(ram + CODE_OFF);
+
+	/*
+	 * Map the 2 MiB data block read-only via dirty logging, then store to
+	 * DATA_OFF + 0x1000 to force an on-demand split of the 2 MiB leaf.
+	 */
+	li32(c, &n, 5, RAM_BASE + DATA_OFF);
+	li32(c, &n, 6, RAM_BASE + RES_OFF);
+	c[n++] = rv_ld(7, 5, 0);
+	c[n++] = rv_sd(7, 6, 0);
+	li32(c, &n, 8, 0xdead);
+	c[n++] = rv_addi(9, 5, 0);
+	emit_add_off(c, &n, 0x1000);
+	c[n++] = rv_sd(8, 9, 0);
+	emit_srst(c, &n);
+
+	if (ioctl(vmfd, KVM_SET_USER_MEMORY_REGION, &mr)) {
+		perror("KVM_SET_USER_MEMORY_REGION");
+		exit(1);
+	}
+	run_guest();
+	read_vm_stats(stats_fd, "pvm_shadow_huge_mapped", "pvm_shadow_huge_split", &m1, &s1);
+
+	if (ioctl(vmfd, KVM_GET_DIRTY_LOG, &log)) {
+		perror("KVM_GET_DIRTY_LOG");
+		exit(1);
+	}
+	for (int i = 0; i < 64; i++)
+		total_dirty += __builtin_popcountll(dwords[i]);
+
+	ksft_test_result(m1 > m0 && s1 > s0 &&
+			 (dwords[data_word] & (1ULL << data_bit)) &&
+			 total_dirty == 2 && res[0] == 0x1111111111111111ULL,
+			 "2 MiB shadow hugepage dirty logging and 4 KiB split\n");
+	teardown_vm();
+}
+
+static void test_huge_madvise_split(long long m0, long long s0)
+{
+	volatile uint64_t *res;
+	long long m1 = 0, s1 = 0, m2, s2, m3, s3;
+	uint64_t first;
+	uint32_t *c;
+	int n = 0;
+
+	read_vm_stats(stats_fd, "pvm_shadow_huge_mapped", "pvm_shadow_huge_split", &m1, &s1);
+	setup_vm();
+	res = (volatile uint64_t *)(ram + RES_OFF);
+	c = (uint32_t *)(ram + CODE_OFF);
+
+	/* Without dirty logging, the store maps a writable 2 MiB shadow leaf */
+	li32(c, &n, 5, RAM_BASE + DATA_OFF);
+	li32(c, &n, 6, RAM_BASE + RES_OFF);
+	c[n++] = rv_addi(9, 5, 0);
+	emit_add_off(c, &n, 0x2000);
+	c[n++] = rv_addi(8, 0, 0x55);
+	c[n++] = rv_sd(8, 9, 0);
+	emit_add_off(c, &n, 0x1000);
+	c[n++] = rv_ld(7, 9, 0);
+	c[n++] = rv_sd(7, 6, 0);
+	emit_srst(c, &n);
+
+	*(uint64_t *)(ram + DATA_OFF + 0x3000) = 0xaa;
+	run_guest();
+	read_vm_stats(stats_fd, "pvm_shadow_huge_mapped", "pvm_shadow_huge_split", &m2, &s2);
+	first = res[0];
+
+	/* A 4 KiB invalidation inside the 2 MiB leaf splits it on demand */
+	madvise(ram + DATA_OFF + 0x3000, 4096, MADV_DONTNEED);
+	*(uint64_t *)(ram + DATA_OFF + 0x3000) = 0xbb;
+
+	n = 0;
+	emit_read(c, &n, 0x3000, 1);
+	one_reg(KVM_REG_RISCV_CORE | KVM_REG_RISCV_CORE_REG(regs.pc),
+		RAM_BASE + CODE_OFF, 1);
+	run_guest();
+	read_vm_stats(stats_fd, "pvm_shadow_huge_mapped", "pvm_shadow_huge_split", &m3, &s3);
+
+	ksft_test_result(first == 0xaa && res[1] == 0xbb &&
+			 m2 > m1 && s3 > s2,
+			 "mmu_notifier 4 KiB invalidation of a 2 MiB shadow leaf\n");
+	teardown_vm();
+}
+
+int main(void)
+{
+	long long m0 = 0, s0 = 0;
+
+	alarm(60);
+	ksft_print_header();
+	ksft_set_plan(2);
+
+	kvm_fd = open("/dev/kvm", O_RDWR);
+	if (kvm_fd < 0)
+		ksft_exit_skip("/dev/kvm not available\n");
+	if (access("/sys/module/kvm_pvm", F_OK) != 0)
+		ksft_exit_skip("kvm-pvm backend not loaded\n");
+
+	if (access("/sys/kernel/mm/transparent_hugepage/enabled", R_OK) != 0)
+		ksft_exit_skip("transparent hugepages not available\n");
+
+	test_huge_dirty_split(m0, s0);
+	test_huge_madvise_split(m0, s0);
+	close(kvm_fd);
+	ksft_finished();
+	return 0;
+}
diff --git a/tools/testing/selftests/kvm/riscv/pvm_race_test.c b/tools/testing/selftests/kvm/riscv/pvm_race_test.c
new file mode 100644
index 0000000000..62d8d4ef13
--- /dev/null
+++ b/tools/testing/selftests/kvm/riscv/pvm_race_test.c
@@ -0,0 +1,735 @@
+#include <errno.h>
+// SPDX-License-Identifier: GPL-2.0
+#define _GNU_SOURCE
+/*
+ * Exercise PVM memslot updates, dirty logging of heavily aliased guest
+ * mappings, and concurrent SBI RFENCE, KVM_RUN re-entry, and mmu_notifier
+ * invalidations.
+ */
+#include "kselftest.h"
+#include <stdio.h>
+#include <stdlib.h>
+#include <stdint.h>
+#include <stddef.h>
+#include <string.h>
+#include <unistd.h>
+#include <fcntl.h>
+#include <errno.h>
+#include <pthread.h>
+#include <signal.h>
+#include <sys/mman.h>
+#include <sys/ioctl.h>
+#include <linux/kvm.h>
+#include <sys/wait.h>
+#include <asm/pvm_para.h>
+
+#define RAM_SIZE	(320UL << 20)
+#define RAM_BASE	0x80000000UL
+#define CODE_OFF	0x100000UL
+#define PT_OFF		0x200000UL
+#define DATA_OFF	0x400000UL
+#define DATA_GPA	(RAM_BASE + DATA_OFF)
+#define NR_ALIASES	100
+
+static int kvm_fd, vmfd;
+static uint8_t *ram;
+static int vfd[2];
+static struct kvm_run *run[2];
+static volatile int stop_flag;
+static volatile int race_errors;
+static volatile long rfence_runs, mmio_exits, run_calls0, run_calls1;
+
+static void on_usr1(int sig)
+{
+	(void)sig;
+}
+
+static uint32_t rv_lui(int rd, uint32_t imm20)
+{
+	return (imm20 << 12) | (rd << 7) | 0x37;
+}
+
+static uint32_t rv_addi(int rd, int rs1, int imm)
+{
+	return ((uint32_t)(imm & 0xfff) << 20) | (rs1 << 15) | (rd << 7) | 0x13;
+}
+
+static uint32_t rv_ld(int rd, int rs1, int imm)
+{
+	return ((uint32_t)(imm & 0xfff) << 20) | (rs1 << 15) | (3 << 12) | (rd << 7) | 0x03;
+}
+
+static uint32_t rv_sd(int rs2, int rs1, int imm)
+{
+	uint32_t u = (uint32_t)imm & 0xfff;
+
+	return ((u >> 5) << 25) | (rs2 << 20) | (rs1 << 15) | (3 << 12) |
+	       ((u & 0x1f) << 7) | 0x23;
+}
+
+static void li32(uint32_t *c, int *n, int rd, uint32_t val)
+{
+	int32_t lo = (int32_t)(val << 20) >> 20;
+	uint32_t hi = (uint32_t)((int32_t)(val - lo)) >> 12;
+
+	c[(*n)++] = rv_lui(rd, hi);
+	c[(*n)++] = rv_addi(rd, rd, lo);
+	c[(*n)++] = (32U << 20) | (rd << 15) | (1 << 12) | (rd << 7) | 0x13;
+	c[(*n)++] = (32U << 20) | (rd << 15) | (5 << 12) | (rd << 7) | 0x13;
+}
+
+static void emit_srst(uint32_t *c, int *n)
+{
+	li32(c, n, 17, 0x53525354);
+	c[(*n)++] = rv_addi(16, 0, 0);
+	c[(*n)++] = rv_addi(10, 0, 0);
+	c[(*n)++] = rv_addi(11, 0, 0);
+	c[(*n)++] = 0x00000073;
+}
+
+static int one_reg(int fd, int reg_id, uint64_t val, int set)
+{
+	struct kvm_one_reg r = {
+		.id = KVM_REG_RISCV | KVM_REG_SIZE_U64 | reg_id,
+		.addr = (uint64_t)&val,
+	};
+
+	return ioctl(fd, set ? KVM_SET_ONE_REG : KVM_GET_ONE_REG, &r);
+}
+
+static int csr_reg(int off)
+{
+	return KVM_REG_RISCV_CSR | KVM_REG_RISCV_CSR_GENERAL |
+	       (off / sizeof(unsigned long));
+}
+
+static void setup_vm(void)
+{
+	struct kvm_userspace_memory_region mr = {0};
+
+	vmfd = ioctl(kvm_fd, KVM_CREATE_VM, 0);
+	{
+		struct kvm_enable_cap cap = {
+			.cap = KVM_CAP_MANUAL_DIRTY_LOG_PROTECT2,
+			.args = { KVM_DIRTY_LOG_MANUAL_PROTECT_ENABLE },
+		};
+		ioctl(vmfd, KVM_ENABLE_CAP, &cap);
+	}
+	ram = mmap(NULL, RAM_SIZE, PROT_READ | PROT_WRITE,
+		   MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
+	memset(ram, 0, RAM_SIZE);
+	mr.slot = 0;
+	mr.guest_phys_addr = RAM_BASE;
+	mr.memory_size = RAM_SIZE;
+	mr.userspace_addr = (uint64_t)ram;
+	if (ioctl(vmfd, KVM_SET_USER_MEMORY_REGION, &mr)) {
+		perror("KVM_SET_USER_MEMORY_REGION");
+		exit(1);
+	}
+}
+
+static void make_vcpu(int id, uint64_t pc)
+{
+	int sz = ioctl(kvm_fd, KVM_GET_VCPU_MMAP_SIZE, 0);
+
+	vfd[id] = ioctl(vmfd, KVM_CREATE_VCPU, id);
+	run[id] = mmap(NULL, sz, PROT_READ | PROT_WRITE, MAP_SHARED, vfd[id], 0);
+	one_reg(vfd[id], KVM_REG_RISCV_CORE | KVM_REG_RISCV_CORE_REG(regs.pc), pc, 1);
+}
+
+static void test_memslot_updates(void)
+{
+	struct kvm_userspace_memory_region mr = {
+		.slot = 0,
+		.flags = KVM_MEM_LOG_DIRTY_PAGES,
+		.guest_phys_addr = RAM_BASE,
+		.memory_size = RAM_SIZE,
+		.userspace_addr = (uint64_t)ram,
+	};
+	uint32_t *c;
+	int n = 0, rc;
+
+	setup_vm();
+	mr.userspace_addr = (uint64_t)ram;
+	make_vcpu(0, RAM_BASE + CODE_OFF);
+	c = (uint32_t *)(ram + CODE_OFF);
+	emit_srst(c, &n);
+	ioctl(vfd[0], KVM_RUN, 0);
+
+	/* Enable dirty logging on a populated slot, then delete the slot */
+	rc = ioctl(vmfd, KVM_SET_USER_MEMORY_REGION, &mr);
+	if (!rc) {
+		memset(&mr, 0, sizeof(mr));
+		mr.slot = 0;
+		rc = ioctl(vmfd, KVM_SET_USER_MEMORY_REGION, &mr);
+	}
+
+	ksft_test_result(rc == 0, "memslot KVM_MR_FLAGS_ONLY and KVM_MR_DELETE\n");
+	close(vfd[0]);
+	close(vmfd);
+	munmap(ram, RAM_SIZE);
+}
+
+static void test_many_aliases_dirtylog(void)
+{
+	struct kvm_userspace_memory_region mr = {
+		.slot = 0,
+		.flags = KVM_MEM_LOG_DIRTY_PAGES,
+		.guest_phys_addr = RAM_BASE,
+		.memory_size = RAM_SIZE,
+		.userspace_addr = (uint64_t)ram,
+	};
+	uint64_t *pgd, *l1, *l1_hi;
+	size_t bytes = ((RAM_SIZE >> 12) + 63) / 64 * 8;
+	uint32_t *c;
+	int n = 0, loop, ok = 1;
+	int data_word = DATA_OFF >> 18;
+	int data_bit = (DATA_OFF >> 12) & 63;
+
+	setup_vm();
+	mr.userspace_addr = (uint64_t)ram;
+	make_vcpu(0, RAM_BASE + CODE_OFF);
+	if (ioctl(vmfd, KVM_SET_USER_MEMORY_REGION, &mr)) {
+		perror("KVM_SET_USER_MEMORY_REGION");
+		exit(1);
+	}
+
+	/*
+	 * Map DATA_GPA at NR_ALIASES distinct 4 KiB user GVAs so a single GFN
+	 * overflows a single rmap hash bucket batch during dirty-log WP walks.
+	 */
+	pgd = (uint64_t *)(ram + PT_OFF);
+	l1 = (uint64_t *)(ram + PT_OFF + 0x1000);
+	pgd[0] = (((RAM_BASE + PT_OFF + 0x1000) >> 12) << 10) | 1;
+	for (int x = 0; x < 4; x++) {
+		uint64_t *l0 = (uint64_t *)(ram + PT_OFF + 0x2000 + x * 0x1000);
+
+		l1[x] = (((RAM_BASE + PT_OFF + 0x2000 + x * 0x1000) >> 12) << 10) | 1;
+		for (int j = 0; j < 512; j++)
+			l0[j] = ((DATA_GPA >> 12) << 10) | 0xdf;
+	}
+
+	/* Map guest code at RAM_BASE via 2 MiB supervisor PMD leaves */
+	l1_hi = (uint64_t *)(ram + PT_OFF + 0x6000);
+	pgd[2] = (((RAM_BASE + PT_OFF + 0x6000) >> 12) << 10) | 1;
+	for (int j = 0; j < 16; j++)
+		l1_hi[j] = (((RAM_BASE + j * 0x200000UL) >> 12) << 10) | 0xcf;
+
+	c = (uint32_t *)(ram + CODE_OFF);
+	c[n++] = rv_addi(5, 0, 0);
+	c[n++] = rv_addi(6, 0, NR_ALIASES);
+	c[n++] = rv_addi(7, 0, 0x55);
+	loop = n;
+	c[n++] = rv_sd(7, 5, 0);
+	c[n++] = rv_addi(5, 5, 0x700);
+	c[n++] = rv_addi(5, 5, 0x700);
+	c[n++] = rv_addi(5, 5, 0x200);
+	c[n++] = rv_addi(6, 6, -1);
+	{
+		uint32_t off = (uint32_t)((loop - n) * 4);
+
+		c[n++] = (((off >> 12) & 1) << 31) | (((off >> 5) & 0x3f) << 25) |
+			 (0 << 20) | (6 << 15) | (1 << 12) |
+			 (((off >> 1) & 0xf) << 8) | (((off >> 11) & 1) << 7) | 0x63;
+	}
+	emit_srst(c, &n);
+
+	/* Enter guest supervisor mode (SPP=1) with Sv39 paging enabled */
+	one_reg(vfd[0], csr_reg(offsetof(struct kvm_riscv_csr, sstatus)), (1UL << 8) | (1UL << 18), 1);
+	one_reg(vfd[0], csr_reg(offsetof(struct kvm_riscv_csr, sepc)),
+		RAM_BASE + CODE_OFF, 1);
+	one_reg(vfd[0], csr_reg(offsetof(struct kvm_riscv_csr, satp)),
+		(8UL << 60) | ((RAM_BASE + PT_OFF) >> 12), 1);
+
+	for (int round = 0; round < 4; round++) {
+		uint64_t *bmp = calloc(1, bytes);
+		struct kvm_dirty_log dl = { .slot = 0, .dirty_bitmap = bmp };
+		struct kvm_clear_dirty_log cl = {
+			.slot = 0,
+			.first_page = 0,
+			.num_pages = RAM_SIZE >> 12,
+			.dirty_bitmap = bmp,
+		};
+
+		one_reg(vfd[0], KVM_REG_RISCV_CORE | KVM_REG_RISCV_CORE_REG(regs.pc),
+			RAM_BASE + CODE_OFF, 1);
+		if (ioctl(vfd[0], KVM_RUN, 0)) {
+			perror("KVM_RUN");
+			exit(1);
+		}
+		if (ioctl(vmfd, KVM_GET_DIRTY_LOG, &dl) ||
+		    !(bmp[data_word] & (1ULL << data_bit)))
+			ok = 0;
+
+		for (size_t i = 0; i < bytes / 8; i++)
+			bmp[i] = ~0ULL;
+		if (ioctl(vmfd, KVM_CLEAR_DIRTY_LOG, &cl)) {
+			perror("KVM_CLEAR_DIRTY_LOG");
+			exit(1);
+		}
+		free(bmp);
+	}
+
+	ksft_test_result(ok, "dirty logging with 100 GVA aliases of one GFN\n");
+	close(vfd[0]);
+	close(vmfd);
+	munmap(ram, RAM_SIZE);
+}
+
+static void *vcpu0_rfence_worker(void *arg)
+{
+	(void)arg;
+	while (!stop_flag) {
+		__sync_fetch_and_add(&run_calls0, 1);
+		if (ioctl(vfd[0], KVM_RUN, 0) < 0) {
+			if (errno == EINTR)
+				continue;
+			race_errors++;
+			break;
+		}
+		if (run[0]->exit_reason != KVM_EXIT_SYSTEM_EVENT) {
+			race_errors++;
+			break;
+		}
+		__sync_fetch_and_add(&rfence_runs, 1);
+		one_reg(vfd[0], KVM_REG_RISCV_CORE | KVM_REG_RISCV_CORE_REG(regs.pc),
+			RAM_BASE + CODE_OFF, 1);
+	}
+	return NULL;
+}
+
+static void *vcpu1_reenter_worker(void *arg)
+{
+	(void)arg;
+	while (!stop_flag) {
+		run[1]->immediate_exit = 0;
+		__sync_fetch_and_add(&run_calls1, 1);
+		if (ioctl(vfd[1], KVM_RUN, 0) < 0) {
+			if (errno == EINTR)
+				continue;
+			race_errors++;
+			break;
+		}
+		if (run[1]->exit_reason == KVM_EXIT_MMIO &&
+		    run[1]->mmio.is_write && run[1]->mmio.len == 4) {
+			uint32_t v;
+
+			memcpy(&v, run[1]->mmio.data, 4);
+			if (v != 0x1234) {
+				race_errors++;
+				break;
+			}
+			__sync_fetch_and_add(&mmio_exits, 1);
+			one_reg(vfd[1], KVM_REG_RISCV_CORE | KVM_REG_RISCV_CORE_REG(regs.pc),
+				RAM_BASE + CODE_OFF + 0x1000, 1);
+		} else {
+			race_errors++;
+			break;
+		}
+	}
+	return NULL;
+}
+
+static void test_concurrent_races(void)
+{
+	struct kvm_userspace_memory_region mr = {
+		.slot = 0,
+		.flags = KVM_MEM_LOG_DIRTY_PAGES,
+		.guest_phys_addr = RAM_BASE,
+		.memory_size = RAM_SIZE,
+		.userspace_addr = (uint64_t)ram,
+	};
+	struct kvm_mp_state mp = { .mp_state = KVM_MP_STATE_RUNNABLE };
+	struct sigaction sa = { .sa_handler = on_usr1, .sa_flags = 0 };
+	size_t bmp_bytes = ((RAM_SIZE >> 12) + 63) / 64 * 8;
+	uint64_t *bmp = malloc(bmp_bytes);
+	uint32_t *c0, *c1;
+	pthread_t t0, t1;
+	int n = 0;
+
+	stop_flag = 0;
+	race_errors = 0;
+	rfence_runs = mmio_exits = 0;
+	setup_vm();
+	mr.userspace_addr = (uint64_t)ram;
+	make_vcpu(0, RAM_BASE + CODE_OFF);
+	make_vcpu(1, RAM_BASE + CODE_OFF + 0x1000);
+	if (ioctl(vmfd, KVM_SET_USER_MEMORY_REGION, &mr)) {
+		perror("KVM_SET_USER_MEMORY_REGION");
+		exit(1);
+	}
+
+	/* CPU0: SBI RFENCE(mask=3), store to RAM, SRST */
+	c0 = (uint32_t *)(ram + CODE_OFF);
+	li32(c0, &n, 17, 0x52464e43);
+	c0[n++] = rv_addi(16, 0, 0);
+	c0[n++] = rv_addi(10, 0, 3);
+	c0[n++] = rv_addi(11, 0, 0);
+	c0[n++] = rv_addi(12, 0, 0x700); /* non-zero start_addr in a2; fid must come from a6 */
+	c0[n++] = rv_addi(13, 0, 0);
+	c0[n++] = rv_addi(14, 0, 0);
+	c0[n++] = 0x00000073;
+	li32(c0, &n, 5, DATA_GPA + 32);
+	c0[n++] = rv_sd(10, 5, 0); /* record RFENCE return value (expect 0) */
+	li32(c0, &n, 5, RAM_BASE + 0x800000);
+	c0[n++] = rv_addi(6, 0, 0x77);
+	c0[n++] = rv_sd(6, 5, 0);
+	emit_srst(c0, &n);
+
+	/* CPU1: store to RAM, then MMIO store to exit and immediately re-enter */
+	c1 = (uint32_t *)(ram + CODE_OFF + 0x1000);
+	n = 0;
+	li32(c1, &n, 5, RAM_BASE + 0x900000);
+	c1[n++] = rv_addi(6, 0, 0x66);
+	c1[n++] = rv_sd(6, 5, 0);
+	li32(c1, &n, 5, 0x10000000);
+	li32(c1, &n, 6, 0x1234);
+	c1[n++] = (6 << 20) | (5 << 15) | (2 << 12) | 0x23;
+	c1[n++] = 0x0000006f;
+
+	sigaction(SIGUSR1, &sa, NULL);
+	if (ioctl(vfd[1], KVM_SET_MP_STATE, &mp)) {
+		perror("KVM_SET_MP_STATE");
+		exit(1);
+	}
+	if (pthread_create(&t1, NULL, vcpu1_reenter_worker, NULL) ||
+	    pthread_create(&t0, NULL, vcpu0_rfence_worker, NULL)) {
+		perror("pthread_create");
+		exit(1);
+	}
+
+	for (int iter = 0; iter < 40; iter++) {
+		struct kvm_clear_dirty_log cl = {
+			.slot = 0,
+			.first_page = 0,
+			.num_pages = RAM_SIZE >> 12,
+			.dirty_bitmap = bmp,
+		};
+
+		madvise(ram + 0x800000, 4096, MADV_DONTNEED);
+		if ((iter % 10) == 0)
+			madvise(ram + 0x1000000, 64UL << 20, MADV_DONTNEED);
+		mprotect(ram + 0x900000, 4096, PROT_READ);
+		mprotect(ram + 0x900000, 4096, PROT_READ | PROT_WRITE);
+		memset(bmp, 0xff, bmp_bytes);
+		if (ioctl(vmfd, KVM_CLEAR_DIRTY_LOG, &cl)) {
+			perror("KVM_CLEAR_DIRTY_LOG");
+			race_errors++;
+			break;
+		}
+		usleep(1000);
+	}
+	for (int w = 0; w < 1000 && (rfence_runs < 5 || mmio_exits < 5); w++)
+		usleep(10000);
+	stop_flag = 1;
+	pthread_kill(t0, SIGUSR1);
+	pthread_kill(t1, SIGUSR1);
+	pthread_join(t0, NULL);
+	pthread_join(t1, NULL);
+	free(bmp);
+
+	ksft_test_result(race_errors == 0 && rfence_runs > 0 && mmio_exits > 0 &&
+			 *(uint64_t *)(ram + DATA_OFF + 32) == 0,
+			 "concurrent RFENCE, KVM_RUN re-entry, and mmu_notifier invalidations\n");
+	close(vfd[0]);
+	close(vfd[1]);
+	close(vmfd);
+	munmap(ram, RAM_SIZE);
+}
+
+/*
+ * A read fault pins the host page without FOLL_WRITE, so the shadow mapping
+ * must be installed read-only and upgraded on the first store fault. Verify
+ * that a guest read followed by a write cannot modify the parent process's
+ * private COW page after fork().
+ */
+static void test_fork_cow_isolation(void)
+{
+	size_t sz = 8UL << 20;
+	uint8_t *mem = mmap(NULL, sz, PROT_READ | PROT_WRITE,
+			    MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
+	volatile uint64_t *data = (volatile uint64_t *)(mem + DATA_OFF);
+	pid_t pid;
+	int status = 0, ok;
+
+	memset(mem, 0, sz);
+	*data = 0x1111111111111111ULL;
+	pid = fork();
+	if (pid == 0) {
+		struct kvm_userspace_memory_region mr = {0};
+		struct kvm_one_reg pc = {
+			.id = KVM_REG_RISCV | KVM_REG_SIZE_U64 | KVM_REG_RISCV_CORE,
+			.addr = (uint64_t)&(uint64_t){RAM_BASE + 0x80000},
+		};
+		uint32_t *c = (uint32_t *)(mem + 0x80000);
+		int vm, vcpu, n = 0;
+
+		vm = ioctl(kvm_fd, KVM_CREATE_VM, 0);
+		mr.guest_phys_addr = RAM_BASE;
+		mr.memory_size = sz;
+		mr.userspace_addr = (uint64_t)mem;
+		ioctl(vm, KVM_SET_USER_MEMORY_REGION, &mr);
+		vcpu = ioctl(vm, KVM_CREATE_VCPU, 0);
+		li32(c, &n, 5, DATA_GPA);
+		li32(c, &n, 6, RAM_BASE + 0x300000);
+		c[n++] = rv_ld(7, 5, 0);
+		c[n++] = rv_sd(7, 6, 0);
+		li32(c, &n, 8, 0x22222222);
+		c[n++] = rv_sd(8, 5, 0);
+		emit_srst(c, &n);
+		ioctl(vcpu, KVM_SET_ONE_REG, &pc);
+		if (ioctl(vcpu, KVM_RUN, 0))
+			_exit(1);
+		_exit(*(uint64_t *)(mem + 0x300000) == 0x1111111111111111ULL ? 0 : 2);
+	}
+	waitpid(pid, &status, 0);
+	ok = WIFEXITED(status) && WEXITSTATUS(status) == 0 &&
+	     *data == 0x1111111111111111ULL;
+	munmap(mem, sz);
+	ksft_test_result(ok, "fork COW isolation across guest read-then-write faults\n");
+}
+
+/*
+ * Guest TLB_INVLPG hypercalls must only walk guest shadow slots and must
+ * never descend into the host-aliased upper PGD slots.
+ */
+#define LOW_USR_CODE	0x300000UL
+#define LOW_SUP_VA	0x600000UL
+#define LOW_USR_VA	0x800000UL
+#define SUP_PVCS_VA	0xffffffc000200000UL
+#define TRAP_GPA	(RAM_BASE + 0x700000UL)
+
+static void rv_csrw(uint32_t *c, int *n, int csr, int rs)
+{
+	c[(*n)++] = ((uint32_t)csr << 20) | (rs << 15) | (1 << 12) | 0x73;
+}
+
+static void rv_csrr(uint32_t *c, int *n, int rd, int csr)
+{
+	c[(*n)++] = ((uint32_t)csr << 20) | (2 << 12) | (rd << 7) | 0x73;
+}
+
+static void rv_csrs(uint32_t *c, int *n, int csr, int rs)
+{
+	c[(*n)++] = ((uint32_t)csr << 20) | (rs << 15) | (2 << 12) | 0x73;
+}
+
+/*
+ * Sv39 table at PT_OFF:
+ *  - PGD[2]:   16 x 2M supervisor leaves covering RAM_BASE..RAM_BASE+32M (code, trap, data)
+ *  - PGD[0]:   0x200000 (U code alias), 0x600000 (S page), 0x800000 (U page -> DATA_GPA)
+ *  - PGD[256]: 0xffffffc000200000 (S 4K PVCS page)
+ */
+static void build_priv_pagetable(void)
+{
+	uint64_t *pgd = (uint64_t *)(ram + PT_OFF);
+	uint64_t *l1_lo = (uint64_t *)(ram + PT_OFF + 0x1000);
+	uint64_t *l1_hi = (uint64_t *)(ram + PT_OFF + 0x2000);
+	uint64_t *l0_hi = (uint64_t *)(ram + PT_OFF + 0x3000);
+	uint64_t *l1_code = (uint64_t *)(ram + PT_OFF + 0x4000);
+
+	*(uint64_t *)(ram + DATA_OFF) = 0xfeedfacecafebeefULL;
+	pgd[2] = (((RAM_BASE + PT_OFF + 0x4000) >> 12) << 10) | 1;
+	for (int j = 0; j < 16; j++)
+		l1_code[j] = (((RAM_BASE + j * 0x200000UL) >> 12) << 10) | 0xcf;
+
+	pgd[0] = (((RAM_BASE + PT_OFF + 0x1000) >> 12) << 10) | 1;
+	l1_lo[1] = (((RAM_BASE + 0x200000UL) >> 12) << 10) | 0xdf;
+	l1_lo[3] = (((RAM_BASE + 0x600000UL) >> 12) << 10) | 0xcf;
+	l1_lo[4] = (((RAM_BASE + 0x400000UL) >> 12) << 10) | 0xdf;
+
+	pgd[256] = (((RAM_BASE + PT_OFF + 0x2000) >> 12) << 10) | 1;
+	l1_hi[1] = (((RAM_BASE + PT_OFF + 0x3000) >> 12) << 10) | 1;
+	l0_hi[0] = (((RAM_BASE + 0x600000UL) >> 12) << 10) | 0xcf;
+}
+
+static void set_guest_sv39(uint64_t pc, uint64_t sstatus)
+{
+	one_reg(vfd[0], csr_reg(offsetof(struct kvm_riscv_csr, sstatus)), sstatus, 1);
+	one_reg(vfd[0], csr_reg(offsetof(struct kvm_riscv_csr, sepc)), pc, 1);
+	one_reg(vfd[0], csr_reg(offsetof(struct kvm_riscv_csr, satp)),
+		(8UL << 60) | ((RAM_BASE + PT_OFF) >> 12), 1);
+}
+
+static void test_pvcs_invlpg_bounds(void)
+{
+	uint32_t *c;
+	int n = 0;
+
+	setup_vm();
+	make_vcpu(0, RAM_BASE + CODE_OFF);
+	build_priv_pagetable();
+	c = (uint32_t *)(ram + CODE_OFF);
+
+	/* Probe PVM_HC_FEATURES in bare mode */
+	li32(c, &n, 17, PVM_HC_FEATURES);
+	c[n++] = 0x00000073;
+	li32(c, &n, 5, DATA_GPA);
+	c[n++] = rv_sd(10, 5, 0);
+	c[n++] = rv_sd(11, 5, 8);
+
+	/* Register PVCS at a supervisor-half VA, then try TLB_INVLPG on host slot 511 */
+	li32(c, &n, 10, 0x00200000);
+	c[n++] = rv_addi(6, 0, -1);
+	c[n++] = (38U << 20) | (6 << 15) | (1 << 12) | (6 << 7) | 0x13; /* slli t1,t1,38 */
+	c[n++] = (6 << 20) | (10 << 15) | (6 << 12) | (10 << 7) | 0x33; /* or a0,a0,t1 */
+	li32(c, &n, 17, PVM_HC_SET_PVCS);
+	c[n++] = 0x00000073;
+	li32(c, &n, 5, DATA_GPA);
+	c[n++] = rv_sd(10, 5, 16);
+
+	c[n++] = rv_addi(10, 0, -1);
+	li32(c, &n, 17, PVM_HC_TLB_INVLPG);
+	c[n++] = 0x00000073;
+	li32(c, &n, 5, DATA_GPA);
+	c[n++] = rv_sd(10, 5, 24);
+	emit_srst(c, &n);
+
+	set_guest_sv39(RAM_BASE + CODE_OFF, 1UL << 8);
+	if (ioctl(vfd[0], KVM_RUN, 0)) {
+		perror("KVM_RUN");
+		exit(1);
+	}
+	uint64_t *out = (uint64_t *)(ram + DATA_OFF);
+	ksft_test_result(out[0] == PVM_RISCV_MAGIC && out[2] == 0 && out[3] == 0 &&
+			 run[0]->exit_reason == KVM_EXIT_SYSTEM_EVENT,
+			 "PVCS registration in supervisor half and TLB_INVLPG bounds check\n");
+	close(vfd[0]);
+	close(vmfd);
+	munmap(ram, RAM_SIZE);
+}
+
+static void test_u_to_s_and_sum_faults(void)
+{
+	uint32_t *c, *th, *uc;
+	int n = 0, tn = 0, un = 0, after_u;
+	uint32_t beq_ecall;
+
+	setup_vm();
+	make_vcpu(0, RAM_BASE + CODE_OFF);
+	build_priv_pagetable();
+	c = (uint32_t *)(ram + CODE_OFF);
+
+	/* Trap handler at TRAP_GPA (supervisor 2M leaf): count, save scause, skip 4 */
+	th = (uint32_t *)(ram + 0x700000);
+	rv_csrr(th, &tn, 5, 0x142);
+	li32(th, &tn, 7, DATA_GPA + 64);
+	th[tn++] = rv_ld(28, 7, 0);
+	th[tn++] = rv_addi(28, 28, 1);
+	th[tn++] = rv_sd(28, 7, 0);
+	th[tn++] = rv_sd(5, 7, 8);
+	th[tn++] = rv_addi(28, 0, 8);
+	beq_ecall = tn;
+	th[tn++] = 0;
+	rv_csrr(th, &tn, 28, 0x141);
+	th[tn++] = rv_addi(28, 28, 4);
+	rv_csrw(th, &tn, 0x141, 28);
+	th[tn++] = 0x10200073;
+	{
+		uint32_t off = (uint32_t)((tn - beq_ecall) * 4);
+		th[beq_ecall] = (((off >> 12) & 1) << 31) | (((off >> 5) & 0x3f) << 25) |
+				(28 << 20) | (5 << 15) | (0 << 12) |
+				(((off >> 1) & 0xf) << 8) | (((off >> 11) & 1) << 7) | 0x63;
+	}
+	rv_csrw(th, &tn, 0x141, 10); /* sepc = a0 (S-mode continuation) */
+	th[tn++] = rv_addi(28, 0, 1);
+	th[tn++] = (8U << 20) | (28 << 15) | (1 << 12) | (28 << 7) | 0x13;
+	rv_csrs(th, &tn, 0x100, 28);
+	th[tn++] = 0x10200073;
+
+	/* U-mode stub at RAM_BASE + 0x300000 (LOW_USR_CODE) */
+	after_u = 48;
+	uc = (uint32_t *)(ram + 0x300000);
+	li32(uc, &un, 5, LOW_SUP_VA);
+	uc[un++] = rv_ld(6, 5, 0); /* U->S load: must fault with scause 13 */
+	li32(uc, &un, 10, RAM_BASE + CODE_OFF + after_u * 4);
+	uc[un++] = 0x00000073;     /* ecall(a0 = S-mode continuation) */
+
+	/* S-mode main flow */
+	li32(c, &n, 5, TRAP_GPA);
+	rv_csrw(c, &n, 0x105, 5);
+	li32(c, &n, 5, LOW_USR_CODE);
+	rv_csrw(c, &n, 0x141, 5);
+	rv_csrw(c, &n, 0x100, 0); /* SPP=0, SUM=0 */
+	c[n++] = 0x10200073;      /* sret to U-mode */
+	while (n < after_u)
+		c[n++] = 0x00000013;
+
+	/* S-mode continuation: SUM=0 load from U page must fault; SUM=1 must succeed */
+	li32(c, &n, 5, LOW_USR_VA);
+	c[n++] = rv_ld(6, 5, 0);
+	li32(c, &n, 6, 1U << 18);
+	rv_csrs(c, &n, 0x100, 6);
+	li32(c, &n, 5, LOW_USR_VA);
+	c[n++] = rv_ld(7, 5, 0);
+	li32(c, &n, 5, DATA_GPA + 64);
+	c[n++] = rv_sd(7, 5, 16);
+	emit_srst(c, &n);
+
+	set_guest_sv39(RAM_BASE + CODE_OFF, 1UL << 8);
+	if (ioctl(vfd[0], KVM_RUN, 0)) {
+		perror("KVM_RUN");
+		exit(1);
+	}
+	uint64_t *out = (uint64_t *)(ram + DATA_OFF + 64);
+	ksft_test_result(out[0] == 3 && out[1] == 13 && out[2] == 0xfeedfacecafebeefULL,
+			 "U->S page fault injection and S->U SUM enforcement\n");
+	close(vfd[0]);
+	close(vmfd);
+	munmap(ram, RAM_SIZE);
+}
+
+static void test_onereg_list_sweep(void)
+{
+	struct kvm_reg_list *list;
+	int n, bad = 0;
+
+	setup_vm();
+	make_vcpu(0, RAM_BASE + CODE_OFF);
+	n = 1024;
+	list = calloc(1, sizeof(*list) + n * sizeof(uint64_t));
+	list->n = n;
+	if (ioctl(vfd[0], KVM_GET_REG_LIST, list)) {
+		bad++;
+	} else {
+		for (unsigned int i = 0; i < list->n; i++) {
+			uint64_t buf[2] = {0};
+			struct kvm_one_reg r = { .id = list->reg[i], .addr = (uint64_t)buf };
+
+			if (ioctl(vfd[0], KVM_GET_ONE_REG, &r)) {
+				fprintf(stderr, "GET_ONE_REG failed for id 0x%llx (errno %d)\n",
+					(unsigned long long)r.id, errno);
+				bad++;
+			}
+		}
+	}
+	ksft_test_result(bad == 0, "KVM_GET_REG_LIST -> KVM_GET_ONE_REG sweep (%d regs)", n);
+	free(list);
+	close(vfd[0]);
+	close(vmfd);
+	munmap(ram, RAM_SIZE);
+}
+
+int main(void)
+{
+	alarm(60);
+	ksft_print_header();
+	ksft_set_plan(7);
+
+	kvm_fd = open("/dev/kvm", O_RDWR);
+	if (kvm_fd < 0)
+		ksft_exit_skip("/dev/kvm not available\n");
+	if (access("/sys/module/kvm_pvm", F_OK) != 0)
+		ksft_exit_skip("kvm-pvm backend not loaded\n");
+
+	test_memslot_updates();
+	test_many_aliases_dirtylog();
+	test_concurrent_races();
+	test_fork_cow_isolation();
+	test_pvcs_invlpg_bounds();
+	test_u_to_s_and_sum_faults();
+	test_onereg_list_sweep();
+	close(kvm_fd);
+	ksft_finished();
+	return 0;
+}
diff --git a/tools/testing/selftests/kvm/riscv/pvm_test.c b/tools/testing/selftests/kvm/riscv/pvm_test.c
new file mode 100644
index 0000000000..ab9bbe31df
--- /dev/null
+++ b/tools/testing/selftests/kvm/riscv/pvm_test.c
@@ -0,0 +1,495 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * RISC-V KVM PVM (Pagetable-based Virtual Machine) selftest.
+ * Exercises the PVM backend without requiring the hardware Hypervisor (H)
+ * extension:
+ *   1. Bare-mode bootstrap, virtual S-CSR mediation, and SBI SRST exit.
+ *   2. KVM dirty logging (KVM_GET/CLEAR_DIRTY_LOG) with shadow write-protect.
+ *   3. mmu_notifier / rmap shadow invalidation on madvise(MADV_DONTNEED).
+ *   4. SMEP and reserved Sv39 PTE fault delivery (no host lockup).
+ *   5. 2-vCPU SMP bring-up via SBI HSM + SBI IPI/RFENCE shootdown.
+ */
+#define _GNU_SOURCE
+#include <stdio.h>
+#include <stdlib.h>
+#include <stdint.h>
+#include <string.h>
+#include <unistd.h>
+#include <fcntl.h>
+#include <errno.h>
+#include <pthread.h>
+#include <signal.h>
+#include <sys/ioctl.h>
+#include <sys/mman.h>
+#include <sys/wait.h>
+
+#include "kvm_util.h"
+#include "test_util.h"
+
+#define REG_RISCV_PC	(KVM_REG_RISCV | KVM_REG_SIZE_U64 | KVM_REG_RISCV_CORE | 0)
+#define RAM_BASE	0x80000000UL
+#define RAM_SIZE	(8UL << 20)
+#define NPAGES		(RAM_SIZE / 4096)
+#define BM_WORDS	(NPAGES / 64)
+#define CODE_OFF	0x200000UL
+
+static uint32_t rv_lui(int rd, uint32_t imm20)
+{
+	return (imm20 << 12) | (rd << 7) | 0x37;
+}
+
+static uint32_t rv_addi(int rd, int rs1, int imm)
+{
+	return (((uint32_t)imm & 0xfff) << 20) | (rs1 << 15) | (rd << 7) | 0x13;
+}
+
+static uint32_t rv_ld(int rd, int rs1, int imm)
+{
+	return (((uint32_t)imm & 0xfff) << 20) | (rs1 << 15) | (3 << 12) | (rd << 7) | 0x03;
+}
+
+static uint32_t rv_sd(int rs2, int rs1, int imm)
+{
+	uint32_t u = (uint32_t)imm & 0xfff;
+
+	return ((u >> 5) << 25) | (rs2 << 20) | (rs1 << 15) | (3 << 12) |
+	       ((u & 0x1f) << 7) | 0x23;
+}
+
+static uint32_t rv_csrrw(int rd, int csr, int rs1)
+{
+	return (csr << 20) | (rs1 << 15) | (1 << 12) | (rd << 7) | 0x73;
+}
+
+static uint32_t rv_csrrs(int rd, int csr, int rs1)
+{
+	return (csr << 20) | (rs1 << 15) | (2 << 12) | (rd << 7) | 0x73;
+}
+
+static void rv_li32(uint32_t *code, int *n, int rd, uint32_t val)
+{
+	int32_t lo = (int32_t)(val << 20) >> 20; /* sign-extended low 12 bits */
+	uint32_t hi = (uint32_t)((int64_t)val - lo) >> 12;
+
+	code[(*n)++] = rv_lui(rd, hi);
+	code[(*n)++] = rv_addi(rd, rd, lo);
+}
+
+static int kvm_fd;
+
+static int pvm_create_vm(uint8_t **ram_out, uint32_t mem_flags)
+{
+	uint8_t *ram;
+	struct kvm_userspace_memory_region mem = {
+		.slot = 0,
+		.flags = mem_flags,
+		.guest_phys_addr = RAM_BASE,
+		.memory_size = RAM_SIZE,
+	};
+	int vmfd;
+
+	vmfd = ioctl(kvm_fd, KVM_CREATE_VM, 0);
+	{
+		struct kvm_enable_cap cap = {
+			.cap = KVM_CAP_MANUAL_DIRTY_LOG_PROTECT2,
+			.args = { KVM_DIRTY_LOG_MANUAL_PROTECT_ENABLE },
+		};
+		ioctl(vmfd, KVM_ENABLE_CAP, &cap);
+	}
+	TEST_ASSERT(vmfd >= 0, "KVM_CREATE_VM failed: %d", errno);
+
+	ram = mmap(NULL, RAM_SIZE, PROT_READ | PROT_WRITE,
+		   MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
+	TEST_ASSERT(ram != MAP_FAILED, "mmap failed");
+	memset(ram, 0, RAM_SIZE);
+	mem.userspace_addr = (uintptr_t)ram;
+	TEST_ASSERT(!ioctl(vmfd, KVM_SET_USER_MEMORY_REGION, &mem),
+		    "KVM_SET_USER_MEMORY_REGION failed: %d", errno);
+	*ram_out = ram;
+	return vmfd;
+}
+
+static int pvm_create_vcpu(int vmfd, int id, unsigned long pc, struct kvm_run **run_out)
+{
+	struct kvm_one_reg reg = { .id = REG_RISCV_PC, .addr = (uintptr_t)&pc };
+	int vfd, sz;
+	struct kvm_run *run;
+
+	vfd = ioctl(vmfd, KVM_CREATE_VCPU, id);
+	TEST_ASSERT(vfd >= 0, "KVM_CREATE_VCPU(%d) failed: %d", id, errno);
+	sz = ioctl(kvm_fd, KVM_GET_VCPU_MMAP_SIZE, 0);
+	run = mmap(NULL, sz, PROT_READ | PROT_WRITE, MAP_SHARED, vfd, 0);
+	TEST_ASSERT(run != MAP_FAILED, "vcpu mmap failed");
+	TEST_ASSERT(!ioctl(vfd, KVM_SET_ONE_REG, &reg), "SET pc failed: %d", errno);
+	*run_out = run;
+	return vfd;
+}
+
+static void emit_srst(uint32_t *code, int *n)
+{
+	rv_li32(code, n, 17, 0x53525354);
+	code[(*n)++] = rv_addi(16, 0, 0);
+	code[(*n)++] = rv_addi(10, 0, 0);
+	code[(*n)++] = rv_addi(11, 0, 0);
+	code[(*n)++] = 0x00000073;
+}
+
+static void run_until_shutdown(int vfd, struct kvm_run *run)
+{
+	TEST_ASSERT(!ioctl(vfd, KVM_RUN, 0), "KVM_RUN failed: %d", errno);
+	TEST_ASSERT(run->exit_reason == KVM_EXIT_SYSTEM_EVENT,
+		    "Expected KVM_EXIT_SYSTEM_EVENT, got %d", run->exit_reason);
+	TEST_ASSERT(run->system_event.type == KVM_SYSTEM_EVENT_SHUTDOWN,
+		    "Expected SHUTDOWN event, got %u", run->system_event.type);
+}
+
+/* 1. Bare-mode bootstrap, virtual S-CSR read/write, and SRST shutdown */
+static void test_bootstrap_csr_srst(void)
+{
+	uint8_t *ram;
+	uint32_t *code;
+	int vmfd, vfd, n = 0;
+	struct kvm_run *run;
+
+	vmfd = pvm_create_vm(&ram, 0);
+	code = (uint32_t *)(ram + CODE_OFF);
+	vfd = pvm_create_vcpu(vmfd, 0, RAM_BASE + CODE_OFF, &run);
+
+	/* t0 = 0x80201000 (zero-extended); csrw stvec, t0; csrr t1, stvec; sd t1, 0(t0) */
+	code[n++] = rv_lui(5, 0x80021); code[n++] = 0x02029293; code[n++] = 0x0202d293;
+	code[n++] = rv_csrrw(0, 0x105, 5);
+	code[n++] = rv_csrrs(6, 0x105, 0);
+	code[n++] = rv_sd(6, 5, 0);
+	emit_srst(code, &n);
+
+	run_until_shutdown(vfd, run);
+	TEST_ASSERT(*(uint64_t *)(ram + 0x21000) == RAM_BASE + 0x21000,
+		    "Virtual stvec readback mismatch: 0x%lx", *(uint64_t *)(ram + 0x21000));
+	close(vfd); close(vmfd); munmap(ram, RAM_SIZE);
+}
+
+/* 2. KVM dirty logging across two rounds of KVM_GET/CLEAR_DIRTY_LOG */
+static void test_dirty_logging(void)
+{
+	uint8_t *ram;
+	uint32_t *code;
+	int vmfd, vfd;
+	struct kvm_run *run;
+
+	vmfd = pvm_create_vm(&ram, KVM_MEM_LOG_DIRTY_PAGES);
+	code = (uint32_t *)(ram + CODE_OFF);
+	vfd = pvm_create_vcpu(vmfd, 0, RAM_BASE + CODE_OFF, &run);
+
+	for (int round = 1; round <= 2; round++) {
+		int pages[2] = { round == 1 ? 0x21 : 0x22, round == 1 ? 0x23 : 0x24 };
+		uint64_t bm[BM_WORDS] = { 0 };
+		struct kvm_dirty_log log = { .slot = 0, .dirty_bitmap = bm };
+
+		struct kvm_clear_dirty_log clr = {
+			.slot = 0, .num_pages = NPAGES, .first_page = 0, .dirty_bitmap = bm,
+		};
+		unsigned long pc = RAM_BASE + CODE_OFF;
+		struct kvm_one_reg reg = { .id = REG_RISCV_PC, .addr = (uintptr_t)&pc };
+		int n = 0;
+
+		for (int i = 0; i < 2; i++) {
+			code[n++] = rv_lui(5, 0x80000 + pages[i]);
+			code[n++] = 0x02029293; code[n++] = 0x0202d293;
+			code[n++] = rv_addi(6, 0, 0x55);
+			code[n++] = rv_sd(6, 5, 0);
+		}
+		emit_srst(code, &n);
+		TEST_ASSERT(!ioctl(vfd, KVM_SET_ONE_REG, &reg), "SET pc failed");
+		run_until_shutdown(vfd, run);
+
+		TEST_ASSERT(!ioctl(vmfd, KVM_GET_DIRTY_LOG, &log), "KVM_GET_DIRTY_LOG failed");
+		for (int i = 0; i < 2; i++)
+			TEST_ASSERT(bm[pages[i] / 64] & (1ULL << (pages[i] % 64)),
+				    "Round %d: page 0x%x not logged dirty", round, pages[i]);
+		TEST_ASSERT(!ioctl(vmfd, KVM_CLEAR_DIRTY_LOG, &clr), "KVM_CLEAR_DIRTY_LOG failed");
+		memset(bm, 0, sizeof(bm));
+		TEST_ASSERT(!ioctl(vmfd, KVM_GET_DIRTY_LOG, &log), "KVM_GET_DIRTY_LOG failed");
+		for (int w = 0; w < BM_WORDS; w++)
+			TEST_ASSERT(bm[w] == 0, "Dirty bitmap not cleared at word %d", w);
+	}
+	close(vfd); close(vmfd); munmap(ram, RAM_SIZE);
+}
+
+/* 3. mmu_notifier / rmap invalidation on madvise(MADV_DONTNEED) */
+static void test_mmu_notifier_rmap(void)
+{
+	uint8_t *ram;
+	uint32_t *code;
+	int vmfd, vfd;
+	struct kvm_run *run;
+
+	vmfd = pvm_create_vm(&ram, 0);
+	code = (uint32_t *)(ram + CODE_OFF);
+	vfd = pvm_create_vcpu(vmfd, 0, RAM_BASE + CODE_OFF, &run);
+
+	for (int round = 1; round <= 2; round++) {
+		int out_page = 0x22 + round;
+		unsigned long pc = RAM_BASE + CODE_OFF;
+		struct kvm_one_reg reg = { .id = REG_RISCV_PC, .addr = (uintptr_t)&pc };
+		uint64_t expected = (round == 1) ? 0xAA : 0xBB;
+		int n = 0;
+
+		*(uint64_t *)(ram + 0x21000) = expected;
+		*(uint64_t *)(ram + ((unsigned long)out_page << 12)) = 0;
+
+		code[n++] = rv_lui(5, 0x80021); code[n++] = 0x02029293; code[n++] = 0x0202d293;
+		code[n++] = rv_lui(6, 0x80000 + out_page); code[n++] = 0x02031313; code[n++] = 0x02035313;
+		code[n++] = rv_ld(7, 5, 0);
+		code[n++] = rv_sd(7, 6, 0);
+		code[n++] = rv_sd(7, 5, 8); /* pin writable mapping too */
+		emit_srst(code, &n);
+
+		TEST_ASSERT(!ioctl(vfd, KVM_SET_ONE_REG, &reg), "SET pc failed");
+		run_until_shutdown(vfd, run);
+		TEST_ASSERT(*(uint64_t *)(ram + ((unsigned long)out_page << 12)) == expected,
+			    "Round %d: stale shadow mapping after madvise", round);
+		if (round == 1)
+			TEST_ASSERT(!madvise(ram + 0x21000, 0x1000, MADV_DONTNEED),
+				    "madvise(MADV_DONTNEED) failed");
+	}
+	close(vfd); close(vmfd); munmap(ram, RAM_SIZE);
+}
+
+/* 4. SMEP and reserved Sv39 PTE must fault to the guest, never lock the host */
+static void test_smep_reserved_pte(void)
+{
+	uint8_t *ram;
+	uint32_t *code;
+	uint64_t *pgd, *l1_low, *l0, *l1_hi;
+	unsigned long pc = RAM_BASE + CODE_OFF;
+	struct kvm_one_reg reg = { .id = REG_RISCV_PC, .addr = (uintptr_t)&pc };
+	int vmfd, vfd, n = 0, a0, f1, a1, f2, trap_idx, bne_idx, skip_idx;
+	struct kvm_run *run;
+	unsigned long s11 = 0, t3 = 0;
+
+	vmfd = pvm_create_vm(&ram, 0);
+	vfd = pvm_create_vcpu(vmfd, 0, pc, &run);
+	code = (uint32_t *)(ram + CODE_OFF);
+	pgd = (uint64_t *)(ram + 0x300000);
+	l1_low = (uint64_t *)(ram + 0x301000);
+	l0 = (uint64_t *)(ram + 0x302000);
+	l1_hi = (uint64_t *)(ram + 0x303000);
+
+	pgd[2] = ((0x80000000UL >> 12) << 10) | 0x0f;
+	pgd[0] = (((RAM_BASE + 0x301000) >> 12) << 10) | 1;
+	l1_low[0] = (((RAM_BASE + 0x302000) >> 12) << 10) | 1;
+	l0[0x10] = (((RAM_BASE + 0x304000) >> 12) << 10) | 0x1f; /* U|R|X|V */
+	l0[0x20] = (((RAM_BASE + 0x305000) >> 12) << 10) | 0x05; /* V|W (reserved) */
+	pgd[256] = (((RAM_BASE + 0x303000) >> 12) << 10) | 1;
+	l1_hi[1] = (((RAM_BASE + 0x200000) >> 12) << 10) | 0x0f;
+	*(uint32_t *)(ram + 0x304000) = 0x00008067;
+
+	a0 = n; code[n++] = 0x00000297;
+	f1 = n; code[n++] = rv_addi(5, 5, 0); code[n++] = rv_ld(5, 5, 0);
+	code[n++] = rv_csrrw(0, 0x105, 5);
+	code[n++] = rv_addi(27, 0, 0);
+	a1 = n; code[n++] = 0x00000297;
+	f2 = n; code[n++] = rv_addi(5, 5, 0); code[n++] = rv_ld(5, 5, 0);
+	code[n++] = rv_csrrw(0, 0x180, 5);
+	code[n++] = 0x12000073; /* sfence.vma */
+
+	/* SMEP: S-mode fetch from user VA 0x10000 */
+	code[n++] = rv_addi(5, 0, 0x10); code[n++] = 0x00c29293; code[n++] = 0x000280e7;
+	/* Reserved PTE store to VA 0x20000 */
+	code[n++] = rv_addi(5, 0, 0x20); code[n++] = 0x00c29293; code[n++] = rv_sd(27, 5, 0);
+	emit_srst(code, &n);
+
+	trap_idx = n;
+	code[n++] = rv_csrrs(28, 0x142, 0);
+	code[n++] = rv_addi(27, 27, 1);
+	code[n++] = rv_csrrs(29, 0x141, 0);
+	code[n++] = rv_addi(29, 29, 4);
+	code[n++] = rv_addi(30, 0, 1);
+	bne_idx = n; code[n++] = 0;
+	code[n++] = rv_lui(29, 0x80200);
+	code[n++] = 0x020e9e93; code[n++] = 0x020ede93;
+	code[n++] = rv_addi(29, 29, 0x34);
+	skip_idx = n;
+	{
+		uint32_t imm = (skip_idx - bne_idx) * 4;
+
+		code[bne_idx] = (((imm >> 12) & 1) << 31) | (((imm >> 5) & 0x3f) << 25) |
+				(30 << 20) | (27 << 15) | (1 << 12) |
+				(((imm >> 1) & 0xf) << 8) | (((imm >> 11) & 1) << 7) | 0x63;
+	}
+	code[n++] = rv_csrrw(0, 0x141, 29);
+	code[n++] = 0x10200073; /* sret */
+
+	*(uint64_t *)(ram + CODE_OFF + 0x100) = 0xffffffc000200000UL + trap_idx * 4;
+	*(uint64_t *)(ram + CODE_OFF + 0x108) = (8ULL << 60) | ((RAM_BASE + 0x300000) >> 12);
+	code[f1] = rv_addi(5, 5, 0x100 - a0 * 4);
+	code[f2] = rv_addi(5, 5, 0x108 - a1 * 4);
+
+	run_until_shutdown(vfd, run);
+	reg.id = REG_RISCV_PC + 27; reg.addr = (uintptr_t)&s11;
+	ioctl(vfd, KVM_GET_ONE_REG, &reg);
+	reg.id = REG_RISCV_PC + 28; reg.addr = (uintptr_t)&t3;
+	ioctl(vfd, KVM_GET_ONE_REG, &reg);
+	TEST_ASSERT(s11 == 2 && t3 == 15, "Expected 2 guest faults (last=15), got %lu/%lu", s11, t3);
+	close(vfd); close(vmfd); munmap(ram, RAM_SIZE);
+}
+
+struct smp_ctx {
+	int vfd[2];
+
+	uint8_t *ram;
+};
+
+static void *smp_vcpu_thread(void *arg)
+{
+	struct smp_ctx *ctx = arg;
+	struct kvm_run *run;
+	int sz = ioctl(kvm_fd, KVM_GET_VCPU_MMAP_SIZE, 0);
+
+	run = mmap(NULL, sz, PROT_READ | PROT_WRITE, MAP_SHARED, ctx->vfd[1], 0);
+	while (1) {
+		if (ioctl(ctx->vfd[1], KVM_RUN, 0) < 0) {
+			if (errno == EINTR)
+				continue;
+			break;
+		}
+		if (run->exit_reason == KVM_EXIT_SYSTEM_EVENT)
+			break;
+	}
+	return NULL;
+}
+
+static void on_usr1(int sig) { (void)sig; }
+
+/* 5. 2-vCPU SMP: HSM hart_start + shared counter + SBI IPI/RFENCE */
+static void test_smp_hsm_ipi_rfence(void)
+{
+	struct sigaction sa = { .sa_handler = on_usr1, .sa_flags = 0 };
+	struct smp_ctx ctx;
+	struct kvm_run *run0;
+
+	pthread_t th;
+	uint32_t *c0, *c1;
+
+	volatile uint64_t *shared;
+	int vmfd, n;
+
+	sigemptyset(&sa.sa_mask);
+	sigaction(SIGUSR1, &sa, NULL);
+
+	vmfd = pvm_create_vm(&ctx.ram, 0);
+	shared = (volatile uint64_t *)(ctx.ram + 0x300000);
+	shared[0] = 0;
+	shared[1] = 0;
+
+	/* CPU0: hart_start(1, 0x80201000, 0); wait shared[1]>=1; RFENCE+IPI; wait shared[1]>=64; SRST */
+	c0 = (uint32_t *)(ctx.ram + CODE_OFF);
+	n = 0;
+	rv_li32(c0, &n, 17, 0x48534d);
+	c0[n++] = rv_addi(16, 0, 0); c0[n++] = rv_addi(10, 0, 1);
+	c0[n++] = rv_lui(11, 0x80201); c0[n++] = 0x02059593; c0[n++] = 0x0205d593;
+	c0[n++] = rv_addi(12, 0, 0); c0[n++] = 0x00000073;
+	c0[n++] = rv_lui(5, 0x80300); c0[n++] = 0x02029293; c0[n++] = 0x0202d293;
+	c0[n++] = rv_sd(10, 5, 0); /* shared[0] = hart_start sbiret.error */
+	c0[n++] = rv_ld(6, 5, 8);
+	c0[n++] = 0x00031463; /* bne t1, zero, +8 -> falls through when shared[1]!=0 */
+	c0[n++] = 0xff5ff06f; /* j w1 */
+	for (int i = 0; i < 32; i++) {
+		/* SBI RFENCE(mask=3, base=0) */
+		rv_li32(c0, &n, 17, 0x52464e43);
+		c0[n++] = rv_addi(16, 0, 0); c0[n++] = rv_addi(10, 0, 3); c0[n++] = rv_addi(11, 0, 0);
+		c0[n++] = 0x00000073;
+		/* SBI IPI(mask=3, base=0) */
+		rv_li32(c0, &n, 17, 0x735049);
+		c0[n++] = rv_addi(16, 0, 0); c0[n++] = rv_addi(10, 0, 3); c0[n++] = rv_addi(11, 0, 0);
+		c0[n++] = 0x00000073;
+	}
+	/* Bounded wait until AP has written shared[1] >= 65 */
+	c0[n++] = rv_addi(7, 0, 64);
+	rv_li32(c0, &n, 28, 2000000);
+	int w2 = n;
+	c0[n++] = rv_ld(6, 5, 8);
+	int bge_idx = n; c0[n++] = 0;
+
+	c0[n++] = rv_addi(28, 28, -1);
+	{
+		uint32_t off = (uint32_t)((w2 - n) * 4);
+
+		c0[n++] = (((off >> 12) & 1) << 31) | (((off >> 5) & 0x3f) << 25) |
+			  (0 << 20) | (28 << 15) | (1 << 12) |
+			  (((off >> 1) & 0xf) << 8) | (((off >> 11) & 1) << 7) | 0x63;
+	}
+	int done_idx = n;
+
+	{
+		uint32_t off1 = (done_idx - bge_idx) * 4;
+
+		c0[bge_idx] = (((off1 >> 12) & 1) << 31) | (((off1 >> 5) & 0x3f) << 25) |
+			      (7 << 20) | (6 << 15) | (5 << 12) |
+			      (((off1 >> 1) & 0xf) << 8) | (((off1 >> 11) & 1) << 7) | 0x63;
+	}
+	emit_srst(c0, &n);
+
+	/* CPU1: write shared[1] 1..64 */
+	c1 = (uint32_t *)(ctx.ram + CODE_OFF + 0x1000);
+	n = 0;
+	c1[n++] = rv_lui(5, 0x80300); c1[n++] = 0x02029293; c1[n++] = 0x0202d293;
+	c1[n++] = rv_addi(6, 0, 1);
+	int l1 = n;
+
+	c1[n++] = rv_sd(6, 5, 8);
+	c1[n++] = rv_addi(6, 6, 1);
+	c1[n++] = rv_addi(7, 0, 65);
+	/* blt t1, t2, l1 */
+	{
+		uint32_t off = (uint32_t)((l1 - n) * 4);
+
+		c1[n++] = (((off >> 12) & 1) << 31) | (((off >> 5) & 0x3f) << 25) |
+			  (7 << 20) | (6 << 15) | (4 << 12) |
+			  (((off >> 1) & 0xf) << 8) | (((off >> 11) & 1) << 7) | 0x63;
+	}
+	emit_srst(c1, &n);
+
+	ctx.vfd[0] = pvm_create_vcpu(vmfd, 0, RAM_BASE + CODE_OFF, &run0);
+	ctx.vfd[1] = pvm_create_vcpu(vmfd, 1, RAM_BASE + CODE_OFF + 0x1000, &run0);
+	TEST_ASSERT(!pthread_create(&th, NULL, smp_vcpu_thread, &ctx), "pthread_create failed");
+
+	run0 = mmap(NULL, ioctl(kvm_fd, KVM_GET_VCPU_MMAP_SIZE, 0), PROT_READ | PROT_WRITE, MAP_SHARED, ctx.vfd[0], 0);
+	for (int i = 0; i < 1000; i++) {
+		TEST_ASSERT(!ioctl(ctx.vfd[0], KVM_RUN, 0), "CPU0 KVM_RUN failed: %d", errno);
+		if (run0->exit_reason == KVM_EXIT_SYSTEM_EVENT)
+			break;
+	}
+	TEST_ASSERT(shared[1] == 64, "AP did not execute via HSM hart_start (shared=%lu)", shared[1]);
+	pthread_kill(th, SIGUSR1);
+	pthread_join(th, NULL);
+	close(ctx.vfd[0]); close(ctx.vfd[1]); close(vmfd); munmap(ctx.ram, RAM_SIZE);
+}
+
+int main(void)
+{
+	kvm_fd = open("/dev/kvm", O_RDWR);
+	if (kvm_fd < 0)
+		ksft_exit_skip("/dev/kvm not available\n");
+	if (!kvm_has_cap(KVM_CAP_MANUAL_DIRTY_LOG_PROTECT2))
+		ksft_exit_skip("RISC-V PVM backend not loaded\n");
+
+	alarm(3);
+	ksft_print_header();
+	ksft_set_plan(5);
+
+	test_bootstrap_csr_srst();
+	ksft_test_result_pass("bootstrap_csr_srst\n");
+	test_dirty_logging();
+	ksft_test_result_pass("dirty_logging\n");
+	test_mmu_notifier_rmap();
+	ksft_test_result_pass("mmu_notifier_rmap\n");
+	test_smep_reserved_pte();
+	ksft_test_result_pass("smep_reserved_pte\n");
+	test_smp_hsm_ipi_rfence();
+	ksft_test_result_pass("smp_hsm_ipi_rfence\n");
+
+	close(kvm_fd);
+	ksft_finished();
+	return 0;
+}
-- 
2.43.0

