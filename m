Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622065;
	b=3+auBUJezfXi9c4jHq+TlQB7y2+r/MstqwfmAiTR8ELTNJoLB8SNaDh/LDq4UKlgu5ID
	 F7Rn95v5Y5MFMzGDyZ7Lnx1hOB9Ywx1yJCTZYnVJNNbP689+SuvVu8V0izE8JxMfUHwdh
	 w894QTHhuSICCVNJRZ8TCg3Z/ztX0XXpmpk9ITbGzqOcEpRYR+biZiahqptPXexVHXyK0
	 y51DqKNgw9bN/bPYD1u4oLBSKdeUccp1lEaSvnxd3GFQOVu+ls6mWHeQOBXrmG2EAza13
	 mdN24zaYlLuq8KI3SLHhSIw4uWX0VK5KWSSPdCJ0XQbMhMwxZbX15N6r5BOXT6LF3Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622065;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bubXTICFrrHQFox4pPHzvBCwF7XbaAp6BCMy8OSRJk0=;
	b=Q3J03S8KHkENvKAOJb83G48Z/XweHI83ZVlzdKiXkVpKCD+9rxs6mtIOBFFwqy1tc6I+
	 Oz4l0z53nR5sidDTiO7UQqEGeXOLb9hd0LkHl5vHk3U7h64PKEN9klr2sFoDfnohgbtRp
	 PpN5K3eT1+AAKkDHLZaq3tj4wpuXQnfLE7omiQ/1caRAF618N7dpErIYX8mJaz+Lw4Ufo
	 uqsfaBF1tYWHy2lMK7MniIHMO+fZap7u5OshgAisqf+X3i5JULAOuKzWGGZZD8nPjH9CD
	 cS41+VZFTcPvTDjzXqrmUqvkGWOzUZOu1Cz5jfb7yT1Bu+Zb5oE3ypddyq5LDHMOR0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t1bP5lFz;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81324606A31F
	for <kvm@vger.kernel.org>; Wed, 30 Dec 2026 09:14:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81324606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t1bP5lFz
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so36690775e9.1
        for <kvm@vger.kernel.org>; Wed, 30 Dec 2026 01:14:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798622064; x=1799226864; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bubXTICFrrHQFox4pPHzvBCwF7XbaAp6BCMy8OSRJk0=;
        b=t1bP5lFzpa2tsSJO/ITm8OaYx4MBuTWj7spkmWwvW/bXTBRiDxa4vvIF9z2PiRjFCt
         f6eMgm1G/ea78RvOYSALsaFx/G1Jcz8HaTx1OZGRi7pk19v8rLceNbVRLSyWxg04qKAQ
         rjhzwMZ6zQrjST3JfR/bq1zgU+JSX1X2wXnGKOdcAno40j5aGsIK7NUJNEuXCOZQ2rAR
         RxNt7iewQX+gDpiovhlivzyaWE8cwEmUPzaRHl895X26Mj5PEoxxXBCknuNSEYU0Nrlb
         xypw3B3+BBzlMeFGQQ4o15FwbSlOT71bzxn/rcpejkoi3T0BX6LCyYjopeIWuoqlMK+V
         ZZlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622064; x=1799226864;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bubXTICFrrHQFox4pPHzvBCwF7XbaAp6BCMy8OSRJk0=;
        b=UgA02Rs8GNWWSu+91qJ+u2+Zpvfctr9vGBCPGTo8r84nht7o97Qt4LtZWmfne7DsXW
         WXWsVBYmKB66x6PLkUPkbKrHTpxicctQyK4mV4+Ca65siFWKdMG9Jp6PrAAKK38x18fN
         EtF76d8qq54mNE1QSIBDZAEo4XH+jDeJsfwJ067jrpuwpucTphq2xVXTktue1bV2la+M
         OUuoaanTPKVS7kuTn59Dno+CRheZKdOcgqA2fnwInyIvr75rW5rn6v6kQRhUi2iXBVcN
         sAvpGcUBP8DRtuYRbFeAmu72kbgJxTqM79wlsWM7mzrn4R8DrYGQm8II1ina7N4ZDBXG
         xV6w==
X-Forwarded-Encrypted: i=1; AL+hErHmVc59CAkpNSB2olxG1B/SBUCHeKTEXQMWOyg+bf3PXwkVsAhT/X24Hg7bYx0kCMvF5vg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEn0MKq7rd+nB3dCMt6VqgYUOCZjmeCBfuZ7GjpIa008qiHaOcl
	P1CwxKKhuXNUfMpcwbkzfMRIDdugP0ikonGnLc6SeZBJPuTr1jRDuXn8
X-Gm-Gg: AZFdTZfxXBNzisqvzOCk4JjezMqL5xFoaZsrHk4TJXtJQ+u8bw+uR5M8T7c3oTE20lh
	uPOTjdvckqY4X8WFRAKVB1mKppUkd4aq2+r+8NFFoRW9yQTTpWhk6ezJJLqVc0gv9rgPv7cif8O
	f/Hh9KFt5hfRvuLWyto6h4Ey8cPHdJicwpDBbQDFcQDLZVB/1wyfKo07BFN+dDv31K93w0z5MPN
	yr1Mzss7RyVBsqOmu4vCu3eONBpV9qHCeHhudrI59GrKkzAe/D2J6BL4AMpHD8iFdb8vCdQlYdk
	E1vGjSuceWcgZSLOYurVv/Hny0EgBm6DuSgHCuniJUpn80dOVxraLCrFcEr/5bECxTVlVlOP+71
	HRRK2diDY+CK9ZNz1zkWLRc07hgOsEJrHy6jJ02CgSh+ig0IRZQc3kQAcrvwmfosH+BloyDVXBC
	IQ+oWngVGOhAbbxqJIhDXWOsaavh2C+Iw9Uy6NNgl+NdM15xevImh7ytv8Dvv/g3hjR8ZOm+qFu
	hG1X+I5VA3W/szRW7ubTetd2O4JA63EvMZRftmQap97CxaxEVLe6tYrMTbiVHIPjUX0wkKd+47f
	gL+6HQcVkOR1B89iu4stJLh9muuY/pa7r1wmpICGuYulWIYhEMWZLU7WpZUqYEUnBuuwzqHNNuC
	8gyVAN3kB1ysfaZU=
X-Received: by 2002:a05:600c:474c:b0:4bd:9564:39cc with SMTP id 5b1f17b1804b1-4bdcf8b197emr386911975e9.20.1798622063920;
        Wed, 30 Dec 2026 01:14:23 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.39.253])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bddfe1fc2fsm346351305e9.0.2026.12.30.01.14.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:14:22 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Marc Zyngier <maz@kernel.org>,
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
	linux-doc@vger.kernel.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH v3 4/4] KVM: selftests: arm64: Test timer deadlines 2^63 counts ahead
Date: Wed, 30 Dec 2026 14:13:47 +0500
Message-ID: <20261230091347.346701-5-haseebashraf091@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230091347.346701-1-haseebashraf091@gmail.com>
References: <20261230091347.346701-1-haseebashraf091@gmail.com>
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

CVAL is compared with the counter as an unsigned 64-bit value, so a
deadline is not met before the counter reaches it, however far away it
is. AmpereOne erratum AC04_CPU_14 inverts the condition when CVAL is
2^63 or more counts ahead, so that, for example, an all-ones CVAL fires
at once.

Program enabled, unmasked timers just below and above 2^63 counts ahead
and at all ones, with the counter at 0 and at 2^55. Check that CVAL
reads back, that ISTATUS stays clear, and that no interrupt is taken
when the vCPU is migrated to another physical CPU and reloaded. The
condition is evaluated as soon as the timer is enabled, so the test
does not wait.

When the host supports NV, the selftest library runs the guest at EL2,
so this also covers the timers of a guest hypervisor.

Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
---
 .../kvm/arm64/arch_timer_edge_cases.c         | 58 +++++++++++++++++++
 1 file changed, 58 insertions(+)

diff --git a/tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c b/tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c
index d46799f..0681e8d 100644
--- a/tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c
+++ b/tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c
@@ -605,6 +605,63 @@ static void test_set_cnt_after_tval_max(enum arch_timer timer, irq_wait_method_t
 	local_irq_enable();
 }
 
+/* Enable the timer with 'cval', which must not be met, and check it holds */
+static void check_cval_unmet(enum arch_timer timer, u64 cval)
+{
+	set_cval_irq(timer, cval, CTL_ENABLE);
+	isb();
+	GUEST_ASSERT_EQ(timer_get_cval(timer), cval);
+	GUEST_ASSERT(!(timer_get_ctl(timer) & CTL_ISTATUS));
+
+	/*
+	 * Exit and reload the timer on another physical CPU. A HW timer that
+	 * wrongly fired is injected on the way back, and taken as soon as IRQs
+	 * are unmasked.
+	 */
+	local_irq_enable();
+	userspace_migrate_vcpu();
+	isb();
+	assert_irqs_handled(0);
+	GUEST_ASSERT_EQ(timer_get_cval(timer), cval);
+	GUEST_ASSERT(!(timer_get_ctl(timer) & CTL_ISTATUS));
+	timer_set_ctl(timer, CTL_IMASK);
+}
+
+/*
+ * CVAL is compared with the counter as an unsigned 64-bit value, so a
+ * deadline is not met before the counter reaches it, however far away it
+ * is. Some HW (AmpereOne AC04_CPU_14) inverts the condition when CVAL is
+ * 2^63 or more counts ahead. That is visible as soon as the timer is
+ * enabled, so nothing needs to wait here.
+ */
+static void test_timers_far_ahead(enum arch_timer timer)
+{
+	u64 margin = msec_to_cycles(1000);
+	/* Valid counter values for any counter width */
+	u64 cnts[] = { 0, BIT_ULL(55) };
+	u64 cval;
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(cnts); i++) {
+		/* Just below 2^63 counts ahead */
+		local_irq_disable();
+		reset_timer_state(timer, cnts[i]);
+		cval = timer_get_cntct(timer) + BIT_ULL(63) - margin;
+		check_cval_unmet(timer, cval);
+
+		/* Just above */
+		local_irq_disable();
+		reset_timer_state(timer, cnts[i]);
+		cval = timer_get_cntct(timer) + BIT_ULL(63) + margin;
+		check_cval_unmet(timer, cval);
+
+		/* All ones */
+		local_irq_disable();
+		reset_timer_state(timer, cnts[i]);
+		check_cval_unmet(timer, UINT64_MAX);
+	}
+}
+
 /* Test timers set for: cval = now + TVAL_MAX + wait_ms / 2 */
 static void test_timers_above_tval_max(enum arch_timer timer)
 {
@@ -831,6 +888,7 @@ static void guest_run_iteration(enum arch_timer timer)
 	test_timers_sanity_checks(timer);
 
 	test_timers_past_counter_wrap(timer);
+	test_timers_far_ahead(timer);
 	test_timers_above_tval_max(timer);
 	test_timers_in_the_past(timer);
 
-- 
2.43.0

