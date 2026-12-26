Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798303211;
	b=A0wnv9sXM1DSaxCErtm+Nqa1QAjx9ROmZOTT611grSHf1Uj9BHKbAPBRdad3Ep10Rc0J
	 12nBd0Y4/B1Kf7tr0SucPAzpSTbMjM+KOJp0uq6GW9cRQst3x0JqbVtqH7P5EiopZcg8j
	 nh5CiDxgVmaOJjwkedhEVl1Lm7kyPLlV0h9n0mxnhvqiHL7zW5raNFHV6XWuk2wNuM9lc
	 uPlgrELpcBWyXPOTkj/PdfaMf1XBla8yplgzgFaANAuFYDNERL8thsbytxHV9VuKF8wL7
	 7TdN9hJZR0s6rilAM66vJ0IoeBl4DSb5UOoAj51MkNPzuw6IqF/2wCQY9dxnRlVTLOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798303211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=s974i1Uq6/5rly8vhlVHchMvHzXaSCpg26woqXTyvD0=;
	b=u9THSLjq/rvB6qUWnfNa65NWczSLK1OdWdsKdUemnxZY+33d1nPAVbyBChyNvsEt39UK
	 RLY5pi0oPKN8fPfKMoiVhXbjAvXMgFkMN/uuXgnsGbvKzTsETmGEtFg2hz0KTTHGr6JSz
	 T5sNJhhu3+rH2nltYpqNhq3Nw8FCN4oDAIuIbxaTRCQK9KBpdfMzeTfg8IvTrUmEnKDaX
	 nOZPsmFdPiWOoj/PF93PzG+njxh4HOcUOYwhG8OemXVWQOZB33QuEwr/GvMn2to03c6T8
	 GKFiE0FeENstsDv4TlrWl1TF7W0GAy+JRpVwDlwdcE21Yh2yGVBt49bnt/fjRAPp66w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LG1VA7om;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53B6B606A324
	for <kvm@vger.kernel.org>; Sat, 26 Dec 2026 16:40:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53B6B606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LG1VA7om
Received: by mail-pj2-f8.google.com with SMTP id d9443c01a7336-2f59daa6f98so30606215ad.1
        for <kvm@vger.kernel.org>; Sat, 26 Dec 2026 08:40:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798303211; x=1798908011; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s974i1Uq6/5rly8vhlVHchMvHzXaSCpg26woqXTyvD0=;
        b=LG1VA7omzsNcBdfJet2K6jpakXJ3v2LU669dEhYXyWLqsbYU+awBIUprBDjnj4OP9U
         E/KMcOvlGOhqDE/86qofwUAGULptVMRcT2LgAgwzycwjqEeRiYdrcitc3j4TwO+lzs9g
         D/lB2G2QKiqZyrLuHN5rWFxGFxfvpqsI4Wea9EqZHkaPMTrQ7If9qFbK6LMaCWToqUjB
         VMVnanwRuNpe7JJsO32jVvbQH7cCbtXZrXVoiP6WnrQSafDQnJEUB6bz4Rmiri2tgDPb
         xMOtBVd1UQ0P7I8Nr0XypefRLqRKMt+NTb65y9vf+Mv+gU5qcRPZV9uKY7CYyQ4HTVT+
         9cbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798303211; x=1798908011;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s974i1Uq6/5rly8vhlVHchMvHzXaSCpg26woqXTyvD0=;
        b=hL5Bd6vLw1C2oLLEkUYoMOJHqSBovzhiDxhARY7czjUfV8wt8xHVek69ZYzyAwHvC1
         5tijsR+J6XAHKuyubfB2+LuZn9snO+sUJBm7lBN0/bjy4wBh0pQ9/7BPYeGRt4m3EcP7
         bvtpTiS6RmB+mjr+2nbsb7IlUHTkj+jZpDJ+qhmv/yjrHBs7GceGRRLavuAZ7zAqtfG9
         TEHEy+vqkt1RD50OQ5Khb+3HpoIxspwbNDBqa+iRZ/0PfijjWMxMS+ooKN/aPk7LpYKp
         hzaOhPu2LuOFv5YjcUunKUx0f2CQgtlXc2wyd1O8uJyNc/9shrncrAaUrnF8YiQZf6Kw
         W7eA==
X-Forwarded-Encrypted: i=1; AL+hErGmi67fIJ7tmSJdb1ajpspMCpKtxMrdFXNGQU8griziY9EnWw2PJnS6FAZvwzY1q0h3xrU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMVKtvfgSmDm6wPJTOQClUtNJWIZ7wIjpozKe5vWIwRMpuZc3G
	0hXNYNDbg6t6Jy8fz6LptTjFCGQBPhjSJnaZdpQY7vfHR+2NxPRiKxekTbC9JDdw
X-Gm-Gg: AZFdTZd4p774+T+upDrWNZ+WaFDEK11qbJh8vHn03yVyt4xPyHim5MbDuwF+Sg157aM
	Y/lfe8DYD03Qwcrso8XYw162hA+0nB9gHXoerBKf5AhS8nc3sdFr/FtxH7eaFSDYvoEWVA3+5FW
	ZSRMJ2j4Mxj2ELv9g4NOCXLkmEPoigUn6swknyTVA5OJpiHmAZ9bswj1dVwvMvrQR62XG7vThm5
	5GnnSno6pqJyqMO/Oz8b3G+Q6cVBam5zYbfAD5W1ZQCenbsnKVweDEY64Lp3SVgGVZGPzAhb2av
	k4NHUkn3xCTRCU99DWUGbt7eIckDY3xx1+GKPH7da2XKU3nKMI8yGKGXGvZOaKfWJz6/2XlSRqv
	VvKoOU6N+A52/sEw/5wmEOnDVcTUW7LYQh4Bh96qM6p+0WXF3dLOGcQQlcG2CzU1zYQvOAQKLYS
	q58L5DDZQy2Fcd4tEJfCedP1DxafaADE1Ci5TMtbYhJgdlDTwa+ux9AM8ZhZZotVYjn07jX6IVQ
	ZQH9sqMtrG1jbADqEQVdfTijIEyQxq0c8xbHu7racjAkrXzoBZ4D7/arO8/rQM2jWj2M4lrI45j
	VlK18639wm5af4HEsY5fJlPRDcfOVOPMi9akw1Uwvtd3XmNW/2FQbVbAih4H+6Leae7Ku3XKYOU
	0CJSEMAZ5IjQlM/UN+thMqBpIhm4R
X-Received: by 2002:a17:902:e5c4:b0:2f0:39c6:8ec8 with SMTP id d9443c01a7336-2f771d4aa5amr136073415ad.2.1798303210519;
        Sat, 26 Dec 2026 08:40:10 -0800 (PST)
Received: from zihui.lxd ([137.132.212.135])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24629fbafsm16719448b3a.53.2026.12.26.08.40.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:40:10 -0800 (PST)
From: Zihui Guo <youzih27@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Cc: Chao Gao <chao.gao@intel.com>,
	Binbin Wu <binbin.wu@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 3/5] KVM: selftests: Test reserved and non-canonical MSR values from the host
Date: Sat, 26 Dec 2026 16:39:57 +0000
Message-ID: <20261226164000.766825-4-youzih27@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261226164000.766825-1-youzih27@gmail.com>
References: <20261226164000.766825-1-youzih27@gmail.com>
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

Add msrs_test cases that write a non-canonical value to IA32_S_CET and
IA32_U_CET with IBT enumerated, and expect #GP on the guest's WRMSR.

KVM passes both MSRs through when the guest has IBT or SHSTK, so the
guest's write is checked by hardware. To test KVM's own checks, also
write the reserved value of each MSR in the table from the host, and
expect KVM_SET_MSRS to reject it.

There are two exceptions. The reserved value of MISC_ENABLE clears
read-only bits, which KVM allows for host-initiated writes, so skip it.
TSC_AUX on AMD drops bits 63:32, so expect a truncated value there, as
for the guest's write.

Suggested-by: Chao Gao <chao.gao@intel.com>
Signed-off-by: Zihui Guo <youzih27@gmail.com>
---
 tools/testing/selftests/kvm/x86/msrs_test.c | 46 +++++++++++++++++++++
 1 file changed, 46 insertions(+)

diff --git a/tools/testing/selftests/kvm/x86/msrs_test.c b/tools/testing/selftests/kvm/x86/msrs_test.c
index f7e39bf887ad..2a962b7c0eb7 100644
--- a/tools/testing/selftests/kvm/x86/msrs_test.c
+++ b/tools/testing/selftests/kvm/x86/msrs_test.c
@@ -57,6 +57,12 @@ static const u64 canonical_val = 0x123456789000ull;
  */
 static const u64 u64_val = 0xaaaa5555aaaa5555ull;
 
+/*
+ * Note, clear bits 11:0, as otherwise a write to {S,U}_CET would be rejected
+ * due to reserved bits being set instead of the value being non-canonical.
+ */
+static const u64 cet_noncanonical_val = NONCANONICAL & GENMASK_ULL(63, 12);
+
 #define MSR_TEST_CANONICAL(msr, feat)					\
 	__MSR_TEST(msr, #msr, canonical_val, NONCANONICAL, 0, feat)
 
@@ -315,6 +321,41 @@ static void host_test_msr(struct kvm_vcpu *vcpu, u64 guest_val)
 		    reset_val, msr, val);
 }
 
+static void host_test_reserved_val(struct kvm_vcpu *vcpu)
+{
+	bool is_supported = kvm_cpu_has(msrs[idx].feature) ||
+			    kvm_cpu_has(msrs[idx].feature2);
+	u64 rsvd_val = msrs[idx].rsvd_val;
+	u32 msr = msrs[idx].index;
+	u64 want, val;
+	int r;
+
+	/* Skip the checks if ignore_msrs is enabled, same as in the guest. */
+	if (!rsvd_val || ignore_unsupported_msrs)
+		return;
+
+	/* KVM lets the host change the read-only bits of MISC_ENABLE. */
+	if (msr == MSR_IA32_MISC_ENABLE)
+		return;
+
+	r = _vcpu_set_msr(vcpu, msr, rsvd_val);
+
+	want = fixup_rdmsr_val(msr, rsvd_val);
+	if (!is_supported || rsvd_val == want) {
+		TEST_ASSERT(!r, "Expected failure on set_msr(0x%x, 0x%lx)",
+			    msr, rsvd_val);
+		return;
+	}
+
+	/* The value is truncated, not rejected, e.g. TSC_AUX on AMD. */
+	TEST_ASSERT(r == 1, "Unexpected failure on set_msr(0x%x, 0x%lx)",
+		    msr, rsvd_val);
+	val = vcpu_get_msr(vcpu, msr);
+	TEST_ASSERT(val == want, "Wanted 0x%lx from get_msr(0x%x), got 0x%lx",
+		    want, msr, val);
+	vcpu_set_msr(vcpu, msr, msrs[idx].reset_val);
+}
+
 static void do_vcpu_run(struct kvm_vcpu *vcpu)
 {
 	struct ucall uc;
@@ -388,6 +429,8 @@ static void test_msrs(void)
 		MSR_TEST2(MSR_IA32_S_CET, CET_ENDBR_EN, CET_RESERVED, IBT, SHSTK),
 		MSR_TEST2(MSR_IA32_U_CET, CET_SHSTK_EN, CET_RESERVED, SHSTK, IBT),
 		MSR_TEST2(MSR_IA32_U_CET, CET_ENDBR_EN, CET_RESERVED, IBT, SHSTK),
+		MSR_TEST2(MSR_IA32_S_CET, CET_ENDBR_EN, cet_noncanonical_val, IBT, SHSTK),
+		MSR_TEST2(MSR_IA32_U_CET, CET_ENDBR_EN, cet_noncanonical_val, IBT, SHSTK),
 		MSR_TEST_CANONICAL(MSR_IA32_PL0_SSP, SHSTK),
 		MSR_TEST(MSR_IA32_PL0_SSP, canonical_val, canonical_val | 1, SHSTK),
 		MSR_TEST_CANONICAL(MSR_IA32_PL1_SSP, SHSTK),
@@ -471,6 +514,9 @@ static void test_msrs(void)
 
 		vcpus_run(vcpus, NR_VCPUS);
 		vcpus_run(vcpus, NR_VCPUS);
+
+		for (i = 0; i < NR_VCPUS; i++)
+			host_test_reserved_val(vcpus[i]);
 	}
 
 	kvm_vm_free(vm);
-- 
2.43.0

