Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778112;
	b=Nqt2Jn9q4Fmh1dTmwK7cFmiab2gdENgXhzUFs3+KXn6qQqGNA5SdeTTvNLKISWVt3zdY
	 5udh+Ry3IGyz+V8JtuAX9HjevzHN7WrjJCv4HLGpNkbOu2NnZ5anb6RHuKYmKTIfI4i7g
	 uupfy6Iku0CpxZLdqXK+/SabD5vFkK+lJmZX8DffW/3yNdWmlMBVhINjedOlXAvrFe98Y
	 JgNPBjP/VC1yWAAnTnk+1NVq3p5+95ooEfZNvhzrCgmlFrVJ6c49SVysEv6JQjJOB2wmn
	 VUm9mwfWI4B2OkvNOLDegxsGmMTy4aspseNsN+y/QOli0bM5mt+Fozi27BKB+uElDEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778112;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=waOeDT6MJa9EHhF+2uh9sJXdavkMyJ51jI8x6+KQtaE=;
	b=ZDIEnJBfQNScb9PQTaR99S8D2hq/yRcwvhKfNszqwowkJ2OUKUgofSUpjzXClJ08mkRX
	 7yto9S1t8ZMi6uR7wKRNzCM0IPm+B0f+DU/sBYGuCSVtgdNJW3cLfC08upVI5sH/9ybZL
	 49Qonek9CxO7J/j70RI/4jUSaukhd+eEFuYGxZdV3CICiwqv2yqInIdAf+apCp35jcRNS
	 wz3LDEZqKwVjybIw22rYVkWpzao7YRhBxhMliWdKWtONyuKkek74c9tl4djj68cJsK820
	 WsYjqenDrBhXwl1rbXruvBLlOHfBmfpxxrdlQfKzvXDPwBZPhH3pCLWrtbeUlrFkFVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DTQ8i8WR;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F016606A69B
	for <kvm@vger.kernel.org>; Sun, 20 Dec 2026 14:48:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F016606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DTQ8i8WR
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-94b0361b7cfso351206285a.3
        for <kvm@vger.kernel.org>; Sun, 20 Dec 2026 06:48:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797778110; x=1798382910; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=waOeDT6MJa9EHhF+2uh9sJXdavkMyJ51jI8x6+KQtaE=;
        b=DTQ8i8WRkl1rwnrXgqgXyJiejSwW+5c9NVziTYFt6h8rQm9MQDZpAVRLl9acXWJ3ZB
         rYFI6AQuC6e81VH8FC9gHyxwF5QoclcFp9OLiOfNr/BwwDCp6EabiFdKiktih+5aW226
         bm/2Q2wt9e2sSd9tuTQcrkyH+B+1lGO//flGzX/pRgIHuoxa8WUMYANLxcttE20bwnlT
         DX1Mf+BOPyfpP1lUQaIeLjboZlF74ByjpkumLTHMY34c3G3/UzBFV65Bb/ArLcore4jC
         cKTGXjOwuQBS5PFnzsUFKImrb3z43LiJRA+3aSEaitjSHDNk1rkKfKOYWupZ+vV6vAmp
         QdqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797778110; x=1798382910;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=waOeDT6MJa9EHhF+2uh9sJXdavkMyJ51jI8x6+KQtaE=;
        b=TJaDqMsDbyZ/XJs3YQQBF7ybV7VuNzfP3m+Etkaotua/mIlKrxb/e//CD11pYA/LnX
         sDX/Dddfp5paGZlhjby3TEQm67boyFGuP9tvBDcKaJ7BJj9hnmClGXKG0zWit+o5BLN2
         N2NRBCvdKFmkJeCL1MSwEACALdDFFNL4B0w8UABSYb4ckZhsLrM08GBDUXQ9Cppsci2F
         OR0/UjzlwW2BgNEb2fVbSIO46Tmt8DfVYxNzVq5ypoto5t2kbgT8akrVmjxuZLr62ULv
         uR8IZyp2+J+tUeeP7X7+/QohQHN19B5Ee9xV3ZwAzqVk9ok+qfrRSDVJxdqPkSnHsJO2
         TSVg==
X-Forwarded-Encrypted: i=1; AL+hErHJrXXZqdZJ1CaWcLbk2xNHyVIDunUEZGlEkVJLv/1J13e0a7h0ngF9a9S02VJJsf9rHYk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGOdKLa4+/5GoKCYMfO/Br0z2nRCiD3RJPnNHmdPKFZQ19SKKvw
	PWeVw1YCIvdOe5uQVdptNBHRFRg8/LzY1q07f+AYrRjkOM1YZ2jYoVo8
X-Gm-Gg: AZFdTZdMzi3e9L00VzUng5LsuzeapsVq/NTUgpTSXw0ODEbMMhrCKAf9GlyaDbJjSfH
	+JmQ09nfQQ2mrx66e3cCtqg0zeOmbp30NaaAMj8tfJi//Z2wELFs+hGDZH4bB91bxZpSo2idP03
	4oU7itHub0jQcFRrFirMIGurt122+OsB0ej/1qtLV8h5g16UWdIkHgqkn0fyS24Y3f/HRAwmZ5f
	csAd63fUSDqTxqltDsQfqp1dlfSC3E4hPTn+3fMcoXvmBcBRYKk9V2ysocDIBfcHofR60WzbtZC
	4AQqb8r+lkY0Tcv7oW10L1fRLIK0rDMy9IdENlLuJXwGX/FQycaD6WDARznjISEJtPR/a0rh2Pb
	dbrEBYr5qZ8OIgN+Vum/qYagbXA7fQekLIflBEgrnp8NynyT5jM4tBT7ZCZQ9V+TaMGEfgQGf3G
	ucprwPEl4FXkognGE3TjR5neiCZ8YSKXYjb4yuWD9nxfoMoUhh6okRgf6k0VYJxM2z79nGqOYE0
	OE+kydsxx2GoZ8d/kTRtx2emA2WPnhOeTzF8rRQkcLyNAzhSTAvGb3exRWWnyj9Otd4AKfsnzxm
	Ys/DEZVGIcvn2GVMZoSljhn4DurfXrBh0hML2wi69uEg7Znu5qBIKFJCODMqQt2SSiqd/pfrlKq
	yW4n8tWFKK41edD5bWtkN6DTpdg==
X-Received: by 2002:a05:620a:1310:b0:93c:5c60:c3bb with SMTP id af79cd13be357-951de86a027mr737659385a.62.1797778110389;
        Sun, 20 Dec 2026 06:48:30 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df522e35sm349458985a.24.2026.12.20.06.48.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 06:48:30 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	weibeu <deepakrajko14@gmail.com>,
	regressions@lists.linux.dev
Subject: [PATCH 4/4] KVM: selftests: Test EPT misconfig/NPF during event vectoring
Date: Sun, 20 Dec 2026 17:48:17 +0300
Message-ID: <20261220144818.1169-5-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220144818.1169-1-ndokutovich@gmail.com>
References: <20261220144818.1169-1-ndokutovich@gmail.com>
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

Add a selftest that maps the guest IDT in an MMIO page, triggers one
one-byte MMIO exit to install an MMIO SPTE, then executes UD2 so the #UD
delivery reads the IDT from MMIO and triggers EPT misconfig (VMX) or NPF
(SVM) with valid IDT-vectoring information.

Require TDP and MMIO caching, validate the hardware exit reason and, on
VMX, the IDT-vectoring word, and assert that KVM exits with
KVM_INTERNAL_ERROR_DELIVERY_EV and the IDT gate GPA in data[3] instead of
looping in KVM_RUN.  On SVM, verify that EXITINFO1 has PFERR_RSVD_MASK
set.  The timeout uses immediate_exit with SIGALRM blocked around
userspace phases so no pending signal can time out the next run.

Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 .../kvm/x86/ept_misconfig_vectoring_test.c    | 170 ++++++++++++++++++
 2 files changed, 171 insertions(+)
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
index 000000000000..0c7fc3d5b7e1
--- /dev/null
+++ b/tools/testing/selftests/kvm/x86/ept_misconfig_vectoring_test.c
@@ -0,0 +1,170 @@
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
+
+#define MMIO_GPA	0x700000000ULL
+#define MMIO_GVA	MMIO_GPA
+#define UD_VECTOR	6
+#define IDT_GATE_SIZE	16
+#define IDT_LIMIT	0xfff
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
+	struct {
+		u16 limit;
+		u64 base;
+	} __attribute__((packed)) idtr;
+	u8 dummy;
+
+	/* Trigger one one-byte MMIO exit so KVM installs an MMIO SPTE. */
+	asm volatile("movb (%1), %0" : "=q"(dummy) : "r"((u64)MMIO_GVA));
+	(void)dummy;
+
+	idtr.limit = IDT_LIMIT;
+	idtr.base = MMIO_GVA;
+	asm volatile("lidt %0" : : "m"(idtr));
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
+static void check_delivery_ev(struct kvm_run *run, gpa_t expected_gpa)
+{
+	u32 ndata;
+
+	TEST_ASSERT(run->exit_reason == KVM_EXIT_INTERNAL_ERROR,
+		    "unexpected exit reason %u", run->exit_reason);
+	ndata = run->internal.ndata;
+	TEST_ASSERT_EQ(ndata, 5);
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
+	printf("KVM_EXIT_INTERNAL_ERROR suberror=%u ndata=%u data[1]=0x%llx data[3]=0x%llx\n",
+	       run->internal.suberror, ndata,
+	       (unsigned long long)run->internal.data[1],
+	       (unsigned long long)run->internal.data[3]);
+}
+
+int main(void)
+{
+	struct kvm_vcpu *vcpu;
+	struct kvm_vm *vm;
+	struct sigaction sa = {};
+	sigset_t alarm_set;
+	gpa_t expected_gpa = MMIO_GPA + UD_VECTOR * IDT_GATE_SIZE;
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
+	vm = vm_create_with_one_vcpu(&vcpu, guest_code);
+	virt_map(vm, MMIO_GVA, MMIO_GPA, 1);
+	run = vcpu->run;
+
+	phase = "MMIO priming run";
+	for (;;) {
+		rc = vcpu_run_with_timeout(vcpu, &alarm_set);
+		if (rc == -ETIMEDOUT) {
+			printf(TIMEOUT_MSG, phase);
+			alarm(0);
+			kvm_vm_free(vm);
+			return 1;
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
+		check_delivery_ev(run, expected_gpa);
+		printf("EPT_MISCONFIG_VECTORING_RESULT=PASS\n");
+		alarm(0);
+		kvm_vm_free(vm);
+		return 0;
+	}
+}
-- 
2.43.0

