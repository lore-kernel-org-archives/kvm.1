Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=134.76.10.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797940120;
	b=RcLhj8i8/WXFHq5WI7MYcVoZYnZv1diG2gOjeV/lkNAP9rhdzaJMSCqtNdVl+mh/6R+H
	 4AjfAKlCaxbwLQEYnm3pWq7yprFuIOTOa9O9+3qIawUB1HvQyy0uwoF5wSrmUNwR0AKIP
	 4B3+Ijrk9UVqiS/vaw7ZDvgTMzTOYiIrM92v9HcxrivDeJncDkaNfnD+RONtn5VpSrkIm
	 IYkwddqySi8YqehQ++EmreWIorMWzAmE2NtT//kE/J8YntcCGJ40O0oKs0J760lydWEin
	 DJMFhnOwpNwQNo2gQSuVPijP/z0BXee07BwFbvSHTRPPzSXEmEReCUwNDTer9cMy48w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797940120;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-Virus-Scanned:X-Spam-Level;
	bh=Sr1+23La5zsIIoUcD49UEa3n0T/BWrEufx5fNBtNi6Q=;
	b=T9UsJw2sZI8Cnb/ucBdZwZ0EMPgnP/IL99mpG5sOC6IS8qtBH0VSGq1J/A5hNmPdkuNV
	 phTM64b5G2NXm5ZYiJ2F+nob6OnZwscJCjYc1x0OPfNNyhGs4IfPpSgGo6ik2H05t+qjT
	 oznuxiODVeK89dObYFkpL9QQk2IHjap+KajHiBLc1V7TwBoOVsSsvssjv3GfMqVB1G4ti
	 XUEBNqJyB3qm0TA1LSQL5tuZK1KDvDVq5DdXDeK5XmLVx2JPXC0EvPHO9Qn2+KBI6pFJu
	 QVJEJWDlGxPXWjMaGO9GcaoZJnZILD+6akea9/kAxUy1H+fqaYeG+6S75COhkv6ktHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cispa.de;
	spf=pass smtp.mailfrom=cispa.de;
	dkim=pass header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=N4d9dwXA;
	arc=none smtp.remote-ip=134.76.10.21
Received: from mx-2023-1.gwdg.de (mx-2023-1.gwdg.de [134.76.10.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFF84606A688;
	Tue, 22 Dec 2026 11:48:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFF84606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cispa.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cispa.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=N4d9dwXA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=cispa.de;
	s=2023-rsa; h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:CC:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=Sr1+23La5zsIIoUcD49UEa3n0T/BWrEufx5fNBtNi6Q=; b=N4d9dwXA/GF8sNdUPXf6FRUmix
	m4wEeXf4oWeTradNuHBxVwQfSg2TPo2uK2lirBT9Flq2cklUxuCzraotM0EPLxRuAeYS2bfyBj1tW
	KLyC6Aow7OxoJg2F5LSGt3LmhaSb+0FwdOa7aZMqU2zrQxtmENU2TeypFXQKk3jNuajXOVNHFsDVX
	Aq91TkcBR3Y9OJEiH3NFGOIPjx8yW6TlJ6YLmGR5A6cVVrEcJGiwBr1n5TmtroeA2/5W7P3ajGDnY
	Ly6z5Wv2gb+LzWHBuIyxIUNPe0GQvtYy9soNgL384OYTt+EGIoxCwO9DH307G2PvU2jfHXIoIISRM
	mCaTd1QA==;
Received: from mailer.gwdg.de ([134.76.10.26]:52638)
	by mailer.gwdg.de with esmtp (GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xfyM6-008kCf-2J;
	Tue, 22 Dec 2026 12:48:34 +0100
Received: from mbx19-gwd-01.um.gwdg.de ([10.108.142.50] helo=email.gwdg.de)
	by mailer.gwdg.de with esmtps (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256:secp384r1)
	(GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xfyM6-00000000Oqm-2n5h;
	Tue, 22 Dec 2026 12:48:34 +0100
Received: from localhost (10.250.9.200) by mbx19-gwd-01.um.gwdg.de
 (10.108.142.50) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 22 Dec
 2026 12:48:29 +0100
From: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
To: <seanjc@google.com>, <pbonzini@redhat.com>
CC: <kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>, <tglx@kernel.org>,
	<mingo@redhat.com>, <bp@alien8.de>, <dave.hansen@linux.intel.com>,
	<x86@kernel.org>, <hpa@zytor.com>, <shuah@kernel.org>,
	<linux-kselftest@vger.kernel.org>, <mlevitsk@redhat.com>,
	<santosh.shukla@amd.com>, <yosry@kernel.org>, <jmattson@google.com>,
	<amirmohammad.eftekhar@cispa.de>, <amirmohammadeftekhar@gmail.com>
Subject: [PATCH v2 2/2] KVM: selftests: Add a test for NMIs pending across SMM entry
Date: Tue, 22 Dec 2026 12:48:17 +0100
Message-ID: <20261222114817.2449710-3-amirmohammad.eftekhar@cispa.de>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261222114817.2449710-1-amirmohammad.eftekhar@cispa.de>
References: <20261222114817.2449710-1-amirmohammad.eftekhar@cispa.de>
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
Content-Type: text/plain
X-ClientProxiedBy: MBX19-GWD-05.um.gwdg.de (10.108.142.58) To
 mbx19-gwd-01.um.gwdg.de (10.108.142.50)
X-Virus-Scanned: (clean) by clamav
X-Spam-Level: -

Queue two NMIs and an SMI before KVM_RUN.  The SMI goes first and SMM
entry blocks NMIs until RSM, so the guest should see exactly one NMI
after RSM.  Without the previous patch it sees two, and on hosts with
vNMI, KVM also WARNs in svm_enable_nmi_window().

Signed-off-by: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
---
 tools/testing/selftests/kvm/Makefile.kvm      |  1 +
 .../selftests/kvm/x86/smm_nmi_pending_test.c  | 72 +++++++++++++++++++
 2 files changed, 73 insertions(+)
 create mode 100644 tools/testing/selftests/kvm/x86/smm_nmi_pending_test.c

diff --git a/tools/testing/selftests/kvm/Makefile.kvm b/tools/testing/selftests/kvm/Makefile.kvm
index 68da5c6cdc43..93677f0ec396 100644
--- a/tools/testing/selftests/kvm/Makefile.kvm
+++ b/tools/testing/selftests/kvm/Makefile.kvm
@@ -125,6 +125,7 @@ TEST_GEN_PROGS_x86 += x86/save_restore_pf_stress_test
 TEST_GEN_PROGS_x86 += x86/set_boot_cpu_id
 TEST_GEN_PROGS_x86 += x86/set_sregs_test
 TEST_GEN_PROGS_x86 += x86/smaller_maxphyaddr_emulation_test
+TEST_GEN_PROGS_x86 += x86/smm_nmi_pending_test
 TEST_GEN_PROGS_x86 += x86/smm_test
 TEST_GEN_PROGS_x86 += x86/state_test
 TEST_GEN_PROGS_x86 += x86/vmx_preemption_timer_test
diff --git a/tools/testing/selftests/kvm/x86/smm_nmi_pending_test.c b/tools/testing/selftests/kvm/x86/smm_nmi_pending_test.c
new file mode 100644
index 000000000000..b4991507c097
--- /dev/null
+++ b/tools/testing/selftests/kvm/x86/smm_nmi_pending_test.c
@@ -0,0 +1,72 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Queue two NMIs and an SMI while the vCPU is outside the guest, so that all
+ * three are pending at the next VM-Enter.  The SMI has priority, and SMM entry
+ * blocks NMIs until RSM, so at most one NMI may still be pending afterwards:
+ * the guest must take exactly one NMI after the SMI handler's RSM.
+ *
+ * With vNMI, KVM used to keep one NMI in V_NMI_PENDING and one in software
+ * across SMM entry, request an NMI window with NMIs blocked (a WARN in
+ * svm_enable_nmi_window()), and deliver both NMIs after RSM.
+ */
+#include "test_util.h"
+#include "kvm_util.h"
+#include "processor.h"
+#include "smm.h"
+
+#define SMRAM_GPA	0x1000000
+
+static u8 smi_handler[] = {
+	0x0f, 0xaa,	/* rsm */
+};
+
+static volatile u32 nr_nmis;
+
+static void guest_nmi_handler(struct ex_regs *regs)
+{
+	nr_nmis++;
+}
+
+static void guest_code(void)
+{
+	GUEST_SYNC(0);
+	/* The SMI and the NMIs are taken here, on re-entry. */
+	asm volatile("nop; nop; nop");
+	GUEST_ASSERT_EQ(nr_nmis, 1);
+	GUEST_DONE();
+}
+
+int main(int argc, char *argv[])
+{
+	struct kvm_vcpu *vcpu;
+	struct kvm_vm *vm;
+	struct ucall uc;
+
+	TEST_REQUIRE(kvm_has_cap(KVM_CAP_X86_SMM));
+
+	vm = vm_create_with_one_vcpu(&vcpu, guest_code);
+	vm_install_exception_handler(vm, NMI_VECTOR, guest_nmi_handler);
+	setup_smram(vm, vcpu, SMRAM_GPA, smi_handler, sizeof(smi_handler));
+
+	vcpu_run(vcpu);
+	TEST_ASSERT_KVM_EXIT_REASON(vcpu, KVM_EXIT_IO);
+	TEST_ASSERT_EQ(get_ucall(vcpu, &uc), UCALL_SYNC);
+
+	vcpu_ioctl(vcpu, KVM_NMI, NULL);
+	vcpu_ioctl(vcpu, KVM_NMI, NULL);
+	vcpu_ioctl(vcpu, KVM_SMI, NULL);
+
+	vcpu_run(vcpu);
+	TEST_ASSERT_KVM_EXIT_REASON(vcpu, KVM_EXIT_IO);
+	switch (get_ucall(vcpu, &uc)) {
+	case UCALL_DONE:
+		break;
+	case UCALL_ABORT:
+		REPORT_GUEST_ASSERT(uc);
+	default:
+		TEST_FAIL("Unexpected ucall %lu", uc.cmd);
+	}
+
+	kvm_vm_free(vm);
+	return 0;
+}
-- 
2.34.1

