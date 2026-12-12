Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797055995;
	b=vfjSE/S0J8Y7g6x260pulb+MDBPytdAI0OMhPw4WjQTWz/58AylVmb7W4PX8/nVZop//
	 eOyh+3SENxi1Zy3s0bdWvPKZcTN/TS/srh2rQiUn3rHaVKMFPTXrCbKFaoGOAhKPwsgYP
	 dQcdZfpeuH44OYtQ1qSmvCkLHrZlLNTU7hv6XY3ThgeWHK8U1BYlMwxtChPCFVFJbw1zI
	 7bC6QoCkD3BydfUcoDF18Qz5ZosHAaLuSjX+cBsPSI4E+Pa3OE2eA6PzqByGU6K35Yxxp
	 EpCHbEyLkIGL7EE6kKDcOydZSyVsrjX8iBfF0nGh5Bsv9GjGQ3ktaYAjYp0YooiUNlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797055995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1S7nCT8hVoZkOmGe06YTW/beVOwSChcxiFOguRjVmD0=;
	b=ItwNwBZBynpHi6bdyDygRihmojPxr0CV6knBlhkL1dI/YDKAn4rFa+506H4KEyU573vT
	 97tbfF0oBfO/PhuXK7oYBqIQeyjpKN8SHXIHe0F1c+I6x8ACwiWATAUeNQuM/L3YwrycG
	 hwQd3008ebt6Ghu9JNkfwOK2VACEct94gHbrdvoOHF8kHab79N/M/mEOLvhFel9LF3fYy
	 Q3Exj3qhDhoWOPcODPV5UUY/nSAjWcVgBA9n2il1QOrufJajD87V7xtgUnAZdndULRcGh
	 4Pb2kW2KFyuNtzQRPEEogR+0qg2iirFYzX1HbBoiTHg5xUfcGDyN3YP13K9eYsehL6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nvCDf1+c;
	arc=none smtp.remote-ip=74.125.229.135
Received: from mail-dl2-f7.google.com (mail-dl2-f7.google.com [74.125.229.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92960606A69B
	for <kvm@vger.kernel.org>; Sat, 12 Dec 2026 06:13:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92960606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nvCDf1+c
Received: by mail-dl2-f7.google.com with SMTP id a92af1059eb24-139b659a45eso334263c88.1
        for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 22:13:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797055994; x=1797660794; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1S7nCT8hVoZkOmGe06YTW/beVOwSChcxiFOguRjVmD0=;
        b=nvCDf1+cQ/9Fr4iF1khGzJUQusFG4SznIaUP27wtNfXcifVhimF0jth7ZS0enTDWZm
         S1J2BmV2VEDgAC0rTnA/+ZoQdBd/nYLR41espbbAgL4CJvawhhanbRYNluIxJCOyVoxt
         uhcZUeMcMwSB0ZdDm6IzjXndwf1v0OQmcWIjhOSKyqX/jwwEmbNW1reb/CXrc504271C
         k/Y/5d5nyKWfH0VSCBVOSOlQ8nTdgYf8QsyTGu2eojSkVs1Ae1uAuV7gneqk3njBxFPi
         iaEGcDidnNMqHp1uy7fkMHNG34s5zfucp7jKnNt9gJvA8KzWlyHCViHiGGBzi8vrvL+1
         0+Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797055994; x=1797660794;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1S7nCT8hVoZkOmGe06YTW/beVOwSChcxiFOguRjVmD0=;
        b=RlmmrsxVQWdIVgQOTQhj+EAekLyLZyk3tdeeG28AnsAoyKlNd9UGRlTgQBN+z0EmZA
         eGMqy8XM3/lECWFdlhS/JOykyoRsp17bV3W89CsfOh328eQaxjDEYzsKoL82tDMCTpNi
         NavQg5E1neIbTvNIYgoUAWSap17ROBcJq7b8tT65B6ytws+gf+8vEGHVIoXmHI7dr2p9
         FOUykoDyq1WsLMBQLq+2CY9HohfzDlvbKoNxqufzuHx2d+MI1JHEvOBWgHRah7xC3OIu
         B2CTn30NblTfIvpPk5zOqjh4JXVibvEh036nzgXiz8oNAwwxLTel0pg7SrJnBSKo98Fh
         ER8g==
X-Forwarded-Encrypted: i=1; AL+hErGr8RrCXdbly/DGz9MJHKoKPsH4OXmdQAhSgPg73Z3CmRPOcnHTqBMYk+q6yiHg1kQCFGU=@vger.kernel.org
X-Gm-Message-State: AB4q+uETNLB8Y+RG5T9I5wiIMd/BqeHVsLhp3mxKx56gGbKXsHYdDxFh
	b8tMS5+T6LMpoJyundx6iyro1KAEqpo8RuL28Km+tlWHEW82Rtza+NYm
X-Gm-Gg: AZFdTZdsmwaotm/I8qCz1mScYhsDJ7zLs3MFw+JJnjvgcZgKY4VXlANBN0HPOLB7ogs
	vFPdB0tgeY8hnPMNv7SP3RhLAbT0HPcFUwWS5i38GQmrm3vwW5f0L6aAAdwLz82Cfnp8aslnPvz
	Sn9ZiLgjkSwz1NL78Ew5hBECZ4FwrlQ6FZNy6Vmv1C6yH86bwJoSlEPoWq1hT0oeAOZ9ajT57L0
	KT5xF1edjs3LBf0pZv3oP+faw4XO0VnBVmyFlj2UfO5mPbIeFGkuJj5BxA2csVUoUN5Yhq4bJQL
	e8NcErkwXjHQZIBz+IEazigmiwMYIEBIov+5xds6DSCa7meCaKfK9pjULC4AVghkwCX/8UU0svj
	D2+XHsrkiHpkVCCwMYHtLfrX2kIE5jO6D7swjElw1sUI+4wKzIMEvIj5bnLD61pr6gcalxBYCpF
	XKmKXPJ976kYcqwvvEE1Leq31eyRlcaVOoUL6MnB8LT5bgBc/TjcRji4hHyeFwdLIDvgP69Zp57
	zg0Xga2oyCLFY/zRPtlDP0gbDVvw7qYZjbEiAi8L9THHbuJLBUJT4Nvg0+PKIJjTsV5uI4mzjPS
	LTzBgePheb29aeBiMsJKKNS/4VTvkBzjgfGBbWn9PwqBzjJAI+vfXkA+0OkOVyBm9/t8bMB8vnJ
	83GzwDA6hteRIQWguI3gwcy+GV95V
X-Received: by 2002:a05:7300:238e:b0:387:3248:15d4 with SMTP id 5a478bee46e88-389f61e2cf6mr998193eec.4.1797055993607;
        Fri, 11 Dec 2026 22:13:13 -0800 (PST)
Received: from zihui.lxd ([137.132.218.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622170382sm2853207c88.15.2026.12.11.22.13.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 22:13:13 -0800 (PST)
From: Zihui Guo <youzih27@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Cc: Chao Gao <chao.gao@intel.com>,
	Binbin Wu <binbin.wu@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 2/4] KVM: selftests: Test non-canonical values of IA32_S_CET and IA32_U_CET
Date: Sat, 12 Dec 2026 06:13:01 +0000
Message-ID: <20261212061303.3478504-3-youzih27@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212061303.3478504-1-youzih27@gmail.com>
References: <20261212061303.3478504-1-youzih27@gmail.com>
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

Add msrs_test cases that write a non-canonical value, BIT_ULL(63), to
IA32_S_CET and IA32_U_CET with IBT enumerated, and expect #GP on the
guest's WRMSR.

KVM passes both MSRs through when the guest has IBT or SHSTK, so the
guest's write is checked by hardware. Also verify that KVM_SET_MSRS
rejects the value, which is checked by kvm_is_valid_u_s_cet().

Suggested-by: Chao Gao <chao.gao@intel.com>
Signed-off-by: Zihui Guo <youzih27@gmail.com>
---
 tools/testing/selftests/kvm/x86/msrs_test.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/tools/testing/selftests/kvm/x86/msrs_test.c b/tools/testing/selftests/kvm/x86/msrs_test.c
index f7e39bf887ad..103ec7eff703 100644
--- a/tools/testing/selftests/kvm/x86/msrs_test.c
+++ b/tools/testing/selftests/kvm/x86/msrs_test.c
@@ -57,6 +57,12 @@ static const u64 canonical_val = 0x123456789000ull;
  */
 static const u64 u64_val = 0xaaaa5555aaaa5555ull;
 
+/*
+ * Non-canonical with both 4-level and 5-level paging, with bits 13:0 clear so
+ * that only the address makes a write of {S,U}_CET invalid.
+ */
+static const u64 cet_noncanonical_val = BIT_ULL(63);
+
 #define MSR_TEST_CANONICAL(msr, feat)					\
 	__MSR_TEST(msr, #msr, canonical_val, NONCANONICAL, 0, feat)
 
@@ -307,6 +313,17 @@ static void host_test_msr(struct kvm_vcpu *vcpu, u64 guest_val)
 	TEST_ASSERT(val == reset_val, "Wanted 0x%lx from get_msr(0x%x), got 0x%lx",
 		    reset_val, msr, val);
 
+	/*
+	 * Hardware checks the guest's writes of {S,U}_CET when the MSRs are
+	 * passed through, so verify that KVM rejects a non-canonical value
+	 * from userspace.
+	 */
+	if ((msr == MSR_IA32_S_CET || msr == MSR_IA32_U_CET) &&
+	    vcpu_cpuid_has(vcpu, msrs[idx].feature))
+		TEST_ASSERT(!_vcpu_set_msr(vcpu, msr, cet_noncanonical_val),
+			    "Expected failure on set_msr(0x%x, 0x%lx)",
+			    msr, cet_noncanonical_val);
+
 	if (!has_one_reg)
 		return;
 
@@ -388,6 +405,8 @@ static void test_msrs(void)
 		MSR_TEST2(MSR_IA32_S_CET, CET_ENDBR_EN, CET_RESERVED, IBT, SHSTK),
 		MSR_TEST2(MSR_IA32_U_CET, CET_SHSTK_EN, CET_RESERVED, SHSTK, IBT),
 		MSR_TEST2(MSR_IA32_U_CET, CET_ENDBR_EN, CET_RESERVED, IBT, SHSTK),
+		MSR_TEST2(MSR_IA32_S_CET, CET_ENDBR_EN, cet_noncanonical_val, IBT, SHSTK),
+		MSR_TEST2(MSR_IA32_U_CET, CET_ENDBR_EN, cet_noncanonical_val, IBT, SHSTK),
 		MSR_TEST_CANONICAL(MSR_IA32_PL0_SSP, SHSTK),
 		MSR_TEST(MSR_IA32_PL0_SSP, canonical_val, canonical_val | 1, SHSTK),
 		MSR_TEST_CANONICAL(MSR_IA32_PL1_SSP, SHSTK),
-- 
2.43.0

