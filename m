Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798303209;
	b=K8woAjheKP2f2KXRJu5KOf5fJXwbL6uQJWHk3M01k53BwQFLshYvDi9bzVeAJp1io01g
	 1Rb14vJwaan34B826rN0aEcbXe2IkR5Ak8qF57TOJhZtrWuJeucI+0s0z9wHPFu8aPMtK
	 m2ZRRDZ/4EiRD8u5Jy/iyOYndlwMe9UdpxZLEXvuGLTn2lfPvH4f+dX/yopLrFZjihAjb
	 bWwp14YTVhpgLRj0Q4sfvmAVvpvYIbFlj/4iH7YqjfrMougJhn4YuUQDnxxwpfO7OGRvc
	 BCJIC6u+0OXUYqtYd01oIKF67RA5v2v+yIe40gL0mABHYkCQHVgXZVAvoYLbpekqwMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798303209;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X7S9BNULButWm383ZZJ9IM0+T8uhD/NGf8c4rA1ytOI=;
	b=EJzZ3ppX4tAYwxHQMktcgGC/60+Nm8avV4+RlPobvp/S97ZLKfXWH7YHJpZSijCFaHnz
	 uqTi8LDDOW6n7TMmPLVIgDeDUO4p60OFUAITFLr0hCenmYMCEN5BAqKUAlDxk2rz//hIt
	 I6Saqq+06q2AREaCsO6tpaNdzi2LDWKuHKGJ/whxg3/GePzgqhIq34YDEL+aT//MXLljh
	 aA4zuEtCqYZLaFOnTL9iHOwqXX9rsVrQLNZLQURvuNZP6yTAxSgEOeXmhlO8SKYE6dJzI
	 KaUOJ4zf3EnN11HPDnHXfsR3FEORlzRneTh9L0jDbaTmxkDxSJo29BPP140+R0n7ciw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oxZAZT0O;
	arc=none smtp.remote-ip=74.125.227.130
Received: from mail-pj2-f2.google.com (mail-pj2-f2.google.com [74.125.227.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40C33606A31F
	for <kvm@vger.kernel.org>; Sat, 26 Dec 2026 16:40:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40C33606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oxZAZT0O
Received: by mail-pj2-f2.google.com with SMTP id 98e67ed59e1d1-3b532dd0fb2so912500a91.0
        for <kvm@vger.kernel.org>; Sat, 26 Dec 2026 08:40:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798303208; x=1798908008; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X7S9BNULButWm383ZZJ9IM0+T8uhD/NGf8c4rA1ytOI=;
        b=oxZAZT0O+/Q4R9M+xvXpMKiT+OKa3uCSOZwc943kFUJzer9t6kU3Tx44Y4TpvHIa7F
         pSdOELRmwerBtbCynYkjjRUin5wjAzv3lnOJUbOWc1d9hlNFqzQD2c2yhoB8MLwcIx4w
         UUuJrIemT/NBzPLc9L4b2kyTUC5XpiHQ0w1nVhP9U9U7kGu5XThqQocDGff0tD0WzRX8
         Oqtx2EaTv4oxp+eoK2WrDtHY3VtMjtIMubNlhwlyEonplTOFCOE0StTsfGFottUbByYd
         jEx5k72GzpZtgPHd+vKf+OhlZhxAGUXEGPYy7Y942BK3EcD2nDJHZbk9+wowkTJO+GqG
         NgPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798303208; x=1798908008;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X7S9BNULButWm383ZZJ9IM0+T8uhD/NGf8c4rA1ytOI=;
        b=iRslcoOw9C7OEmW/F4QkLNK+wJxVZM2lV8NtH0kYUIv4a+EC71M6CjWSyE3R6k4io/
         ReAncls/+F0LT5toBnMH3RmsZdDCyvqwR8gmE3xBzpEl5yzKET+o1pQo67C9b29enDn2
         qJMDTf9pD99QQHiXdoJ24jQajH4vuKsaJd8v8kcxg68ifqbrt5QpKCCDkFL+ZBEx3+Hi
         sRStCamxjOzF8RxWeTZ/UC7oLy0KAGmGK+xQE1smoi87bz1Ldi2QQE7mmAD29Q7jDcSz
         myHeEEjjQkm2NEpYwlyPl2Dnwezd4CQeszaDWnNSGMk3hraenORnlyRJLAPh7uWBji1K
         SA4g==
X-Forwarded-Encrypted: i=1; AL+hErG5Q9FUlngDbVHrIQAtqqMgosS5icFcOhQ/8nEcyQVf9j2SiMJAU6XasH0pM80KIo/dvgA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVEf33vWX4mKzxugZCTJaKXx+j9vv5x6ralWgyXpro0E6Qx8MV
	eChcFMhNMWpFpmcTjoJ+3zqg2ONjyLOJmjvOl11Y6J9seWVvG4LfqwLv
X-Gm-Gg: AZFdTZcJpY9Mg9L3v0FAF6fj9rewko9x1mszxdU6z7u0kuM6lf/CWVEC2SWCZupd6hm
	09HKE3+6E6J4DqCSG7WImNLxPLcZ7wm0l4vl/P/pCevAWgfPUljlRf57XcNxiWbSzKbMRRDMtp4
	sBtiFyDjR2WpwVznKgdjWn41HWkPIH2m6HHawdFU1hTXebsgPqmL8RId3aWhbddLMHlITlbFHti
	uQUFIkx73au4RyYaTi0VD7KbWefjYbGOPiJGohx+KGEbmU9PhWi/0ypn3JQmOFOg2TxYfuACZHV
	o3v5qRIkcExvTv4BPmoQZsj5PoXTIEQq+UtTS3polhCOpTNNsI0lYUHqbZNMnTSL/MIrWh0elzL
	yh5NVJZu+rAbZnTZfM9n3u0xUTiLon2p/uaedTB2kACPBcMxRyVH9KJn03RD6KuuKUnhQp9tgJy
	TK0O7bZRHZNaqfaTsixDa79Ti0/gvp9S+ROmpQXtHO+Zqe6731wPFeVMBkF9diwtanlxr4QgaeQ
	dP1w8LiiHgrTOuU1LbveZTrwQzQnjhH+cbHHL0AAR/85zRuEhDV8hMGn7OLyR0GFpu/z+RzRrkY
	o4p4skH2uwxI+/iDwOADwnCy1ohREXmYZ+eiegEwslrW4pTXbHNSnmrxL+WuEuHAl5tWO5vWLA4
	Bul92e+rp+ADtqlxNv2UQd0F9H6oDXA==
X-Received: by 2002:a17:90b:5282:b0:3bc:3119:e855 with SMTP id 98e67ed59e1d1-3bc3119e8b7mr3953322a91.18.1798303208393;
        Sat, 26 Dec 2026 08:40:08 -0800 (PST)
Received: from zihui.lxd ([137.132.212.135])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24629fbafsm16719448b3a.53.2026.12.26.08.40.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:40:08 -0800 (PST)
From: Zihui Guo <youzih27@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Cc: Chao Gao <chao.gao@intel.com>,
	Binbin Wu <binbin.wu@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 2/5] KVM: x86: Don't require a 16KB-aligned legacy bitmap base in {U,S}_CET
Date: Sat, 26 Dec 2026 16:39:56 +0000
Message-ID: <20261226164000.766825-3-youzih27@gmail.com>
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

kvm_is_valid_u_s_cet() rejects values of IA32_U_CET and IA32_S_CET
whose EB_LEG_BITMAP_BASE field (bits 63:12) is not 16KB-aligned. The
SDM has no such requirement: Vol. 4, Table 2-2 only says that the field
holds bits 63:12 of the bitmap's linear address. Chao tested on an
Emerald Rapids machine that the CPU accepts 4KB-aligned bases.

KVM does not intercept writes of the two MSRs when the guest has IBT,
so a guest can set a base such as 0x1000, but KVM_SET_MSRS then rejects
the value when userspace restores it, e.g. after migration. Likewise,
the nested consistency checks fail a VM-Enter whose IA32_S_CET field
holds such a value.

Drop the check, and CET_US_LEGACY_BITMAP_BASE(), which has no other
user.

Suggested-by: Chao Gao <chao.gao@intel.com>
Link: https://lore.kernel.org/all/ayuOxqqzcCo-7vtH@intel.com/
Fixes: 8b59d0275c96 ("KVM: VMX: Emulate read and write to CET MSRs")
Signed-off-by: Zihui Guo <youzih27@gmail.com>
---
 arch/x86/kvm/msrs.c | 2 --
 arch/x86/kvm/msrs.h | 1 -
 2 files changed, 3 deletions(-)

diff --git a/arch/x86/kvm/msrs.c b/arch/x86/kvm/msrs.c
index 0312708b145d..f266f692c33d 100644
--- a/arch/x86/kvm/msrs.c
+++ b/arch/x86/kvm/msrs.c
@@ -719,8 +719,6 @@ bool kvm_is_valid_u_s_cet(struct kvm_vcpu *vcpu, u64 data)
 	if (!guest_cpu_cap_has(vcpu, X86_FEATURE_IBT) &&
 	    (data & CET_US_IBT_MASK_BITS))
 		return false;
-	if (!IS_ALIGNED(CET_US_LEGACY_BITMAP_BASE(data), 4))
-		return false;
 	/* IBT can be suppressed iff the TRACKER isn't WAIT_ENDBR. */
 	if ((data & CET_SUPPRESS) && (data & CET_WAIT_ENDBR))
 		return false;
diff --git a/arch/x86/kvm/msrs.h b/arch/x86/kvm/msrs.h
index 9ff9c8964ab0..88f950bea0ff 100644
--- a/arch/x86/kvm/msrs.h
+++ b/arch/x86/kvm/msrs.h
@@ -131,7 +131,6 @@ int kvm_spec_ctrl_test_value(u64 value);
 #define CET_US_RESERVED_BITS		GENMASK(9, 6)
 #define CET_US_SHSTK_MASK_BITS		GENMASK(1, 0)
 #define CET_US_IBT_MASK_BITS		(GENMASK_ULL(5, 2) | GENMASK_ULL(63, 10))
-#define CET_US_LEGACY_BITMAP_BASE(data)	((data) >> 12)
 
 bool kvm_is_valid_u_s_cet(struct kvm_vcpu *vcpu, u64 data);
 
-- 
2.43.0

