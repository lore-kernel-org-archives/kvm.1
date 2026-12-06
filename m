Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796595740;
	b=NiGM1AWUJF7pxbkYyDwccUAp8ZJ0Y5GZLq9uKYuZ9GZlHUCpeFg517AgaxeRRDx3hrta
	 LQHV8jwP6s9pFN5p4ICyghPXPB+w/qAlJC1kj01/pqjqEjcSNiadcu1UJSS9eb3eDgej4
	 2n+ixHNzcrKRSUyyzhh/FbL1kcAYAUbnbg3+wbOFImaqpdWRL1TwIapZpik6rTMOWZJEN
	 jK47LQLpBb0Lg9OZi6Gqwxvoe4qXtF4OWfPRYCgVG8OZZUQR2Q1rRqjCcumIqNK3CwQy4
	 AWLBNmWKwUcsce5QGDld1/bumQSz3tzeE88Nb4J/anhbir7GPmEP2RSY77vt5qdXQrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796595740;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=LxsgksArWI0K2QtXXrUv9JNSdDcAzcXAL7xG4X/sTTU=;
	b=xUBnkBuCmOb4fwRqYm8R1HA14ARlBuCCM56/Lae5nVW7BYojh0Jw7o9ymHBRvl88MYGC
	 vx5pvxzftHfdaxERb6Y1Jvl8gMSIZ3My4amkuoSXR5wf/KFP8eEzYe0Lx/cLMSu9pfgaw
	 duwBGhHaXT92NXXz2ya/TjV3mw8WBtPDraFiyCC3MMX3v9EEBlPPk412Wa4yIERAyO+U9
	 LtPS2LfSjMiZfk1QAxRUKwrRZGEofpPXIjFa+nSnPfF/HzxsWOkeXrNe2pmvQhriJD5U1
	 4nJDIRfJR6Jytb6KhHx8lopJNxecarnxs+acFOGcLMitkXqxiRFN7KsKLRMwyAmDbrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=reusswig.codes;
	spf=pass smtp.mailfrom=reusswig.codes;
	dkim=pass header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=D+COkGkP;
	arc=none smtp.remote-ip=79.135.106.113
Received: from mail-106113.protonmail.ch (mail-106113.protonmail.ch [79.135.106.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E936606A32F;
	Sun,  6 Dec 2026 22:22:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E936606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=D+COkGkP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=reusswig.codes;
	s=protonmail3; t=1796595738; x=1796854938;
	bh=LxsgksArWI0K2QtXXrUv9JNSdDcAzcXAL7xG4X/sTTU=;
	h=From:Date:Subject:Message-Id:References:In-Reply-To:To:Cc:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=D+COkGkPavA1NwfG2YyQTCQwoxAR9Bad5sxvjxKS8c8rscwNj0gHBkXRPTtoFd3+V
	 pIBwfQezItBoWzMr2STCYp4j5Pekwmi3PvGY7ie3vk+AdWkollNJ4GxhQjNpPSf8Lc
	 jikPbDRcs6OygHZIy4EI/wT8bSAtCsGbR1heFRepi+w7I6cRo6edt3EKXe6fuVwF6Q
	 Tw1WoVgpn5VYaB6JYqiYU07HY+YOF5eJPFByj10cvsYnENAx7yleIqlez/bS9C0E1C
	 b6zjXSV9TJriHU2T+qtPDoGolmPoTBCB7A4HfVyt8P1sKrbEvZGojl7skMt+kBsFEI
	 06fohGA1VBn4w==
X-Pm-Submission-Id: 4jjKTz3bPtz2ScP2
From: =?utf-8?q?Dennis_Reu=C3=9Fwig?= <dennis@reusswig.codes>
Date: Sun, 06 Dec 2026 23:21:24 +0100
Subject: [PATCH v2 10/10] KVM: selftests: Check VMX capabilities for CET in
 L2 with MBEC
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261206-nested-sss-v2-10-851d1ce6f418@reusswig.codes>
References: <20261206-nested-sss-v2-0-851d1ce6f418@reusswig.codes>
In-Reply-To: <20261206-nested-sss-v2-0-851d1ce6f418@reusswig.codes>
To: Sean Christopherson <seanjc@google.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, Thomas Gleixner <tglx@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
 "H. Peter Anvin" <hpa@zytor.com>, Jon Kohler <jon@nutanix.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Shuah Khan <shuah@kernel.org>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Chao Gao <chao.gao@intel.com>, Maxim Levitsky <mlevitsk@redhat.com>, 
 Vitaly Kuznetsov <vkuznets@redhat.com>, 
 Panayotis Katsaloulis <panayotis@panayotis.com>, 
 =?utf-8?q?Dennis_Reu=C3=9Fwig?= <dennis@reusswig.codes>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=6682; i=dennis@reusswig.codes;
 h=from:subject:message-id; bh=AdV/bwmv20rstEv7YcCs8VyAbrgNQhRf+C1DeLwaCGU=;
 b=owEBbQKS/ZANAwAIAWBucoRlTGuCAcsmYgBrFd/yyRG/iSnFACm0jdKjZSyIiBOoFidViv6af
 RDjheMflkmJAjMEAAEIAB0WIQS59eJ1vy/tsv/LkIBgbnKEZUxrggUCaxXf8gAKCRBgbnKEZUxr
 ghrUD/982Lr+/DoCDbh7JLWaGFzO7hUEpNMGlmPxbY4NIVAfKjlw9K2tRLIVGTUSA/S0n77en0z
 DogJVgiJXZ2CLvJ96hvfydV9fhV/itU88Erkm2OnIoabqQtpXmEmo2mg+D0nW5O/0uNTn+YedBw
 xVOvq5cEL7zh8WzNdfqiZZCJfDvUlqR+eC79eHIrk2b+STQnamPMYK04jF97ZQDMRTDk12yR5SO
 y5BJiNIHeuvCz3Sain10ENELWHFcC876y96ZnLr6esqVhl9pBz147q4hl22G8C7WDXLIYr5/26o
 lgkrYjVIRroSqoNaqE7qDNtLesiFUcVw7Rmfy4C3GZQ+oT1V1ccNs0prlj8eABvKuGftG6ddlgm
 6ODJ22nEFx+mnZFR5QRdZZYxZAbqBBjkOx9oCcV5MpMswum3yNp1v1aeTVwcSz9lDXsUxH6RQPw
 TGHKfTqPZtf5AjeM0ZZkd4ofgPlSV4TYNFnjpepIA/QliO/vwgguUR70rhk2dbbDKPSmxH68m1A
 9zS9h5Q4A71sk4dyynNGwIU7xl+kLfDqwCgvsmqIdJFJ6KZbaqoB/YCg9gN/6ELPiXVdOjWLXH9
 ST7uHRwCVJh8n94ksha2+xvgsTytl6CtgkzWYvMzMmFepD+fves38xJNFQ8Yjp76LT3zzh0q5zC
 Tmj8cqibmJBUVWg==
X-Developer-Key: i=dennis@reusswig.codes; a=openpgp;
 fpr=D8E955E3BCD7A0A0DEDE55D1B92D668A3A02E8CA

Hyper-V enables CET for its guests when L1 is offered mode-based
execute control.  It then needs supervisor shadow-stack control for
nested EPT and the VM-entry and VM-exit controls that load CET state,
with and without the enlightened VMCS.  Read the capabilities from L1,
once without and once with eVMCS, since KVM filters the control MSRs
for eVMCS only for reads by the guest.

KVM can offer them only if the host has them, so take the expectations
from the host's VMX capability MSRs through /dev/cpu/0/msr, and skip if
they cannot be read.  This keeps the test from failing where the host
itself is a guest of a hypervisor that does not offer them.

Without the fixes in this series the test fails: supervisor
shadow-stack control is missing, and with eVMCS also the CET controls.

Signed-off-by: Dennis Reußwig <dennis@reusswig.codes>
---
 tools/testing/selftests/kvm/Makefile.kvm           |   1 +
 .../selftests/kvm/x86/vmx_nested_cet_caps_test.c   | 140 +++++++++++++++++++++
 2 files changed, 141 insertions(+)

diff --git a/tools/testing/selftests/kvm/Makefile.kvm b/tools/testing/selftests/kvm/Makefile.kvm
index 2b502c9ec7cb..9e62ed2bec1a 100644
--- a/tools/testing/selftests/kvm/Makefile.kvm
+++ b/tools/testing/selftests/kvm/Makefile.kvm
@@ -148,6 +148,7 @@ TEST_GEN_PROGS_x86 += x86/vmx_invalid_nested_guest_state
 TEST_GEN_PROGS_x86 += x86/vmx_nested_la57_state_test
 TEST_GEN_PROGS_x86 += x86/vmx_nested_mbec_test
 TEST_GEN_PROGS_x86 += x86/vmx_nested_sss_test
+TEST_GEN_PROGS_x86 += x86/vmx_nested_cet_caps_test
 TEST_GEN_PROGS_x86 += x86/apic_bus_clock_test
 TEST_GEN_PROGS_x86 += x86/apic_id_routing_test
 TEST_GEN_PROGS_x86 += x86/xapic_ipi_test
diff --git a/tools/testing/selftests/kvm/x86/vmx_nested_cet_caps_test.c b/tools/testing/selftests/kvm/x86/vmx_nested_cet_caps_test.c
new file mode 100644
index 000000000000..67e6f8f6ba8d
--- /dev/null
+++ b/tools/testing/selftests/kvm/x86/vmx_nested_cet_caps_test.c
@@ -0,0 +1,140 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * VMX capabilities that L1 needs to run L2 guests with CET.
+ *
+ * Hyper-V enables CET for its guests when L1 is offered mode-based execute
+ * control (MBEC).  It then needs supervisor shadow-stack control for nested
+ * EPT (IA32_VMX_EPT_VPID_CAP bit 23) and the VM-entry/VM-exit controls that
+ * load CET state, with and without the enlightened VMCS.  KVM can offer them
+ * only if the host has them, so the expectations come from the host's VMX
+ * capability MSRs, read through /dev/cpu/0/msr.  KVM filters the control
+ * MSRs for eVMCS only when the guest reads them, so L1 reads them itself.
+ */
+#include <fcntl.h>
+#include <unistd.h>
+
+#include "test_util.h"
+#include "kvm_util.h"
+#include "processor.h"
+#include "hyperv.h"
+#include "vmx.h"
+
+static void guest_code(u64 expect_cet_ctls, u64 expect_sss)
+{
+	u64 ctls2 = rdmsr(MSR_IA32_VMX_PROCBASED_CTLS2);
+	u64 ept_cap = rdmsr(MSR_IA32_VMX_EPT_VPID_CAP);
+	u64 exit_ctls = rdmsr(MSR_IA32_VMX_TRUE_EXIT_CTLS);
+	u64 entry_ctls = rdmsr(MSR_IA32_VMX_TRUE_ENTRY_CTLS);
+
+	/* Without MBEC, Hyper-V does not enable CET and nothing is required. */
+	if (!((ctls2 >> 32) & SECONDARY_EXEC_MODE_BASED_EPT_EXEC))
+		GUEST_DONE();
+
+	if (expect_cet_ctls) {
+		__GUEST_ASSERT((exit_ctls >> 32) & VM_EXIT_LOAD_CET_STATE,
+			       "MBEC offered but the VM-exit control to load CET state is not, exit controls 0x%lx",
+			       exit_ctls);
+		__GUEST_ASSERT((entry_ctls >> 32) & VM_ENTRY_LOAD_CET_STATE,
+			       "MBEC offered but the VM-entry control to load CET state is not, entry controls 0x%lx",
+			       entry_ctls);
+	}
+
+	/* Supervisor shadow-stack control needs advanced VM-exit information. */
+	if (expect_sss && (ept_cap & VMX_EPT_VPID_CAP_ADVANCED_VMEXIT_INFO))
+		__GUEST_ASSERT(ept_cap & VMX_EPT_VPID_CAP_SSS,
+			       "MBEC offered but supervisor shadow-stack control is not, EPT capabilities 0x%lx",
+			       ept_cap);
+
+	GUEST_DONE();
+}
+
+static bool read_host_msr(int fd, u32 msr, u64 *val)
+{
+	return pread(fd, val, sizeof(*val), msr) == sizeof(*val);
+}
+
+/* Returns false if the host's VMX capability MSRs cannot be read. */
+static bool host_expectations(u64 *expect_cet_ctls, u64 *expect_sss)
+{
+	u64 ept_cap, exit_ctls, entry_ctls;
+	bool ok;
+	int fd;
+
+	fd = open("/dev/cpu/0/msr", O_RDONLY);
+	if (fd < 0)
+		return false;
+
+	ok = read_host_msr(fd, MSR_IA32_VMX_EPT_VPID_CAP, &ept_cap) &&
+	     read_host_msr(fd, MSR_IA32_VMX_TRUE_EXIT_CTLS, &exit_ctls) &&
+	     read_host_msr(fd, MSR_IA32_VMX_TRUE_ENTRY_CTLS, &entry_ctls);
+	close(fd);
+	if (!ok)
+		return false;
+
+	*expect_cet_ctls = ((exit_ctls >> 32) & VM_EXIT_LOAD_CET_STATE) &&
+			   ((entry_ctls >> 32) & VM_ENTRY_LOAD_CET_STATE);
+	*expect_sss = (ept_cap & VMX_EPT_VPID_CAP_SSS) &&
+		      (ept_cap & VMX_EPT_VPID_CAP_ADVANCED_VMEXIT_INFO);
+	return true;
+}
+
+static void run_test(bool evmcs, u64 expect_cet_ctls, u64 expect_sss)
+{
+	struct kvm_vcpu *vcpu;
+	struct kvm_vm *vm;
+	struct ucall uc;
+
+	vm = vm_create_with_one_vcpu(&vcpu, guest_code);
+	if (evmcs) {
+		vcpu_set_hv_cpuid(vcpu);
+		vcpu_enable_evmcs(vcpu);
+	}
+
+	vcpu_args_set(vcpu, 2, expect_cet_ctls, expect_sss);
+	vcpu_run(vcpu);
+	TEST_ASSERT_KVM_EXIT_REASON(vcpu, KVM_EXIT_IO);
+
+	switch (get_ucall(vcpu, &uc)) {
+	case UCALL_ABORT:
+		REPORT_GUEST_ASSERT(uc);
+		break;
+	case UCALL_DONE:
+		break;
+	default:
+		TEST_FAIL("Unexpected ucall %lu", uc.cmd);
+	}
+
+	kvm_vm_free(vm);
+}
+
+int main(int argc, char *argv[])
+{
+	const char *no_host_caps = "cannot read the host's VMX capabilities from /dev/cpu/0/msr";
+	u64 expect_cet_ctls, expect_sss;
+
+	TEST_REQUIRE(kvm_cpu_has(X86_FEATURE_VMX));
+	TEST_REQUIRE(kvm_cpu_has_ept());
+	TEST_REQUIRE(kvm_cpu_has(X86_FEATURE_SHSTK));
+	TEST_REQUIRE(kvm_cpu_has_secondary_exec_control(SECONDARY_EXEC_MODE_BASED_EPT_EXEC));
+
+	ksft_print_header();
+	ksft_set_plan(2);
+
+	if (!host_expectations(&expect_cet_ctls, &expect_sss)) {
+		ksft_test_result_skip("without eVMCS: %s\n", no_host_caps);
+		ksft_test_result_skip("with eVMCS: %s\n", no_host_caps);
+		ksft_finished();
+	}
+
+	run_test(false, expect_cet_ctls, expect_sss);
+	ksft_test_result_pass("VMX capabilities for CET with MBEC, without eVMCS\n");
+
+	if (kvm_has_cap(KVM_CAP_HYPERV_ENLIGHTENED_VMCS)) {
+		run_test(true, expect_cet_ctls, expect_sss);
+		ksft_test_result_pass("VMX capabilities for CET with MBEC, with eVMCS\n");
+	} else {
+		ksft_test_result_skip("with eVMCS: eVMCS not supported\n");
+	}
+
+	ksft_finished();
+}

-- 
2.53.0

