Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798571829;
	b=2y/pX8eTVCw8KwkGibHF+K3QYvdEvCj9q4ep5xFbTY7Hy9zq+a/UIUz7SnydF1fehO90
	 wvQt44q4GpYLPd6kod8DCvL1keVN2zXWa5GSA6cHmFXcPsFAK6SHbrKSUx23vaACg5RPS
	 MDh9lQRGiwZT6nvBY1UrplFckTXSfyZrk5bR7chdBdjtxkrQoxzS8ykXnIFOgcPPs4/Wm
	 nfkSnbWRqnaKJjfVDKNl9XjT9Cp5Giy0YPIzTcHyiU5ML23Zs9cHIgP049omoyQ/Nd3QW
	 KdM8w1fwG4l7Lak2aZhilAcaxDdwnNFGaNJycKFpuU37FVsHNq+8w6V1GPOQDQTWBYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571829;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=eokkfkeozPprElkA8m6wGzJYK8l7Qa4hMf9iDPlOwQg=;
	b=5qaC8h7goPtcZ4b+TxsQu3qJmB//dhAIyA8ed9WHcKih449ly1TO6dnBnCP/0zlj7K3k
	 BdaqPkEE+x7i9FPVN25r1OdpgdIZOm1doKMrrzOcm4/aJdn8MfY45jZSeYUY5AO3743KI
	 md3LtO0+9BTV+QG3cqISSUeK4BTh3TZHgVXwBNBHGfwUYKN5utMLRoQSte/SGJ/F5BC4B
	 4CIcx1S8+gyP27Q3wwUGGx02nhhfe06JSIQZNDLOSEd/SO1kyLBkJmdt2bxVAT0TlcsmC
	 MWNwdCvii023/gD8OAl13E+n1LbfwW9Whk3gDdSPhfHMrliTj0ac4CeNrk9Aij2isug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QdBSy2lu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C920960A5BCF;
	Tue, 29 Dec 2026 19:17:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QdBSy2lu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A7531F000E4;
	Tue, 29 Dec 2026 19:17:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798571829;
	bh=eokkfkeozPprElkA8m6wGzJYK8l7Qa4hMf9iDPlOwQg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QdBSy2lulHxim6ANKcmvri+ZY8aAMC6W9P1A0RH3ydoqYOiqQgOX8UbfzRPMYJ9Ad
	 hb0CYH6EdutQHtSthM25znsReAykMNyxAQqAlKrsHQn/rhI7V8e2LHb4Ar/J1AjbiS
	 XXauhv4rWDT6G+6X5UG48ClpFYolohufDqcHIfmC5nZWKLAqjLUNNXlS9Q2FGuwplE
	 eMf6bSdzOJlZCLhEvolFkO9YTT8ExmoeNI3VsFBUtP8pCa70xb2+6utHbi1lm6bWYL
	 PJbMUQU7Tzn06WcuCK2YRTnvVL5/qpbqRnmiCxrmU74giTQtZuvWgg+9Gm5bTDoZ6H
	 5Hc7hyKP89/DQ==
From: Yosry Ahmed <yosry@kernel.org>
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Jim Mattson <jmattson@google.com>,
	Zide Chen <zide.chen@intel.com>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>
Subject: [PATCH 11/28] KVM: selftests: Test emulated instructions in svm_pmu_host_guest_test
Date: Tue, 29 Dec 2026 19:16:27 +0000
Message-ID: <20261229191644.694646-12-yosry@kernel.org>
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

Run every step of the SVM Host-Only/Guest-Only PMU test with
instructions that are emulated by KVM, in addition to NOPs.  Hardware
doesn't count emulated instructions, so KVM has to count them, and has
to check the Host-Only and Guest-Only bits against the vCPU's mode when
doing so.

Use CPUID, which L1 doesn't intercept, so that KVM handles it for both
L1 and L2, and NOPs with the forced emulation prefix (if enabled) to
exercise KVM's emulator.

Expect one more instruction for every emulated one, as AMD CPUs count
the VMRUN that resumes the guest as a guest instruction.  Bound the
count below expected + NR_LOOPS to tolerate wrapper instructions,
incidental host IRQs, and sporadic overcounting on AMD Zen while still
catching double-counted emulated instructions.

Use an inline assembly loop so that the number of instructions executed
per iteration is known without unrolling, and rename LOOP_INSNS to
NR_LOOPS accordingly.

Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 .../kvm/x86/svm_pmu_host_guest_test.c         | 72 +++++++++++++++----
 1 file changed, 59 insertions(+), 13 deletions(-)

diff --git a/tools/testing/selftests/kvm/x86/svm_pmu_host_guest_test.c b/tools/testing/selftests/kvm/x86/svm_pmu_host_guest_test.c
index a5fba3a1dd124..9a234a855757a 100644
--- a/tools/testing/selftests/kvm/x86/svm_pmu_host_guest_test.c
+++ b/tools/testing/selftests/kvm/x86/svm_pmu_host_guest_test.c
@@ -35,7 +35,30 @@
 #define PMC_HG		3  /* Both bits set */
 #define NR_PMCS		4
 
-#define LOOP_INSNS	1000
+#define NR_LOOPS	1000
+
+/*
+ * Count NOPs in hardware, CPUIDs handled directly by KVM, and forced-emulation
+ * NOPs that exercise KVM's full instruction emulator.
+ */
+enum { MODE_NOP, MODE_CPUID, MODE_FEP_NOP, NR_MODES };
+
+static int mode;
+static uint64_t l2_deltas[NR_PMCS];
+
+/* Zero EAX/ECX so CPUID runs leaf/subleaf 0; clobber E[ABCD]X for CPUID. */
+#define RUN_INSN_LOOP(insn)						\
+do {									\
+	__asm__ __volatile__("mov $" __stringify(NR_LOOPS) ", %%r9d\n\t"\
+			     "1:\n\t"					\
+			     "xor %%eax, %%eax\n\t"			\
+			     "xor %%ecx, %%ecx\n\t"			\
+			     insn "\n\t"				\
+			     "dec %%r9d\n\t"				\
+			     "jnz 1b"					\
+			     ::: "eax", "ebx", "ecx", "edx", "r9", "cc");\
+} while (0)
+#define INSNS_PER_LOOP	5 /* 2 * xor + insn + dec + jnz */
 
 enum sync_cmd {
 	SYNC_SET_FILTER,
@@ -44,10 +67,12 @@ enum sync_cmd {
 
 static __always_inline void run_instruction_loop(void)
 {
-	unsigned int i;
-
-	for (i = 0; i < LOOP_INSNS; i++)
-		__asm__ __volatile__("nop");
+	if (mode == MODE_CPUID)
+		RUN_INSN_LOOP("cpuid");
+	else if (mode == MODE_FEP_NOP)
+		RUN_INSN_LOOP(KVM_FEP "nop");
+	else
+		RUN_INSN_LOOP("nop");
 }
 
 static __always_inline void read_counters(uint64_t *counts)
@@ -73,29 +98,42 @@ static __always_inline void run_and_measure(uint64_t *deltas)
 
 static void assert_pmc_counts(uint64_t *deltas, unsigned int expected_counting)
 {
+	uint64_t expected = NR_LOOPS * INSNS_PER_LOOP;
 	int i;
 
+	/*
+	 * On AMD, each VMRUN that resumes the guest after an intercepted
+	 * instruction also retires as a guest instruction.
+	 */
+	if (mode != MODE_NOP)
+		expected += NR_LOOPS;
+
+	/*
+	 * Bound overcounting below expected + NR_LOOPS to tolerate extra
+	 * instructions (e.g. host IRQs) while still catching double-counted
+	 * emulated instructions.
+	 */
 	for (i = 0; i < NR_PMCS; i++) {
 		if (expected_counting & BIT(i))
-			__GUEST_ASSERT(deltas[i] >= LOOP_INSNS,
-				       "PMC %d: expected >= %u, got %lu",
-				       i, LOOP_INSNS, deltas[i]);
+			__GUEST_ASSERT(deltas[i] >= expected &&
+				       deltas[i] < expected + NR_LOOPS,
+				       "mode %d, PMC %d: expected [%lu, %lu), got %lu",
+				       mode, i, expected, expected + NR_LOOPS,
+				       deltas[i]);
 		else
 			__GUEST_ASSERT(!deltas[i],
-				       "PMC %d: expected 0, got %lu",
-				       i, deltas[i]);
+				       "mode %d, PMC %d: expected 0, got %lu",
+				       mode, i, deltas[i]);
 	}
 }
 
-static uint64_t l2_deltas[NR_PMCS];
-
 static void l2_guest_code(void)
 {
 	run_and_measure(l2_deltas);
 	vmmcall();
 }
 
-static void l1_guest_code(struct svm_test_data *svm)
+static void __l1_guest_code(struct svm_test_data *svm)
 {
 	struct vmcb *vmcb = svm->vmcb;
 	uint64_t deltas[NR_PMCS];
@@ -166,7 +204,15 @@ static void l1_guest_code(struct svm_test_data *svm)
 	GUEST_SYNC1(SYNC_SET_SVME);
 	run_and_measure(deltas);
 	assert_pmc_counts(deltas, BIT(PMC_NONE) | BIT(PMC_H) | BIT(PMC_HG));
+}
 
+static void l1_guest_code(struct svm_test_data *svm)
+{
+	for (mode = MODE_NOP; mode < NR_MODES; mode++) {
+		if (mode == MODE_FEP_NOP && !is_forced_emulation_enabled)
+			continue;
+		__l1_guest_code(svm);
+	}
 	GUEST_DONE();
 }
 
-- 
2.98.0.rc2.307.g244b56dba8-goog

