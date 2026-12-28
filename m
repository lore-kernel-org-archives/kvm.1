Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798441513;
	b=MtwqR+LiXHa70ZXkH6soeSCLNYe8CdmqAB+miKq8GNKECbWTnEPtQZX8xGZgspsFqAfh
	 32Lnc77b0mZdbcEd+Y2sbarSiSoF4OGerYSNJkLLf4GzoLM3TC7PLLxZXeNbKGkXzLRMw
	 bq3QMA92dVgb84+5pcnbkoWehsj9WS6swJiYqzd2R7Sy+efm9AyBGt40lUfQaYMaj/RUz
	 Lpv4HvW/ddgr2CCr479rJtkKZkO9FPsI0pctqtfKmstU/m4ZmhKF3BFORY+UEkj6zeRuO
	 1Dqe9NkbBLO+p44bR422gzdSZ/Lzrph5KLIVxDWEMmHmVbYgKDWxaOfRUuvRQWcQOJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798441513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0bCCGGNWcmkYqB97t+4boTP5l8hb0Fsk4WtlhzkM6tk=;
	b=G5myFBh++OJgXMypB4s98GGpl2jsT+n1fCSa0EiPFsMh97idTkxmU6IK4jrAT8A0q7Fj
	 0rwcClU5EeM9UOSnRCz+7djzL34KbZgpdvqt5fsY9IqT7HsxIi64S9HNd+tG+/nNeOslS
	 wBwXpFlkBi/4PCV0wWS0O+VZwl3XFx7fQkqfZVWhyOodcLUq29OTP45jAqHy+Y4hZOcAp
	 13wBquginl6CDxcy5mL2FpRTEiKQK8pSV7yEip7FKrDKjj9nF1wUrzelIN9FRhFhMpbAI
	 +e5ChpuMo2VwxEqaxDZU/HRErJxJ3YjZCxEYYaOClbOsXx9Xs5CNXtwuYlRKWYIX37g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hxXok7KZ;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9335D606A31F
	for <kvm@vger.kernel.org>; Mon, 28 Dec 2026 07:05:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9335D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hxXok7KZ
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdd1aca78bso31936995e9.3
        for <kvm@vger.kernel.org>; Sun, 27 Dec 2026 23:05:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798441511; x=1799046311; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0bCCGGNWcmkYqB97t+4boTP5l8hb0Fsk4WtlhzkM6tk=;
        b=hxXok7KZwrOKkYjH5K8D9XsrWsbbSNvSQUv+a2lf1WIVQn/g0/wR4Er4XVuerUbLYu
         k+R3ddmhG7RU+tts6bhaEdh5Z0p2D8kRemOtKb7FuiaWh+CjHMK31Hhv+Vh/GjNITxPx
         AC/zdUdEUwQuC/eGkRi6TUj0Lcpzar8SSdcxA9dsTKyGBoyoMSYbG8rgajFfrgCN4hxl
         8wOfvyBmTTs7zatcMGNJrPEMh7vyAeVVz8ZJWBdPBhyy/FLO20ot2atsmOCycTX6LhnG
         aBVcR9ITkMeR1iYrn2dcf25nqq4z0pqWxYFMm3wY7aSOTbcNQpcQLSIGRXt7sZ8byL4i
         x5nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798441511; x=1799046311;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0bCCGGNWcmkYqB97t+4boTP5l8hb0Fsk4WtlhzkM6tk=;
        b=hcM2JAqSLnvtujmviPSZq+QpVO3BSFMqj1GR7FPKQAJJHD3U9x+UZ9bSyGVADAKp10
         Pf017hNzrdUQYjnikOd24ol7+J9g9W3H1GzosfP/TqVjfHMvEO8AmQs9TPwnTQ0al/HM
         8f0rgdJ/LiB1O5fOuPiB8oQUzs1rJSbsCwmwiqxEP4uJCRNZAkxjls7/G7XeunNOoSqL
         +ZaZ+wCtlgF9KYiUMYyaTUqy/FMGBYXqHUHNaggLqiS+s9lRCuyByJtMgPUjlI26Nhsn
         VtYjxgzAKdN1GnmNqpPkgUG4b2SJDtge85oiiawrFrKC+gSiKxCEcCKhZtyQ/aAvypyN
         ravQ==
X-Forwarded-Encrypted: i=1; AL+hErEyGgLHtWU7VE+4uKEwqpglOFUWvjBNA5yJ/jc17CsB/XO6Jk/W7jS26dv6GsyGEpGzObs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGltwS1ACioL4WGu2QSMd07YUjg83YiaZ15z8RG1CKM34ghdSt6
	5FwKUmR/T3ypymfAjc8lYRnNAsOJ3JbS0C1ruAjF81hqBnuZjUjcKvDQ
X-Gm-Gg: AZFdTZfT6ivIwV+Yf4ATrhkuAuE5NQucqYiGgnNf8FEIqRwoKdRvkw66rSBsg+RavJZ
	pAgxlfcDIdCienQJd/DLm3NLKU8UzWrBTxUB8oFq1h+xy3TD1H/FLG/U2KcQ/KsYRQ6xAzEm4Wx
	C795uHvmojLrFTGYBeb2TVtW9jjSRyx7ERG4nfiQpZIGx+b7omdt8SLP36LaLTmA3EWrAm0kS+1
	PlL6sDImxXirjz7EnTNmRGvtzE3lJxRA5QitFLD8iRYXZ3Mi/MSnmLhIkuOFE3HvJBnlsgs/q4N
	2AG3fOGShVtyckikQu6CiEY2nRegJvj/Tuwv5HpZiTqo+qIQAwSAiv7oDNdrxXqVrKKswV9wBvM
	vtVOXHqcVOwA2gYqUyUztIRf7IF0vARl7Tzn+q6xX8wTnLPHzUmz4p/x0g9nOjSeBq6pKpGPvgP
	ksI2pokne2KSf0I3eNRF6s9sRV0jhm9OahXNbf4gVu/Lt6YsTUI7lgxq1tTTtnGoyBx5qjjNfI8
	FtOtJuBhfatGUz0WUWjdzGQo9OluXvOMdtE5zUI6fyol3U8h/TkhwFmOEr9biDZ7+jL36YmwqWN
	WJr3P0Ls9PnZnEq90dHJFFch14VDUPIJOPV0vJ+WPDn3Mo0eQfNR8mbCApCvCQrkODyFbsOgohz
	L1a00oLXg0WlZv3ZaRAJpYSk9DRvnqja6BbE=
X-Received: by 2002:a05:600c:354c:b0:4bb:60b1:4409 with SMTP id 5b1f17b1804b1-4bdcf8cf479mr330680975e9.19.1798441510986;
        Sun, 27 Dec 2026 23:05:10 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.54.245])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc9667de5sm354616215e9.3.2026.12.27.23.05.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:05:10 -0800 (PST)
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
Subject: [PATCH v2 5/5] KVM: selftests: arm64: Test timer deadlines 2^63 counts ahead
Date: Mon, 28 Dec 2026 12:04:16 +0500
Message-ID: <cbf854461bd85937e08233dee065b9264fad9732.1798440271.git.haseeb.ashraf@siemens.com>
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

CVAL is compared with the counter as an unsigned 64-bit value, so a
deadline is not met before the counter reaches it, however far away it
is. AmpereOne erratum AC04_CPU_14 inverts the condition when CVAL is
2^63 or more counts ahead, so that, for example, an all-ones CVAL fires
at once.

Program enabled, unmasked timers just below and above 2^63 counts ahead
and at all ones, with the counter at 0 and at DEF_CNT. Check that CVAL
reads back, that ISTATUS stays clear, and that no interrupt is taken
when the vCPU is migrated to another physical CPU and reloaded. The
condition is evaluated as soon as the timer is enabled, so the test
does not wait.

When the host supports NV, the selftest library runs the guest at EL2,
so this also covers the timers of a guest hypervisor.

Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
---
 .../kvm/arm64/arch_timer_edge_cases.c         | 48 +++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c b/tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c
index d46799f..d55b94f 100644
--- a/tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c
+++ b/tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c
@@ -606,6 +606,53 @@ static void test_set_cnt_after_tval_max(enum arch_timer timer, irq_wait_method_t
 }
 
 /* Test timers set for: cval = now + TVAL_MAX + wait_ms / 2 */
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
+	u64 cnts[] = { 0, DEF_CNT };
+	int i, j;
+
+	for (i = 0; i < ARRAY_SIZE(cnts); i++) {
+		/* Counts ahead of the counter as read before writing CVAL */
+		u64 deltas[] = { BIT_ULL(63) - margin, BIT_ULL(63) + margin, 0 };
+
+		for (j = 0; j < ARRAY_SIZE(deltas); j++) {
+			u64 cval;
+
+			local_irq_disable();
+			reset_timer_state(timer, cnts[i]);
+			/* 0 stands for an all-ones CVAL */
+			cval = UINT64_MAX;
+			if (deltas[j])
+				cval = timer_get_cntct(timer) + deltas[j];
+			set_cval_irq(timer, cval, CTL_ENABLE);
+			isb();
+			GUEST_ASSERT_EQ(timer_get_cval(timer), cval);
+			GUEST_ASSERT(!(timer_get_ctl(timer) & CTL_ISTATUS));
+
+			/*
+			 * Exit and reload the timer on another physical CPU. A
+			 * HW timer that wrongly fired is injected on the way
+			 * back, and taken as soon as IRQs are unmasked.
+			 */
+			local_irq_enable();
+			userspace_migrate_vcpu();
+			isb();
+			assert_irqs_handled(0);
+			GUEST_ASSERT_EQ(timer_get_cval(timer), cval);
+			GUEST_ASSERT(!(timer_get_ctl(timer) & CTL_ISTATUS));
+			timer_set_ctl(timer, CTL_IMASK);
+		}
+	}
+}
+
 static void test_timers_above_tval_max(enum arch_timer timer)
 {
 	u64 cval;
@@ -831,6 +878,7 @@ static void guest_run_iteration(enum arch_timer timer)
 	test_timers_sanity_checks(timer);
 
 	test_timers_past_counter_wrap(timer);
+	test_timers_far_ahead(timer);
 	test_timers_above_tval_max(timer);
 	test_timers_in_the_past(timer);
 
-- 
2.43.0

