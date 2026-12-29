Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798571826;
	b=FOP/FTdpSo4JFkDHT7smrUKppufswdd/lrw47cSCOr6orgcyyfkfg1qGzki/9FH63Pwj
	 cmXwEEmJxqhBMBB90Cw1kgXN4zoSFMa61PwOfa18WtrqSC6UxIOPkwC0HJ3qTuN/g1R5m
	 u+NlRAmSH1q8E8Lu9qwNaxzqyL+2OuVHBuV27Hw9sjNt03BC34DkE/XusaXD5IoA1BHyy
	 xlq/zWZVm7+FL/ow39M0d+3cIKzYwwiFT3i4+JDLypEhVB3GrFXKd58JMamgMo4CKw0Ia
	 RhTPsJ7LiuWjxNH52Ug/szPTCDsnHYgs/JWXwK5kwRab+qt+nYgAFuGOUW5ZAL/IXdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571826;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=yLPbiYpPfugfJnJmEiahHCVMHkUfOKNe8FQkgJtqBb8=;
	b=4rjGMNsS5hHM/xfncI0Ps9fLbpIyvSD0IGFDp+UqKrCqELadUn58Zlpy6bwck+nRN3Nh
	 gO3gSt6EI0aqv6Ee/eJQsKSeeM2JJ1/bApdyzhsddd8ffSs6c1w3zwCbhfDOd/ypWw1Zt
	 qFHuPf8O+HZCDvm2kz4YkR9Fvb+gilanCh1qmNknAFs1l5JgWoF0A2x+UwctQvHqlBwbn
	 SFRoblbLpz3xgU4IS0yjvB6gTKzFqtYJKfKnBQEbtioquPmRvV7dDMUU6MH5AKRhV4D1j
	 KvI01hAd6Ta6VTjYloqPUzXMW2yCPOUvdIr+/f1xb5UCMp7y25oebL6Na53aSOwRt7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="g7/REP1n";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39E3C606A6BA;
	Tue, 29 Dec 2026 19:17:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g7/REP1n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC2F11F000E4;
	Tue, 29 Dec 2026 19:17:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798571826;
	bh=yLPbiYpPfugfJnJmEiahHCVMHkUfOKNe8FQkgJtqBb8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=g7/REP1nW+ISA1fo9IVBzjskUkw+uGBj6UXa85mUVvpQhd++K7CECFD3G7EtwCcA+
	 St8YH80eDSTx5SPYWFF8CFG7uzQhGLGuhug85Wzzxh4/T1nEs5KnlEnx4F1gayM+TG
	 bJcAed4t6L2QEq6bb/6WG7enoyZLb3dxz4YXsEjG7yPSyx2PKYumJTHRsHYv1LP1kh
	 Vqlv/o6kK0F4JPR45NZrHu2yTtasfX1sB+/iXfyVoilzU5lZaWzD/xdzH9u1/RsGhD
	 A2V0DXEy2uazZ7eyCe0bCtzLyML+nwv9Seu0ZUGOt05fHZq0o7vY8O97DVS02Xqjn9
	 NKd+3xMCkog8w==
From: Yosry Ahmed <yosry@kernel.org>
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Jim Mattson <jmattson@google.com>,
	Zide Chen <zide.chen@intel.com>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>
Subject: [PATCH 04/28] KVM: selftests: Split vendor-specific PMU code into separate files
Date: Tue, 29 Dec 2026 19:16:20 +0000
Message-ID: <20261229191644.694646-5-yosry@kernel.org>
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

Move the Intel and AMD PMU event arrays and errata logic out of pmu.c
into pmu_intel.c and pmu_amd.c, in preparation for adding per-vendor PMU
info structs and callbacks.

No functional change intended.

Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 tools/testing/selftests/kvm/Makefile.kvm      |  2 +
 tools/testing/selftests/kvm/include/x86/pmu.h |  1 +
 tools/testing/selftests/kvm/lib/x86/pmu.c     | 68 +------------------
 tools/testing/selftests/kvm/lib/x86/pmu_amd.c | 18 +++++
 .../testing/selftests/kvm/lib/x86/pmu_intel.c | 63 +++++++++++++++++
 5 files changed, 86 insertions(+), 66 deletions(-)
 create mode 100644 tools/testing/selftests/kvm/lib/x86/pmu_amd.c
 create mode 100644 tools/testing/selftests/kvm/lib/x86/pmu_intel.c

diff --git a/tools/testing/selftests/kvm/Makefile.kvm b/tools/testing/selftests/kvm/Makefile.kvm
index 0aa76a1771c84..8f5566b9dae9d 100644
--- a/tools/testing/selftests/kvm/Makefile.kvm
+++ b/tools/testing/selftests/kvm/Makefile.kvm
@@ -26,6 +26,8 @@ LIBKVM_x86 += lib/x86/handlers.S
 LIBKVM_x86 += lib/x86/hyperv.c
 LIBKVM_x86 += lib/x86/memstress.c
 LIBKVM_x86 += lib/x86/pmu.c
+LIBKVM_x86 += lib/x86/pmu_amd.c
+LIBKVM_x86 += lib/x86/pmu_intel.c
 LIBKVM_x86 += lib/x86/processor.c
 LIBKVM_x86 += lib/x86/sev.c
 LIBKVM_x86 += lib/x86/svm.c
diff --git a/tools/testing/selftests/kvm/include/x86/pmu.h b/tools/testing/selftests/kvm/include/x86/pmu.h
index 608ed83d7c6a6..f1f35009a566c 100644
--- a/tools/testing/selftests/kvm/include/x86/pmu.h
+++ b/tools/testing/selftests/kvm/include/x86/pmu.h
@@ -120,6 +120,7 @@ enum pmu_errata {
 
 extern u64 pmu_errata_mask;
 
+u64 intel_get_pmu_errata(void);
 void kvm_init_pmu_errata(void);
 
 static inline bool this_pmu_has_errata(enum pmu_errata errata)
diff --git a/tools/testing/selftests/kvm/lib/x86/pmu.c b/tools/testing/selftests/kvm/lib/x86/pmu.c
index 0851b74b4e46d..f2d1f9aa3c207 100644
--- a/tools/testing/selftests/kvm/lib/x86/pmu.c
+++ b/tools/testing/selftests/kvm/lib/x86/pmu.c
@@ -3,78 +3,14 @@
  * Copyright (C) 2023, Tencent, Inc.
  */
 
-#include <stdint.h>
-
-#include <linux/kernel.h>
-
 #include "kvm_util.h"
 #include "processor.h"
 #include "pmu.h"
 
-const u64 intel_pmu_arch_events[] = {
-	INTEL_ARCH_CPU_CYCLES,
-	INTEL_ARCH_INSTRUCTIONS_RETIRED,
-	INTEL_ARCH_REFERENCE_CYCLES,
-	INTEL_ARCH_LLC_REFERENCES,
-	INTEL_ARCH_LLC_MISSES,
-	INTEL_ARCH_BRANCHES_RETIRED,
-	INTEL_ARCH_BRANCHES_MISPREDICTED,
-	INTEL_ARCH_TOPDOWN_SLOTS,
-	INTEL_ARCH_TOPDOWN_BE_BOUND,
-	INTEL_ARCH_TOPDOWN_BAD_SPEC,
-	INTEL_ARCH_TOPDOWN_FE_BOUND,
-	INTEL_ARCH_TOPDOWN_RETIRING,
-	INTEL_ARCH_LBR_INSERTS,
-};
-kvm_static_assert(ARRAY_SIZE(intel_pmu_arch_events) == NR_INTEL_ARCH_EVENTS);
-
-const u64 amd_pmu_zen_events[] = {
-	AMD_ZEN_CORE_CYCLES,
-	AMD_ZEN_INSTRUCTIONS_RETIRED,
-	AMD_ZEN_BRANCHES_RETIRED,
-	AMD_ZEN_BRANCHES_MISPREDICTED,
-};
-kvm_static_assert(ARRAY_SIZE(amd_pmu_zen_events) == NR_AMD_ZEN_EVENTS);
-
-/*
- * For Intel Atom CPUs, the PMU events "Instruction Retired" or
- * "Branch Instruction Retired" may be overcounted for some certain
- * instructions, like FAR CALL/JMP, RETF, IRET, VMENTRY/VMEXIT/VMPTRLD
- * and complex SGX/SMX/CSTATE instructions/flows.
- *
- * The detailed information can be found in the errata (section SRF7):
- * https://edc.intel.com/content/www/us/en/design/products-and-solutions/processors-and-chipsets/sierra-forest/xeon-6700-series-processor-with-e-cores-specification-update/errata-details/
- *
- * For the Atom platforms before Sierra Forest (including Sierra Forest),
- * Both 2 events "Instruction Retired" and "Branch Instruction Retired" would
- * be overcounted on these certain instructions, but for Clearwater Forest
- * only "Instruction Retired" event is overcounted on these instructions.
- */
-static u64 get_pmu_errata(void)
-{
-	if (!this_cpu_is_intel())
-		return 0;
-
-	if (this_cpu_family() != 0x6)
-		return 0;
-
-	switch (this_cpu_model()) {
-	case 0xDD: /* Clearwater Forest */
-		return BIT_ULL(INSTRUCTIONS_RETIRED_OVERCOUNT);
-	case 0xAF: /* Sierra Forest */
-	case 0x4D: /* Avaton, Rangely */
-	case 0x5F: /* Denverton */
-	case 0x86: /* Jacobsville */
-		return BIT_ULL(INSTRUCTIONS_RETIRED_OVERCOUNT) |
-		       BIT_ULL(BRANCHES_RETIRED_OVERCOUNT);
-	default:
-		return 0;
-	}
-}
-
 u64 pmu_errata_mask;
 
 void kvm_init_pmu_errata(void)
 {
-	pmu_errata_mask = get_pmu_errata();
+	if (host_cpu_is_intel)
+		pmu_errata_mask = intel_get_pmu_errata();
 }
diff --git a/tools/testing/selftests/kvm/lib/x86/pmu_amd.c b/tools/testing/selftests/kvm/lib/x86/pmu_amd.c
new file mode 100644
index 0000000000000..35921b7b64634
--- /dev/null
+++ b/tools/testing/selftests/kvm/lib/x86/pmu_amd.c
@@ -0,0 +1,18 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (C) 2023, Tencent, Inc.
+ */
+
+#include <linux/kernel.h>
+
+#include "kvm_util.h"
+#include "processor.h"
+#include "pmu.h"
+
+const u64 amd_pmu_zen_events[] = {
+	AMD_ZEN_CORE_CYCLES,
+	AMD_ZEN_INSTRUCTIONS_RETIRED,
+	AMD_ZEN_BRANCHES_RETIRED,
+	AMD_ZEN_BRANCHES_MISPREDICTED,
+};
+kvm_static_assert(ARRAY_SIZE(amd_pmu_zen_events) == NR_AMD_ZEN_EVENTS);
diff --git a/tools/testing/selftests/kvm/lib/x86/pmu_intel.c b/tools/testing/selftests/kvm/lib/x86/pmu_intel.c
new file mode 100644
index 0000000000000..39884a6bc7498
--- /dev/null
+++ b/tools/testing/selftests/kvm/lib/x86/pmu_intel.c
@@ -0,0 +1,63 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (C) 2023, Tencent, Inc.
+ */
+
+#include <linux/kernel.h>
+
+#include "kvm_util.h"
+#include "processor.h"
+#include "pmu.h"
+
+const u64 intel_pmu_arch_events[] = {
+	INTEL_ARCH_CPU_CYCLES,
+	INTEL_ARCH_INSTRUCTIONS_RETIRED,
+	INTEL_ARCH_REFERENCE_CYCLES,
+	INTEL_ARCH_LLC_REFERENCES,
+	INTEL_ARCH_LLC_MISSES,
+	INTEL_ARCH_BRANCHES_RETIRED,
+	INTEL_ARCH_BRANCHES_MISPREDICTED,
+	INTEL_ARCH_TOPDOWN_SLOTS,
+	INTEL_ARCH_TOPDOWN_BE_BOUND,
+	INTEL_ARCH_TOPDOWN_BAD_SPEC,
+	INTEL_ARCH_TOPDOWN_FE_BOUND,
+	INTEL_ARCH_TOPDOWN_RETIRING,
+	INTEL_ARCH_LBR_INSERTS,
+};
+kvm_static_assert(ARRAY_SIZE(intel_pmu_arch_events) == NR_INTEL_ARCH_EVENTS);
+
+/*
+ * For Intel Atom CPUs, the PMU events "Instruction Retired" or
+ * "Branch Instruction Retired" may be overcounted for some certain
+ * instructions, like FAR CALL/JMP, RETF, IRET, VMENTRY/VMEXIT/VMPTRLD
+ * and complex SGX/SMX/CSTATE instructions/flows.
+ *
+ * The detailed information can be found in the errata (section SRF7):
+ * https://edc.intel.com/content/www/us/en/design/products-and-solutions/processors-and-chipsets/sierra-forest/xeon-6700-series-processor-with-e-cores-specification-update/errata-details/
+ *
+ * For the Atom platforms before Sierra Forest (including Sierra Forest),
+ * Both 2 events "Instruction Retired" and "Branch Instruction Retired" would
+ * be overcounted on these certain instructions, but for Clearwater Forest
+ * only "Instruction Retired" event is overcounted on these instructions.
+ */
+u64 intel_get_pmu_errata(void)
+{
+	if (!this_cpu_is_intel())
+		return 0;
+
+	if (this_cpu_family() != 0x6)
+		return 0;
+
+	switch (this_cpu_model()) {
+	case 0xDD: /* Clearwater Forest */
+		return BIT_ULL(INSTRUCTIONS_RETIRED_OVERCOUNT);
+	case 0xAF: /* Sierra Forest */
+	case 0x4D: /* Avaton, Rangely */
+	case 0x5F: /* Denverton */
+	case 0x86: /* Jacobsville */
+		return BIT_ULL(INSTRUCTIONS_RETIRED_OVERCOUNT) |
+		       BIT_ULL(BRANCHES_RETIRED_OVERCOUNT);
+	default:
+		return 0;
+	}
+}
-- 
2.98.0.rc2.307.g244b56dba8-goog

