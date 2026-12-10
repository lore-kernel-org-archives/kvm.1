Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912045;
	b=iJFmg+V0b6UF7B+eVAX3W7sSYHQVaxNnfuNWaBTAM2+Dj9myAUuQ3JMBToHo1BQBPkZs
	 u6RJaOl/+VSkK4dNlbnTghSXMUOmgXGKz09agqx2M2aIY0lHkBbPv6W8W9ekZRIFmWvtU
	 +tXrEhbAZ41cZSNVrEPlSLHWL4ekET3w5vtIv0KwmvcuIFwYR7MfbflDq5drMnxagdtMk
	 5QysT+b9x4DXpZbT5UMaSbYEp6axRNMTEqhKEnSc4VpSR073VP4Ht/88kVfTaxdstiyZY
	 FeLjGl7TlUaJfaeyP9F9++/IPAm6841oRoxM8O/TNDn863zMr+jr6DlK7e2ah8uvwSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912045;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=A2IUibF3zCYJeOgEyvWgGNxnGmZzviFRA295/h5AceE=;
	b=in++TbjJn8tMgntMAiEZD38H5abHnBYv4GcKTKz+OTCFoKtOK+yXVqTA48Jhncx4Czkj
	 DgZUV1uLyA0u0Qs9NabHaHhAAYvKwzQ3gAyLdG8168mVnLXf8gX1LX1U9C8/fvJ3rpe1P
	 5GVkWH9+XCvv0Vi2FSUIqNcgm8XNBt0ZXRjrI4OqN1oY9xsV0JWXugXkVMnfEJz3Jga9d
	 1Bewe8NhzZkuvtcy9PRq5Cq1tryEysXbO/MY1Mb7zyWnR8Xz4o2xqhRnWlSLYWzF5yLKH
	 c0Ayiu28ci1D/ln1pJ7XTiEBcvMTGKmMFq6NgQIkGScwl9XiV6z+vIY0u3jYf6pFSSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CMw69Ew0;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2389606A330
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 14:14:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2389606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CMw69Ew0
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso18590255e9.1
        for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 06:14:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912043; x=1797516843; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A2IUibF3zCYJeOgEyvWgGNxnGmZzviFRA295/h5AceE=;
        b=CMw69Ew0wCr2y8ailooOJxIKcT1alUk6TcM0bM1IPSyE31XW5ItNNoY0f1wvEzy54+
         cgTf8n6WW1m5mczH7EehdOZMtvDymo3i0eup9uXNQolTw8iFYg3Bmmc6U8vEF1XzlpdV
         2RUMeDCHNUMpk4ltGa5Tf+leutHLAcvbGhnXtp2VzAac+3HPHsfhMK11uWRZhJ3i6pJX
         V1R60kFN9MFlrktp2+2e/qg7bhJB7yYxzSZmbhv75XNBtd+Jhm71UvBo9vh9wfQ7NlS0
         1CNdSbMZ1RW058SMOb/q8bf6IEjEjY/kYXgGFZcR4yQGZzcIO5/Iecm8qMfUSZX+oGLW
         87ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912043; x=1797516843;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A2IUibF3zCYJeOgEyvWgGNxnGmZzviFRA295/h5AceE=;
        b=osyFSdNordpPoBQdUhrMo/0w1knY9Be9Z+N9YRm1WYQ/Q7hX0YVWS3DSk1cT2M1pVK
         YW6nn/O5rJmpLVgkhysqNnQ0lbdItnxlNimMLFAAgLoXG50wFnkmX8nQa07p4YmKsc+I
         u9dIDPLe/fyv92XPiAhmaoKh9YB5Cj7fUfQaU7EXGzRjA7GguotYm+6HVTYl+ZFJ2Glk
         jKKrjr9F6dabdjCaNsJZrL3+8RTwxLt3sxxBCbjSiGqK3+bb2x2pETuGRcc3nXOVhB0/
         qZWAkM0lVxA9pU19nwCHBCXxerhG2ubhkGDR35olth7L1pSWseSVTbVQPHEgQBF4yO6e
         aKVw==
X-Forwarded-Encrypted: i=1; AL+hErECP4HxQu3KULbU1ZtSkNntRpBgfCFPfTq1glCobcwFHfEn3byH9CRa1fpUvLpJJcFO2fY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/KVwMtVtyrUSXgWlD0aCAbMlwg96F5UfpK5VRCHij8agNk78a+
	jPPkfpymb7+5oFgT+KqL10P2BXgKr/xGgQ8z/veQnDKhhf4jbG6qvPbz
X-Gm-Gg: AZFdTZdZcy5zeFXaXQqkYTgLnRk6Nm4zutSgVCPftjJecqPEMREcRKcjvkSv4PHSIlR
	EhJCsZtHuh/sASfttHl6LEsvAP/ASuv11FbA+5wbYf5jqFm89K//UcXpxBgSejqztgjEusXvVrk
	scUCFT5XZ9FE6cQZkJncK9MGRaAMVXa3oWk/J6rrL3TrfKpMBvCtZGJ1ufTGiK/cdbUVafNIt53
	Zdg1bkcmL1lH/mgcqNaiK4gIFSAlVMyI+VvQawqNEwrcgZG6QBHHMrghOkmOPuKIFqX0ha7faYt
	B5Wr2i/RnELluu0N8qShFtN8jw1OO2FNqsuR7ON3LmAkOWSpmiOReVoQU1DNGQBEwssIUnNZYme
	lC6SsKZUdIRxfMTyplrdJQQTXvmCyDlMezm9EGLOEU4Fzf1I8ZOV0YbHaDccpIm68cj9LpU8Lob
	c2480XtiiTmx4NJfhcywN5om9w9y3HLksHAwKsd7AnNLWyil4+iZc7KDY6xzX+URhouLsRbxZC3
	c8SECeK2brHL5PEdKdYT9j3VgQf6nhZuF6uOd8XulaXOAi4HosgKQZtL/1K+xsuVdaTQoiDJSmC
	lWaFjHFVNqmtEBQR0Kd+x/con7OZSLo31Fl/R70HCQUnHLM2Ioh9xdh3LPwUKZzDV3KpQfcO827
	H1v5eWCFN+0oXbCHOXdRfBhFKKsnU
X-Received: by 2002:a05:600c:828a:b0:4bc:2600:b6e6 with SMTP id 5b1f17b1804b1-4bc2600b8b9mr610705e9.31.1796912042990;
        Thu, 10 Dec 2026 06:14:02 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([223.123.15.109])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1ab0f803sm26137395e9.3.2026.12.10.06.13.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:14:02 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: maz@kernel.org,
	Oliver Upton <oupton@kernel.org>,
	kvmarm@lists.linux.dev
Cc: Haseeb Ashraf <haseeb.ashraf@siemens.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH 4/5] KVM: selftests: arm64: Test far away timer deadlines
Date: Thu, 10 Dec 2026 19:13:27 +0500
Message-ID: <23ef006479664dcf8634b52b89c45530eb6ed8bd.1796901286.git.haseeb.ashraf@siemens.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796901286.git.haseeb.ashraf@siemens.com>
References: <cover.1796901286.git.haseeb.ashraf@siemens.com>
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

Check that an enabled and unmasked timer stays unmet and signals
nothing when its deadline is UINT64_MAX, or 2^63 + 100 ms, 2^63 + 1 ms,
2^63 - 1 ms, 2^63 - 100 ms or 2^62 + 1 ms counts away from the
counter, for a counter at 0 and at 2^62, and that CVAL and CTL read
back as written, also after the vcpu was moved to another physical
CPU. The counter moves on between the read and the write of CVAL, so
the exact limits cannot be tested and the deadlines keep clear of them.

Also check that a vcpu that waits for an interrupt, with a far
deadline on one timer and a near one on the other, wakes up for the
near one, not before it and not for the far one. This is a functional
test; it does not prove that WFI blocked or that KVM did not rearm the
background timer early.

Some HW (AmpereOne AC04_CPU_14) inverts the timer condition for a
deadline that is 2^63 or more counts away: a guest that writes all
ones to disable a timer then gets an interrupt that never goes away.

Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
---
 .../kvm/arm64/arch_timer_edge_cases.c         | 99 +++++++++++++++++++
 1 file changed, 99 insertions(+)

diff --git a/tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c b/tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c
index d46799ff91dc..6d216e73059c 100644
--- a/tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c
+++ b/tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c
@@ -587,6 +587,102 @@ static void test_timers_sanity_checks(enum arch_timer timer)
 	timers_sanity_checks(timer, true);
 }
 
+static void check_far_deadline(enum arch_timer timer, uint64_t cval)
+{
+	uint32_t ctl = timer_get_ctl(timer);
+
+	GUEST_ASSERT_EQ(timer_get_cval(timer), cval);
+	GUEST_ASSERT_EQ(ctl & (CTL_ENABLE | CTL_IMASK | CTL_ISTATUS), CTL_ENABLE);
+}
+
+/*
+ * A deadline 2^63 counts or more away must not be met, and must not
+ * signal anything, whatever the counter. Some HW (AmpereOne AC04_CPU_14)
+ * gets this wrong. Deadlines are relative to the counter, and on both
+ * sides of the limit.
+ */
+static void test_far_deadlines(enum arch_timer timer)
+{
+	uint64_t slack = msec_to_cycles(100);
+	uint64_t fine = msec_to_cycles(1);
+	uint64_t cnts[] = { 0, BIT_ULL(62) };
+	/*
+	 * Counts from the counter, read before CVAL is written: the counter moves
+	 * on in between, so the exact limits cannot be hit and the deadlines stay
+	 * clear of them. UINT64_MAX stands for an absolute deadline.
+	 */
+	uint64_t deltas[] = {
+		UINT64_MAX,
+		BIT_ULL(63) + slack,
+		BIT_ULL(63) + fine,
+		BIT_ULL(63) - fine,
+		BIT_ULL(63) - slack,
+		BIT_ULL(62) + fine,
+	};
+	uint64_t cval;
+	int i, j;
+
+	for (i = 0; i < ARRAY_SIZE(cnts); i++) {
+		for (j = 0; j < ARRAY_SIZE(deltas); j++) {
+			local_irq_disable();
+			reset_timer_state(timer, cnts[i]);
+
+			cval = deltas[j];
+			if (cval != UINT64_MAX)
+				cval += timer_get_cntct(timer);
+
+			set_cval_irq(timer, cval, CTL_ENABLE);
+			local_irq_enable();
+			isb();
+
+			check_far_deadline(timer, cval);
+			userspace_migrate_vcpu();
+			check_far_deadline(timer, cval);
+
+			/* An unmasked timer that fires early shows up as an IRQ */
+			sleep_poll(timer, TIMEOUT_NO_IRQ_US);
+			check_far_deadline(timer, cval);
+			assert_irqs_handled(0);
+
+			timer_set_ctl(timer, CTL_IMASK);
+		}
+	}
+}
+
+/*
+ * A vcpu that waits for an interrupt with a far deadline on one timer and a
+ * near one on the other must eventually receive the near interrupt, not the
+ * far one. This does not prove that the vCPU blocked or that its background
+ * timer was never rearmed early.
+ */
+static void test_far_deadline_wfi(enum arch_timer timer)
+{
+	enum arch_timer near_timer = timer == VIRTUAL ? PHYSICAL : VIRTUAL;
+	uint64_t delay = msec_to_cycles(30);
+	uint64_t start;
+
+	local_irq_disable();
+	atomic_set(&shared_data.handled, 0);
+	atomic_set(&shared_data.spurious, 0);
+
+	timer_set_cval(timer, UINT64_MAX);
+	timer_set_ctl(timer, CTL_ENABLE);
+
+	start = timer_get_cntct(near_timer);
+	timer_set_cval(near_timer, start + delay);
+	timer_set_ctl(near_timer, CTL_ENABLE);
+
+	wait_for_non_spurious_irq();
+
+	GUEST_ASSERT(timer_get_cntct(near_timer) - start >= delay);
+	assert_irqs_handled(1);
+	check_far_deadline(timer, UINT64_MAX);
+
+	timer_set_ctl(timer, CTL_IMASK);
+	timer_set_ctl(near_timer, CTL_IMASK);
+	local_irq_enable();
+}
+
 static void test_set_cnt_after_tval_max(enum arch_timer timer, irq_wait_method_t wm)
 {
 	local_irq_disable();
@@ -864,6 +960,9 @@ static void guest_code(enum arch_timer timer)
 		guest_run_iteration(timer);
 	}
 
+	test_far_deadlines(timer);
+	test_far_deadline_wfi(timer);
+
 	test_long_timer_delays(timer);
 	GUEST_DONE();
 }
-- 
2.43.0

