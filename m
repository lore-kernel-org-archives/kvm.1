Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798835435;
	b=YUaqw4SltJa9GxdkXT9n33XcVAS2sl/OVSY4YeNaz3uxvFyTKnvz2UTY610FijhOBSwN
	 HNM88iN59zVgPUO/1EKlj4IGoBMnWAzuRncL3cEDy0Ej4d4X6wFKZRDwMmI6BZbAib4ed
	 ASj4rrK8DmA/7n5KNawrJJn3PZlkc2Fe2SwlNOdpSeY20Uj40CnoomF4c3UHgmErycQDK
	 LF2JW2fQzQixX0Wz1cdsC1LAIO0ftioSBWGPYDrhiByPgYIeIuthndS4YwhFMy3qFuI2g
	 5UFt3CCUAnuS1UoPBLrgHcGNTHF8myP+6wXWthmc5CG0RCpfAVCKPpckgZqqJ3ztXsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798835435;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=gEcjh0qgwQMHNmgldyXUwIxqDIXPlImww2z9jvz0/uU=;
	b=dp6Oz6IjqT55GKlAM3REp3YAE/Ad9BT9/Kzjwym1jKQauD/pmTzNFVu6diQjLXRJtHCc
	 DhMq68Ee4dydrvLmRkAZJmFYYez7Wh3/OTV68NSKSt2bLiA2zL3e1U5bcR889zVeh5USR
	 8aaF4ygvF7kxKnFTfkC7I4bfCFk9js9Nh/a4dEVAZAPH94NbQMvKByFR2azCXSuqjJ2xi
	 /SSEudKZAs6SXopkfYNvWtW1tqd9IUybuSDEoM1IBin+BirJzdKiNil4PJrjFSNFGFpIZ
	 UpVshq2JEDWg0wnlLzxn0I1XwfyzmQiF6pao2qSQIwleK9TjyRpiOl+nAxnfThtaaVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=reusswig.codes;
	spf=pass smtp.mailfrom=reusswig.codes;
	dkim=pass header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=hICv2O0m;
	arc=none smtp.remote-ip=79.135.106.113
Received: from mail-106113.protonmail.ch (mail-106113.protonmail.ch [79.135.106.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52649606A683;
	Fri,  1 Jan 2027 20:30:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52649606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=hICv2O0m
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=reusswig.codes;
	s=protonmail3; t=1798835432; x=1799094632;
	bh=gEcjh0qgwQMHNmgldyXUwIxqDIXPlImww2z9jvz0/uU=;
	h=From:Date:Subject:Message-Id:References:In-Reply-To:To:Cc:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=hICv2O0mVKdh/Uk7Rcyrnjyfo9X85QC9tKJzxtyDWj8GAQNqBWB/x+/s6ho/m7md3
	 zkRGcPvbg5ABiyIPxkZjwNT6ng63ECCY4lQn8qset7padcVdvFSbjK59OW/gr9Y8HJ
	 Ae9UnB+Py8f6Sf9j2kFKjhVMeag1TpHgrBgLx2swO29FrM5g2bGtvXU6i1tPRID8G4
	 obz4lJPLnylp9nQ0fOXHlhCetA1tl0X6Qc6wFOkV0k1ejETMAE9SpXOUROqnl2cEgn
	 hsJH/8FXf04B19z5OHHxQ3Wgl2TNvSVzm2ku3qzBUQAJlpEfWs1co4foo5xUQy73GG
	 aajpgIwOw8+3Q==
X-Pm-Submission-Id: 4k1Fmz2SdQz1DDWb
From: =?utf-8?q?Dennis_Reu=C3=9Fwig?= <dennis@reusswig.codes>
Date: Fri, 01 Jan 2027 21:29:11 +0100
Subject: [PATCH v3 12/12] KVM: selftests: Check VMX capabilities for CET in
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
Message-Id: <20270101-nested-sss-v3-12-ec62e7267cd1@reusswig.codes>
References: <20270101-nested-sss-v3-0-ec62e7267cd1@reusswig.codes>
In-Reply-To: <20270101-nested-sss-v3-0-ec62e7267cd1@reusswig.codes>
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
 Nathan Sawyer <nathan@nathan2.com>, 
 =?utf-8?q?Dennis_Reu=C3=9Fwig?= <dennis@reusswig.codes>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=7188; i=dennis@reusswig.codes;
 h=from:subject:message-id; bh=s9IC3BC3qK50FJXNVLh4qDZrxIPZehXU0RjtuR5PvFo=;
 b=owEBbQKS/ZANAwAIAWBucoRlTGuCAcsmYgBrOAy9U7YEWfyYYCD2SMRFs6t4NFQ3g4/heY2h6
 kkDjalExG+JAjMEAAEIAB0WIQS59eJ1vy/tsv/LkIBgbnKEZUxrggUCazgMvQAKCRBgbnKEZUxr
 gqxLD/4mNa+qh/ROs9DsMSmvJ/QheLp3rO1HIdP7nx8VaXsNKYZIebPLVdMw7A/xwpPBriYf5rl
 gsMvGziNpS/VRa8jck3bFxBzVzre/IkJXaMkHMhJRi/nojb/j1wEL+Wm1zDfuI+QXfrjHNJY4n2
 FXHqDHjJ8gJ4PTeEmOZWlV9/GBH3WZ671me/2ayqbZ9/sS4qEflg99NyiVKa9mveZ2pD66En22V
 3gXF+16VJPoX2yXGuRVGbrGvgxchDubn43DDAAsSEup6rexwi7znLtAKUoOteB9ZQ1hC4DGWbgB
 j9uaIqBjt3l3Ukoyt4kfNtVyL3IYj7r4SzBDYOule7d/doVHN7BKUhiVwtyCKY0izNbFH+SkuEJ
 MxEGsH4caRWw/jIsmG+w4XPJxY88vGAyJFeeM2LGs504EP8tBMoJqOTE8/Gy4NNNrkD0LX6msvV
 l8li3Pj5ObUHkITIGFDPkba+aJVdZEI2WeJEX7QmF9qlihpwqpCVgYekobn+cGwxd8ifAYFuinz
 ssKG/TK7owDhRBADqmnyGi2TDeE3aDoXhO907rcczJc66M3TU35r2XdY2DsliRNCxuzYTpnbqBg
 u+XC3bMAcw9g4iSzujp90FvoU9uy5+4T1l+RkYFvxWGbjSESpZ0nVfi2OSR/7DgJdd+OonN8O3m
 vm2CV5uf3HKOFbA==
X-Developer-Key: i=dennis@reusswig.codes; a=openpgp;
 fpr=D8E955E3BCD7A0A0DEDE55D1B92D668A3A02E8CA

Hyper-V enables CET for its guests when L1 is offered mode-based
execute control.  It then needs supervisor shadow-stack control for
nested EPT and the VM-entry and VM-exit controls that load CET state,
with and without the enlightened VMCS.  Read the capabilities from L1,
once without and once with eVMCS, since KVM filters the control MSRs
for eVMCS only for reads by the guest.

KVM can offer them only if the host has them, so take the expectations
from the host's VMX capability MSRs through /dev/cpu/N/msr, and skip if
they cannot be read.  This keeps the test from failing where the host
itself is a guest of a hypervisor that does not offer them.  The CET
controls and supervisor shadow-stack control are separate subtests.

Without the fixes in this series the test fails: supervisor
shadow-stack control is missing, and with eVMCS also the CET controls.

Signed-off-by: Dennis Reußwig <dennis@reusswig.codes>
---
 tools/testing/selftests/kvm/Makefile.kvm           |   1 +
 .../selftests/kvm/x86/vmx_nested_cet_caps_test.c   | 151 +++++++++++++++++++++
 2 files changed, 152 insertions(+)

diff --git a/tools/testing/selftests/kvm/Makefile.kvm b/tools/testing/selftests/kvm/Makefile.kvm
index 05b92a086670..9bf08f1601a7 100644
--- a/tools/testing/selftests/kvm/Makefile.kvm
+++ b/tools/testing/selftests/kvm/Makefile.kvm
@@ -150,6 +150,7 @@ TEST_GEN_PROGS_x86 += x86/vmx_invalid_nested_guest_state
 TEST_GEN_PROGS_x86 += x86/vmx_nested_la57_state_test
 TEST_GEN_PROGS_x86 += x86/vmx_nested_mbec_test
 TEST_GEN_PROGS_x86 += x86/vmx_nested_sss_test
+TEST_GEN_PROGS_x86 += x86/vmx_nested_cet_caps_test
 TEST_GEN_PROGS_x86 += x86/apic_bus_clock_test
 TEST_GEN_PROGS_x86 += x86/apic_id_routing_test
 TEST_GEN_PROGS_x86 += x86/xapic_ipi_test
diff --git a/tools/testing/selftests/kvm/x86/vmx_nested_cet_caps_test.c b/tools/testing/selftests/kvm/x86/vmx_nested_cet_caps_test.c
new file mode 100644
index 000000000000..70af93eff684
--- /dev/null
+++ b/tools/testing/selftests/kvm/x86/vmx_nested_cet_caps_test.c
@@ -0,0 +1,151 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * VMX capabilities that L1 needs to run L2 guests with CET.
+ *
+ * Hyper-V enables CET for its guests when L1 is offered mode-based execute
+ * control (MBEC).  It then needs supervisor shadow-stack control for nested
+ * EPT (IA32_VMX_EPT_VPID_CAP bit 23) and the VM-entry/VM-exit controls that
+ * load CET state, with and without the enlightened VMCS.  KVM can offer them
+ * only if the host has them, so the expectations come from the host's VMX
+ * capability MSRs, read through /dev/cpu/N/msr.  KVM filters the control
+ * MSRs for eVMCS only when the guest reads them, so L1 reads them itself.
+ */
+#include <fcntl.h>
+#include <sched.h>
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
+	/* KVM has MBEC, see main(), and must also offer it with eVMCS. */
+	__GUEST_ASSERT((ctls2 >> 32) & SECONDARY_EXEC_MODE_BASED_EPT_EXEC,
+		       "MBEC is not offered, secondary controls 0x%lx", ctls2);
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
+	if (expect_sss)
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
+	char path[32];
+	bool ok;
+	int fd;
+
+	/* All CPUs have the same capabilities, so use the current one. */
+	snprintf(path, sizeof(path), "/dev/cpu/%d/msr", sched_getcpu());
+	fd = open(path, O_RDONLY);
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
+static void report(bool expected, const char *check, const char *mode)
+{
+	if (expected)
+		ksft_test_result_pass("%s, %s\n", check, mode);
+	else
+		ksft_test_result_skip("%s, %s: the host does not have it\n", check, mode);
+}
+
+int main(int argc, char *argv[])
+{
+	const char *cet_ctls = "VM-entry/exit controls for CET state with MBEC";
+	const char *sss = "supervisor shadow-stack control with MBEC";
+	u64 expect_cet_ctls, expect_sss;
+
+	TEST_REQUIRE(kvm_cpu_has(X86_FEATURE_VMX));
+	TEST_REQUIRE(kvm_cpu_has_ept());
+	TEST_REQUIRE(kvm_cpu_has(X86_FEATURE_SHSTK));
+	TEST_REQUIRE(kvm_cpu_has_secondary_exec_control(SECONDARY_EXEC_MODE_BASED_EPT_EXEC));
+	__TEST_REQUIRE(host_expectations(&expect_cet_ctls, &expect_sss),
+		       "Cannot read the host's VMX capabilities from /dev/cpu/N/msr");
+
+	ksft_print_header();
+	ksft_set_plan(4);
+
+	run_test(false, expect_cet_ctls, expect_sss);
+	report(expect_cet_ctls, cet_ctls, "without eVMCS");
+	report(expect_sss, sss, "without eVMCS");
+
+	if (kvm_has_cap(KVM_CAP_HYPERV_ENLIGHTENED_VMCS)) {
+		run_test(true, expect_cet_ctls, expect_sss);
+		report(expect_cet_ctls, cet_ctls, "with eVMCS");
+		report(expect_sss, sss, "with eVMCS");
+	} else {
+		ksft_test_result_skip("%s, with eVMCS: eVMCS not supported\n", cet_ctls);
+		ksft_test_result_skip("%s, with eVMCS: eVMCS not supported\n", sss);
+	}
+
+	ksft_finished();
+}

-- 
2.53.0

