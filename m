Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798441505;
	b=iVMfKU9iAQo9Eq+y9bjL6r1ZJUlVa7nP8RU57pWFzEy14nW+nFhy/aMKXIeON9YJ2SpC
	 bBAfG4ab9DFoaKdYecVzmnu+d2RlJ0NeRMlwrqUMmX8t/exPODPBreYIjbxrfA0aPZXSV
	 cjb/3wCXG0/QkUYeWiLAN3iL5oR0YoVJkc8LoGddPhMHJJuOQLWtt8hteGN4YavD/oQXo
	 xiWISa7QVvI5wZFMnz0q91dBoRN7QDjd1jbgRicTXToDV0ZFnR5fYZu40W5dmUaZbacZ9
	 p182HCjOjCS+PREIZKQA+V1mW/z29TbDlb7nEPJ8uAXe56i8N5LJrGIU7SkhA3/S0+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798441505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zL/Dt64UWec2QvUtHMX4doykW1XIdcbglS6LaRPxW9Q=;
	b=UhtlI3somqneacPrCrTDzxj59mabnDHT9ww+J6nh4Jyg31VQBso9QxBPaoqocCV72zkW
	 guyRlHG3/cVyJL74xgemB3zHGB/jC9jXU944bEISx9CvNe+8wluELX63s8pXr7zTIykml
	 MpGsYmPgNnnzc0kru2FsNoIEDHP0JyyOcTsnpIJXT7kD77AobHUqB9Cr3fpV9WrEZCAtN
	 fWWTLhwHOVJ0hFmcM3vm8l9j/9aKMKYFdHDgPnIG60iJ9UqR3YVpOEChhqvYaMXKkmxeg
	 dXu610fMmwcZ9mwGmc7VpF98sQRciG4JOhuJ/BahM+TIGqXCa37cBunisKgHeyg5wcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XG+6LUgg;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00667606A31F
	for <kvm@vger.kernel.org>; Mon, 28 Dec 2026 07:05:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00667606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XG+6LUgg
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so45868295e9.2
        for <kvm@vger.kernel.org>; Sun, 27 Dec 2026 23:05:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798441503; x=1799046303; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zL/Dt64UWec2QvUtHMX4doykW1XIdcbglS6LaRPxW9Q=;
        b=XG+6LUggIhk6jH5Lp5F0HN+RYlDsoVZgGL6JVlzkAF2bDr/eiNDbYdPNygaMzeqhsd
         47TjuKph4b5kvmp+OA/nTSY3ZNGXM0+/aVma+8M588lY+OTq7pfGUUN0euA53vQ3YZep
         NvlCWSlR5qC66qu0P+O+yKvWtkDrkzZDLwGlryLMtqbdntWYZlFK3qPc8KqXbUYVxakQ
         gaxAOhnvjZRInK6v/zTaX12lmcixvZqr9Lx2MeGwsBABo7zkvM5eYx4leOeaddHB7D1A
         rE9hlCtR2cluM/3PeDRKMv8IicxWlBf2Cysf+++NcB4r614yc9E7JzENOPaN7q42uFq9
         5Ltg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798441503; x=1799046303;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zL/Dt64UWec2QvUtHMX4doykW1XIdcbglS6LaRPxW9Q=;
        b=W7wfcx4sgDQSfrQdFp5/osReROYU7Wkwo8O11jXzstMkwLcYFXQ7Iu7BIG6uWcypOg
         mEouIrHK41ZbFUpfLL3UyOfkXhr4WUseDh26QVTaIywGjnaUuiNv8gAuSur7x8EtVUon
         DCB2OZbXWVBeHQSz/hVWFh8PZqia8YmS3ORn0tVgclpldpunGB8e63bzWY+D3o1zai9I
         7L67Stn8lg6SU1smnCwMsU/aZ8lG5GGuFeucvMSCZlh/IG+ixQLgsVeVAyfLcLYzxt1b
         6IQA4fQCUyT/u67BSfl8NOzD+IBYhsAoJPS1RWyrMW2RGLtcPvZejajAr62hGK+RKXqY
         hvNA==
X-Forwarded-Encrypted: i=1; AL+hErGN+hdHazjERjzglg1Mvauokl91ar8E0MnvwOh6Atjm50xYVbqU1aKo9eTDHhvNXHBH87Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uEY+5pXW1/tR8+0i9X8yl4KD51NKs1Sl7CndM0lfAVGHgfw/koA
	JiUZ6Wx/X5fgqU8MaRu0HhriQ80/y4R7yE2P+AnGc85fJgi0wgLlkBaw
X-Gm-Gg: AZFdTZeqoVOHrnyStjWto0Yv1bC1o75TtiVQd/npX4pbFUkCUURgOtPgnGVh95OAKWT
	qq1mmcZ4kNIato6Hvn3gmXo0ycTOoSM7Q2jYbkI1Go4NDqDR4DWgc1tlTQT+x60WKgOf6ifwIH7
	nOdX71kiKLS4bfnCfIJ1mlP5o6JQPyHfu+fcCOTB6lKuc/+M6Xss8RJ24fA09FURZVE96fms4Dl
	7A5fBvdkFbDa2PSD5YITzrByU/JsU2Y7mKmJfM/T/YhCKX5UmppZTcrCIAIFGJ4XUvOMiW+DgHz
	UiL212g82F5LFLyGV25S/Qkubr8cb/dUiqukw6iSGTssuDmO7/cX5hBAqAv6YbgLEl75nPCbbRf
	ALN4WPmHQe/uS8/0pn3rKrlS8+PXF41/EUXpEzyeArMo0xdmHpzeApK45dCD3OMTsyb5jz3gph8
	J+TgRINNP3vj0j2ZiAvNoN7Y20vbBKVTFtfZ9Vas92/eul+4k6H5MUHQcnOciq/QhBm6zuCBgXv
	86yGAp17auw9G5Ltjhax/mJzI1AfE8ijsIAIqCWGrvZLQ0TnjYGzvVbcvBNZgNSHwbkRc4nyJPw
	tweG+kF/AbHjLHufI0xk79EfA80VTzXwrxkYDvjliJxetpbmSBXFmTd6DF8lrf9vnwc8RNLrPEX
	uOURYXayHYUsISQ==
X-Received: by 2002:a05:600c:83c4:b0:4bd:cf7e:566e with SMTP id 5b1f17b1804b1-4bdcf8c03e3mr287285085e9.15.1798441503115;
        Sun, 27 Dec 2026 23:05:03 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.54.245])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc9667de5sm354616215e9.3.2026.12.27.23.04.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:05:02 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: maz@kernel.org,
	Oliver Upton <oupton@kernel.org>,
	kvmarm@lists.linux.dev
Cc: Haseeb Ashraf <haseeb.ashraf@siemens.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Quentin Perret <qperret@google.com>,
	Mark Rutland <mark.rutland@arm.com>,
	D Scott Phillips <scott@os.amperecomputing.com>,
	Zaid Alali <zaidal@os.amperecomputing.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Shuah Khan <shuah@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Sean Christopherson <seanjc@google.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-doc@vger.kernel.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH v2 4/5] KVM: arm64: timer: Add KUnit tests for timer helpers
Date: Mon, 28 Dec 2026 12:04:15 +0500
Message-ID: <01d16e7f43f0c775ef51b5ef1a318d7f8812b858.1798440271.git.haseeb.ashraf@siemens.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1798440271.git.haseeb.ashraf@siemens.com>
References: <cover.1798440271.git.haseeb.ashraf@siemens.com>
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

From: Haseeb Ashraf <haseeb.ashraf@siemens.com>

Test the boundaries of the two helpers that far away deadlines rely on:
kvm_counter_cycles_to_ns() on both sides of the cyc2ns() overflow, when
it saturates and when a cycle is shorter than a nanosecond, and
timer_hw_cval() for expired deadlines and for deadlines just below, at
and far beyond 2^63 counts ahead.

Require KUNIT=y: arm64 KVM, and so arch_timer.o, is built into vmlinux,
and a bool depending on KUNIT alone could be set with KUNIT=m.

Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
---
 arch/arm64/kvm/Kconfig      | 12 +++++++
 arch/arm64/kvm/arch_timer.c | 68 +++++++++++++++++++++++++++++++++++++
 2 files changed, 80 insertions(+)

diff --git a/arch/arm64/kvm/Kconfig b/arch/arm64/kvm/Kconfig
index cecea08..85ef29f 100644
--- a/arch/arm64/kvm/Kconfig
+++ b/arch/arm64/kvm/Kconfig
@@ -57,6 +57,18 @@ config PTDUMP_STAGE2_DEBUGFS
 
 	  If in doubt, say N.
 
+config KVM_ARM_TIMER_KUNIT_TEST
+	bool "KUnit tests for KVM arm64 timers" if !KUNIT_ALL_TESTS
+	depends on KUNIT=y
+	default KUNIT_ALL_TESTS
+	help
+	  Test conversion of guest timer cycle deltas to nanoseconds, including
+	  overflow boundaries and saturation, and the hardware CVAL translation
+	  for AmpereOne erratum AC04_CPU_14.
+
+	  This is intended for developers testing KVM timer changes.
+	  If unsure, say N.
+
 config NVHE_EL2_DEBUG
 	bool "Debug mode for non-VHE EL2 object"
 	default n
diff --git a/arch/arm64/kvm/arch_timer.c b/arch/arm64/kvm/arch_timer.c
index 315d112..6c20ce2 100644
--- a/arch/arm64/kvm/arch_timer.c
+++ b/arch/arm64/kvm/arch_timer.c
@@ -21,6 +21,10 @@
 #include <kvm/arm_vgic.h>
 #include <kvm/arm_arch_timer.h>
 
+#if IS_ENABLED(CONFIG_KVM_ARM_TIMER_KUNIT_TEST)
+#include <kunit/test.h>
+#endif
+
 #include "trace.h"
 
 static struct timecounter *timecounter;
@@ -1836,3 +1840,67 @@ int kvm_vm_ioctl_set_counter_offset(struct kvm *kvm,
 
 	return ret;
 }
+
+#if IS_ENABLED(CONFIG_KVM_ARM_TIMER_KUNIT_TEST)
+static void kvm_timer_cycles_to_ns_test(struct kunit *test)
+{
+	/* 2 ns per cycle */
+	struct cyclecounter cc = { .mult = BIT(31), .shift = 30 };
+	struct timecounter tc = { .cc = &cc, .mask = BIT_ULL(30) - 1 };
+	struct arch_timer_context ctx = {};
+	u64 max = div_u64(U64_MAX - tc.mask, cc.mult);
+
+	/* cyc2ns() up to its overflow point, the wide multiplication after it */
+	KUNIT_EXPECT_EQ(test, kvm_counter_cycles_to_ns(&ctx, 1, &tc, max), 2ULL);
+	KUNIT_EXPECT_EQ(test, kvm_counter_cycles_to_ns(&ctx, max, &tc, max), max * 2);
+	KUNIT_EXPECT_EQ(test, kvm_counter_cycles_to_ns(&ctx, max + 1, &tc, max),
+			(max + 1) * 2);
+	/* Saturated, so that it can be added to the current time */
+	KUNIT_EXPECT_EQ(test, kvm_counter_cycles_to_ns(&ctx, U64_MAX, &tc, max),
+			(u64)KTIME_MAX / 2);
+
+	/* 1/8 ns per cycle: an unexpired timer is never 0 ns away */
+	cc.mult = 1;
+	cc.shift = 3;
+	tc.mask = 7;
+	ctx.ns_frac = 0;
+	KUNIT_EXPECT_EQ(test, kvm_counter_cycles_to_ns(&ctx, 1, &tc, U64_MAX), 1ULL);
+}
+
+static void kvm_timer_hw_cval_test(struct kunit *test)
+{
+	static const struct {
+		u64 cval, now, hw;
+	} cases[] = {
+		/* Expired: the counter */
+		{ 100, 100, 100 },
+		{ 0, BIT_ULL(63), BIT_ULL(63) },
+		/* Less than 2^63 counts ahead: the guest's CVAL */
+		{ 101, 100, 101 },
+		{ 100 + BIT_ULL(63) - 1, 100, 100 + BIT_ULL(63) - 1 },
+		{ U64_MAX, U64_MAX - 1, U64_MAX },
+		/* 2^63 or more counts ahead: counter + 2^63 - 1 */
+		{ 100 + BIT_ULL(63), 100, 100 + BIT_ULL(63) - 1 },
+		{ U64_MAX, 0, BIT_ULL(63) - 1 },
+	};
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(cases); i++)
+		KUNIT_EXPECT_EQ_MSG(test, timer_hw_cval(cases[i].cval, cases[i].now),
+				    cases[i].hw, "cval %#llx now %#llx",
+				    cases[i].cval, cases[i].now);
+}
+
+static struct kunit_case kvm_timer_test_cases[] = {
+	KUNIT_CASE(kvm_timer_cycles_to_ns_test),
+	KUNIT_CASE(kvm_timer_hw_cval_test),
+	{}
+};
+
+static struct kunit_suite kvm_timer_test_suite = {
+	.name = "kvm-arm64-timer",
+	.test_cases = kvm_timer_test_cases,
+};
+
+kunit_test_suite(kvm_timer_test_suite);
+#endif /* CONFIG_KVM_ARM_TIMER_KUNIT_TEST */
-- 
2.43.0

