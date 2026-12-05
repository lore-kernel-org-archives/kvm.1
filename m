Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796442095;
	b=Waj2AZ8qBfM9dA9WQlxOki2E6ADISUiYUZTvPiZC/qulfLqP/UUjcWOkvYVJSzRdGDHh
	 nEaNkygcETihnZpOfgdzHTDiYsqABCxBJdxZMxHzeUF9Gd84Xe+b5FaYYGyK7E01jEQpS
	 Ahv0xTvDbsJLEgVSajUYGRuKrZOCvyd5sbXi0JckQz/6V7hdXl8GllN52t05TL6BYxPfQ
	 /p6OPYc2mkO/s0VBl6B48f5ooUtp3fA0IpZWk7wolFfjl6z8cj63N0saj3MLmLkrNv9oQ
	 UWWdzh/HRQRuxZA/6jQXgQEI1u9eZxtOnRqS80nC4AOvuvf4urfRNqJdHqSDBPAqyrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796442095;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=iBp95Wrn/HvnhvME6Ef8uxBpTbwqDQJrhacO34XSGAM=;
	b=XwFIck8vUy503gKeV1qgnBCD4dj+ZHZfo7JtxOCB6RQTj/YylJU0+1l1t1RpdyT7zIGv
	 6UdCsmyVWv/1fgCYJTXRMWQhpmOeHRG1yhKhFKvKMWHIhhI55ZGQWCTJ9mitIR9xJSKPr
	 MFjMNmnTdgvstN2Q8PDPyTD3wyBObxceCENOFWv5qrut6TUBuyJs5OtBjjhrYkXUz7/6J
	 aQL2cX6THdzWcSptF6P9sqk5UMyPE25H34NPvhMd31NOoWEMxaxZ70ko5hiMw/iZxwfzB
	 ccxUR0lvRTuZB5aI8zqZpRGhRbNG9zBhdjMKrBPjCLkVN+YLJ1vGLMGk8j6vjqaOO4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YLcUvmZI;
	arc=none smtp.remote-ip=74.125.227.132
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E733606A322
	for <kvm@vger.kernel.org>; Sat,  5 Dec 2026 03:41:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E733606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YLcUvmZI
Received: by mail-pj2-f4.google.com with SMTP id d9443c01a7336-2f066a193bbso12061775ad.0
        for <kvm@vger.kernel.org>; Fri, 04 Dec 2026 19:41:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796442094; x=1797046894; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iBp95Wrn/HvnhvME6Ef8uxBpTbwqDQJrhacO34XSGAM=;
        b=YLcUvmZIo9Pm4qOP6OxbqsEvI8dlciUQH3amQex45uh6VLTbm2VDUA8yYSM5Bb26Co
         +jM0KrIIi7zIzAFgefbzgt2L5AAh7kO25bkpT0XduXNmS0LUEobf4aUVo9RTW2zwH4sA
         PK4wbE7DnqgkvmXtJhZtvR04Xr1ZRglpYPi1ORDqWdH2zIJpvKviM8isen0scgdFTs/X
         wLICP/1oYe90QDyurKR/sRTMJgsEju8uwzcNe/W4POrNd8YjlJlYev9K6PV+zZtpsPZu
         D5N+uSG86uaP+xrDV0SSEqp2WHUC8bpWQE8RzCRu2MnSH8p9z1MeVwQvuA0+SSEiyAXd
         Iz6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796442094; x=1797046894;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iBp95Wrn/HvnhvME6Ef8uxBpTbwqDQJrhacO34XSGAM=;
        b=2logOdsPgxzKfGDriSahgSSX4M59222U3q7M8kWc7drhntLRVwE7cPzvDtvOQvXMkj
         hbC7dh4Ten7ONhzUnJc6k2i+zPL23SVtf8VaeCJLl4IjxicplJpKFT3fyW/ucOmi9y+I
         4VWWRWyVGLXgvePx7bjPzX10gZWU1hQ73zizmBJ0dI6g37/SunFlu61eXut4wAZhSH7H
         FyTbhT8vaYgdRHFnw059CjuRCnxcnVeY9g9+cn++wqpVH503uj+blwYnkJLjGl4DT1cw
         GSNNHTMepa50Q2o4Lq31ZUf9TP0Zg83SQrwgXc+F7lfzl2ckr+telTcnK43XAobYS4kG
         RwrA==
X-Gm-Message-State: APuU4Z99McRQOJGjG6LOpDkdVRA8U9U09rX3Lt+G6i1VOMD6nWKUJcv5
	pLJgdIFdlKo0oRrD8mWXbzjbe5HwHpdhf1GuFku4SRMT4elUU0ueFI/kzgftzwZrXIHSy2vN
X-Gm-Gg: AZFdTZeuq1u+7ETCSAeFIIBS2YwcKE+Gp6ZDd4khuJhxEAai9gGYcYzmj3IQcU5r3hD
	cyG8Re9WucxbUwj7UF43E1izDI+80cqccfeoBRurirnzuSTQvEcPNzce5CT4Za7rQzKqgXzV3LM
	BvXSaE6SbnxG8VmJoxUN85gKXoM9e0ahXzjQBKfBFQDqfaAq2FdwlktHHFLngdA8fTkSHvoWs07
	Z9WrZMiWZBCBrcobeTjlMsw8+CrNRd6X4+M3R3wVJWgWCkUR9lpZZsIJp0TmzfnRxTXo95pj/Ui
	zXHwychtNHf4L6CX2M31OE7E7F7lhsu0qfSDcv1JjdevRXsWihDTP2YUQ44mQhoaIUvMYGMfUXw
	Hz/Go262iVs6DTDHKmrWy83zcINm2itN/dHcWePTFPuxSKqd5i/bbCJuD3glojAsQvIBdlCDZI5
	lrb7AALibEPlt71PNaknAANkzralisFsV+SwzjKob1E4AgEaimUdQAXQ2WdLGIA3CjyKxh/guwL
	TeHnUA+dzIVihwfzexPc1p3JSDipiu0QD+EpPdKc9V3WOtovOO44kLXLJvPGpqg2YLJJroaoLsH
	LmT4pq2ecr8HKf/dW8JkRmPsJu0QfEdkpsGGRva2r6PXPMTsHV4=
X-Received: by 2002:a17:903:4b4b:b0:2ef:f37c:723 with SMTP id d9443c01a7336-2f1ba135b65mr34302165ad.9.1796442094365;
        Fri, 04 Dec 2026 19:41:34 -0800 (PST)
Received: from eurus-Lenovo-Legion-Y70002021 ([36.112.3.114])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793f035sm21791135ad.45.2026.12.04.19.41.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:41:34 -0800 (PST)
From: Wang Jiayue <akaieurus@gmail.com>
To: seanjc@google.com,
	pbonzini@redhat.com
Cc: kvm@vger.kernel.org
Subject: [PATCH] KVM: x86/mmu: Check GPA bounds for 4-level TDP roots
Date: Sat,  5 Dec 2026 11:41:25 +0800
Message-ID: <20261205034125.682290-1-akaieurus@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Check the GPA before walking a 4-level TDP root, including when
looking up an MMIO SPTE. Memslot lookup uses the full GFN, while the
SPTE walk uses only the address bits covered by the root. An
out-of-range fault can therefore resolve to an unrelated SPTE.

Reject out-of-range prefaults with -EOPNOTSUPP. For guest faults,
emulate only shared accesses without a memslot. Return -EFAULT with
KVM_EXIT_MEMORY_FAULT for other out-of-range guest faults.

Fixes: 10c30de01921 ("kvm: mmu: Use fast PF path for access tracking of huge pages when possible")
Signed-off-by: Wang Jiayue <akaieurus@gmail.com>
---
 arch/x86/kvm/mmu/mmu.c | 26 +++++++++++++++++++++++++-
 1 file changed, 25 insertions(+), 1 deletion(-)

diff --git a/arch/x86/kvm/mmu/mmu.c b/arch/x86/kvm/mmu/mmu.c
index 2571dae03bdd..9fe2dde17951 100644
--- a/arch/x86/kvm/mmu/mmu.c
+++ b/arch/x86/kvm/mmu/mmu.c
@@ -5049,6 +5049,13 @@ static int kvm_tdp_page_fault(struct kvm_vcpu *vcpu, struct kvm_page_fault *faul
 	return direct_page_fault(vcpu, fault);
 }
 
+static bool kvm_tdp_gpa_exceeds_root(struct kvm_mmu *mmu, gpa_t gpa)
+{
+	return (gpa >> SPTE_LEVEL_SHIFT(PT64_ROOT_4LEVEL + 1)) &&
+	       mmu->root_role.level == PT64_ROOT_4LEVEL &&
+	       mmu->page_fault == kvm_tdp_page_fault;
+}
+
 static int kvm_mmu_do_page_fault(struct kvm_vcpu *vcpu, gpa_t cr2_or_gpa,
 				 u64 err, bool prefetch, int *emulation_type,
 				 u8 *level)
@@ -5083,6 +5090,21 @@ static int kvm_mmu_do_page_fault(struct kvm_vcpu *vcpu, gpa_t cr2_or_gpa,
 		 */
 		fault.gfn = gpa_to_gfn(fault.addr) & ~kvm_gfn_direct_bits(vcpu->kvm);
 		fault.slot = kvm_vcpu_gfn_to_memslot(vcpu, fault.gfn);
+
+		/*
+		 * Don't walk the root for an out-of-range GPA.  SPTE indexing
+		 * drops the upper bits, but memslot lookup doesn't, so the
+		 * walk would operate on SPTEs for a different GFN.
+		 */
+		if (unlikely(kvm_tdp_gpa_exceeds_root(vcpu->arch.mmu, fault.addr))) {
+			if (fault.prefetch)
+				return -EOPNOTSUPP;
+			if (!fault.slot && !fault.is_private)
+				return RET_PF_EMULATE;
+
+			kvm_mmu_prepare_memory_fault_exit(vcpu, &fault);
+			return -EFAULT;
+		}
 	}
 
 	/*
@@ -6689,7 +6711,9 @@ int noinline kvm_mmu_page_fault(struct kvm_vcpu *vcpu, gpa_t cr2_or_gpa, u64 err
 		if (KVM_BUG_ON(error_code & PFERR_PRIVATE_ACCESS, vcpu->kvm))
 			return -EIO;
 
-		r = handle_mmio_page_fault(vcpu, cr2_or_gpa, direct);
+		/* Don't let the MMIO lookup walk an aliased SPTE. */
+		if (!kvm_tdp_gpa_exceeds_root(vcpu->arch.mmu, cr2_or_gpa))
+			r = handle_mmio_page_fault(vcpu, cr2_or_gpa, direct);
 		if (r == RET_PF_EMULATE)
 			goto emulate;
 	}

base-commit: 4c9f462c7094c480144c98a942af7e935fa87a6a
-- 
2.53.0

