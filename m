Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797840393;
	b=IJD2JuBa11gxzm1EpN+dELvxfDmF3oCAy2uuHOHd9A/Apa2Ay4qts5N0bpX4iMxVyz7A
	 0sJOog/uM9pmSRq2vMYUk9z3v6BVKmCc1KlXDP69x75MLZvqANb/kuOCCDZSUZ54BBEn2
	 L/XnhUF+NL4E9g1WP4+/sgLg3Wup08n5+p3etZTu7e7bZuBgKwJCi4SNpSGSNDx5Xc5BW
	 kh1UeRNy33L0oc9hclYtbpNHVyQyPBtmsKnPDKALnkmiei1I1MYFSR49lWSbNpE5uUKEo
	 gYT6By7idSJ0aPUGc5BguU47+RGCiNwXi4UverHd7N4R6DD+SHIiBq2aFCB3Z2cMekA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840393;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=S9DcLzDld1DoRl30DSw/w7Ji/INUuEpbSxqzv0H4qQ4=;
	b=uFlvXmADegAP57ijq/ZLi8iPQwWPUuy8NlncZ2eVEfm4rtQGFfJPurzpYwnZUn+rvx6D
	 +kuS5kiDvxFHL6UDN/Ni3lplfbZyA8SPdLGMQ+WkimB5C/g6Ouj6xrtywhPPEsKLdP9HU
	 q294EEbkMKMYaYkOd63d9UynPGsbMWq5qKhXFWgEGq19T1SLUo4aXy4CgrnGLBkLh7sY6
	 p1E78MF6KizBJG8XvQUYZikSIs3DxouzTKGomPGQTyZgWS57GOAsQSW2VES1JHF70b0ki
	 zfP6/JRiCaz7kIWyrqMIUtq10ads9rXrzJK0Avo/IdItsG66SjeTeo1YMiWCuFHE4mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T9LrSj1D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 146BE606A31A
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 08:06:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T9LrSj1D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C71A61F000D9;
	Mon, 21 Dec 2026 08:06:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797840392;
	bh=S9DcLzDld1DoRl30DSw/w7Ji/INUuEpbSxqzv0H4qQ4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=T9LrSj1DUCMRuYCym1YWj3A2xw3gBQU0gY0jWOMT2Q0rZDQGo46N8NpuVGIm8ugw3
	 kaWAwVChhotc2gQMnbKg3D+URjHknP+O4CSn6Dwt+yc/CZGoHu4lGERJd4tE0kvvfi
	 KJB/CgycGfVRA+YGP3fU9mdU+kYE+C7+fkiGHTlF+HNGuE3VKnCPi2vVPeFTJChoy0
	 hxfqG5pRe2Abn0+tSjC2CnuqjV+mMNggxIL2/VbYX0DAHlrmJpsf0bj7vknC1P/M0k
	 nNjjG/3VTWpVIt1EJZH4JzTJ8nqK83OOAfXetwwYqvo/hYuMTgRJGGArkgsr9biGhm
	 b5Bs45bkQWfHg==
Message-ID: <sashiko-outbox-281182@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 10/10] KVM: riscv: Add PVM selftests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruoqing He" <ruoqing.he@lingcage.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261221073308.3706469-11-ruoqing.he@lingcage.com>
References: <20261221073308.3706469-1-ruoqing.he@lingcage.com>
 <20261221073308.3706469-11-ruoqing.he@lingcage.com>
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
Date: Mon, 21 Dec 2026 08:06:32 +0000

Thank you for your contribution! Sashiko AI review found 25 potential
issues to consider:
- [High] KVM: riscv: use-after-put and wrong senvcfg ADUE bit in
  pvm_guest_walk()
- [High] KVM: riscv: guest re-entry livelock on GUP/HVA failure in
  pvm_vcpu_run()
- [Medium] selftests/kvm: unaligned mmap breaks 2 MiB hugepages in
  pvm_huge_test
- [Medium] selftests/kvm: missing RISC-V I-cache flush after rewriting
  guest code
- [Medium] selftests/kvm: mprotect(PROT_READ) races with vCPU1 stores in
  pvm_race_test
- [Medium] selftests/kvm: missing child store and exit check in
  test_fork_cow_isolation()
- [Medium] selftests/kvm: unchecked fork() and waitpid() in
  test_fork_cow_isolation()
- [Medium] selftests/kvm: unchecked KVM_RUN return and exit_reason in
  PVM tests
- [Medium] KVM: selftests: riscv: broken PVM backend detection across
  PVM selftests
- [Low] selftests/kvm: use of closed stats_fd in
  test_huge_madvise_split()
- [Low] selftests/kvm: leaked kvm_run mmaps pin VMs across PVM selftest
  cases
- [Low] selftests/kvm: unchecked mmap, calloc, and malloc returns in PVM
  tests
- [Low] selftests/kvm: duplicate encoders and reimplemented kvm_util
  helpers
- [Low] selftests/kvm: stack overflow in pvm_huge_test read_vm_stats()
- [Low] selftests/kvm: missing newline and wrong count in
  test_onereg_list_sweep()
- [Low] selftests/kvm: errno.h included before SPDX and _GNU_SOURCE in
  pvm_race_test
- [Low] selftests/kvm: non-atomic race_errors++ across threads in
  pvm_race_test
- [Low] selftests/kvm: oversized 320 MiB RAM and full memset() in
  pvm_race_test
- [Low] KVM: selftests: riscv: pvm_create_vm() clobbers errno before
  vmfd check
- [Low] KVM: selftests: riscv: overly short alarm(3) timeout in pvm_test
  main()
- [Low] KVM: selftests: riscv: wrong spin-wait jump target in
  test_smp_hsm_ipi_rfence()
- [Low] KVM: selftests: riscv: unstoppable EINTR loop in pvm_test
  smp_vcpu_thread()
- [Low] KVM: selftests: riscv: unsynchronized shared[1] check before
  pthread_join()
- [Low] selftests/kvm: misuse of ksft_set_plan(), exit(1), and perror()
  in PVM tests
- [Low] selftests/kvm: omit Sv39 A/D bits in test_smep_reserved_pte()
  leaf PTEs
--

commit e6e540245801bd3fd7e8f1991a0080a23ad47ee1
Author: Ruoqing He <ruoqing.he@lingcage.com>

KVM: riscv: Add PVM selftests

This commit adds three RISC-V KVM selftests (pvm_test, pvm_huge_test, and
pvm_race_test) to exercise the PVM backend.

> diff --git a/tools/testing/selftests/kvm/riscv/pvm_huge_test.c b/tools/te=
sting/selftests/kvm/riscv/pvm_huge_test.c
> new file mode 100644
> index 0000000000000..508c7f2fb26c5
> --- /dev/null
> +++ b/tools/testing/selftests/kvm/riscv/pvm_huge_test.c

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

[Severity: Low]
Can these three tests reuse the shared kvm_util and test_util helpers
instead of duplicating them?

read_vm_stats() reimplements KVM binary stats parsing already provided by
read_stats_header(), read_stats_descriptors(), get_stats_descriptor(), and
read_stat_data() in kvm_util.h.  The THP check in main() duplicates
thp_configured() from test_util.c, and test_onereg_list_sweep() in
pvm_race_test.c duplicates riscv/get-reg-list.c.  All three files also copy
the RISC-V instruction encoders, where rv_li32() in pvm_test.c already
diverged from li32() in the other two files by omitting 32-bit
zero-extension.

[Severity: Low]
Can pread() into descs[] overflow the stack in read_vm_stats()?

In userspace, struct kvm_stats_desc uses a flexible array for name, so
sizeof(struct kvm_stats_desc) is 16 bytes and descs[64] is 1024 bytes.  The
kernel sets hdr.name_size to 48 bytes, making desc_sz 64 bytes, so the
hdr.num_desc > 64 check allows reading up to 4096 bytes into a 1024-byte
stack buffer whenever more than 16 VM stats are exported.

Both pread() calls also check only < 0 instead of the exact byte count,
which leaves uninitialized stack entries on a short read, and values[i] is
indexed directly rather than using each descriptor's offset and size.

[ ... ]

> +static void setup_vm(void)
> +{
> +	struct kvm_userspace_memory_region mr =3D {0};
> +	int mmap_sz;
> +
> +	vmfd =3D ioctl(kvm_fd, KVM_CREATE_VM, 0);
> +	ram =3D mmap(NULL, RAM_SIZE, PROT_READ | PROT_WRITE,
> +		   MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
> +	madvise(ram, RAM_SIZE, MADV_HUGEPAGE);
> +	memset(ram, 0, RAM_SIZE);
> +	/* Synchronously collapse into THPs so the test does not depend on defr=
ag */
> +	(void)madvise(ram, RAM_SIZE, MADV_COLLAPSE);

[Severity: Medium]
Can anonymous mmap() return an address that is not 2 MiB aligned and break
both hugepage subtests?

madvise_collapse() aligns the collapse range inward to HPAGE_PMD_SIZE, so
whenever ram is not 2 MiB aligned, ram + DATA_OFF straddles two PMD
boundaries.  pvm_try_map_huge_seq() then sees (pfn0 & 511) !=3D 0 and falls
back to 4 KiB mappings, leaving pvm_shadow_huge_mapped at 0.  Mapping a
larger region and aligning ram up to 2 MiB (and checking MADV_COLLAPSE)
would avoid this.

[Severity: Low]
Will setup_vm() crash with SIGSEGV if mmap() fails?

ram is passed straight to memset() without checking against MAP_FAILED, and
the same unchecked mmap() or calloc()/malloc() pattern appears for run in
setup_vm(), ram/run/bmp/mem/list across pvm_race_test.c, and run/run0 in
pvm_test.c's SMP subtest.

[ ... ]

> +	stats_fd =3D ioctl(vmfd, KVM_GET_STATS_FD, 0);
> +	vfd =3D ioctl(vmfd, KVM_CREATE_VCPU, 0);
> +	mmap_sz =3D ioctl(kvm_fd, KVM_GET_VCPU_MMAP_SIZE, 0);
> +	run =3D mmap(NULL, mmap_sz, PROT_READ | PROT_WRITE, MAP_SHARED, vfd, 0);
> +	one_reg(KVM_REG_RISCV_CORE | KVM_REG_RISCV_CORE_REG(regs.pc),
> +		RAM_BASE + CODE_OFF, 1);
> +}
> +
> +static void teardown_vm(void)
> +{
> +	close(stats_fd);
> +	close(vfd);
> +	close(vmfd);
> +	munmap(ram, RAM_SIZE);
> +}

[Severity: Low]
Does teardown_vm() leak the kvm_run mapping and pin the previous VM across
subtests?

Each MAP_SHARED mapping of vfd holds a reference on the vCPU file, so
kvm_vcpu_release() does not drop its reference on struct kvm until the
mapping is unmapped.  This keeps earlier VMs and their mmu_notifiers
attached to the process mm across subtests in all three files; in addition,
test_smp_hsm_ipi_rfence() in pvm_test.c maps both vfd[0] and vfd[1] twice
and overwrites run0.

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
Is stats_fd already closed here?

test_huge_dirty_split() ends with teardown_vm(), which closes stats_fd
without resetting it to -1, so test_huge_madvise_split() calls pread() on a
closed descriptor before setup_vm() opens the new one.

[ ... ]

> +	n =3D 0;
> +	emit_read(c, &n, 0x3000, 1);
> +	one_reg(KVM_REG_RISCV_CORE | KVM_REG_RISCV_CORE_REG(regs.pc),
> +		RAM_BASE + CODE_OFF, 1);
> +	run_guest();

[Severity: Medium]
Does rewriting guest code at ram + CODE_OFF in place need an I-cache flush
before re-entering KVM_RUN?

pvm_switcher_enter() executes sfence.vma without fence.i, so on RISC-V
hardware with non-coherent I/D caches the guest can fetch stale round-1
instructions after ram + CODE_OFF is overwritten here, and in round 2 of
test_dirty_logging() and test_mmu_notifier_rmap() in pvm_test.c.  Calling
__builtin___clear_cache() (or sys_riscv_flush_icache) after rewriting the
code buffer would avoid stale fetches.

[ ... ]

> +int main(void)
> +{
> +	long long m0 =3D 0, s0 =3D 0;
> +
> +	alarm(60);
> +	ksft_print_header();
> +	ksft_set_plan(2);
> +
> +	kvm_fd =3D open("/dev/kvm", O_RDWR);
> +	if (kvm_fd < 0)
> +		ksft_exit_skip("/dev/kvm not available\n");

[Severity: Low]
Does calling ksft_set_plan() before the ksft_exit_skip() checks produce a
mismatched TAP plan when a prerequisite is missing?

ksft_exit_skip() only emits "1..0 # SKIP" when no plan has been set yet;
the same ordering issue is in pvm_race_test.c:main(), while
pvm_test.c:main() calls ksft_exit_skip() before ksft_print_header().

Also, error paths across pvm_huge_test.c and pvm_race_test.c abort mid-plan
with bare perror()/fprintf() and exit(1) instead of kselftest helpers, and
test_concurrent_races() calls perror() after pthread_create(), which
returns the error number directly without setting errno.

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
Does #include <errno.h> on the first line break both the SPDX line-1 rule
and #define _GNU_SOURCE?

Including <errno.h> before _GNU_SOURCE evaluates glibc's <features.h>
without _GNU_SOURCE defined, and <errno.h> is already included again below.

[ ... ]

> +#define RAM_SIZE	(320UL << 20)

[ ... ]

> +	ram =3D mmap(NULL, RAM_SIZE, PROT_READ | PROT_WRITE,
> +		   MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
> +	memset(ram, 0, RAM_SIZE);

[Severity: Low]
Does setup_vm() need to fault and zero 320 MiB of anonymous memory on each
of the six subtests?

Anonymous MAP_PRIVATE mappings are already demand-zeroed, and no subtest
touches past 80 MiB (madvise(MADV_DONTNEED) triggers the mmu_notifier range
invalidation without pre-faulted pages).  Zeroing 1.92 GiB in total risks
OOM kills or alarm(60) timeouts on small RISC-V boards and inflates the
dirty-log bitmaps.

[ ... ]

> +	emit_srst(c, &n);
> +	ioctl(vfd[0], KVM_RUN, 0);
> +
> +	/* Enable dirty logging on a populated slot, then delete the slot */
> +	rc =3D ioctl(vmfd, KVM_SET_USER_MEMORY_REGION, &mr);

[Severity: Medium]
Can test_memslot_updates() silently pass if KVM_RUN fails or exits before
populating slot 0?

The return value and run[0]->exit_reason are ignored here.  Similarly,
test_many_aliases_dirtylog() does not check run[0]->exit_reason =3D=3D
KVM_EXIT_SYSTEM_EVENT (so an early exit after the first alias write still
marks DATA_GPA dirty and passes), and pvm_test.c:test_smp_hsm_ipi_rfence()
never checks that CPU0 exited with KVM_EXIT_SYSTEM_EVENT or that
shared[0] =3D=3D 0 after its 1000-iteration loop.

[ ... ]

> +static void *vcpu0_rfence_worker(void *arg)
> +{
> +	(void)arg;
> +	while (!stop_flag) {
> +		__sync_fetch_and_add(&run_calls0, 1);
> +		if (ioctl(vfd[0], KVM_RUN, 0) < 0) {
> +			if (errno =3D=3D EINTR)
> +				continue;
> +			race_errors++;
> +			break;
> +		}

[Severity: Low]
Is race_errors++ a data race across the two vCPU worker threads and the
main thread?

race_errors is a plain volatile int incremented non-atomically from
vcpu0_rfence_worker(), vcpu1_reenter_worker(), and test_concurrent_races(),
unlike the sibling counters that use __sync_fetch_and_add().  Also, the
post-loop wait in test_concurrent_races() does not break when
race_errors !=3D 0, so an early worker failure sleeps for 10 seconds before
stopping.

[ ... ]

> +		mprotect(ram + 0x900000, 4096, PROT_READ);
> +		mprotect(ram + 0x900000, 4096, PROT_READ | PROT_WRITE);

[Severity: Medium]
Can this transient mprotect(PROT_READ) cause vcpu1_reenter_worker() to fail
the test spuriously?

main                                vcpu1_reenter_worker
mprotect(ram + 0x900000, PROT_READ)
  mmu_notifier invalidates shadow
                                    guest stores to RAM_BASE + 0x900000
                                    pvm_vcpu_run()
                                      get_user_pages_unlocked(..., FOLL_WRI=
TE)
                                      -> fails on read-only VMA
                                      -> KVM_EXIT_INTERNAL_ERROR
                                    race_errors++  <-- spurious failure

vCPU1 continuously stores to RAM_BASE + 0x900000, so faulting during the
PROT_READ window legitimately rejects the write with
KVM_EXIT_INTERNAL_ERROR or -EFAULT, which vcpu1_reenter_worker() treats as
a fatal race error.

[Severity: High]
When that FOLL_WRITE GUP fails, does pvm_vcpu_run() in commit
"KVM: riscv: Introduce PVM backend" livelock instead of returning
KVM_EXIT_INTERNAL_ERROR to userspace?

Inside the GUP batch loop, both error-HVA and GUP failures set
v->exit_to_host =3D true and continue the inner loop rather than breaking o=
ut
of the outer KVM_RUN loop:

arch/riscv/kvm/pvm/pvm.c:pvm_vcpu_run() {
    ...
				} else {
					if (gfn =3D=3D v->fault_gfn) {
						v->need_gup =3D false;
						v->exit_to_host =3D true;
						vcpu->run->exit_reason =3D KVM_EXIT_INTERNAL_ERROR;
					}
					continue;
				}
    ...
		v->exit_to_host =3D false;
    ...
}

After the batch loop finishes, v->exit_to_host is cleared and
pvm_switcher_enter() re-enters the guest without mapping v->fault_gfn,
spinning the vCPU thread at 100% CPU until interrupted by a signal.

[ ... ]

> +	int status =3D 0, ok;
> +
> +	memset(mem, 0, sz);
> +	*data =3D 0x1111111111111111ULL;
> +	pid =3D fork();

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
Can test_fork_cow_isolation() report a false pass if fork() or waitpid()
fails?

status is initialized to 0 and neither fork() nor waitpid() is checked.  If
fork() returns -1 or waitpid() returns -1 (for example on EINTR from the
SIGUSR1 handler installed by test_concurrent_races()), status stays 0 and
WIFEXITED(0) && WEXITSTATUS(0) =3D=3D 0 evaluates to true.

[Severity: Medium]
Can test_fork_cow_isolation() also pass without the child's COW store ever
succeeding?

The child only checks mem + 0x300000 (written before the store to DATA_GPA)
and never maps struct kvm_run to verify exit_reason =3D=3D
KVM_EXIT_SYSTEM_EVENT or checks that *(uint64_t *)(mem + DATA_OFF) became
0x22222222.  If the COW store fault fails and exits with
KVM_EXIT_INTERNAL_ERROR, ioctl() still returns 0, the child exits 0, and
the parent sees the unchanged value.

[ ... ]

> +	ksft_test_result(bad =3D=3D 0, "KVM_GET_REG_LIST -> KVM_GET_ONE_REG swe=
ep (%d regs)", n);

[Severity: Low]
Is this ksft_test_result() call missing a trailing newline and printing the
wrong register count?

ksft_test_result_pass() does not append a newline, so ksft_finished()'s
totals line gets concatenated onto this TAP result, and n prints the
hardcoded 1024 buffer capacity instead of list->n.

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
overwrite errno with EBADF when KVM_CREATE_VM fails?

The return value of KVM_ENABLE_CAP is also ignored.

[ ... ]

> +	pgd[2] =3D ((0x80000000UL >> 12) << 10) | 0x0f;
> +	pgd[0] =3D (((RAM_BASE + 0x301000) >> 12) << 10) | 1;
> +	l1_low[0] =3D (((RAM_BASE + 0x302000) >> 12) << 10) | 1;
> +	l0[0x10] =3D (((RAM_BASE + 0x304000) >> 12) << 10) | 0x1f; /* U|R|X|V */
> +	l0[0x20] =3D (((RAM_BASE + 0x305000) >> 12) << 10) | 0x05; /* V|W (rese=
rved) */
> +	pgd[256] =3D (((RAM_BASE + 0x303000) >> 12) << 10) | 1;
> +	l1_hi[1] =3D (((RAM_BASE + 0x200000) >> 12) << 10) | 0x0f;

[Severity: Low]
Should these valid Sv39 leaf PTEs set the Accessed and Dirty bits
(0xcf/0xdf) like pvm_race_test.c does?

With A=3D0, any spec-compliant Sv39 implementation with ADUE=3D0 faults
immediately on pgd[2] and l1_hi[1] in an infinite loop, and on l0[0x10] an
A=3D0 fault is conflated with the SMEP fault under test.

[Severity: High]
Because these leaf PTEs have A=3D0, they exercise a use-after-put and wrong
CSR bit check in pvm_guest_walk() from commit "KVM: riscv: Add PVM shadow
MMU":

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
					mark_page_dirty(v->vcpu.kvm, pa >> PAGE_SHIFT);
				}
			}
    ...
}

Can *ptep |=3D ad and set_page_dirty(pg) corrupt freed, COW-shared, or
read-only host memory?  pg is pinned without FOLL_WRITE and released via
put_page(pg) before being mutated.  In addition, 1UL << 63 is ENVCFG_STCE
rather than ENVCFG_ADUE (1ULL << 61), and Svadu enables hardware A/D
updates when ADUE is 1, not 0.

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

[Severity: Low]
Can test_smp_hsm_ipi_rfence() hang in pthread_join() if vCPU1 does not exit
with KVM_EXIT_SYSTEM_EVENT?

test_smp_hsm_ipi_rfence() sends SIGUSR1 to stop smp_vcpu_thread(), but this
loop has no stop flag, so EINTR unconditionally re-enters KVM_RUN, and any
unexpected exit_reason other than KVM_EXIT_SYSTEM_EVENT also loops forever.

[ ... ]

> +	c0[n++] =3D rv_sd(10, 5, 0); /* shared[0] =3D hart_start sbiret.error */
> +	c0[n++] =3D rv_ld(6, 5, 8);
> +	c0[n++] =3D 0x00031463; /* bne t1, zero, +8 -> falls through when share=
d[1]!=3D0 */
> +	c0[n++] =3D 0xff5ff06f; /* j w1 */

[Severity: Low]
Does 0xff5ff06f jump back to rv_sd(10, 5, 0) instead of rv_ld(6, 5, 8)?

0xff5ff06f encodes jal x0, -12 (-3 instructions), so CPU0 repeatedly stores
to shared[0] on every spin iteration while CPU1 writes shared[1] in the
same cacheline; 0xff9ff06f (-8) would jump to rv_ld().

[ ... ]

> +	TEST_ASSERT(shared[1] =3D=3D 64, "AP did not execute via HSM hart_start=
 (shared=3D%lu)", shared[1]);
> +	pthread_kill(th, SIGUSR1);
> +	pthread_join(th, NULL);

[Severity: Low]
Can this assertion race with the AP thread and fail spuriously under host
preemption?

main / vCPU0                        smp_vcpu_thread / vCPU1
                                    shared[1] =3D 1
w2 loop drains 2,000,000 iters      (preempted)
emit_srst() -> KVM_RUN returns
TEST_ASSERT(shared[1] =3D=3D 64)  <-- fails while AP is still running
pthread_join(th, NULL)

Joining the AP thread before asserting shared[1] =3D=3D 64 avoids racing wi=
th
an active AP.

[ ... ]

> +	if (!kvm_has_cap(KVM_CAP_MANUAL_DIRTY_LOG_PROTECT2))
> +		ksft_exit_skip("RISC-V PVM backend not loaded\n");
> +
> +	alarm(3);

[Severity: Medium]
Does this capability check fail to skip on standard RISC-V H-extension
hosts, while pvm_huge_test and pvm_race_test falsely skip when
CONFIG_KVM_PVM=3Dy?

arch/riscv/kvm/Kconfig unconditionally selects
KVM_GENERIC_DIRTYLOG_READ_PROTECT, so KVM_CAP_MANUAL_DIRTY_LOG_PROTECT2 is
always reported regardless of backend, causing pvm_test to run and fail on
H-extension hosts.  Conversely, /sys/module/kvm_pvm does not exist when
CONFIG_KVM_PVM is built-in, so pvm_huge_test and pvm_race_test skip even
when PVM is active.  All three tests should probe a dedicated KVM
capability instead.

[Severity: Low]
Is alarm(3) too short for five VM subtests including 2-vCPU SMP and 64 SBI
calls?

Both sibling tests use alarm(60) and tools/testing/selftests/kvm/settings
sets timeout=3D120, so a 3-second wall-clock alarm risks spurious SIGALRM
failures on slower RISC-V hardware or QEMU/TCG.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221073308.3706=
469-1-ruoqing.he@lingcage.com?part=3D10
