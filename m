Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797795656;
	b=SIDEns5jvIbAVoXQRm4V07m32qCNamnDUphyXHcOV6ktzEjRlNxq+KOQUcSJchNptXjw
	 YELJaBq6qx031vHfyrq4ekP4oQQIlE6BCI14zDymI5vIRhlhNpPH07qP4XT51c8bZPrlQ
	 goUPF6ehLqCg9o4sJL1aw4uc0DPY4AGUe8LBSJAIYlbUQJabhbYDe6/7utL4AzhIRvlAp
	 pQ2S54OSbm3mPTdkdZF9Sxlvf3ojexsdouTxSFtWJL4vHFiJew4xxQDU7opUK862bUrL5
	 /WKntihgVepO+CuG9Vhkg8qCYsO95ZbsS9BfF44i5x2vsWjciTvZeIh65AZaS6SiN+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795656;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tC0kU+dCght37i017t26gXvwySEIR7dsUhIT+S4xRHc=;
	b=OsLvYr4HY1qw81WiMTdqt/ZG0cWAujdKrd/DF4P4M0uacMyhN5l8N0HZZhnYulpgj7to
	 1lEgtP8PYCvnVoHhUUnWjMWVLCa4mx5n6U4WK1C2Ii76sdsYIvXuF+ZIBtxd7gaV/4vsB
	 n+82BImxjvBl2KxSE4h5bi83rXLopDSmlneJFH3VqyOmV1Pmoe+gq01iQRPh2tgUITwtM
	 MyD8+ZnZm9VokcAwJNdm2zpMO0ZkIpIohEulZUZzMrulGVHWm/5NmhmR/jPeT1xf89XWU
	 m61HEhPYuNZJHgf2AHMqn2XexxJOLIm76NCqH277ncCVHbgVDGqfHfEOgZVnpxnNKHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DyHbcl20;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0E01606A681
	for <kvm@vger.kernel.org>; Sun, 20 Dec 2026 19:40:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0E01606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DyHbcl20
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-56070770cafso7004231cf.2
        for <kvm@vger.kernel.org>; Sun, 20 Dec 2026 11:40:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795655; x=1798400455; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tC0kU+dCght37i017t26gXvwySEIR7dsUhIT+S4xRHc=;
        b=DyHbcl20LyQKBs5k6522MBYxnjrKgZGotr/Y8pEC94PPyo0YVqNpIdE3Gm25XrXPZp
         52xcYek3cCmWAfhs2c8JswXMKsvhHeFBW2515nsdkpw0W6eHf712dkQB9Bw9762yWQXC
         K2YSXFjQgRwkbjPWrSM+R0ryUoR7xam86ZtGi1jGZEgM69GHMAUmiRdRTZusCj9ycffE
         MB45kbQkkdZuir1PzRimbRyFb1SXA4Qw4tChTrwBmStUNZ84YOSdQn3wojDibmwfy+ST
         uYx+k1O4EsmMOZG57vZXP/y9set1dgfDX2KRInzdnJsqwHju/ZQSDWMZIiE3z6gQvVVZ
         lIFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795655; x=1798400455;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tC0kU+dCght37i017t26gXvwySEIR7dsUhIT+S4xRHc=;
        b=w8AWgwWvPsJJcazjqQ52/VNnajzMlQ0ZwMUmP2rqbRlNoR2/N3n3KRi7CtNw8Stoqn
         ppoMQwZW0/gT60Bl1mGyjApDHaoBnlaR1KE0R7/AjTBPrQykeeabd4bCT5/76PkuTsD6
         MMl3KKIW52YfgNAK53F6sGW1nT05pGQUbNIp7lktExcCGhJcOhaOvtrhrfjZxmkWySij
         doOxtWt2ZB7CJOEb94IBk+l6N+pLHQw33qfE2ZxY1ejRyCxQZoam1fehU2mTEu/KNXcg
         5Ba5xU/3q0hfoK5EPrHpl7/cWokGhSCaQbFjtNDLdqab0D5KN9VFLAMMf7q32/wS6gb7
         eZqA==
X-Forwarded-Encrypted: i=1; AL+hErH+ruVfRK5VTIBOGhyr2Pmjnv4cAQ0yA61wxy0V5buIvZyF1pzjAodtFc5QuexC+3nOfFA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGM4tF8zYIZUj2rfWqzgpPnhUDaCV45X2XasGaHqNGK0ZK/wGPe
	3lEeKOL7T50PwNQy1LKXas8rcRRQe8VUXhDQ47McQTXuEGLBN1flR4R0
X-Gm-Gg: AZFdTZcBAT4AkjDqO72rvUzVS+Ssw2iNoNTQ0BUmyFq9PprKsJodsi0BWt8Nw89I190
	woy+k4gpY4HnICEup7BEdO1bMp+UE+VoI31LL/lwcm+iFjBNmGxl3U7MjVDPOTEXrovCWRlzfE+
	AfATBZjDKziFGQ+Uwps4002/+sz4tmVwkf6ZpXiddP7lLxLl5PSLEo8ricdD1zEx6+dF/+4zqsn
	7kuBH2wMdafw/VZMOJQhmr/DjuOPqBgoAsRnXP4wEqLwp1chCd9KfgBjd2JT7i7cWOfhL0oTwdD
	hzGlbAU4pqGi/WybLsHEgvXaJwfYz8h9f6Tp4fmVbsbUCuF4hKZUJo+CDi02xZ/JzytRZyUZXQ6
	I6vCOMpUtIFaiFw446z+TSqinYCiINzrcegBsCTpIPfZB+rZDme7WRJlk2G0C+U7fOuwChhhEfW
	z1glKYflu8+E4m3X4oB5nJ2qLnq3veHmTH2Xx6i5TRSE8K+/aItoUOI7iYVYU6rTidm87x54yWe
	LElLlkX3+tEvhXmOsIi3On3jS9bPUdjiodSSZRWzJ9b0BQoXPfoi9PXjEPEFsbTb7JFI74EaVg/
	8oU8BdbOa48BYO4sOyqnVLl9SrJYoKw1jA3DzMedBP/UFgJJiExTpDElItK4sZzBTQ8VfOHt3tT
	lsR/tkH/K3ayROf8zRKMG/rT7hw==
X-Received: by 2002:ac8:5a05:0:b0:560:7938:dd6a with SMTP id d75a77b69052e-5607938de83mr39011811cf.11.1797795654591;
        Sun, 20 Dec 2026 11:40:54 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-56073e16097sm31318881cf.22.2026.12.20.11.40.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 11:40:54 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	weibeu <deepakrajko14@gmail.com>,
	regressions@lists.linux.dev
Subject: [PATCH v3 4/4] KVM: selftests: Test EPT misconfig/NPF during event vectoring
Date: Sun, 20 Dec 2026 22:40:38 +0300
Message-ID: <20261220194038.58967-5-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220194038.58967-1-ndokutovich@gmail.com>
References: <20261220194038.58967-1-ndokutovich@gmail.com>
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

Add a selftest that maps the guest IDT in an MMIO page, triggers a
single one-byte MMIO exit to install an MMIO SPTE, then executes UD2 so
the #UD delivery reads the IDT from MMIO and triggers EPT misconfig (VMX)
or NPF (SVM) with valid IDT-vectoring information.  The existing
test_mmio_during_vectoring() test covers an unprimed MMIO IDT access;
this test primes the MMIO SPTE first.

Require TDP and MMIO caching, validate the hardware exit reason and, on
VMX, the IDT-vectoring word, and assert that KVM exits with
KVM_INTERNAL_ERROR_DELIVERY_EV and the IDT gate GPA in data[3] instead of
looping in KVM_RUN.  On SVM, verify that EXITINFO1 has PFERR_RSVD_MASK
set.  Reuse shared descriptor and exit helpers, check ndata >= 4, and
report results through the kselftest TAP wrappers.  The timeout uses
immediate_exit with SIGALRM blocked around userspace phases so no pending
signal can time out the next run.

Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 .../kvm/x86/ept_misconfig_vectoring_test.c    | 169 ++++++++++++++++++
 2 files changed, 170 insertions(+)
 create mode 100644 tools/testing/selftests/kvm/x86/ept_misconfig_vectoring_test.c

diff --git a/tools/testing/selftests/kvm/Makefile.kvm b/tools/testing/selftests/kvm/Makefile.kvm
index 283c59d7649c..59f8c571fd22 100644
--- a/tools/testing/selftests/kvm/Makefile.kvm
+++ b/tools/testing/selftests/kvm/Makefile.kvm
@@ -81,6 +81,7 @@ TEST_GEN_PROGS_x86 += x86/dirty_log_page_splitting_test
 TEST_GEN_PROGS_x86 += x86/feature_msrs_test
 TEST_GEN_PROGS_x86 += x86/evmcs_smm_controls_test
 TEST_GEN_PROGS_x86 += x86/exit_on_emulation_failure_test
+TEST_GEN_PROGS_x86 += x86/ept_misconfig_vectoring_test
 TEST_GEN_PROGS_x86 += x86/fastops_test
 TEST_GEN_PROGS_x86 += x86/fix_hypercall_test
 TEST_GEN_PROGS_x86 += x86/hwcr_msr_test
diff --git a/tools/testing/selftests/kvm/x86/ept_misconfig_vectoring_test.c b/tools/testing/selftests/kvm/x86/ept_misconfig_vectoring_test.c
new file mode 100644
index 000000000000..9c20b84791e6
--- /dev/null
+++ b/tools/testing/selftests/kvm/x86/ept_misconfig_vectoring_test.c
@@ -0,0 +1,169 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Test that an EPT misconfig/NPF raised while the guest is delivering an
+ * event (here, #UD from UD2 with the IDT in an MMIO page) exits to userspace
+ * with KVM_INTERNAL_ERROR_DELIVERY_EV instead of looping in KVM_RUN.
+ */
+#include <errno.h>
+#include <signal.h>
+#include <string.h>
+#include <unistd.h>
+
+#include "kvm_util.h"
+#include "processor.h"
+#include "svm_util.h"
+#include "test_util.h"
+#include "vmx.h"
+#include "kselftest.h"
+
+#define MMIO_GPA	0x700000000ULL
+#define MMIO_GVA	MMIO_GPA
+#define IDT_LIMIT	(256 * sizeof(struct idt_entry) - 1)
+#define TIMEOUT_SECS	5
+#define TIMEOUT_MSG	"KVM_RUN timed out during %s (EPT misconfig/NPF vectoring loop)\n"
+
+/* VMX VM-EXIT INTR INFO / IDT-vectoring info fields (private asm/vmx.h). */
+#define VMX_VECTORING_VALID		(1ULL << 31)
+#define VMX_VECTORING_VECTOR_MASK	0xff
+#define VMX_VECTORING_TYPE_MASK		0x700
+#define VMX_INTR_TYPE_HARD_EXCEPTION	(3ULL << 8)
+
+static volatile sig_atomic_t timed_out;
+static struct kvm_run *run;
+static bool is_vmx;
+
+static void alarm_handler(int sig)
+{
+	timed_out = 1;
+	run->immediate_exit = 1;
+}
+
+static void guest_code(void)
+{
+	const struct desc_ptr idt_desc = {
+		.address = MMIO_GVA,
+		.size = IDT_LIMIT,
+	};
+	u8 dummy;
+
+	/* Trigger a single one-byte MMIO exit so KVM installs an MMIO SPTE. */
+	asm volatile("movb (%1), %0" : "=q"(dummy) : "r"((u64)MMIO_GVA)
+		     : "memory");
+	(void)dummy;
+
+	set_idt(&idt_desc);
+	asm volatile("ud2");
+}
+
+static int vcpu_run_with_timeout(struct kvm_vcpu *vcpu, sigset_t *alarm_set)
+{
+	int rc, saved_errno;
+
+	timed_out = 0;
+	vcpu->run->immediate_exit = 0;
+	alarm(TIMEOUT_SECS);
+	sigprocmask(SIG_UNBLOCK, alarm_set, NULL);
+	rc = __vcpu_run(vcpu);
+	saved_errno = errno;
+	alarm(0);
+	sigprocmask(SIG_BLOCK, alarm_set, NULL);
+	errno = saved_errno;
+
+	if (rc == -1 && errno == EINTR && timed_out)
+		return -ETIMEDOUT;
+	return rc;
+}
+
+static void check_delivery_ev(struct kvm_vcpu *vcpu, gpa_t expected_gpa)
+{
+	struct kvm_run *run = vcpu->run;
+	u32 ndata;
+
+	TEST_ASSERT_KVM_EXIT_REASON(vcpu, KVM_EXIT_INTERNAL_ERROR);
+	ndata = run->internal.ndata;
+	TEST_ASSERT(ndata >= 4, "unexpected ndata %u", ndata);
+	TEST_ASSERT_EQ(run->internal.suberror, KVM_INTERNAL_ERROR_DELIVERY_EV);
+	TEST_ASSERT_EQ(run->internal.data[3], expected_gpa);
+	if (is_vmx) {
+		TEST_ASSERT_EQ(run->internal.data[1] & 0xffff,
+			       EXIT_REASON_EPT_MISCONFIG);
+		TEST_ASSERT(run->internal.data[0] & VMX_VECTORING_VALID,
+			    "missing VMX vectoring info: 0x%llx",
+			    run->internal.data[0]);
+		TEST_ASSERT_EQ(run->internal.data[0] & VMX_VECTORING_VECTOR_MASK,
+			       UD_VECTOR);
+		TEST_ASSERT_EQ(run->internal.data[0] & VMX_VECTORING_TYPE_MASK,
+			       VMX_INTR_TYPE_HARD_EXCEPTION);
+	} else {
+		TEST_ASSERT_EQ(run->internal.data[1], SVM_EXIT_NPF);
+		TEST_ASSERT(run->internal.data[2] & PFERR_RSVD_MASK,
+			    "NPF error code 0x%llx lacks RSVD",
+			    (unsigned long long)run->internal.data[2]);
+		TEST_ASSERT_EQ(run->internal.data[0], expected_gpa);
+	}
+	ksft_print_msg("KVM_EXIT_INTERNAL_ERROR suberror=%u ndata=%u data[1]=0x%llx data[3]=0x%llx\n",
+		       run->internal.suberror, ndata,
+		       (unsigned long long)run->internal.data[1],
+		       (unsigned long long)run->internal.data[3]);
+}
+
+int main(void)
+{
+	struct kvm_vcpu *vcpu;
+	struct kvm_vm *vm;
+	struct sigaction sa = {};
+	sigset_t alarm_set;
+	gpa_t expected_gpa = MMIO_GPA + UD_VECTOR * sizeof(struct idt_entry);
+	unsigned int nr_mmio = 0;
+	const char *phase;
+	int rc;
+
+	TEST_REQUIRE(host_cpu_is_intel_compatible || host_cpu_is_amd_compatible);
+	TEST_REQUIRE(kvm_is_tdp_enabled());
+	TEST_REQUIRE(get_kvm_param_bool("mmio_caching"));
+	is_vmx = host_cpu_is_intel_compatible;
+
+	sigemptyset(&alarm_set);
+	sigaddset(&alarm_set, SIGALRM);
+	sigprocmask(SIG_BLOCK, &alarm_set, NULL);
+	sa.sa_handler = alarm_handler;
+	sigemptyset(&sa.sa_mask);
+	TEST_ASSERT(!sigaction(SIGALRM, &sa, NULL), "sigaction failed");
+
+	ksft_print_header();
+	ksft_set_plan(1);
+
+	vm = vm_create_with_one_vcpu(&vcpu, guest_code);
+	virt_map(vm, MMIO_GVA, MMIO_GPA, 1);
+	run = vcpu->run;
+
+	phase = "MMIO priming run";
+	for (;;) {
+		rc = vcpu_run_with_timeout(vcpu, &alarm_set);
+		if (rc == -ETIMEDOUT) {
+			ksft_test_result_fail(TIMEOUT_MSG, phase);
+			kvm_vm_free(vm);
+			ksft_finished();
+		}
+		if (rc == -1 && errno == EINTR)
+			continue;
+		TEST_ASSERT(!rc, "KVM_RUN failed rc=%d errno=%d", rc, errno);
+
+		if (run->exit_reason == KVM_EXIT_MMIO) {
+			TEST_ASSERT_EQ(nr_mmio, 0);
+			TEST_ASSERT(!run->mmio.is_write, "expected MMIO read");
+			TEST_ASSERT_EQ(run->mmio.len, 1);
+			TEST_ASSERT_EQ(run->mmio.phys_addr, MMIO_GPA);
+			run->mmio.data[0] = 0;
+			nr_mmio++;
+			phase = "EPT misconfig/NPF run";
+			continue;
+		}
+
+		TEST_ASSERT_EQ(nr_mmio, 1);
+		check_delivery_ev(vcpu, expected_gpa);
+		ksft_test_result_pass("EPT_MISCONFIG_VECTORING_RESULT=PASS\n");
+		kvm_vm_free(vm);
+		ksft_finished();
+	}
+}
-- 
2.43.0

