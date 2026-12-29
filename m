Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798571827;
	b=SWelfP/GNjlkni/f/cUkVV74t6K4nMMRWEH1/a1dZqLhpxId7zUbdqf1HRFoi77EsOKX
	 5+BcZqxoGOKUCac0bwdKFNnwFpxF9pK/ysF+MtFsstfxTBOdSk/lrcT3SG0f7nOm3S+ns
	 Jf0m0vD49jeTpALdEU28trfeXXMAQdSSohsVl71431Yf0C68pYmkJeIWiKhIGQJ51lqo1
	 exfbP0MRjiUnQ4lNJBWUlzAMTl+yL4nRZ6L7hT5wlGK7/PXNkY4h/mr0taWOfx+JT+vs4
	 BbNlVk2vWogH8KVSXZRtLfILn+gWRABHfOgq6RQJxd4y35K7ecmZtUOj1LsxBzaxvCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571827;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=c8QQXFuJEFyTS0jfg2rMWagzqtBxvf0q+//9Nbi2ht0=;
	b=hbyEwC2AlfPTg3+XmAwNSuwZB92FFp/lXY1pC1zdJBknfpX3BN4/J+KbCbO98tvxOgW3
	 JUyK8x3e/+U2x4smdDFXuB5V7qUFXVKAnBxw/A8uqoXaCMQocxm3h8w2OsDKK2AJL6O9e
	 RlI34YNF7zJi/L0UT8j0TKtgQVhrCKpgv/u38fRtwhycWV7YTzAwDc4CIc4nzqNZL9C0m
	 WRPmWWghTpz5w+8Mc7jDmoJ2ivNvH+SlzVYoPgr635DwKUPqAlF+EWhEH+LUrnAC0fiai
	 8dzv7h9/G8ecCjc7NuJ9S2QcY3KWuasDD37E8DPzYNeHP49GTneHIU9CF1ElzcZ79vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lG8buNpe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E563F606A6A5;
	Tue, 29 Dec 2026 19:17:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lG8buNpe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4038D1F00AE7;
	Tue, 29 Dec 2026 19:17:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798571826;
	bh=c8QQXFuJEFyTS0jfg2rMWagzqtBxvf0q+//9Nbi2ht0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lG8buNperizDlf7rZJ3l9+tqBChqd94Os6jIXXBJsta2BVB9nsyDjNK69Sol92m2b
	 NgJgjTa/OZgYcqDO+vdFN4fL1ZqO0QTA1d+ahUjhcs+8r6pk2K7OnEWIZwiXTtFTxn
	 WtGaICiJA+MTSsqi6hpj4TnwQJYE2CXbtq9ryfGxd7IrZD3aVRz+WwdXt9766n8bjk
	 Mmz5fdVfl5U1dsU36lKdQK6uvhJAfkt6nSz2U1rCI710DGdtvS0SBo0jqEORyYp7WA
	 cdGH8ggQTmnTXyJzRcr/XVQo3fspnhhbxJo1ZNgliUk1a4OQwijThxdCjb691oHikn
	 7GPC017DxlsWg==
From: Yosry Ahmed <yosry@kernel.org>
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Jim Mattson <jmattson@google.com>,
	Zide Chen <zide.chen@intel.com>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>
Subject: [PATCH 05/28] KVM: selftests: Introduce x86_pmu_info for vendor-specific PMU init
Date: Tue, 29 Dec 2026 19:16:21 +0000
Message-ID: <20261229191644.694646-6-yosry@kernel.org>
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

Introduce a global struct x86_pmu_info populated from per-vendor
amd_pmu_info and intel_pmu_info structs, and add a host-only init()
callback for vendor-specific PMU initialization, in preparation for
adding vendor-specific PMU details and callbacks so that tests don't
need to check the vendor.

Move Intel's PMU errata initialization into intel_init_pmu() (making
intel_get_pmu_errata() static), and rename kvm_init_pmu_errata() to
kvm_init_pmu().

No functional change intended.

Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 tools/testing/selftests/kvm/include/x86/pmu.h   | 11 +++++++++--
 tools/testing/selftests/kvm/lib/x86/pmu.c       | 12 +++++++++---
 tools/testing/selftests/kvm/lib/x86/pmu_amd.c   |  2 ++
 tools/testing/selftests/kvm/lib/x86/pmu_intel.c | 11 ++++++++++-
 tools/testing/selftests/kvm/lib/x86/processor.c |  2 +-
 5 files changed, 31 insertions(+), 7 deletions(-)

diff --git a/tools/testing/selftests/kvm/include/x86/pmu.h b/tools/testing/selftests/kvm/include/x86/pmu.h
index f1f35009a566c..dde4baca3b49b 100644
--- a/tools/testing/selftests/kvm/include/x86/pmu.h
+++ b/tools/testing/selftests/kvm/include/x86/pmu.h
@@ -118,10 +118,17 @@ enum pmu_errata {
 	BRANCHES_RETIRED_OVERCOUNT,
 };
 
+struct x86_pmu_info {
+	/* Host-only callbacks; never call from guest. */
+	void (*init)(void);
+};
+
 extern u64 pmu_errata_mask;
+extern struct x86_pmu_info pmu_info;
+extern const struct x86_pmu_info amd_pmu_info;
+extern const struct x86_pmu_info intel_pmu_info;
 
-u64 intel_get_pmu_errata(void);
-void kvm_init_pmu_errata(void);
+void kvm_init_pmu(void);
 
 static inline bool this_pmu_has_errata(enum pmu_errata errata)
 {
diff --git a/tools/testing/selftests/kvm/lib/x86/pmu.c b/tools/testing/selftests/kvm/lib/x86/pmu.c
index f2d1f9aa3c207..3cec7550978aa 100644
--- a/tools/testing/selftests/kvm/lib/x86/pmu.c
+++ b/tools/testing/selftests/kvm/lib/x86/pmu.c
@@ -8,9 +8,15 @@
 #include "pmu.h"
 
 u64 pmu_errata_mask;
+struct x86_pmu_info pmu_info;
 
-void kvm_init_pmu_errata(void)
+void kvm_init_pmu(void)
 {
-	if (host_cpu_is_intel)
-		pmu_errata_mask = intel_get_pmu_errata();
+	if (host_cpu_is_amd_compatible)
+		pmu_info = amd_pmu_info;
+	else
+		pmu_info = intel_pmu_info;
+
+	if (pmu_info.init)
+		pmu_info.init();
 }
diff --git a/tools/testing/selftests/kvm/lib/x86/pmu_amd.c b/tools/testing/selftests/kvm/lib/x86/pmu_amd.c
index 35921b7b64634..55634b16876d6 100644
--- a/tools/testing/selftests/kvm/lib/x86/pmu_amd.c
+++ b/tools/testing/selftests/kvm/lib/x86/pmu_amd.c
@@ -16,3 +16,5 @@ const u64 amd_pmu_zen_events[] = {
 	AMD_ZEN_BRANCHES_MISPREDICTED,
 };
 kvm_static_assert(ARRAY_SIZE(amd_pmu_zen_events) == NR_AMD_ZEN_EVENTS);
+
+const struct x86_pmu_info amd_pmu_info = {};
diff --git a/tools/testing/selftests/kvm/lib/x86/pmu_intel.c b/tools/testing/selftests/kvm/lib/x86/pmu_intel.c
index 39884a6bc7498..42c050aeab654 100644
--- a/tools/testing/selftests/kvm/lib/x86/pmu_intel.c
+++ b/tools/testing/selftests/kvm/lib/x86/pmu_intel.c
@@ -40,7 +40,7 @@ kvm_static_assert(ARRAY_SIZE(intel_pmu_arch_events) == NR_INTEL_ARCH_EVENTS);
  * be overcounted on these certain instructions, but for Clearwater Forest
  * only "Instruction Retired" event is overcounted on these instructions.
  */
-u64 intel_get_pmu_errata(void)
+static u64 intel_get_pmu_errata(void)
 {
 	if (!this_cpu_is_intel())
 		return 0;
@@ -61,3 +61,12 @@ u64 intel_get_pmu_errata(void)
 		return 0;
 	}
 }
+
+static void intel_init_pmu(void)
+{
+	pmu_errata_mask = intel_get_pmu_errata();
+}
+
+const struct x86_pmu_info intel_pmu_info = {
+	.init = intel_init_pmu,
+};
diff --git a/tools/testing/selftests/kvm/lib/x86/processor.c b/tools/testing/selftests/kvm/lib/x86/processor.c
index ee8a1715d8447..1b6053dcbc04b 100644
--- a/tools/testing/selftests/kvm/lib/x86/processor.c
+++ b/tools/testing/selftests/kvm/lib/x86/processor.c
@@ -1484,7 +1484,7 @@ void kvm_selftest_arch_init(void)
 	host_cpu_is_intel_compatible = host_cpu_is_intel || host_cpu_is_zhaoxin;
 	is_forced_emulation_enabled = kvm_is_forced_emulation_enabled();
 
-	kvm_init_pmu_errata();
+	kvm_init_pmu();
 }
 
 bool sys_clocksource_is_based_on_tsc(void)
-- 
2.98.0.rc2.307.g244b56dba8-goog

