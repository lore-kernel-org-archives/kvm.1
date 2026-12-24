Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798091516;
	b=rIAZgFfD6dyn/nywILV17ruQHSzRZbjSM2BKawkiU02uq2L5drmg6CQpJkjSGbGjCyiE
	 VL2j0hkKuU0BHRjxQN3wr19374DbQsFPPPmuvq4sDoOT6ARONInoBnUDGrh4vN9orHeah
	 MjvxX88Zz26au+vDZj9r9EPb6BaL99VnAHbBl5lMhoVZYX+PCVCIX2gKqwaFt5dJWkQA1
	 e+htsSCCKHTN4Uo2l7HKQgkKMrZFxdpXUrHsIaCU1lskSz3g+4wLK5yfelmrMgyXNBg0f
	 h49ZG+JCypxkzXRAanFsjtGvdbmtbYo7Ln68zZQOltWjfx/MzAdLCmAkSRO5CAsdy2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798091516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vsdngoJouH75Ut6ti55TnqNIB3yWVzGnqvTMz7oOgBU=;
	b=aT85M+laH+HHDQ1qiSKfcrDsiTSrN77biURyDN7y6JVn0HWYKAmwrBCi+EnRGklGWJD4
	 plJZUw0ZeaRiHzgiWEreEusVHiXbCSjnf4aP0XBHWoeQ8DfEDQ/NvXnFjCbjX2YWpR3H0
	 0rhnC7/KpqWFxA8V92aJ/bMNDuYBPFX9heY5F+GM7UqWjHPRKPlqv+QAuyb44AbevDaSh
	 /SiMRGd3DeQmiOZRXO/624Ia6IDrieAn6hGmRjOjxzAeidu8gaw4XsnTuUfu188cFzcq9
	 KgV5Kqf4i3k4/vQ88sRvB8hrSwWWyiAv1NzShy8CSI8+lxcv0qXcGT8HHtoeph2sGQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zPpdS13u;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93E41606A31A
	for <kvm@vger.kernel.org>; Thu, 24 Dec 2026 05:51:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93E41606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zPpdS13u
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38ab327ff1bso1624549eec.0
        for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 21:51:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798091515; x=1798696315; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vsdngoJouH75Ut6ti55TnqNIB3yWVzGnqvTMz7oOgBU=;
        b=zPpdS13uBQ+zXQbg/oQPciaH+tIdEYpCKKvnoVrSTlqf3YrNUncta4r2QOutqjl0Hn
         cnNvmU4J47QYOazTItXhTVzUcMfkVJaOEWsoX3+fP4eqrbTOLKPiElivQYWaKSgiiyJO
         z5uWX9KahZY4fkQ91djyXBpmIDKzM907Z8INNnqoqGMt/PI2jSytucKuQ1SPpsXu4PI9
         TSgPxzMt+oSxYDXKHFsxitdiC5YZebuNDEqNwv6pKrC8HZiKqcjcO6eeAFY73KYXdIWY
         adfj59BCnoknGXJ69MxsnD3hkDFRID/BOhG7nxXtIbo6mFB7OMjpL8OuBB+OuxeLouMa
         QaOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798091515; x=1798696315;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=vsdngoJouH75Ut6ti55TnqNIB3yWVzGnqvTMz7oOgBU=;
        b=y1ySgqrjqK6t/Vb1tPfGU6Q5qXHEcaM5zU1mJypFJ777k0850lqk1TjstXrK26dmmM
         cYskYBApMelqQzRqgaJWBRW/MqT3NiEuAGhbFxrtVP8NMkrUWSNo+K7yrC1vjqFEB4XH
         fbNf+lmnTRz/MM7zuS+r7m9LAHm6DcDLb3Hp+U4OABydtlAifG6Qr5R3BG69w1v2cVlF
         EHQcnM3lvPg7Y3SRl0Zuv6x6Xt7KixZSnkxSY7vo8tB3+hv6IhPmHnZA6d7so5r2oaPm
         fvUOfSV1SAv2+Xom4lUH3u28341cKyjFys6dvSnuJZtenuIehUujFDRd8p+JL2Mv6oll
         +qEA==
X-Forwarded-Encrypted: i=1; AL+hErFVmcr9Jhs3OA8tI94W2Zeq0lov136yQ63mpZjS1PIy6nHZovexbcEul1zDjnqKf50iuIg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHS5cxCp6moz+CW0SruIYzjOm4SMR0k1E18O7ybPLhn3UW63fij
	aISVaQty/xgn2rr297HwO2ugLdmwkr497EunQvCWUwj+3o1RdeQ7fI1/
X-Gm-Gg: AZFdTZd+SLPRsOBWDrmNckjHFr+YqLAfc9mfSa4eBUCEBv1UGl2MIJEXOBpK4TJYq3j
	9Nf35kNFJC8nlc+2iHJdIHJgKOBE75ea8lrfuusMoNWzxEaic2p35xGWMNnoWLBm1jGFeSouMEh
	ghG5TtEjMN+iPdt2mPSkJruBwzIMvIomLKqxmfk5Dxaq/mLquly/1wk+mAr8JpJtZeQiwerS7wV
	e0R7Tlje7x+O65ETQ+NvtCBd6vCmmJWPjAh+GgEpTSGMNwApfSDGE+SBP+EqNiPuS7ug0CVip5k
	/PJxhzhmRiJNmf5WLY/CHTAxC7vLUzCyRJ5hN65IowagX+Va0duNQvMBM1cAzOBDMMSHnJVNxux
	hFI/Nu/nDW6wKxPfm+pK+mkiramgm0iIBvz66CoOwNEj5Vf6fXcH24k7JZhAsQpmFOza3fI5V3d
	gvse6jbn1XtOPKs5uaviNVvUM9/zb8g+CkNElYSMNrNSNRU3Lyh+n1KQ8pWle0EDon4ePdai3jL
	x19jLQUt1ltzBehtJtxxFvAyFuqS50jWIAnwTw6vlyEIw+NDhtFUV6Fy7JUK2yuAu0jlrLE4n77
	6mKn1PgAA/cR00Uqh+pRBrEbq5Xh3vFYYA+2jdS8MOnLWUIqsWk8MlX17YwKUsY6K1/K6BQpt4X
	2kFfTtEfWpQ0GRI03oVSzjpu6mnQHuWEUlnwcxfUb+BjfagUS
X-Received: by 2002:a05:7300:fd13:b0:38a:b66c:f8ef with SMTP id 5a478bee46e88-38b181e8bbbmr13655509eec.2.1798091514543;
        Wed, 23 Dec 2026 21:51:54 -0800 (PST)
Received: from li-1a3e774c-28e4-11b2-a85c-acc9f2883e29.ibm.com.com ([49.207.201.152])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm279565eec.27.2026.12.23.21.51.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 21:51:54 -0800 (PST)
From: "Mukesh Kumar Chaurasiya (IBM)" <mkchauras@gmail.com>
To: maddy@linux.ibm.com,
	mpe@ellerman.id.au,
	npiggin@gmail.com,
	chleroy@kernel.org,
	ritesh.list@gmail.com,
	sshegde@linux.ibm.com,
	mkchauras@gmail.com,
	msuchanek@suse.de,
	yeoreum.yun@arm.com,
	bwiedemann@suse.de,
	renzo@cs.unibo.it,
	mchauras@linux.ibm.com,
	agordeev@linux.ibm.com,
	sayalip@linux.ibm.com,
	frederic@kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	kvm@vger.kernel.org
Subject: [PATCH V5 1/2] powerpc/time: Keep decrementer positive across deferred hrtimer rearm
Date: Thu, 24 Dec 2026 11:21:37 +0530
Message-ID: <20261224055138.2742845-2-mkchauras@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224055138.2742845-1-mkchauras@gmail.com>
References: <20261224055138.2742845-1-mkchauras@gmail.com>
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

Once CONFIG_HRTIMER_REARM_DEFERRED is enabled, hrtimer_interrupt() only
sets TIF_HRTIMER_REARM and no longer reprograms the decrementer. The rearm
is left to the interrupt exit path.

On Book3S and MPC8xx, SPRN_DEC is level-triggered while negative, and
timer_interrupt() often does not write it because should_hard_irq_enable()
is false. If interrupts are enabled on the exit path before the rearm,
a spurious nested decrementer interrupt is taken. Under CONFIG_PREEMPTION
this can preempt the task before rseq_grant_slice_extension() runs.

Write a positive value to SPRN_DEC in timer_interrupt() before calling
the event handler, unless it is not needed (no deferred rearm, BookE, or
already written). Use set_dec_or_work() so that irq_work is not lost.
Factor the PPC_WATCHDOG-aware value into dec_positive_val().

KVM BookE calls timer_interrupt() with MSR[EE] clear, so irqentry_exit()
skips the deferred rearm and the vCPU can re-enter the guest with hrtimers
unarmed. Call hrtimer_rearm_deferred() at the end of
kvmppc_restart_interrupt(), as x86 does for KVM.

If a deferred rearm is already pending when a nested decrementer
interrupt arrives, *next_tb is still stale, so the event handler would
run a second time. Skip it in that case, using the new
hrtimer_rearm_pending() helper; the pending rearm reprograms the
decrementer.

Signed-off-by: Mukesh Kumar Chaurasiya (IBM) <mkchauras@gmail.com>
---
 arch/powerpc/kernel/time.c | 65 +++++++++++++++++++++++++++++---------
 arch/powerpc/kvm/booke.c   |  8 +++++
 2 files changed, 58 insertions(+), 15 deletions(-)

diff --git a/arch/powerpc/kernel/time.c b/arch/powerpc/kernel/time.c
index e00dcda8240b..abed5c1fb6e0 100644
--- a/arch/powerpc/kernel/time.c
+++ b/arch/powerpc/kernel/time.c
@@ -559,6 +559,32 @@ void timer_rearm_host_dec(u64 now)
 EXPORT_SYMBOL_GPL(timer_rearm_host_dec);
 #endif
 
+/*
+ * Ensure a positive value is written to the decrementer, or else some CPUs
+ * will continue to take decrementer exceptions. When the PPC_WATCHDOG
+ * (decrementer based) is configured, keep this at most 31 bits, which is
+ * about 4 seconds on most systems, which gives the watchdog a chance of
+ * catching timer interrupt hard lockups.
+ */
+static inline u64 dec_positive_val(void)
+{
+	if (IS_ENABLED(CONFIG_PPC_WATCHDOG))
+		return 0x7fffffff;
+	return decrementer_max;
+}
+
+#ifdef CONFIG_HRTIMER_REARM_DEFERRED
+static inline bool hrtimer_rearm_pending(void)
+{
+	return test_thread_flag(TIF_HRTIMER_REARM);
+}
+#else
+static inline bool hrtimer_rearm_pending(void)
+{
+	return false;
+}
+#endif
+
 /*
  * timer_interrupt - gets called when the decrementer overflows,
  * with interrupts disabled.
@@ -568,6 +594,7 @@ DEFINE_INTERRUPT_HANDLER_ASYNC(timer_interrupt)
 	struct clock_event_device *evt = this_cpu_ptr(&decrementers);
 	u64 *next_tb = this_cpu_ptr(&decrementers_next_tb);
 	struct pt_regs *old_regs;
+	bool hard_enabled;
 	u64 now;
 
 	/*
@@ -580,20 +607,9 @@ DEFINE_INTERRUPT_HANDLER_ASYNC(timer_interrupt)
 	}
 
 	/* Conditionally hard-enable interrupts. */
-	if (should_hard_irq_enable(regs)) {
-		/*
-		 * Ensure a positive value is written to the decrementer, or
-		 * else some CPUs will continue to take decrementer exceptions.
-		 * When the PPC_WATCHDOG (decrementer based) is configured,
-		 * keep this at most 31 bits, which is about 4 seconds on most
-		 * systems, which gives the watchdog a chance of catching timer
-		 * interrupt hard lockups.
-		 */
-		if (IS_ENABLED(CONFIG_PPC_WATCHDOG))
-			set_dec(0x7fffffff);
-		else
-			set_dec(decrementer_max);
-
+	hard_enabled = should_hard_irq_enable(regs);
+	if (hard_enabled) {
+		set_dec(dec_positive_val());
 		do_hard_irq_enable();
 	}
 
@@ -614,7 +630,26 @@ DEFINE_INTERRUPT_HANDLER_ASYNC(timer_interrupt)
 
 	now = get_tb();
 	if (now >= *next_tb) {
-		evt->event_handler(evt);
+		/*
+		 * SPRN_DEC is level-triggered while negative on Book3S and
+		 * MPC8xx, but not on BookE. With deferred hrtimer rearming, the
+		 * event handler no longer programs the decrementer, so it could
+		 * stay negative until interrupts are re-enabled on the exit path
+		 * and cause a spurious nested decrementer interrupt. Make sure it
+		 * is positive before running the handler, unless it was already
+		 * written above. Use set_dec_or_work() so that irq_work raised
+		 * since it was drained is not lost.
+		 */
+		if (IS_ENABLED(CONFIG_HRTIMER_REARM_DEFERRED) &&
+		    !IS_ENABLED(CONFIG_BOOKE) && !hard_enabled)
+			set_dec_or_work(dec_positive_val());
+		/*
+		 * If a deferred rearm is already pending, *next_tb is stale
+		 * and the rearm will reprogram the decrementer. Don't run the
+		 * event handler a second time.
+		 */
+		if (!hrtimer_rearm_pending())
+			evt->event_handler(evt);
 		inc_irq_stat(LOC_TIMER);
 	} else {
 		now = *next_tb - now;
diff --git a/arch/powerpc/kvm/booke.c b/arch/powerpc/kvm/booke.c
index 46cedbfe5268..33c1fb3b154c 100644
--- a/arch/powerpc/kvm/booke.c
+++ b/arch/powerpc/kvm/booke.c
@@ -17,6 +17,7 @@
 #include <linux/module.h>
 #include <linux/vmalloc.h>
 #include <linux/fs.h>
+#include <linux/hrtimer_rearm.h>
 
 #include <asm/cputable.h>
 #include <linux/uaccess.h>
@@ -976,6 +977,13 @@ static void kvmppc_restart_interrupt(struct kvm_vcpu *vcpu,
 		kvmppc_clear_dbsr();
 		break;
 	}
+
+	/*
+	 * The handlers above run with MSR[EE] clear, so irqentry_exit() sees
+	 * interrupts disabled and skips the deferred hrtimer rearm. Do it here
+	 * before re-entering the guest.
+	 */
+	hrtimer_rearm_deferred();
 }
 
 static int kvmppc_resume_inst_load(struct kvm_vcpu *vcpu,
-- 
2.56.1

