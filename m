Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796342811;
	b=ex8lS731Fw2ojylKEvzNJ6ocVbqcU8XH0GkLlqBeGPJ8FMGi+DgPdqCIr3krtXlNhaWJ
	 kgA+/JW7Sy9tbJPILe1cpiFNJCCSGKS4hOZUCHJY4+yeA3szE7nl0cjl9sxrghtMtj/5l
	 t4WT8PcAkGhQO+3Ww2BB3mcOCWpTblcXBTZ4VKxocA2KnQQCHx4f9KiJdBERdBJbGJvCt
	 EBHIm5cqsqP9s5qhs+9LeD16j9+ZyVGhPKoftOyq7dOe6khYWL1AGB+sOY+5tes8txu0u
	 4jldi3Krb4uLMg8aNphQCytAEUkPidC3KqtY89je/qQ9B65Ew1p58LEOPpoBVNyGKFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342811;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=nvtxFvxGLUYldheWbK1oY7P3P908+HEPQG5nyQ0i4VI=;
	b=sCC/+2quVoCUMl4DX/Pasxtpxd0Sd4J64L5GdHs8TlVeNZVHj5XzO83tFpV2VF8xLczp
	 WfRIKKK1M9T8Vi3gb8BNzbAyQ6/FSTdZJaHLfVkhhI2ufpZL8cP9qRVLfrPlKYMRhhGPw
	 K/7wYe1rQf/XBbNG27f2XptiBOD/Vc4haFy9udMWPfwc2Urqgu3f8oGhap5h7aI6elsJx
	 myYSEmfx+e4jXwstLHjKjmTS5IA9G8eTM2gu0YlNk4RjRb4b8eKWflQ9/AWPo1c9ifner
	 AU28X9jv7WWyakyDV/tRBx3Vs86Fo/yIjN4bSRxq3lrWeURXlTejX3Nr7MEWQuP0Lfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=reusswig.codes;
	spf=pass smtp.mailfrom=reusswig.codes;
	dkim=pass header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=Wkc1TtVd;
	arc=none smtp.remote-ip=185.70.43.172
Received: from mail-43172.protonmail.ch (mail-43172.protonmail.ch [185.70.43.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F309A606A322
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 00:06:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F309A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=Wkc1TtVd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=reusswig.codes;
	s=protonmail3; t=1796342809; x=1796602009;
	bh=nvtxFvxGLUYldheWbK1oY7P3P908+HEPQG5nyQ0i4VI=;
	h=From:Date:Subject:Message-Id:To:Cc:From:To:Cc:Date:Subject:
	 Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=Wkc1TtVddUGcsfZhwYpSEjjzmGkEO0d7Fs0USF4woqnE9oj5yWxihCNvrOTq4Gg+a
	 sPw23RIyyaxDzR8SofXu96ns/gsdpJXKOOUOy8Nik2k4cd/4UA8EfTf8WMmwbcrQyd
	 i/AsLIAPvNTJtZ93nK1W2repcsdsid9ZYD/61PJLmnuEAO6bBvFGOu+O8mzopk4iyg
	 V2BDbI5MrhAurS1OqUGp3yPU50QWaWf3XG+R7ueEus/JcWsjfrBiFZ0bIdbcyWQj/R
	 x0fR+xh1NerwcB1N+QezNVoZIfQtnZGvsrXVKwwUg9NURe6Nom1zpbzas6I3cUhsPa
	 8B8JLomr5xcDg==
X-Pm-Submission-Id: 4jgWxw73rwz2ScNB
From: =?utf-8?q?Dennis_Reu=C3=9Fwig?= <dennis@reusswig.codes>
Date: Fri, 04 Dec 2026 01:06:37 +0100
Subject: [PATCH] target/i386: Add vmx-ept-sss feature for supervisor
 shadow-stack control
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
Message-Id: <20261204-vmx-ept-sss-v1-1-5059141bd197@reusswig.codes>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwMT3bLcCt3UghLd4uJiXZNUQ4s0S0sjMwtjMyWgjoKi1LTMCrBp0bG
 1tQBIl8LZXQAAAA==
X-Change-ID: 20261204-vmx-ept-sss-4e18f9926836
To: qemu-devel@nongnu.org
Cc: kvm@vger.kernel.org, Paolo Bonzini <pbonzini@redhat.com>, 
 Zhao Liu <zhao1.liu@intel.com>, 
 =?utf-8?q?Dennis_Reu=C3=9Fwig?= <dennis@reusswig.codes>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3672; i=dennis@reusswig.codes;
 h=from:subject:message-id; bh=ho/hyPkfiDwT2cf5CilY3oxz+cSGRfM9Uoql5fkUHjg=;
 b=owEBbQKS/ZANAwAIAWBucoRlTGuCAcsmYgBrEgQUCsIWtxzq2Qao5ZjetNqMGUew29ZbwWQRs
 OgoWYl389yJAjMEAAEIAB0WIQS59eJ1vy/tsv/LkIBgbnKEZUxrggUCaxIEFAAKCRBgbnKEZUxr
 gjbtD/9/vvPd9x2L2daJ4Xw6bj4gczU4hb3i9CzZqZIa5J2bX5swXGGPq31PX7z4N/TjancxJ1b
 bij7r8i3gX4VjYye09LakMDsOAIIflDGJ/jTZFOli6E+pOb5OgZgqaaWhebSYvoX+c2oFdSFFOT
 LUSchGgkF2qsk2+bPM3Cd3xrPc75ZweC9mLPhvhAzjp/7qL+yFvvQxMGIjwAtKt6ajTPiwiFQ/M
 jKYHZUkYr0XB/0ZbGKKgVK1teErC8kSTOpeZSeT+IVcafO/W8igTTVYG7r19KDbcW9QEZVRMzdN
 VwqBNcRSfGznLL374OWEcXg/jS6BxW7k5KvpNSIOLjyndmwpOFdbMeF0wPWs/uQY6V5yXltDBFv
 hYKn/vfl85WJRmqT1dRsO5vHTQjXOWWlV7ROc4I8anTxmvJPdhe0400iQcuFDecuHIDkLOklciL
 gP/F+nRdenHrYHO0MfCtzbX3ClrtrZOS7iGDDF2u3nMNBKV3JgKxg2JkxeRRm3rbxt8ayBiRis3
 efHAUneG3tYQ6r8DQ8ilOFZRGS+cNvUy1HLfE/O3++mXAMYLITj1A5nVzbkfpYn2btktALp4okN
 1ikVjKVO0wcKTcntzTlK3Y8UjmLtLNc0OQIHLwlZIsWZPlco8l77Z8OnD3G14JNwvxvkKo3sjkP
 vJdBCDrXHAgov1w==
X-Developer-Key: i=dennis@reusswig.codes; a=openpgp;
 fpr=D8E955E3BCD7A0A0DEDE55D1B92D668A3A02E8CA

IA32_VMX_EPT_VPID_CAP bit 23 reports supervisor shadow-stack control
for EPT (EPTP bit 7, EPT entry bit 60).  QEMU does not name the bit, so
it is dropped from the VMX capabilities of the guest even when KVM
supports it for nested guests.  Name it "vmx-ept-sss" so that
"-cpu host" passes it through, and drop it when the guest has no
shadow stacks (cet-ss=off).

Windows with Hyper-V/VBS appears to enable CET for its guests only
when it is offered MBEC, and with CET it does not boot unless this bit
is set.  KVM support for supervisor shadow-stack control in nested EPT
is posted at
https://lore.kernel.org/r/20261204-nested-sss-v1-0-57de06f58b2b@reusswig.codes

Signed-off-by: Dennis Reußwig <dennis@reusswig.codes>
---
This depends on the KVM series linked above, which makes KVM offer the
capability to L1; without it the new property stays off.  It is meant
for the next development cycle, and I am happy to resend once the KVM
part is merged.

Named CPU models are not changed.  The current versions of
SapphireRapids, GraniteRapids, SierraForest, ClearwaterForest and
DiamondRapids combine vmx-mbec with cet-ss, so they would need new
versions with vmx-ept-sss; I can send that as a follow-up once the KVM
part is merged.

Tested on an Intel Core i7-13700K with the KVM series, on top of QEMU
v11.2.0-rc3.  "-cpu host" reports vmx-ept-sss=on, "-cpu
host,cet-ss=off" reports it off, and Windows 11 with VBS and HVCI boots
with MBEC exposed to L1.  With QEMU 11.1.4, which drops the bit, the
same guest fails to boot on the patched kernel.
---
 target/i386/cpu.c | 6 +++++-
 target/i386/cpu.h | 1 +
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/target/i386/cpu.c b/target/i386/cpu.c
index 40974bee26..ecec5c72d0 100644
--- a/target/i386/cpu.c
+++ b/target/i386/cpu.c
@@ -1753,7 +1753,7 @@ FeatureWordInfo feature_word_info[FEATURE_WORDS] = {
             NULL, NULL, NULL, NULL,
             NULL, NULL, NULL, NULL,
             "vmx-ept-2mb", "vmx-ept-1gb", NULL, NULL,
-            "vmx-invept", "vmx-eptad", "vmx-ept-advanced-exitinfo", NULL,
+            "vmx-invept", "vmx-eptad", "vmx-ept-advanced-exitinfo", "vmx-ept-sss",
             NULL, "vmx-invept-single-context", "vmx-invept-all-context", NULL,
             NULL, NULL, NULL, NULL,
             "vmx-invvpid", NULL, NULL, NULL,
@@ -2051,6 +2051,10 @@ static FeatureDep feature_dependencies[] = {
         .from = { FEAT_7_1_EAX,             CPUID_7_1_EAX_FRED },
         .to = { FEAT_VMX_ENTRY_CTLS,        VMX_VM_ENTRY_LOAD_IA32_FRED },
     },
+    {
+        .from = { FEAT_7_0_ECX,             CPUID_7_0_ECX_CET_SHSTK },
+        .to = { FEAT_VMX_EPT_VPID_CAPS,     MSR_VMX_EPT_SSS },
+    },
 };
 
 typedef struct X86RegisterInfo32 {
diff --git a/target/i386/cpu.h b/target/i386/cpu.h
index 3945e90371..03d8971691 100644
--- a/target/i386/cpu.h
+++ b/target/i386/cpu.h
@@ -1374,6 +1374,7 @@ uint64_t x86_cpu_get_supported_feature_word(X86CPU *cpu, FeatureWord w);
 #define MSR_VMX_EPT_INVEPT                           (1ULL << 20)
 #define MSR_VMX_EPT_AD_BITS                          (1ULL << 21)
 #define MSR_VMX_EPT_ADVANCED_VMEXIT_INFO             (1ULL << 22)
+#define MSR_VMX_EPT_SSS                              (1ULL << 23)
 #define MSR_VMX_EPT_INVEPT_SINGLE_CONTEXT            (1ULL << 25)
 #define MSR_VMX_EPT_INVEPT_ALL_CONTEXT               (1ULL << 26)
 #define MSR_VMX_EPT_INVVPID                          (1ULL << 32)

---
base-commit: f210851c088e477e9b79fa906b60c4f15a8bb011
change-id: 20261204-vmx-ept-sss-4e18f9926836

Best regards,
-- 
Dennis Reußwig <dennis@reusswig.codes>

