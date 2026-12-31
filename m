Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798750646;
	b=eXGcQAhhmhk+tMyBhde1TxkVEg7zq7GbTh1fX+vBlv3rv01kEWqCmdrccwb7/oBYjqRn
	 sBa2Tqb4hOVBM3aXIUNOi6eSlbb2lvmFY46jNmOIeTCFkIgFBdIX+6SlN+n+CtKwOgtjE
	 utf+P80HxRxTBqRIQ14Y4dOqEAUUDvpZZji6UGtsh+QK2WaU92PovxzT6/qReOyJf92zh
	 wf/VYmnEaOPxaSLsGIc1J/OTjs80JYhxk3t3cF62v7SQ2VDtjtZX+34jVLAoqmizNNrXp
	 +aUMHCukOCcQgKCpbWISuh4iek61F3EXv2jjmNPSWmDtAapBXMhx02q9boqh1yMo+jA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798750646;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:MIME-Version:
	 In-Reply-To:References:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=qokEvV7ARPxX91iQ8/mPMLkdDM0MtnBi0RIguZ70Dug=;
	b=egok1ZMROmQnvKnwYSZLlqkm0sq0WtGFeS1lsyS32GA8jxVERBrzWxtE/9T028vv3AhQ
	 xkJg23jy0rTxngLGESZcRBd6+6NowyvqDojgXZlUHWXVa18s+cpZfoqwGbSk6A3zUUHzE
	 fQKgnizPw9CINx5FbDpJzLpJ9e2o3T9SjRRpvpwrT7Wo1Z9aoFHyuwwHv+/YcAGiwghsu
	 N91A2psNR27SLBo1qMbAqAQjoZoFERmYoC9z1ZS0TDVMNLO5K8hzf2gaXaJ+q/vMYal+y
	 II+FhUuIVSE1127LuW/b9g0MonJld804G50C4a1cG41uNtYdQ0aUTHFM0MBhA8/NvpQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PmNr+aAR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 067DB606A684
	for <kvm@vger.kernel.org>; Thu, 31 Dec 2026 20:57:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 067DB606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PmNr+aAR
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-681ea3db2b7so6776936d50.3
        for <kvm@vger.kernel.org>; Thu, 31 Dec 2026 12:57:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798750645; cv=none;
        d=google.com; s=arc-20260327;
        b=PIlSZIcldy1reFH1QtLwZt/AXIAA3Nw1VN6i75w1VjIc+Wk+TOdMfjuxHtJVAY85V4
         o3X0yW7UmqdRwbXjXXmHKmcRIBPxV6wYaohED+e0NxDGJd9dNNTlMWSv6+f5uULLkj9Z
         CBdQR13c4eBntQAApae53TX3tV1hBuyp+4W6W2GKKX7fH0zKkCkA21Un0Cgnnf9Op9Gf
         J0hK9lTfziqrcZhd9LAjWoHu5ZpvNxGD5VXZiJQqfKhoz1HtgYE+uHZ34f+Oe0wxSyAa
         Biof/QOLGgf0dimvwR7m8WM55RRFDKLn1EA+/atE1TjZuCJr/OfdUZdHeTpm7qthpgno
         Odzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:mime-version
         :from:dkim-signature;
        bh=qokEvV7ARPxX91iQ8/mPMLkdDM0MtnBi0RIguZ70Dug=;
        fh=/wri4R/0U8hg/jjThLb/OkiSRgXx69Qk3HFHqOox+wA=;
        b=NfxOE6C3Cw/IQl7vR3crbOsjrphHpO31n7Yojdga5mRKDhMHr4YNvHVnIKRmnfj7Bb
         BhNMukcxWhxw65v9vGDAP5bdJD9d4scilKiwUraKOJbGxoYcSw4LRsxvvGeVsBOCccVk
         kpvYqP/d6XtB1au/CLOp9ws11QH9tt4nJTYvg4Of1D6frtJeVO3RQwAMjAWqVLBe1cYw
         QGNoI6CxEgRUvfgnDC8O2GOgdIGuySP2qIKcdcqe+XDKhDG90cT1+XlDoTFPC235gzZL
         CRgmETNHOWKBZDFoMkUZD9tUncz93tvg1QO9ETAjSIOw3FXnybtX1FRvT16vS7unpgtc
         S/WQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798750645; x=1799355445; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :mime-version:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qokEvV7ARPxX91iQ8/mPMLkdDM0MtnBi0RIguZ70Dug=;
        b=PmNr+aARSUh4unrVI5RQFEwqYYV3tNB65NbZVjoKz0QWJdEX7JZ33qQPDnPg8m/PQm
         kLkhq4NEJ5sX59kuJfkk4yQC/yvOKIApPXILq5hhGmuhycY7fE9jUkdR4OJ1aG2iNQm5
         2dqJFTK9yyj6TJ77PXwu/9KXd5mBnzR1HO1K0NiRMaD8fMXgHlOtUO0fzMYf6IA4HWD7
         FmANpdKaXC/stGP1uSp+51h+pTfON8yZwxftJPAHDKBMR5Qd1gaPNt3oVGPxTomBO0la
         tj4uQFApEtrrKTsXK42LBbwAG5uLZyeLlXc6Q/iwvJGnRHPZ3J8ppaNJ67aaCZ79yeuu
         7Wpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798750645; x=1799355445;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :mime-version:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qokEvV7ARPxX91iQ8/mPMLkdDM0MtnBi0RIguZ70Dug=;
        b=1d5y5xKZnze6SsWWfbPRwIliOIH+Mqn9g0oMLvyRgxZOL2YCCSanHLbBczzKoY6u+o
         Edbwmkv8C8b2dL36ssqvsnQ+cacL+XMWHjGAoXP0lmASfznsaw7ffttgICVP9ZNB2VD5
         mXPhja1U2nunSdUvf5q3KrXVgF/s4eukM9w7vx4O+y8Ud7Y8F4Tn1bs/YwUZsJsx3Qxy
         w3lAuOe7qI3+Oe9Mcnf3yaCN2kMDa7DMb9LWqYlK+1c9xHohYG5XMreNTLWAb/WzTxw5
         TXUISgNnyy2koCWJku/KgBc89HXmPA0YePHSuBqjCixPGoFrClpUViAO6WtvQt29l5m+
         dVBw==
X-Gm-Message-State: AB4q+uG9OgvgV4IBAzk1PXv0jpEzqwwf49kZ+GUCjOu90auHUkXCzgkn
	RBCDL1bKuK7VPUI8fmbffQkq4toOslDYjg5AjssnWGZLNGDIzVgVCsAB5oC/1jr9dqkVTnZeDPI
	DqT7vafE6KZuEiSxFK9igU/9jxNVlKDQ=
X-Gm-Gg: AZFdTZcdtvnqjG1SD6Dyr1UV8EipM1as3kVdwFtL8zPaEZetGIKb/OpS35sd5JO/ui1
	6wA6+yjx5Wx3khtKN4brnyDjJtajp56hfmvmdxWHK42ZEGaRqle9LZPd7uNyxmcJg8yPeuCMyna
	jw9g+xYIPF+YolzKonV6+HcKncTOBkK+4qjnNG0njHAAYTifKtYZ2vmgNKUsV/3apO4ASgr+22h
	GeyAl9/OSwgnTHIg8FZSPoPImnORjODJhC55OWaUCiK1LlZifs86YeTRQ6eP549TUitghbqxyKO
	ZEiTzR5mwnE/SJj17UCE8xSbOgB+WbABG2+zYtag4TkSIFrTNVhQfwVJEW3Od8BYppc/d/c+J98
	pHYdnWhMYG/q7HxrMdC8M5C1zjqbs6EBGi3hqJKyobcHDWHM8LJQHfDPC4iSz63NIaqHmAmymt7
	TaX1oU5bgTYjn7vu+YurIX+3pWqZvsHHiBHrLyNOhuGyF4rmNqe1paKL7iU3RIkgFOorCR05f0t
	SSR7o15WsK+uZQL7YSGysUwrgdhj4BTS30=
X-Received: by 2002:a05:690e:80f:20b0:67c:1268:ca92 with SMTP id
 956f58d0204a3-6820e9a15cbmr4551918d50.2.1798750644825; Thu, 31 Dec 2026
 12:57:24 -0800 (PST)
Received: from 797543243927 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 31 Dec 2026 14:57:23 -0600
From: EJ Campbell <ej.campbell@gmail.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <CABXAF11EZz-DpuSU1Va5ZcSMVAWO+VT1MkeQsabvPV+5qEnWkg@mail.gmail.com>
References: <CABXAF11EZz-DpuSU1Va5ZcSMVAWO+VT1MkeQsabvPV+5qEnWkg@mail.gmail.com>
Date: Thu, 31 Dec 2026 14:57:23 -0600
X-Gm-Features: Aa3M54qTThKmy22g09pKodj_DcArFVHJLx5wm_GMMxpJTs4--cgZbc_pBUYrwVc
Message-ID: <CABXAF11ewUhLkPQtzJ4WQGH99ZJSPANvju0NX6q9FQ4cKnEAiw@mail.gmail.com>
Subject: [PATCH 2/2] KVM: selftests: Test that a PV kick survives an async page-ready
To: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, x86@kernel.org, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>, 
	Jim Mattson <jmattson@google.com>, Shuah Khan <shuah@kernel.org>
Content-Type: text/plain; charset="UTF-8"

Kick a vCPU while a page it touched is missing in the host, and then
provide the page. The vCPU then executes HLT with interrupts disabled,
and the kick must keep that HLT from blocking.

The bug only shows if KVM handles the completion before the vCPU executes
HLT, so the test tries 100 pages to hit that order.

Without the previous patch, the vCPU stays halted at the first or second
page in each of ten runs on an Intel Xeon Platinum 8259CL. With it, all ten
runs pass.

Signed-off-by: EJ Campbell <ej.campbell@gmail.com>
---
Claude wrote this test. I reviewed all of it.

 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 .../selftests/kvm/x86/pv_kick_async_pf_test.c | 165 ++++++++++++++++++
 2 files changed, 166 insertions(+)
 create mode 100644 tools/testing/selftests/kvm/x86/pv_kick_async_pf_test.c

diff --git a/tools/testing/selftests/kvm/Makefile.kvm
b/tools/testing/selftests/kvm/Makefile.kvm
index 68da5c6cdc43..29bc4f935520 100644
--- a/tools/testing/selftests/kvm/Makefile.kvm
+++ b/tools/testing/selftests/kvm/Makefile.kvm
@@ -121,6 +121,7 @@ TEST_GEN_PROGS_x86 += x86/pmu_counters_test
 TEST_GEN_PROGS_x86 += x86/pmu_event_filter_test
 TEST_GEN_PROGS_x86 += x86/private_mem_conversions_test
 TEST_GEN_PROGS_x86 += x86/private_mem_kvm_exits_test
+TEST_GEN_PROGS_x86 += x86/pv_kick_async_pf_test
 TEST_GEN_PROGS_x86 += x86/save_restore_pf_stress_test
 TEST_GEN_PROGS_x86 += x86/set_boot_cpu_id
 TEST_GEN_PROGS_x86 += x86/set_sregs_test
diff --git a/tools/testing/selftests/kvm/x86/pv_kick_async_pf_test.c
b/tools/testing/selftests/kvm/x86/pv_kick_async_pf_test.c
new file mode 100644
index 000000000000..8755e643babf
--- /dev/null
+++ b/tools/testing/selftests/kvm/x86/pv_kick_async_pf_test.c
@@ -0,0 +1,165 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Completing an async page fault must not clear a pending PV kick.
+ *
+ * The waiter touches a page that is missing in the host, and the kicker kicks
+ * it before the page arrives.  The waiter then halts with interrupts disabled,
+ * and the kick must keep that HLT from blocking.
+ *
+ * The waiter can also reach HLT before KVM handles the completion.  That HLT
+ * consumes the kick and nothing is lost, so try with many pages.
+ */
+#include <errno.h>
+#include <fcntl.h>
+#include <linux/kvm_para.h>
+#include <linux/userfaultfd.h>
+#include <pthread.h>
+#include <semaphore.h>
+#include <sys/ioctl.h>
+#include <sys/syscall.h>
+#include <time.h>
+#include <unistd.h>
+
+#include "kvm_syscalls.h"
+#include "kvm_util.h"
+#include "processor.h"
+#include "test_util.h"
+#include "ucall_common.h"
+#include "userfaultfd_util.h"
+
+#define MISSING_GPA		0xc0000000ul
+#define MISSING_SLOT		1
+#define NR_PAGES		100
+#define TIMEOUT_SEC		30
+
+static sem_t fault_pending, kicked, waiter_done;
+
+static void guest_waiter(void)
+{
+	int i;
+
+	for (i = 0; i < NR_PAGES; i++) {
+		/* KVM only does async page faults if interrupts are enabled. */
+		sti_nop();
+		READ_ONCE(*(u64 *)(MISSING_GPA + i * PAGE_SIZE));
+		cli();
+		asm volatile("hlt");
+	}
+	GUEST_DONE();
+}
+
+static void guest_kicker(u64 apic_id)
+{
+	for (;;) {
+		GUEST_ASSERT_EQ(kvm_hypercall(KVM_HC_KICK_CPU, 0, apic_id, 0, 0), 0);
+		GUEST_SYNC(0);
+	}
+}
+
+static int provide_page_after_kick(int uffd_mode, int uffd, struct
uffd_msg *msg)
+{
+	static char page[PAGE_SIZE] __aligned(PAGE_SIZE);
+	struct uffdio_copy copy = {
+		.dst = msg->arg.pagefault.address,
+		.src = (unsigned long)page,
+		.len = PAGE_SIZE,
+	};
+
+	sem_post(&fault_pending);
+	while (sem_wait(&kicked))
+		TEST_ASSERT(errno == EINTR, "sem_wait() failed, errno = %d", errno);
+	TEST_ASSERT(!ioctl(uffd, UFFDIO_COPY, &copy), "UFFDIO_COPY failed,
errno = %d", errno);
+	return 0;
+}
+
+static void run_to_ucall(struct kvm_vcpu *vcpu, u64 expected)
+{
+	struct ucall uc;
+	u64 cmd;
+
+	vcpu_run(vcpu);
+	TEST_ASSERT_KVM_EXIT_REASON(vcpu, KVM_EXIT_IO);
+	cmd = get_ucall(vcpu, &uc);
+	if (cmd == UCALL_ABORT)
+		REPORT_GUEST_ASSERT(uc);
+	TEST_ASSERT_EQ(cmd, expected);
+}
+
+static void *waiter_thread(void *vcpu)
+{
+	run_to_ucall(vcpu, UCALL_DONE);
+	sem_post(&waiter_done);
+	return NULL;
+}
+
+/* Wait for something that the waiter only does if its last HLT returned. */
+static void wait_for_waiter(sem_t *sem, int nr_halts)
+{
+	struct timespec deadline;
+	int r;
+
+	clock_gettime(CLOCK_REALTIME, &deadline);
+	deadline.tv_sec += TIMEOUT_SEC;
+	do {
+		r = sem_timedwait(sem, &deadline);
+	} while (r && errno == EINTR);
+
+	TEST_ASSERT(!r || errno == ETIMEDOUT, "sem_timedwait() failed, errno
= %d", errno);
+	TEST_ASSERT(!r || nr_halts, "No fault on the first page after %d s",
TIMEOUT_SEC);
+	TEST_ASSERT(!r, "No progress after kick %d for %d s",
+		    nr_halts, TIMEOUT_SEC);
+}
+
+/* KVM resolves async page faults in a worker, so user mode only
isn't enough. */
+static void require_uffd_for_kernel_faults(void)
+{
+	int uffd = syscall(__NR_userfaultfd, O_CLOEXEC | O_NONBLOCK);
+
+	__TEST_REQUIRE(uffd >= 0 || (errno != EPERM && errno != ENOSYS),
+		       "userfaultfd isn't available for kernel faults, errno = %d", errno);
+	if (uffd >= 0)
+		close(uffd);
+}
+
+int main(void)
+{
+	struct kvm_vcpu *vcpus[2], *waiter, *kicker;
+	struct uffd_desc *uffd;
+	pthread_t thread;
+	struct kvm_vm *vm;
+	int i;
+
+	TEST_REQUIRE(kvm_cpu_has(X86_FEATURE_KVM_PV_UNHALT));
+	require_uffd_for_kernel_faults();
+
+	vm = vm_create_with_vcpus(2, guest_waiter, vcpus);
+	waiter = vcpus[0];
+	kicker = vcpus[1];
+	vcpu_arch_set_entry_point(kicker, guest_kicker);
+	vcpu_args_set(kicker, 1, (u64)waiter->id);
+
+	vm_userspace_mem_region_add(vm, VM_MEM_SRC_ANONYMOUS, MISSING_GPA,
+				    MISSING_SLOT, NR_PAGES, 0);
+	virt_map(vm, MISSING_GPA, MISSING_GPA, NR_PAGES);
+
+	sem_init(&fault_pending, 0, 0);
+	sem_init(&kicked, 0, 0);
+	sem_init(&waiter_done, 0, 0);
+	uffd = uffd_setup_demand_paging(UFFDIO_REGISTER_MODE_MISSING, 0,
+					addr_gpa2hva(vm, MISSING_GPA),
+					NR_PAGES * PAGE_SIZE, 1,
+					provide_page_after_kick);
+
+	kvm_pthread_create(&thread, NULL, waiter_thread, waiter);
+	for (i = 0; i < NR_PAGES; i++) {
+		wait_for_waiter(&fault_pending, i);
+		run_to_ucall(kicker, UCALL_SYNC);
+		sem_post(&kicked);
+	}
+	wait_for_waiter(&waiter_done, NR_PAGES);
+
+	kvm_pthread_join(thread, NULL);
+	uffd_stop_demand_paging(uffd);
+	kvm_vm_free(vm);
+	return 0;
+}
-- 
2.43.0
