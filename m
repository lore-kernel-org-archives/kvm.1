Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798571836;
	b=HOOMJx3ReeuoGTDmJK2aM8zE7pDI79AQaC7ijJDD94L4sEs5PUOGJGxUL55coxfR7OTV
	 x7kzWFpKLD48P5mGa2eAPVEN4+cBhaC1qdYDR156K9Xihcaej98SfyLlrAh4cE2BKFlLx
	 AbAZPkb7YD5wpcpj1VB/lth74D6fja58pRIHy5N2Yxyjh2jKkq7xu+fBsIRPQ98uLLeSj
	 +08NNJ7SbaIGg9d5Z/lO5/aJKBP+AZbsqTxfcV+a0IFSGM5fpvY359EKs8TQI3TCWDiKW
	 zO0kEtG93jAEyzfYowvmJ2UwS93CxkMgciPd8LWeRboTty/UcG43CGz+W5e+AeiGHPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571836;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=7v1NO3ceTsl81C2FacGgZ7F/RJj58jTvuHx6db2DhqU=;
	b=5UwlCK7HOKioyxn6DEQLi4K8dLIvIDw39QkgueWJl98cn+vaCdfHqIAr5iXvNrAtOgyg
	 NG5zp8qZZz1XvDcXhmz12j5JAWMrMAdQdSnJWa5kGfsv8l5lFizRVP/srTwOPJYMN3Rg5
	 9FK9pgblx0CHBKa2Pn5XrpZCQc/wN13tNRhq40O6Turawvi8vasKwoBs5Aapluh+Rhhks
	 HduyEMtiig+aJb4RBrxyGvzOxgf1BSyTtIEi9S/iEHJQnHjCFfk/0ei1qSUZLrjY07oiG
	 Sm01PidWELxzhWGF25Xq5OVg6pAh9fsiMOcKJS7rJhIeHG6pwMb9yzvysklfcDCyV3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CRpRaI+P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F43F606B8B7;
	Tue, 29 Dec 2026 19:17:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CRpRaI+P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A013F1F000E8;
	Tue, 29 Dec 2026 19:17:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798571836;
	bh=7v1NO3ceTsl81C2FacGgZ7F/RJj58jTvuHx6db2DhqU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CRpRaI+PNK6AigVyqFHJosDl9PUqLeTip5IhZ+IysUPoafubHc+4vf4C7QeFuRcDY
	 +SHka95mndcOgk2Q9BpjONzIMQKz/ODJL+IN+cgRY7PATHwXwMK5lc0NjStVinngKa
	 WdW0r5MQt1QiKCHoo4mtJYH+tJregBnXOh8rdItec+KY4gb9ywmi5L3j9c3ZQZ8hBv
	 1HcIPsA0QBRSFepNtbf07sfF7f3U3sxHLDDfmi0yqjvuLbPLFOxYk6mj6uea20klei
	 f4Oh4J0cXhXei4caTtLAJoj+7GFSkLyJy5hcCKHDvjdCYWHBMxAeHmMuSFrL9+VTs/
	 Qnj7BvKAfYlAg==
From: Yosry Ahmed <yosry@kernel.org>
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Jim Mattson <jmattson@google.com>,
	Zide Chen <zide.chen@intel.com>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>
Subject: [PATCH 24/28] KVM: selftests: Verify LVTPC masking behavior on PMI delivery
Date: Tue, 29 Dec 2026 19:16:40 +0000
Message-ID: <20261229191644.694646-25-yosry@kernel.org>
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

Extend pmu_pmi_test to cover LVTPC masking behavior across both hardware
and KVM-emulated PMIs.

With a mediated PMU, KVM mirrors the guest's virtual LVTPC mask bit into
hardware LVTPC so hardware PMIs respect the guest's mask state.  Verify
that hardware and virtual LVTPC masking stay in sync across:

 - Auto-masking: Intel CPUs mask LVTPC when delivering a PMI, whereas
   AMD CPUs leave it unmasked.  Trigger two overflows without touching
   LVTPC between them and verify the second PMI is suppressed on Intel
   (while still setting GLOBAL_STATUS) and delivered on AMD.

 - Explicit masking: with APIC_LVT_MASKED set in LVTPC, verify that
   overflows do not deliver PMIs while still setting GLOBAL_STATUS.

 - Local APIC software disable: verify that clearing
   APIC_SPIV_APIC_ENABLED masks LVTPC and prevents unmasking it until
   the local APIC is re-enabled, suppressing PMIs while still setting
   GLOBAL_STATUS.

Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 .../testing/selftests/kvm/x86/pmu_pmi_test.c  | 78 ++++++++++++++++++-
 1 file changed, 77 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/kvm/x86/pmu_pmi_test.c b/tools/testing/selftests/kvm/x86/pmu_pmi_test.c
index f3898c563b7f8..900f93cfb898a 100644
--- a/tools/testing/selftests/kvm/x86/pmu_pmi_test.c
+++ b/tools/testing/selftests/kvm/x86/pmu_pmi_test.c
@@ -178,12 +178,88 @@ static void guest_test_pmis(u32 pmc, enum pmi_type type)
 	}
 }
 
+/*
+ * Trigger two overflows without touching LVTPC between them: on Intel, PMI
+ * delivery auto-masks LVTPC so the second PMI is suppressed while GLOBAL_STATUS
+ * still records the overflow (guest_pmi_handler() clears GLOBAL_STATUS on
+ * delivery, so the overflow bit stays set when the PMI is suppressed); on AMD,
+ * LVTPC stays unmasked and both PMIs fire.
+ */
+static void guest_test_lvtpc_auto_mask(u32 pmc, enum pmi_type type)
+{
+	x2apic_write_reg(APIC_LVTPC, PMI_VECTOR);
+
+	guest_trigger_pmi(pmc, type);
+	GUEST_ASSERT_EQ(READ_ONCE(nr_pmis), 1);
+	GUEST_ASSERT_EQ(rdmsr(pmu_global_status_msr()), 0);
+	GUEST_ASSERT_EQ(!!(x2apic_read_reg(APIC_LVTPC) & APIC_LVT_MASKED),
+			pmu_info.lvtpc_masked_on_pmi);
+
+	guest_trigger_pmi(pmc, type);
+	if (pmu_info.lvtpc_masked_on_pmi) {
+		GUEST_ASSERT_EQ(READ_ONCE(nr_pmis), 0);
+		GUEST_ASSERT_EQ(rdmsr(pmu_global_status_msr()), BIT_ULL(pmc));
+	} else {
+		GUEST_ASSERT_EQ(READ_ONCE(nr_pmis), 1);
+		GUEST_ASSERT_EQ(rdmsr(pmu_global_status_msr()), 0);
+	}
+}
+
+/*
+ * An explicitly masked LVTPC suppresses PMIs while overflows still set
+ * GLOBAL_STATUS.
+ */
+static void guest_test_masked_lvtpc(u32 pmc, enum pmi_type type)
+{
+	/* Explicitly unmask first so the unmasked->masked transition is tested. */
+	x2apic_write_reg(APIC_LVTPC, PMI_VECTOR);
+	x2apic_write_reg(APIC_LVTPC, PMI_VECTOR | APIC_LVT_MASKED);
+
+	guest_trigger_pmi(pmc, type);
+	GUEST_ASSERT_EQ(READ_ONCE(nr_pmis), 0);
+	GUEST_ASSERT_EQ(rdmsr(pmu_global_status_msr()), BIT_ULL(pmc));
+}
+
+/*
+ * Software-disabling the local APIC masks LVTPC and ignores attempts to unmask
+ * it until APIC_SPIV_APIC_ENABLED is set again; overflows still set
+ * GLOBAL_STATUS without delivering PMIs while disabled.
+ */
+static void guest_test_spiv_masks_lvtpc(u32 pmc, enum pmi_type type)
+{
+	u64 spiv = x2apic_read_reg(APIC_SPIV);
+
+	x2apic_write_reg(APIC_LVTPC, PMI_VECTOR);
+	GUEST_ASSERT(!(x2apic_read_reg(APIC_LVTPC) & APIC_LVT_MASKED));
+
+	x2apic_write_reg(APIC_SPIV, spiv & ~APIC_SPIV_APIC_ENABLED);
+	GUEST_ASSERT(x2apic_read_reg(APIC_LVTPC) & APIC_LVT_MASKED);
+
+	x2apic_write_reg(APIC_LVTPC, PMI_VECTOR);
+	GUEST_ASSERT(x2apic_read_reg(APIC_LVTPC) & APIC_LVT_MASKED);
+	guest_trigger_pmi(pmc, type);
+	GUEST_ASSERT_EQ(READ_ONCE(nr_pmis), 0);
+	GUEST_ASSERT_EQ(rdmsr(pmu_global_status_msr()), BIT_ULL(pmc));
+
+	x2apic_write_reg(APIC_SPIV, spiv);
+	GUEST_ASSERT(x2apic_read_reg(APIC_LVTPC) & APIC_LVT_MASKED);
+
+	x2apic_write_reg(APIC_LVTPC, PMI_VECTOR);
+	guest_trigger_pmi(pmc, type);
+	GUEST_ASSERT_EQ(READ_ONCE(nr_pmis), 1);
+	GUEST_ASSERT_EQ(rdmsr(pmu_global_status_msr()), 0);
+}
+
 static void guest_test_pmis_for_counter(u32 pmc)
 {
 	unsigned int i;
 
-	for (i = 0; i < NR_PMI_TYPES; i++)
+	for (i = 0; i < NR_PMI_TYPES; i++) {
+		guest_test_lvtpc_auto_mask(pmc, i);
+		guest_test_masked_lvtpc(pmc, i);
 		guest_test_pmis(pmc, i);
+		guest_test_spiv_masks_lvtpc(pmc, i);
+	}
 }
 
 static void guest_code(void)
-- 
2.98.0.rc2.307.g244b56dba8-goog

