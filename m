Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=134.76.10.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797937614;
	b=r8HMxhda09b+jYrSto7Gs6cEOIUzOdUJanrLxasJaeZAntu1LZ2qiSEKpwiCjDckqZDw
	 0vvmk0CLbrXjv4zTNWoez9Ivh+I0Z75rCTRwOb4XgJT4AvQpUxIRcA7d+anNMorQ5C2dC
	 HJ3krW+jj2kilmcC7EN3sZMpBn8o3Mrg8EAPnSSmNVq+Bci9oO/B3rsC6W9zXNbIBSgfj
	 c4FvQeltr9rMlhyhRoEIWAwH+Y6FHpGCHpAg9M0UCeq6KmBeECIAfuYoE4D33Sg0vifQr
	 dUTzbLMIP/ZnBPSRFMBNLCqAPNIsvedwx9md+Uchs7/iIacNP1uiFkqmz/x6FpnGFnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797937614;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-Virus-Scanned:X-Spam-Level;
	bh=PFzNmnY++24RU0JFV+2WYuy5rRRNVDIO8S67NtCljJs=;
	b=v1KxAUSJNdkxlkDhp3BLtsfikE4v9GPyeFzJkicaif+LG28lLhNTYejcjFomuzGOfPJT
	 Zh/f5GhGHn7WN+9CQ/j7hqMeHTF4ZmKc5234ygoWv7Uz4rUzUWefbFDYm652gqX/2pSMX
	 0EzziDGwmk4poYi0Mlk1ddaZ648BzgLWFrLUL5rPmyrGMe7+vDJR7bRn9jmgOsiHeSHDl
	 fOV4QQGVq0L64/DoK+mmqz1NynFipSNhTYJrbnhgFrnTwxuGyickmcfCLAE2Q8d6o6tcZ
	 LcnsAB8n3vvFA8P2/RljBb5bF9Qya1hvOrUhO0eR3XkoTn8jdWW9WIRM36YR0Zdx6XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cispa.de;
	spf=pass smtp.mailfrom=cispa.de;
	dkim=pass header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=eTI7sFWV;
	arc=none smtp.remote-ip=134.76.10.21
Received: from mx-2023-1.gwdg.de (mx-2023-1.gwdg.de [134.76.10.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A4EE606A33E;
	Tue, 22 Dec 2026 11:06:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A4EE606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cispa.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cispa.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=eTI7sFWV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=cispa.de;
	s=2023-rsa; h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:CC:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=PFzNmnY++24RU0JFV+2WYuy5rRRNVDIO8S67NtCljJs=; b=eTI7sFWVHMoKeTJcB8CQrZBvkG
	GplZCBcFR2IU029wJKULjEsFJ8cckX92cJCo5/JgqqJUFmgfYvhXz97UE7GPYL109ZTBUjpA0+maC
	GdybpcA3E4KsRxn1ICdX3QO9R+W5HWrUdZbJ5yxhGrMHWkUEcV5P3zBjI9ySIxMzhm/Lu8nULJ8pH
	2zgQF567NKJAJrWS1zqmQNznCgZD2fMh3w3OzJjUR6+YJwaO7/zhsciz+jz/EhCvFXbOfqapdHVde
	zf64dmulVmAy3Epad1Zdr86v6JplIiWpMKujeIWABqUgO1oMtxOmfBh32fUWSm6Ul/MrqeOLfIsnH
	gvfZ1qNw==;
Received: from mailer.gwdg.de ([134.76.10.26]:58398)
	by mailer.gwdg.de with esmtp (GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xfxhi-008j0h-2b;
	Tue, 22 Dec 2026 12:06:50 +0100
Received: from mbx19-gwd-01.um.gwdg.de ([10.108.142.50] helo=email.gwdg.de)
	by mailer.gwdg.de with esmtps (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256:secp384r1)
	(GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xfxhi-00000000B7H-39Ke;
	Tue, 22 Dec 2026 12:06:50 +0100
Received: from localhost (10.250.9.200) by mbx19-gwd-01.um.gwdg.de
 (10.108.142.50) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 22 Dec
 2026 12:06:45 +0100
From: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
To: <seanjc@google.com>, <pbonzini@redhat.com>
CC: <kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>, <tglx@kernel.org>,
	<mingo@redhat.com>, <bp@alien8.de>, <dave.hansen@linux.intel.com>,
	<x86@kernel.org>, <hpa@zytor.com>, <shuah@kernel.org>,
	<linux-kselftest@vger.kernel.org>, <mlevitsk@redhat.com>,
	<santosh.shukla@amd.com>, <yosry@kernel.org>, <jmattson@google.com>,
	<amirmohammad.eftekhar@cispa.de>, <amirmohammadeftekhar@gmail.com>
Subject: [PATCH 2/2] KVM: selftests: Add a test for NMIs pending across SMM entry
Date: Tue, 22 Dec 2026 12:06:33 +0100
Message-ID: <20261222110633.2410650-3-amirmohammad.eftekhar@cispa.de>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261222110633.2410650-1-amirmohammad.eftekhar@cispa.de>
References: <20261222110633.2410650-1-amirmohammad.eftekhar@cispa.de>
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
X-ClientProxiedBy: mbx19-gwd-02.um.gwdg.de (10.108.142.51) To
 mbx19-gwd-01.um.gwdg.de (10.108.142.50)
X-Virus-Scanned: (clean) by clamav
X-Spam-Level: -

Queue two NMIs and an SMI before KVM_RUN.  The SMI goes first and SMM
entry blocks NMIs until RSM, so the guest should see exactly one NMI
after RSM.  Without the previous patch it sees two, and on hosts with
vNMI, KVM also WARNs in svm_enable_nmi_window().

Signed-off-by: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
---
 tools/testing/selftests/kvm/Makefile.kvm           |    1 
 .../selftests/kvm/x86/smm_nmi_pending_test.c       |   72 ++++++++++++++++++++
 2 files changed, 73 insertions(+)

diff --git a/tools/testing/selftests/kvm/Makefile.kvm b/tools/testing/selftests/kvm/Makefile.kvm
index 68da5c6..93677f0 100644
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
index 0000000..b499150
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
2.47.3
