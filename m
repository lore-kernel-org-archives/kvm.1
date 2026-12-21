Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797840606;
	b=vTrgzIy12QBgBxijklZ4nsfsnbhgGxXvr+1Mzj8kvzWUO5hTcACo4nEjpFPhWbLvv1g0
	 /x0E9SJVl73D6D4TQJ6KL9+xFELcVAAjUWfSlCxsw9OSmERRjAGuubRWZhCCQhUmA4Hj4
	 Lo3cYeJE7+zzGVmHfQ7mJw6iozSsYP8wHyxYL9Ryl6PTPO/xYu3bloEXFGwO+QxgN8M49
	 jG9YwVZTmW0dzjW/RFB2Z0Gpuly1cMriYHgbGF07vxP5P+Wph2E4Z655c0hyk4vxdTJNJ
	 jf3WgMSwjAuNFPQuLjbcp+Wkb7UmpGHAZ2dUaGZfvwDdT2u0s1hodmqVHlcfLDsCNyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840606;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XqXk83i9OEYHBiDj1AvM78rJFlCHnrch4dyqsPzXEU0=;
	b=1FvzhaeKo8A/6u24vZMToEjCBGp6lPm2u/wHkOH2luNq9cx/VzpgOgJQ4NcVu8McXJHI
	 V6Ri3LWJMz6rEkUNKYOFsWu9FW9k5gVMm5VkgQesMsSdfpbNbrI0ogrOxVdKHcCsUpZF0
	 iVIGp4x53/PmeqxKd7CpART7DfcNwgjI5ZvVC2TE7qex6xq3n4bWyRqdMyL8Qp3kxxjFf
	 3w3Cj7nIJqoSp/levBDKQA5yiZFzu0HaodTVQQQ1E02XKiDWg/MYDCzfFqMXUo5UKfVm2
	 3wnxTimUqnplWCHXgFQAzih5ezgamM86rTgwn0TPnSVBgLDSNDYhi5bG1diqjC4892A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bg73PyJE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F044606A31A
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 08:10:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bg73PyJE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E13751F000D9;
	Mon, 21 Dec 2026 08:10:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797840606;
	bh=XqXk83i9OEYHBiDj1AvM78rJFlCHnrch4dyqsPzXEU0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bg73PyJEbrBNikqOtwl9K5PY3iLjIN5INaAcZUUsVTfE1HkbRktuNZNTtRM6B/tiO
	 nUrAyUUdQ08UunkqJ8kxSGefUyrYaFg6u2daqQTOHhuS0uqYeJz60vlqOXeQAmzTCL
	 D+dISSODC/41TrgBBw5h3VaKAsx2iYBZ8A3XpK6EClMhmpuDgGCzMxvadym7DvOm7b
	 JjR0b76E4UPiSkFx88tnAr/iko+XjPYyuFWiJueobwO+PnpejZVJI9POgdP4giv64v
	 76oMCq2Ah9wGPtXbaRk5uExiEOXTQ1v4wS8erJ/LDbh8Br9OX5tlakLC0z28F0pR9Q
	 KO4SpVoSlVGZA==
Message-ID: <sashiko-outbox-281186@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 10/10] KVM: riscv: Add PVM selftests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruoqing He" <ruoqing.he@lingcage.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261221073645.3768556-11-ruoqing.he@lingcage.com>
References: <20261221073645.3768556-1-ruoqing.he@lingcage.com>
 <20261221073645.3768556-11-ruoqing.he@lingcage.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 08:10:05 +0000

Thank you for your contribution! Sashiko AI review found 31 potential
issues to consider:
- [High] KVM: riscv: use-after-put and wrong ADUE bit check in
  pvm_guest_walk()
- [High] KVM: riscv: hrtimer_cancel() on soft hrtimer in atomic trap
  context
- [Medium] selftests: kvm/riscv: /sys/module/kvm_pvm check skips
  built-in PVM tests
- [Medium] selftests: kvm/riscv: unaligned RAM, unchecked MADV_COLLAPSE
  in pvm_huge_test
- [Medium] selftests/kvm: unaligned guest RAM mmap() breaks 2 MiB shadow
  hugepages
- [Medium] selftests/kvm: stack overflow and flex-array bug in
  read_vm_stats()
- [Medium] selftests/kvm: false pass in test_fork_cow_isolation() on
  fork/write failure
- [Medium] selftests/kvm: concurrent mprotect(PROT_READ) fails vcpu1 in
  pvm_race_test
- [Medium] selftests/kvm: leaked kvm_run VMAs pin zombie VMs in
  pvm_race_test
- [Medium] selftests/kvm: eager 320 MiB memset() faults 1.92 GiB in
  pvm_race_test
- [Medium] selftests/kvm: pvm_test fails to skip on non-PVM H-extension
  KVM hosts
- [Medium] selftests/kvm: /sys/module/kvm_pvm check skips when
  CONFIG_KVM_PVM=3Dy
- [Medium] selftests/kvm: overly tight alarm(3) timeout across 5 tests
  in pvm_test
- [Medium] selftests/kvm: non-terminating EINTR loop and unchecked exits
  in pvm_test.c
- [Medium] selftests/kvm: missing RISC-V icache flush after guest code
  rewrite
- [Medium] selftests/kvm: missing Sv39 A/D bits in
  test_smep_reserved_pte()
- [Low] selftests: kvm/riscv: TAP plan mismatch and bare exit() in PVM
  tests
- [Low] selftests/kvm: duplicated RISC-V emitters and reimplemented
  libkvm helpers
- [Low] selftests/kvm: closed stats_fd read before setup_vm() in
  pvm_huge_test
- [Low] selftests/kvm: leaked kvm_run VMA and unchecked close in
  teardown_vm()
- [Low] selftests/kvm: unchecked KVM ioctl and mmap() calls in
  setup_vm()
- [Low] selftests/kvm: errno.h included before SPDX header and
  _GNU_SOURCE
- [Low] selftests/kvm: unchecked KVM_RUN in test_memslot_updates()
- [Low] selftests/kvm: broken TAP newline and fixed reg list in
  pvm_race_test
- [Low] selftests/kvm: unchecked allocations and fork() in pvm_race_test
- [Low] selftests/kvm: non-atomic race_errors and volatile flags in
  pvm_race_test
- [Low] selftests/kvm: pvm_create_vm() clobbers errno and ignores
  KVM_ENABLE_CAP
- [Low] selftests/kvm: overly short alarm(3) timeout in pvm_test.c
  main()
- [Low] selftests/kvm: leaked and unchecked kvm_run mmaps in pvm_test.c
- [Low] selftests/kvm: shared[1] read before pthread_join() in
  pvm_test.c
- [Low] selftests/kvm: wrong JAL offset (-12 vs -8) in pvm_test.c
  spin-wait
--

commit 3c102af0c6fe4ae2062a2c473206d1339a34640c
Author: Ruoqing He <ruoqing.he@lingcage.com>

KVM: riscv: Add PVM selftests

This commit adds three RISC-V KVM selftests (pvm_test, pvm_huge_test, and
pvm_race_test) to tools/testing/selftests/kvm/Makefile.kvm to exercise the
PVM backend.

> diff --git a/tools/testing/selftests/kvm/riscv/pvm_huge_test.c b/tools/te=
sting/selftests/kvm/riscv/pvm_huge_test.c
> new file mode 100644
> index 0000000000000..508c7f2fb26c5
> --- /dev/null
> +++ b/tools/testing/selftests/kvm/riscv/pvm_huge_test.c

[ ... ]

> +static uint32_t rv_lui(int rd, uint32_t imm20)
> +{
> +	return (imm20 << 12) | (rd << 7) | 0x37;
> +}

[Severity: Low]
Could the duplicated RISC-V instruction emitters (rv_lui(), rv_addi(),
rv_ld(), rv_sd(), li32()/rv_li32(), emit_srst()) and VM setup helpers across
pvm_huge_test.c, pvm_race_test.c, and pvm_test.c be factored into a shared
header?  The copies have already diverged (rv_li32() in pvm_test.c omits the
32-bit zero-extension that li32() performs in the other two files).

Also, Makefile.kvm already links all KVM selftests against lib/kvm_util.c
and lib/test_util.c, so pvm_huge_test.c can reuse read_stats_descriptors(),
read_stat_data(), and kvm_get_stat() instead of hand-rolling read_vm_stats(=
),
and thp_configured() instead of checking sysfs directly.

[ ... ]

> +static void read_vm_stats(int stats_fd, const char *key_mapped, const ch=
ar *key_split,
> +			  long long *mapped, long long *split)
> +{
> +	struct kvm_stats_header hdr;
> +	struct kvm_stats_desc descs[64];
> +	uint64_t values[64];
> +	size_t desc_sz;
> +
> +	*mapped =3D *split =3D 0;
> +	if (stats_fd < 0)
> +		return;
> +	if (pread(stats_fd, &hdr, sizeof(hdr), 0) !=3D sizeof(hdr))
> +		return;
> +	if (hdr.num_desc > 64)
> +		return;
> +	desc_sz =3D sizeof(struct kvm_stats_desc) + hdr.name_size;
> +	if (pread(stats_fd, descs, hdr.num_desc * desc_sz, hdr.desc_offset) < 0)
> +		return;
> +	if (pread(stats_fd, values, hdr.num_desc * sizeof(uint64_t), hdr.data_o=
ffset) < 0)
> +		return;

[Severity: Medium]
Can this overflow descs[] on the stack and fail to build under Clang?

In UAPI (include/uapi/linux/kvm.h), struct kvm_stats_desc ends with
__DECLARE_FLEX_ARRAY(char, name), so declaring an array of it is invalid
ISO C and only allocates 64 * 16 =3D 1024 bytes.  With a 48-byte name_size
(desc_sz =3D=3D 64), hdr.num_desc * desc_sz can read up to 4096 bytes into =
that
1024-byte stack buffer whenever hdr.num_desc exceeds 16.

Both pread() calls also ignore short reads, leaving descs and values
partially uninitialized, and values[i] ignores desc->offset and desc->size.

[ ... ]

> +static void setup_vm(void)
> +{
> +	struct kvm_userspace_memory_region mr =3D {0};
> +	int mmap_sz;
> +
> +	vmfd =3D ioctl(kvm_fd, KVM_CREATE_VM, 0);
> +	ram =3D mmap(NULL, RAM_SIZE, PROT_READ | PROT_WRITE,
> +		   MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);

[Severity: Medium]
Can an unaligned address from mmap() cause both hugepage tests to fail
spuriously?

Plain anonymous mmap() only guarantees 4 KiB alignment, while
madvise_collapse() only collapses 2 MiB-aligned ranges.  When ram is not
2 MiB-aligned, ram + DATA_OFF straddles PMD boundaries and
pvm_map_huge_leaf() in arch/riscv/kvm/pvm/host_mmu.c rejects it with
-EAGAIN because pfn0 is not 2 MiB-aligned, leaving pvm_shadow_huge_mapped
at 0.  Over-allocating and aligning the memslot base to 2 MiB would avoid
this.

> +	madvise(ram, RAM_SIZE, MADV_HUGEPAGE);
> +	memset(ram, 0, RAM_SIZE);
> +	/* Synchronously collapse into THPs so the test does not depend on defr=
ag */
> +	(void)madvise(ram, RAM_SIZE, MADV_COLLAPSE);

[Severity: Medium]
Does discarding the MADV_COLLAPSE return value turn missing THP backing
into false test failures, and does MADV_COLLAPSE fail to compile on glibc
older than 2.37?

main() only checks whether /sys/kernel/mm/transparent_hugepage/enabled is
readable (which is true even when THP is set to never), so if MADV_COLLAPSE
fails under fragmentation or disabled THP the test silently runs on 4 KiB
pages and fails instead of skipping.  In addition, pvm_huge_test.c includes
<sys/mman.h> without <linux/mman.h>, where MADV_COLLAPSE is defined for
older glibc headers.

[ ... ]

> +	vfd =3D ioctl(vmfd, KVM_CREATE_VCPU, 0);
> +	mmap_sz =3D ioctl(kvm_fd, KVM_GET_VCPU_MMAP_SIZE, 0);
> +	run =3D mmap(NULL, mmap_sz, PROT_READ | PROT_WRITE, MAP_SHARED, vfd, 0);

[Severity: Low]
Should setup_vm() check the return values of KVM_CREATE_VM, ram =3D mmap(),
KVM_CREATE_VCPU, KVM_GET_VCPU_MMAP_SIZE, and run =3D mmap()?  If any of the=
se
fail, setup_vm() or run_guest() dereferences MAP_FAILED and crashes with
SIGSEGV instead of reporting a setup error.

> +static void teardown_vm(void)
> +{
> +	close(stats_fd);
> +	close(vfd);
> +	close(vmfd);
> +	munmap(ram, RAM_SIZE);
> +}

[Severity: Low]
Does teardown_vm() leak the kvm_run mapping and keep the previous VM alive
during the next test?

The MAP_SHARED VMA holds a reference on the vCPU file, so without calling
munmap(run, mmap_sz), kvm_vcpu_release() and kvm_put_kvm() do not run until
process exit.  teardown_vm() also calls close(stats_fd) unconditionally even
if KVM_GET_STATS_FD failed and leaves the closed fds in the globals.

[ ... ]

> +static void test_huge_madvise_split(long long m0, long long s0)
> +{
> +	volatile uint64_t *res;
> +	long long m1 =3D 0, s1 =3D 0, m2, s2, m3, s3;
> +	uint64_t first;
> +	uint32_t *c;
> +	int n =3D 0;
> +
> +	read_vm_stats(stats_fd, "pvm_shadow_huge_mapped", "pvm_shadow_huge_spli=
t", &m1, &s1);
> +	setup_vm();

[Severity: Low]
Does read_vm_stats() here read from the already-closed stats_fd left behind
by test_huge_dirty_split()?  teardown_vm() closed stats_fd at the end of the
first test, so pread() fails with EBADF until setup_vm() opens a new one.
The m0 and s0 parameters are also unused.

[ ... ]

> +	ksft_print_header();
> +	ksft_set_plan(2);
> +
> +	kvm_fd =3D open("/dev/kvm", O_RDWR);
> +	if (kvm_fd < 0)
> +		ksft_exit_skip("/dev/kvm not available\n");

[Severity: Low]
Does calling ksft_set_plan() before the prerequisite ksft_exit_skip() checks
produce a TAP plan mismatch on skip?

In tools/testing/selftests/kselftest.h, ksft_exit_skip() only emits
"1..0 # SKIP" when no plan has been set yet; once ksft_set_plan() is called,
it emits a single skip against a 1..2 plan (and 1..7 in pvm_race_test.c).
Several error paths in pvm_huge_test.c and pvm_race_test.c also call bare
perror()/exit(1) instead of kselftest reporting wrappers, and pvm_test.c
mixes ksft_set_plan(5) with TEST_ASSERT() which exits without TAP failure
lines.

> +	if (access("/sys/module/kvm_pvm", F_OK) !=3D 0)
> +		ksft_exit_skip("kvm-pvm backend not loaded\n");

[Severity: Medium]
Will this skip pvm_huge_test unconditionally when CONFIG_KVM_PVM=3Dy?

KVM_PVM is a tristate option and defines no module_param() or
MODULE_VERSION(), so param_sysfs_builtin() in kernel/params.c never creates
/sys/module/kvm_pvm when the backend is built into the kernel.

> diff --git a/tools/testing/selftests/kvm/riscv/pvm_race_test.c b/tools/te=
sting/selftests/kvm/riscv/pvm_race_test.c
> new file mode 100644
> index 0000000000000..62d8d4ef13106
> --- /dev/null
> +++ b/tools/testing/selftests/kvm/riscv/pvm_race_test.c
> @@ -0,0 +1,735 @@
> +#include <errno.h>
> +// SPDX-License-Identifier: GPL-2.0
> +#define _GNU_SOURCE

[Severity: Low]
This stray #include <errno.h> on line 1 breaks SPDX placement and neutraliz=
es
#define _GNU_SOURCE under glibc because <errno.h> pulls in <features.h>
before _GNU_SOURCE is defined.  <errno.h> is also included again below.

[ ... ]

> +#define RAM_SIZE	(320UL << 20)

[Severity: Medium]
Does eagerly zeroing 320 MiB per VM in setup_vm() risk OOM kills and
alarm(60) timeouts on small RISC-V systems or QEMU TCG?

Anonymous mmap() pages are already zero-filled on demand, yet setup_vm()
calls memset(ram, 0, RAM_SIZE) across all six tests (1.92 GiB faulted in
total) even though none of them touch memory past 80 MiB.  For the
madvise(MADV_DONTNEED) test, zap_vma_range_batched() invokes the
mmu_notifier invalidation range regardless of whether pages were faulted.

[ ... ]

> +static volatile int stop_flag;
> +static volatile int race_errors;
> +static volatile long rfence_runs, mmio_exits, run_calls0, run_calls1;

[Severity: Low]
Can concurrent race_errors++ updates across vcpu0_rfence_worker(),
vcpu1_reenter_worker(), and test_concurrent_races() race and lose counts?

On RISC-V, volatile does not emit atomic read-modify-write instructions,
unlike __sync_fetch_and_add() used on the sibling counters.  The main thread
also polls rfence_runs and mmio_exits and stores stop_flag without atomic
operations.

[ ... ]

> +	ram =3D mmap(NULL, RAM_SIZE, PROT_READ | PROT_WRITE,
> +		   MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
> +	memset(ram, 0, RAM_SIZE);

[Severity: Low]
Should pvm_race_test check allocation and syscall failures instead of
dereferencing MAP_FAILED or NULL?

setup_vm() does not check vmfd or ram before memset(), make_vcpu() leaves
KVM_GET_VCPU_MMAP_SIZE, KVM_CREATE_VCPU, and run[id] unchecked, and
calloc()/malloc() in test_many_aliases_dirtylog(), test_concurrent_races(),
and test_onereg_list_sweep() as well as mmap() in test_fork_cow_isolation()
are all dereferenced without NULL/MAP_FAILED checks.

[ ... ]

> +static void make_vcpu(int id, uint64_t pc)
> +{
> +	int sz =3D ioctl(kvm_fd, KVM_GET_VCPU_MMAP_SIZE, 0);
> +
> +	vfd[id] =3D ioctl(vmfd, KVM_CREATE_VCPU, id);
> +	run[id] =3D mmap(NULL, sz, PROT_READ | PROT_WRITE, MAP_SHARED, vfd[id],=
 0);
> +	one_reg(vfd[id], KVM_REG_RISCV_CORE | KVM_REG_RISCV_CORE_REG(regs.pc), =
pc, 1);
> +}

[Severity: Medium]
Do the six VM tests in pvm_race_test.c leak all seven kvm_run VMAs and pin
every previous VM in the kernel for the rest of the test run?

None of the six teardown paths call munmap() on run[0] or run[1], so the
MAP_SHARED VMAs keep each vCPU file referenced and prevent
kvm_pvm_destroy_vm() from unregistering prior mmu_notifiers.  Those zombie
VMs stay attached to current->mm while later tests reuse HVA ranges and get
inherited across fork() in test_fork_cow_isolation().

[ ... ]

> +	emit_srst(c, &n);
> +	ioctl(vfd[0], KVM_RUN, 0);
> +
> +	/* Enable dirty logging on a populated slot, then delete the slot */

[Severity: Low]
Should test_memslot_updates() verify the KVM_RUN return value and
run[0]->exit_reason =3D=3D KVM_EXIT_SYSTEM_EVENT?  If KVM_RUN fails without
populating shadow mappings, the memslot update and delete run on an empty
slot and still report pass.

[ ... ]

> +		mprotect(ram + 0x900000, 4096, PROT_READ);
> +		mprotect(ram + 0x900000, 4096, PROT_READ | PROT_WRITE);

[Severity: Medium]
Can this PROT_READ window cause vcpu1_reenter_worker() to fail spuriously
with KVM_EXIT_INTERNAL_ERROR?

main thread                             vcpu1_reenter_worker
mprotect(ram + 0x900000, ..., PROT_READ)
  -> zaps shadow PTE, clears VM_WRITE
                                        guest store to RAM_BASE + 0x900000
                                          -> kvm_pvm_vcpu_run()
                                          -> get_user_pages_unlocked(FOLL_W=
RITE)
                                          -> fails; KVM_EXIT_INTERNAL_ERROR
                                        race_errors++; break;  <-- false fa=
il
mprotect(..., PROT_READ | PROT_WRITE)

Because vcpu1_reenter_worker() treats any exit other than KVM_EXIT_MMIO as
fatal, hitting the race this loop intentionally creates fails the test.

[ ... ]

> +		if (ioctl(vcpu, KVM_RUN, 0))
> +			_exit(1);
> +		_exit(*(uint64_t *)(mem + 0x300000) =3D=3D 0x1111111111111111ULL ? 0 :=
 2);
> +	}
> +	waitpid(pid, &status, 0);
> +	ok =3D WIFEXITED(status) && WEXITSTATUS(status) =3D=3D 0 &&
> +	     *data =3D=3D 0x1111111111111111ULL;

[Severity: Medium]
Can test_fork_cow_isolation() report a false pass when fork(), waitpid(),
or the guest COW write fails?

status is initialized to 0 and neither pid < 0 nor waitpid() < 0 is checked;
if fork() fails, waitpid(-1, &status, 0) fails with ECHILD leaving
status =3D=3D 0, which satisfies WIFEXITED(0) && WEXITSTATUS(0) =3D=3D 0 wh=
ile the
parent's *data is still untouched.  In the child, KVM_RUN can also return 0
with KVM_EXIT_INTERNAL_ERROR after the read to mem + 0x300000 succeeds and
before the COW store completes, because the child never checks
run->exit_reason or that mem + DATA_OFF became 0x22222222.

[ ... ]

> +	n =3D 1024;
> +	list =3D calloc(1, sizeof(*list) + n * sizeof(uint64_t));
> +	list->n =3D n;
> +	if (ioctl(vfd[0], KVM_GET_REG_LIST, list)) {
> +		bad++;
> +	} else {
> +		for (unsigned int i =3D 0; i < list->n; i++) {
> +			uint64_t buf[2] =3D {0};
> +			struct kvm_one_reg r =3D { .id =3D list->reg[i], .addr =3D (uint64_t)=
buf };
> +
> +			if (ioctl(vfd[0], KVM_GET_ONE_REG, &r)) {
> +				fprintf(stderr, "GET_ONE_REG failed for id 0x%llx (errno %d)\n",
> +					(unsigned long long)r.id, errno);
> +				bad++;
> +			}
> +		}
> +	}
> +	ksft_test_result(bad =3D=3D 0, "KVM_GET_REG_LIST -> KVM_GET_ONE_REG swe=
ep (%d regs)", n);

[Severity: Low]
Does the missing trailing newline in ksft_test_result() corrupt TAP output
by concatenating the ksft_finished() Totals line onto test 7?

This also hardcodes n =3D 1024 instead of querying the required count via t=
he
two-step E2BIG ABI, and prints the hardcoded buffer size n rather than the
actual list->n returned by KVM.

[ ... ]

> +	if (access("/sys/module/kvm_pvm", F_OK) !=3D 0)
> +		ksft_exit_skip("kvm-pvm backend not loaded\n");

[Severity: Medium]
Will this also skip pvm_race_test when CONFIG_KVM_PVM=3Dy?  Because KVM_PVM
has no module parameters or MODULE_VERSION(), /sys/module/kvm_pvm is not
created for built-in kernels.

> diff --git a/tools/testing/selftests/kvm/riscv/pvm_test.c b/tools/testing=
/selftests/kvm/riscv/pvm_test.c
> new file mode 100644
> index 0000000000000..ab9bbe31df612
> --- /dev/null
> +++ b/tools/testing/selftests/kvm/riscv/pvm_test.c

[ ... ]

> +	vmfd =3D ioctl(kvm_fd, KVM_CREATE_VM, 0);
> +	{
> +		struct kvm_enable_cap cap =3D {
> +			.cap =3D KVM_CAP_MANUAL_DIRTY_LOG_PROTECT2,
> +			.args =3D { KVM_DIRTY_LOG_MANUAL_PROTECT_ENABLE },
> +		};
> +		ioctl(vmfd, KVM_ENABLE_CAP, &cap);
> +	}
> +	TEST_ASSERT(vmfd >=3D 0, "KVM_CREATE_VM failed: %d", errno);

[Severity: Low]
Does calling ioctl(vmfd, KVM_ENABLE_CAP, &cap) before asserting vmfd >=3D 0
clobber errno with EBADF when KVM_CREATE_VM fails?  The return value of
KVM_ENABLE_CAP is also ignored here and in pvm_race_test.c:setup_vm().

> +	memset(ram, 0, RAM_SIZE);

[Severity: Medium]
Can eagerly faulting 40 MiB across five VMs (5 x 8 MiB) plus the SMP
shootdowns and 2,000,000-iteration spinloop exceed the 3-second alarm() in
main() on QEMU TCG or debug kernels?  tools/testing/selftests/kvm/settings
configures timeout=3D120 and the two sibling PVM tests use alarm(60).

[ ... ]

> +	sz =3D ioctl(kvm_fd, KVM_GET_VCPU_MMAP_SIZE, 0);
> +	run =3D mmap(NULL, sz, PROT_READ | PROT_WRITE, MAP_SHARED, vfd, 0);
> +	TEST_ASSERT(run !=3D MAP_FAILED, "vcpu mmap failed");

[Severity: Low]
Does pvm_test.c leak all kvm_run mappings across its five tests, keeping
every prior VM pinned in the kernel until process exit?

In addition, test_smp_hsm_ipi_rfence() passes &run0 to pvm_create_vcpu()
twice and then redundantly mmaps ctx.vfd[0] without checking MAP_FAILED, and
smp_vcpu_thread() redundantly mmaps ctx->vfd[1] without checking sz > 0 or
run !=3D MAP_FAILED before dereferencing run->exit_reason.

[ ... ]

> +		for (int i =3D 0; i < 2; i++) {
> +			code[n++] =3D rv_lui(5, 0x80000 + pages[i]);
> +			code[n++] =3D 0x02029293; code[n++] =3D 0x0202d293;
> +			code[n++] =3D rv_addi(6, 0, 0x55);
> +			code[n++] =3D rv_sd(6, 5, 0);
> +		}
> +		emit_srst(code, &n);
> +		TEST_ASSERT(!ioctl(vfd, KVM_SET_ONE_REG, &reg), "SET pc failed");
> +		run_until_shutdown(vfd, run);

[Severity: Medium]
Can round 2 execute stale round-1 instructions on real RISC-V hardware
without coherent instruction caches?

Host userspace rewrites guest code at ram + CODE_OFF in place here, in
test_mmu_notifier_rmap(), and in pvm_huge_test.c:test_huge_madvise_split()
without calling __builtin___clear_cache() or riscv_flush_icache.  On entry,
pvm_switcher_enter in arch/riscv/kvm/pvm/switcher.S only issues sfence.vma
and not fence.i.

[ ... ]

> +	pgd[2] =3D ((0x80000000UL >> 12) << 10) | 0x0f;
> +	pgd[0] =3D (((RAM_BASE + 0x301000) >> 12) << 10) | 1;
> +	l1_low[0] =3D (((RAM_BASE + 0x302000) >> 12) << 10) | 1;
> +	l0[0x10] =3D (((RAM_BASE + 0x304000) >> 12) << 10) | 0x1f; /* U|R|X|V */
> +	l0[0x20] =3D (((RAM_BASE + 0x305000) >> 12) << 10) | 0x05; /* V|W (rese=
rved) */
> +	pgd[256] =3D (((RAM_BASE + 0x303000) >> 12) << 10) | 1;
> +	l1_hi[1] =3D (((RAM_BASE + 0x200000) >> 12) << 10) | 0x0f;

[Severity: High]
Does exercising A=3D0/D=3D0 guest leaf PTEs here hit a use-after-put and an
inverted wrong-bit ADUE check in arch/riscv/kvm/pvm/host_mmu.c?

In pvm_guest_walk(), each guest page-table page is pinned without
FOLL_WRITE and then released before updating the A/D bits:

arch/riscv/kvm/pvm/host_mmu.c:pvm_guest_walk() {
    ...
	if (kvm_is_error_hva(hva) ||
	    get_user_pages_fast_only(hva, 1, 0, &pg) !=3D 1) {
    ...
		put_page(pg);
		if (pa_leaf & mask)
			return PVM_INVALID_GPA;
		/* Hardware A/D update (ADUE=3D0 in senvcfg): set A, and D for stores. */
		if (!(v->v_senvcfg & (1UL << 63))) {
			unsigned long ad =3D PVM_PTE_A |
				((v->fault_write && (pte & PVM_PTE_W)) ? PVM_PTE_D : 0);
			unsigned long *ptep =3D (unsigned long *)page_address(pg) + idx;

			if ((*ptep & ad) !=3D ad) {
				*ptep |=3D ad;
				set_page_dirty(pg);
    ...
}

Writing *ptep |=3D ad and calling set_page_dirty(pg) after put_page(pg) is a
use-after-put and can corrupt shared COW or read-only host pages because
FOLL_WRITE was not requested.  In addition, bit 63 is ENVCFG_STCE rather
than ENVCFG_ADUE (bit 61 in arch/riscv/include/asm/csr.h), and Svadu
enables hardware A/D updates when ADUE=3D1, not ADUE=3D0.

[Severity: Medium]
Should the valid Sv39 leaf PTEs here (pgd[2], l0[0x10], l1_hi[1]) set the
Accessed and Dirty bits (0xcf/0xdf instead of 0x0f/0x1f)?

Leaving A=3D0 on l0[0x10] causes an instruction page fault even if SMEP is =
not
enforced, masking SMEP regressions, and once PVM implements compliant Sv39
A/D handling, A=3D0 on pgd[2] and l1_hi[1] will fault immediately on code a=
nd
trap-handler fetches.

[ ... ]

> +	while (1) {
> +		if (ioctl(ctx->vfd[1], KVM_RUN, 0) < 0) {
> +			if (errno =3D=3D EINTR)
> +				continue;
> +			break;
> +		}
> +		if (run->exit_reason =3D=3D KVM_EXIT_SYSTEM_EVENT)
> +			break;
> +	}

[Severity: Medium]
Can pthread_join(th, NULL) in test_smp_hsm_ipi_rfence() hang until SIGALRM
if vCPU1 never hits KVM_EXIT_SYSTEM_EVENT?

on_usr1() is empty and smp_vcpu_thread() unconditionally retries on EINTR
with no stop flag, so pthread_kill(th, SIGUSR1) only interrupts KVM_RUN and
immediately re-enters it.  In test_smp_hsm_ipi_rfence(), the CPU0 loop also
fails on EINTR instead of retrying, never asserts KVM_EXIT_SYSTEM_EVENT
after the 1000-iteration loop, and never checks shared[0] (the hart_start
error return).

[ ... ]

> +	rv_li32(c0, &n, 17, 0x48534d);
> +	c0[n++] =3D rv_addi(16, 0, 0); c0[n++] =3D rv_addi(10, 0, 1);
> +	c0[n++] =3D rv_lui(11, 0x80201); c0[n++] =3D 0x02059593; c0[n++] =3D 0x=
0205d593;
> +	c0[n++] =3D rv_addi(12, 0, 0); c0[n++] =3D 0x00000073;

[Severity: High]
Can this SBI HSM hart_start path sleep in atomic context and deadlock on
CONFIG_PREEMPT_RT?

In arch/riscv/kvm/pvm/pvm.c:pvm_vcpu_init_pvm(), v->timer is initialized
with HRTIMER_MODE_REL without HRTIMER_MODE_HARD, making it a soft hrtimer
on PREEMPT_RT.  During guest execution, pvm_vcpu_run() holds
preempt_disable() and local_irq_disable() across:

  pvm_switcher_enter() -> pvm_vcpu_trap_handler() -> pvm_handle_sbi()
    -> hrtimer_cancel(&tv->timer)

The same atomic context also calls pvm_program_timer() -> hrtimer_cancel()
for SBI TIME and stimecmp writes.  If the timer callback is running
concurrently, hrtimer_cancel_wait_running() acquires
spin_lock_bh(&base->cpu_base->softirq_expiry_lock), which sleeps on
PREEMPT_RT while preemption and host IRQs are disabled.

> +	c0[n++] =3D rv_sd(10, 5, 0); /* shared[0] =3D hart_start sbiret.error */
> +	c0[n++] =3D rv_ld(6, 5, 8);
> +	c0[n++] =3D 0x00031463; /* bne t1, zero, +8 -> falls through when share=
d[1]!=3D0 */
> +	c0[n++] =3D 0xff5ff06f; /* j w1 */

[Severity: Low]
Does 0xff5ff06f encode JAL x0, -12 instead of -8 (0xff9ff06f)?  That jumps
back to rv_sd(10, 5, 0) on every spin-wait iteration, repeatedly dirtying
the cache line shared with shared[1].

[ ... ]

> +	TEST_ASSERT(shared[1] =3D=3D 64, "AP did not execute via HSM hart_start=
 (shared=3D%lu)", shared[1]);
> +	pthread_kill(th, SIGUSR1);
> +	pthread_join(th, NULL);

[Severity: Low]
Should shared[1] be checked after stopping and joining th?  Reading
shared[1] before pthread_join() races with vCPU1's stores and leaves th
running if the assertion fails.

[ ... ]

> +	if (!kvm_has_cap(KVM_CAP_MANUAL_DIRTY_LOG_PROTECT2))
> +		ksft_exit_skip("RISC-V PVM backend not loaded\n");

[Severity: Medium]
Will pvm_test fail to skip on standard RISC-V H-extension KVM hosts?

arch/riscv/kvm/Kconfig unconditionally selects
KVM_GENERIC_DIRTYLOG_READ_PROTECT for CONFIG_KVM, so
kvm_vm_ioctl_check_extension_generic() always advertises
KVM_CAP_MANUAL_DIRTY_LOG_PROTECT2 on both H-extension and PVM hosts.

> +	alarm(3);

[Severity: Low]
Is a 3-second wall-clock timeout too tight for all five VM tests in
pvm_test.c, including SMP bring-up and 32 SBI RFENCE+IPI iterations?
Both pvm_huge_test.c and pvm_race_test.c use alarm(60).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221073645.3768=
556-1-ruoqing.he@lingcage.com?part=3D10
