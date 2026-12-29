Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798571824;
	b=sceUHrtNLwOat3TZ0TTD/rDliWDndrg6IGXmek0s12vQrNDUnHUbikQJltKC45cxkXYC
	 y+Oc66GrcGMXO2g1pPJx95XjQXj7MwZaORDWH5VP6BdlXWNaLC3pqViPieWtooAIpVxyb
	 xy9dXJu4SQ1U70ZIlGWeMhrsL+1tyR473rNeOgBT4CH+CD+f7A+/3AXTWq1/1BM0m/9/K
	 dXftENOfYWu6aSV69DCeIZ26ajBMb++EUcIJQs20dXqmKKbRRJ4ms3gj4U5oj2SxT70U0
	 0k5mco+9U38si01mCa7lnyHyCC5mK95HcrhSsV2J2wHn1xBni8ajqS42n8zrYCYhtyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571824;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=p9XnD/mdpTNVqxL0jKwsEvTvh5pUmwUzURXBO1G6hd0=;
	b=G7MRqnelCFEDP4OT3ntPrvGokB+eFbVefwY4u6E/qDbYtL2XD7oKj/tCJYrXfFHOhos2
	 kI6QzLiXFVnKhM3UqZfBDSm9rVtlxOp7RAylq+kToGA5jUaitdk2s70mqXwBJucRv/S1v
	 AKuQWJ/SKDIznt7/22u3xAcyS9rwtO1J3NS1ACbFuqYOnA48IQmKGT7axdbaDJhx5DHq9
	 uL7GhiPqQ0PIueerDvcinHmm2qsOkI+ttpG4lf1bptQR6SOjeidAtqqCTkrqZdhG6brbj
	 4fJFHbP7D3taZAPoLL05P4nDh5tnyDZeOJWN98ZX494B2yJRLqpRIBp+OQqSb1uXmNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kjpfeTzJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D091A606A68E;
	Tue, 29 Dec 2026 19:17:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kjpfeTzJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 471551F000D9;
	Tue, 29 Dec 2026 19:17:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798571824;
	bh=p9XnD/mdpTNVqxL0jKwsEvTvh5pUmwUzURXBO1G6hd0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kjpfeTzJz96R6Rozq/KJssHnZY/Em7wu1xLgtO+JpJe5R5ju+6FDiJPlFxpKKM1gQ
	 KlNBg3/pvVf4kwlJ9YaowfFVXGWZdm6q5aF02BNQql9gF8+juKdPZNhs1NmEPYS2gv
	 gji6kyDbq1EfH7B3wDejRjyvQgVWnWgn+jiDUtU1T8rCKkiJl0oinCU6preqzuOx/D
	 He8BxC3sHq88NP/3TDxuQPhC6Gyg1qPWMUbTDMJqZYf5SffxqgcxYRnn5aYlPOd8bx
	 KjwsD+LY+aRrlnWTQaPhjynuL+s0/qPbNJZuU5/VbXOboBPZcDeR29ZUAlNhKbYSrv
	 /vZc6CPBqrmzQ==
From: Yosry Ahmed <yosry@kernel.org>
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Jim Mattson <jmattson@google.com>,
	Zide Chen <zide.chen@intel.com>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>
Subject: [PATCH 01/28] KVM: selftests: Check max CPUID leaf in this_cpu_has()
Date: Tue, 29 Dec 2026 19:16:17 +0000
Message-ID: <20261229191644.694646-2-yosry@kernel.org>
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

Check that the CPU supports a feature's CPUID leaf in this_cpu_has(), as
is already done for properties by this_cpu_has_p().  On Intel CPUs,
CPUID with a leaf above the max basic or extended leaf returns the data
for the highest basic leaf, not zeros, i.e. this_cpu_has() returns
garbage for features in unsupported leaves.

E.g. querying PerfMonV2 (leaf 0x80000022) on an Intel CPU with a max
extended leaf of 0x80000008 checks an arbitrary bit in the highest basic
leaf, and can falsely report the feature as supported.

kvm_cpu_has() isn't affected, as it treats leaves that aren't in KVM's
supported CPUID as zeros.

Note, this adds a CPUID to every this_cpu_has(), i.e. an extra VM-Exit
when used in guest code.

Fixes: 48ce3ed052e8 ("KVM: selftests: Add this_cpu_has() to query X86_FEATURE_* via cpuid()")
Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 .../selftests/kvm/include/x86/processor.h     | 29 +++++++++++++------
 1 file changed, 20 insertions(+), 9 deletions(-)

diff --git a/tools/testing/selftests/kvm/include/x86/processor.h b/tools/testing/selftests/kvm/include/x86/processor.h
index 8b3a2f12698ae..39af5b2a3b7d1 100644
--- a/tools/testing/selftests/kvm/include/x86/processor.h
+++ b/tools/testing/selftests/kvm/include/x86/processor.h
@@ -826,23 +826,17 @@ static inline u32 __this_cpu_has(u32 function, u32 index, u8 reg, u8 lo, u8 hi)
 	return (gprs[reg] & GENMASK(hi, lo)) >> lo;
 }
 
-static inline bool this_cpu_has(struct kvm_x86_cpu_feature feature)
-{
-	return __this_cpu_has(feature.function, feature.index,
-			      feature.reg, feature.bit, feature.bit);
-}
-
 static inline u32 this_cpu_property(struct kvm_x86_cpu_property property)
 {
 	return __this_cpu_has(property.function, property.index,
 			      property.reg, property.lo_bit, property.hi_bit);
 }
 
-static __always_inline bool this_cpu_has_p(struct kvm_x86_cpu_property property)
+static __always_inline bool this_cpu_has_leaf(u32 function)
 {
 	u32 max_leaf;
 
-	switch (property.function & 0xc0000000) {
+	switch (function & 0xc0000000) {
 	case 0:
 		max_leaf = this_cpu_property(X86_PROPERTY_MAX_BASIC_LEAF);
 		break;
@@ -854,8 +848,25 @@ static __always_inline bool this_cpu_has_p(struct kvm_x86_cpu_property property)
 		break;
 	case 0xc0000000:
 		max_leaf = this_cpu_property(X86_PROPERTY_MAX_CENTAUR_LEAF);
+		break;
+	default:
+		BUG();
 	}
-	return max_leaf >= property.function;
+	return max_leaf >= function;
+}
+
+static __always_inline bool this_cpu_has_p(struct kvm_x86_cpu_property property)
+{
+	return this_cpu_has_leaf(property.function);
+}
+
+static inline bool this_cpu_has(struct kvm_x86_cpu_feature feature)
+{
+	if (!this_cpu_has_leaf(feature.function))
+		return false;
+
+	return __this_cpu_has(feature.function, feature.index,
+			      feature.reg, feature.bit, feature.bit);
 }
 
 static inline bool this_pmu_has(struct kvm_x86_pmu_feature feature)
-- 
2.98.0.rc2.307.g244b56dba8-goog

