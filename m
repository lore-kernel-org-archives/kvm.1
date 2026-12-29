Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798571828;
	b=UUBJsFo08Swi4+qoGjVRMPXrzri4Jqn+ihntbyR8cgIJJa2ddJz5vmcgl5duwwAMR6Qa
	 QFQOsMK0D2QTqOuDPyDqIs0eWZLWz+iFit8pCprScL1ehLGLZRJmg8cSxOZZj/IXGsnz7
	 WDZe+2Blxx4XusLAkKV7LxYKVNnS8LnRQHAbjD84h4+oGwpV5zQ24rJw1tEHw/4AjjfkV
	 i6E4HpKsgprMB8HQQOxs7zBT7s2vQt8Wh3RyezLWHn6M6ndtBTxCZ9hIRl6Zg/zaFOaH1
	 XS6Pw5JrqtXYp9UOy8lPXckcB/tRhuDCKM+DET+dwNGRe7BjRzhNiZKS+SiJ6oIjxcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571828;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=X8316++x6tL30Qrx5irTEW3dNH1CGbRWig6zJig0DjA=;
	b=5Yip6GtZMyBH+fT/Erj//sYGLz1IbX/bRZqwGksnAVsOKFemCa++FSdIWxH5Gl0EbZgR
	 92bA4eOn0newp2lQ3Ec5mU6HuujXJM/3E98zdYlTju16wkTRyFfiThoqsaYIJqHqjBFBa
	 zGjKPvXV7sLN2hRCF7POEoOq44dIvE7xjAKxdWNlq7rBDDlxc6KFyvseiA2hBEeom5/Ws
	 Z2qIysYfh+6En7c2+pfjJMkTpgVqaQpV0Ad9/KSMwh4922EQoRWS1uiYQanRn47z9SC9Q
	 zxvB44hh6e9e0oc9KoBITg2mCRXLtTDM4G8t+JyGfyxxcu+ExF8pRww+lCjFM8WfS/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ePrXrIks;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEACE60A381B;
	Tue, 29 Dec 2026 19:17:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ePrXrIks
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3AB041F00AEB;
	Tue, 29 Dec 2026 19:17:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798571828;
	bh=X8316++x6tL30Qrx5irTEW3dNH1CGbRWig6zJig0DjA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ePrXrIksXw76bws8oYcJxhhp5GpginSIhrkc23fikr7G6h0fWpNLm1UhXHfM75D0J
	 SX89b3RbkyrJ2PDZRkXM1lBZhv+nlcdxrpQWD06x1l0okkQ9EsNMmtV51q+Vn0AaEE
	 dPf6p/c0laSgBP+WU1akTviTnabVdR0U9zHPMD5YozVVsq4oR6t04lFaJ3qR6AKHwA
	 8Faf27+EI2VxIfBCpn7rgakvoI/2qHZzTOgQG6NfnuzfJi6HXeBvHofColQ7Pm0h/+
	 e540V3NrvvzrsiY05ShgNbPWozJHQWIAdZlgAdqExMEfu6aEjHoHVnoHkKLwHbxK2x
	 xgDofHEvt0jlg==
From: Yosry Ahmed <yosry@kernel.org>
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Jim Mattson <jmattson@google.com>,
	Zide Chen <zide.chen@intel.com>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>
Subject: [PATCH 09/28] KVM: selftests: Test emulated instructions in PMU event filter test
Date: Tue, 29 Dec 2026 19:16:25 +0000
Message-ID: <20261229191644.694646-10-yosry@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261229191644.694646-1-yosry@kernel.org>
References: <20261229191644.694646-1-yosry@kernel.org>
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

Execute CPUID inside the measured windows of run_and_measure_loop() and
intel_run_fixed_counter_guest_code() so that pmu_event_filter_test
verifies KVM applies the PMU event filter when counting emulated
instructions on both GP counters (Intel and AMD) and Intel's fixed
instructions-retired counter.

The denied-event subtests already assert that zero instructions are
counted, so the existing assertions catch bugs where KVM skips the event
filter when counting emulated instructions.  Otherwise, if KVM stops
intercepting counter and global control MSRs (e.g. with a mediated PMU),
no instruction inside the measured window exits to KVM and such bugs go
undetected.

Place the emulated instruction after reading branches_retired in
run_and_measure_loop() so that AMD's VMRUN retiring as a guest branch
does not affect the expected branch count.

Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 .../selftests/kvm/x86/pmu_event_filter_test.c  | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/tools/testing/selftests/kvm/x86/pmu_event_filter_test.c b/tools/testing/selftests/kvm/x86/pmu_event_filter_test.c
index b06a74b14767c..483568d3f2243 100644
--- a/tools/testing/selftests/kvm/x86/pmu_event_filter_test.c
+++ b/tools/testing/selftests/kvm/x86/pmu_event_filter_test.c
@@ -89,6 +89,17 @@ static void check_msr(u32 msr, u64 bits_to_flip)
 		GUEST_SYNC(-EIO);
 }
 
+/*
+ * Execute an emulated instruction to verify KVM applies the PMU event filter
+ * when counting emulated instructions.
+ */
+static void run_emulated_insn(void)
+{
+	u32 eax, ebx, ecx, edx;
+
+	cpuid(0, &eax, &ebx, &ecx, &edx);
+}
+
 static void run_and_measure_loop(u32 branches_pmc_msr, u32 insns_pmc_msr)
 {
 	const u64 branches_retired = rdmsr(branches_pmc_msr);
@@ -97,6 +108,12 @@ static void run_and_measure_loop(u32 branches_pmc_msr, u32 insns_pmc_msr)
 	__asm__ __volatile__("loop ." : "+c"((int){NUM_BRANCHES}));
 
 	pmc_results.branches_retired = rdmsr(branches_pmc_msr) - branches_retired;
+
+	/*
+	 * Run after reading branches_retired so AMD's VMRUN doesn't affect the
+	 * branch count.
+	 */
+	run_emulated_insn();
 	pmc_results.instructions_retired = rdmsr(insns_pmc_msr) - insn_retired;
 }
 
@@ -724,6 +741,7 @@ static void intel_run_fixed_counter_guest_code(u8 idx)
 			      FIXED_PMC_CTRL(idx, FIXED_PMC_KERNEL) |
 			      FIXED_PMC_CTRL((idx + 1) % nr_fixed_counters, FIXED_PMC_KERNEL));
 		__asm__ __volatile__("loop ." : "+c"((int){NUM_BRANCHES}));
+		run_emulated_insn();
 		wrmsr(MSR_CORE_PERF_GLOBAL_CTRL, 0);
 
 		GUEST_SYNC(rdmsr(guest_pmc_msr(PMU_FIXED_PMC(idx))));
-- 
2.98.0.rc2.307.g244b56dba8-goog

