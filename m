Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622045;
	b=WV8ZCHbZ7k+MyJ7hOnWg6fcZcuvfyERLn29Oz5s1WLWaJmz328NHqSv+cM/VH1h9VSBq
	 /IG7sGnIrzu8XQzBY8GB0Je6z+ZQ9ozgqRvjMuKcsmMbrRV4bslKFpVVdCy8u1mIPuQIH
	 gyqSrXqpKQwElg1/0qx3XPL3RfRu+OCSk5fmLUkkdwIlqru/lzqx5UsiVskmmyuyiKGAz
	 GStPBgTDPWrmGb2cuXexLqEPBOkpgH0SsbgeFc8Ekbwf6aPvCO1VAdQoAPdD8fagLHOBB
	 XsUsCEw+5A/kPwITEkuz76Sj+gMcAU2eU6RopaMxxAWMhkV7t/EMBa1nhyrM1D37JOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622045;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IAQnjSVWt1X0vH/ZjqFzU++wAGOdgAvM6x24kVaYaQc=;
	b=jSi4RP8zpYdKJluR8FIR7ZW87CbD5c9TOfc0tPpOtzJmW8HhX5Gt41TLL+eP3pZYbjuA
	 i8CvJyGTDNNIrkhp5DPnZWR9XVcQQ4vsukKAgCyt3YQl8d66aMbrJ6EZtquYXgivrgFCY
	 bqRn09I6usb9xvnfEabVjcv7EQmPmfJCyijwluqbB7f8+vmE0eLUKrkMSvnwtjVStJ+E4
	 JsE1U5xaZZGS96MwRuBKBeYdH/9Ud5lq9K6x0V3xdhbglgR6KIyocLzsFv+4kFMo1D/Q0
	 P2OiBGzjvMVzjm5QDKoonFPVJWzDjBS7HUl3TMbQ3WC1glxvQeBftBt+l6It5tqvnbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zAFvz65S;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27F81606A686
	for <kvm@vger.kernel.org>; Wed, 30 Dec 2026 09:14:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27F81606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zAFvz65S
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so45512535e9.1
        for <kvm@vger.kernel.org>; Wed, 30 Dec 2026 01:14:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798622043; x=1799226843; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IAQnjSVWt1X0vH/ZjqFzU++wAGOdgAvM6x24kVaYaQc=;
        b=zAFvz65SW8pJrdWK2F+wFSZjgfxBw9sfDt+vFPY0SgrKSJqtI+R7sTl/vZ3pyWXhjd
         QNBFqA29BUKzUUfTQRIeuDh5oKF0ZtDVF5su+Wu3w2l5/iKuJmbWnmXhfxQsn3dZkOq9
         mlVxBVEKtyBL1XcV0dSra5WzSp0DJGQ+bg/VsgOXRppg5faS2M6lWyCAIk5hj6/WAwd5
         JsrQNGk57rLSglfuUxFsr9uZVPQC220XRGNrTRoYLlKmA2xGistg5UMchsEIdAXYE1tR
         pShPHsZwKtH6Agj2EH9jLt0bUkr3XLj86mK3luYRsQ3bPVmcub93EPz10GT4qb2/1wm1
         iJUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622043; x=1799226843;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IAQnjSVWt1X0vH/ZjqFzU++wAGOdgAvM6x24kVaYaQc=;
        b=OdWVTTtHU9SDAe1nDrtFpzLpBQuMmSJcKNaOk+D3q8AnfgR7DkrKEQHx8EK/3eToel
         bu0KZ5A27uvZhfMH+f/i6YjRhJ0cWzL+HcBCwlbdSIioTUmu1E32wAJNy6rZ5FwrFOxF
         x+6LpUxmS4obyvowJeobEqTgYPuwAER+QC84yuQy8fc4ksy0xkHOYrIODTbAA+qB8+KK
         dRFS18LYESOW2enGMSB0d21CfbLw1BrUsQQsBhIKpC/sz7bGGp3pyIt7mvKFuBamwdtj
         Hj33JVheAZlmJoaiDFw4PuBbvn73Xlb4A07HUOtgFaBX8D7RC0+lYjhsjNYc7RC+DP8m
         JePw==
X-Forwarded-Encrypted: i=1; AL+hErFpGT/AWldVNSXzoBB2hi+ha7jpTlXfPcQWjeXJMFQWeu9AmERLt/YJkjpM3dqdOWnmhB8=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2RsPq/Oigmg8Wjg+v9/xhi9R8njddqR18rrV4i68x8Ql0H/cg
	juepzLo0HZuDv27kQDhMTnsql46aMz1PrBcpcDSmqSlYZvGngDahPdd9
X-Gm-Gg: AZFdTZcQagIk2znQowf0T3bpShNxFKeMkk+D2FRtC3VXfylLoS7yEHS4yQqkf8a6QOD
	3jYJoWGo8+o4gZEuCtx02V1T72IPz8Z1Cj8hTljkjSLW5bTQw+Zp/7MOqxI0kqTI0VoFCjK90jj
	rTdbe4rkwyWTjzVPshu5OD6aWNRiCr61Rc9sGewvQssr1AXYj8zqmAwAWr0xfWaqUuvGvpI38Ku
	l1eIxtFl7x9nkBaRG6QMlVPYk8s0al0UJyt0FKqyDKnjtSRl0V2viJHTBXkD52a5WXaqbMwYJkV
	Jail9DK6qMkB+wMa534U2yxXeV/2kiv6VA0bLEd8Xn+gOpCMHl0jSyfTOegjUHqvpwCeCZyJIV1
	gZDkLLiTqwx0Oa1KAcduBcDnLTJgJEAeBCOwUvJIdf5343K1Y2x1cnGPsu6u4Lh9fOLBcE7hf/g
	5exGtOZdMhkAg4BSZ/RNPnLtsCPP5J4eJMXw5tqeTjt6rWEYJQK7GvEuZDCcmjadQoN5TNwYwW6
	NJW63b1uEbQQf9AxfoiQp3Ttf2LgjUhhMW21Cp/wIJnzp9J+TdA+4R0ZiZ7ELZwYj6IQwuUTVA1
	+9L59VZZttca8JzWounHaAVby5iOWB+/Ol470yqFIGQKGdc7zcgEJruG7aPHaYxPBIHCpdnd8r0
	6iOF11MWx5CjRcIuiEgcTKgvQ/RzZl/9fsEM=
X-Received: by 2002:a05:600d:82c5:b0:4bd:afed:266f with SMTP id 5b1f17b1804b1-4bdcf896660mr380768115e9.15.1798622043467;
        Wed, 30 Dec 2026 01:14:03 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.39.253])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bddfe1fc2fsm346351305e9.0.2026.12.30.01.13.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:14:03 -0800 (PST)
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
Subject: [PATCH v3 1/4] KVM: arm64: timer: Don't report an unexpired timer as expired
Date: Wed, 30 Dec 2026 14:13:44 +0500
Message-ID: <20261230091347.346701-2-haseebashraf091@gmail.com>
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

kvm_counter_compute_delta() returns the time left before a guest
deadline in ns, and 0 means that the timer has expired:
kvm_hrtimer_expire() raises the interrupt, read_timer_ctl() sets
ISTATUS, and kvm_bg_timer_expire() wakes the vCPU.

cyclecounter_cyc2ns() multiplies the distance by mult in 64 bits. When
the deadline is further than 2^(64 - shift) ns away (about 37 minutes
with a 1GHz counter), such as an all-ones CVAL, the product wraps and
the result is the remaining time modulo that period. This is only ever
too short, and the callers cope by checking the deadline again and
rearming the timer. But it is 0 when the distance is a multiple of the
period, and the timer is then taken for expired. With a 1GHz counter
and an all-ones CVAL this happens for one counter tick every 2^41
ticks.

Without a wrap, a distance of 2^32 cycles or more cannot convert to 0
ns, so a 0 for such a distance is a wrap. Return the longest delay
cyc2ns() can express instead. The timer then fires early, as it already
does for any other far away deadline, and the callers check again. Every
other result, and the fractional ns carried in ns_frac, is unchanged.

Fixes: 1c5631c73fc2 ("KVM: arm/arm64: Handle forward time correction gracefully")
Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
---
 arch/arm64/kvm/arch_timer.c | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/arch_timer.c b/arch/arm64/kvm/arch_timer.c
index b2c5ba4..f18c0f1 100644
--- a/arch/arm64/kvm/arch_timer.c
+++ b/arch/arm64/kvm/arch_timer.c
@@ -245,12 +245,27 @@ static u64 kvm_counter_compute_delta(struct arch_timer_context *timer_ctx,
 	u64 now = kvm_phys_timer_read() - timer_get_offset(timer_ctx);
 
 	if (now < val) {
+		u64 cycles = val - now;
 		u64 ns;
 
 		ns = cyclecounter_cyc2ns(timecounter->cc,
-					 val - now,
+					 cycles,
 					 timecounter->mask,
 					 &timer_ctx->ns_frac);
+
+		/*
+		 * 0 means "expired", but cyc2ns() can also return 0 for a
+		 * timer that is far from its deadline: it multiplies in 64
+		 * bits, and the product wraps for a very distant deadline.
+		 *
+		 * A distance of 2^32 cycles or more cannot convert to 0 ns
+		 * otherwise, so 0 here is a wrap. Return the longest delay
+		 * cyc2ns() can express instead. It is shorter than needed,
+		 * but the callers check again when it expires.
+		 */
+		if (ns == 0 && (cycles >> 32))
+			ns = U64_MAX >> timecounter->cc->shift;
+
 		return ns;
 	}
 
-- 
2.43.0

