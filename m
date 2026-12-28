Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798441481;
	b=Hahg9NKqZbPZwpp9UIrH85q0nW+IpwHWVrHQtUiDhsvT0JBbTp4Y2Wx5GKf+daAfUneR
	 SJEMj2m4dRZh58qrNJAJJSy97acsHeweY3lySom9tOsGGykC3rvM38ECO4fWq+KSbuOpr
	 K8GHKx4CXGj1koXQjBd0HdoraxnJBjGmYvte4UFtfkXfJZcVuQSI5zIT65/e14DnxYYH8
	 r1WzWsteYTWqcPAhtrtR4OFSw0JAME89RiKCGmhilnlgewZhrzAymZoZ0SPqnmS9LqHzc
	 ztigNlV78Ir7e9d0ZReTMNzLi3oxRNUNz3fZDYVGOYbEdSjiGobtmxfKIolCf47LJ5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798441481;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=g87m/L8/xYIS75Ly1v3AB7At4O+1Puq0iHAsW1A2u6s=;
	b=h51K51IEit5UqPs+mdAtiP8vtcaCCuVOUMoUuPvGzgZoNBn3ce6GuJwOOaEB6Y11jV95
	 QzH95VATekOlqftNqDGud7zdcR5FPt2tuoqM7NGoZpbGPy8Skn/ZkvI5p1p70KIfTQkXT
	 C9ZyqLpcf1Bkt1JTCQT601u4MYK0DOwmSbSr/6x6JCCURIa31+nlFtvkm/8ahrdEEdYoY
	 zLRDxwehPfrroA+oGshcEoyPfA+C0UGLwyn/QCpD2eYCal7NKIxaM4iHGULVHlgLWrorh
	 3XfZoc7oP5PJs5N0zyZALyVwWS9z5ZVBTzr6ZvfGDYh9YMsXtdN3hXCNQVtzQMV/J6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tdd9TiMl;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3091F606A684
	for <kvm@vger.kernel.org>; Mon, 28 Dec 2026 07:04:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3091F606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tdd9TiMl
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso48786895e9.1
        for <kvm@vger.kernel.org>; Sun, 27 Dec 2026 23:04:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798441478; x=1799046278; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g87m/L8/xYIS75Ly1v3AB7At4O+1Puq0iHAsW1A2u6s=;
        b=tdd9TiMlcmznJRUQ1EWwk3IUpZbrB5blPJ1VYvwnSYDmx2J2eG4nXPf/qZi68wts2R
         zOa7gvIfxg0MmPz1W0rFMErneDqJrOgRQWOZjxqfyRH7db2hooAG7ohfoeGC9zZ1Ohzu
         g6eK0LbkdpfIzp0YV99S7pZkQYdIggEppY4kgTKMqZHR5vsErMil7tu3vQ9nWcTipEgq
         4Y5veSjSOYkbQ4nAieY3uArfKBQ6r8tZ0IVtTTbO3DYWdx2rjyIOeHTW3tXmpZMWlXfT
         4Nx+ewGTfJsp9aT7njWJ2UwcEyjwhKQVVb1h5S7NvHDzZiHFUKdu1VgrfvH4pr04fHil
         XRsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798441479; x=1799046279;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=g87m/L8/xYIS75Ly1v3AB7At4O+1Puq0iHAsW1A2u6s=;
        b=vZcU6oiLdVh5bu+zvSP8JtqRhXH6s1TtX3JE1O22Zw9yucPzv4Vpd8PVFSCg6xxJEr
         RaPzI6ux/75T2yufHPqI23cYijCxp5rI8Oib/v+FKTZjOu8sN2qhmjOxyWGSIuc9NTto
         V3Ekccx4he1w31v9MTAyVlKKFeYLaSH8VTG6w1Yzj5WVPeC08vCKnkF4DW31VevDi4jy
         njsfX8h+AB70ASXUy0RD9AizdDieGyyBqBhblqcr+lAjmH6XDfqBvvqoN6/wgPE/mJ2R
         4qnl8uD/H55xYZBabt5zxTih0NWMrjhQBDxl5N1ZoX0ZEYG6tD/73CkJQVwd0hQckaB6
         IpXQ==
X-Forwarded-Encrypted: i=1; AL+hErFhUfv200KNT2K81XEmfxkel/o3ZbeGP5ySQ8xiMmecqyMGnsehn9TaLi5ujMD71YkluII=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4Nzc8ap31dG8Zz48oVK5Rvu89rwkqoWAcQNhKASMGXRMJGkoe
	wqpBnUXCqtAXoTll8TdFISddIjI5WpTuHAlwFmKIU7EdInq3tf59guAf
X-Gm-Gg: AZFdTZd5va4PfC+iHBRUVhOcjw79V4N0nXHkitC2nXIS6wojt8wg81UKmKn+FqXkqZm
	9ebVY2ckD6D60kctVtNIl3yN7P4Vn2AYhDzvIAZJN4nXHpbPm5buRnniV6HbRHBUhWYCq6c576K
	sV4OWg4q1QW1vZeR8o0pDM8P7pOfNm3GByIXVaAFkPhuuJ1/G29ApFjuDaYHM2Jhotk6lhIqQTz
	ETQ+bdLzhz3VESuq8tQYG4OJuDc5xtzOY9s+pWDMdAHwTHd30Lcj02SBhBQ0/aArLUyOCdhD3/F
	UhXYps0hbXq9OiEsh4JOm6aT8j5nHQFXyCXtzXeGy3upHYBmou+FOHabOIFj+h1JHJfDYHpzYZL
	8Cla8ige34n4e+bgCEaNVF5+jpEbriAn8HpMG3O81nZCpq/5qUtiIhdmjV2f94hK7iYTGcNZzDS
	19KNEX5pe+iaHJTeD02Aoh9kyYoZI78HCPd4pUZPU0vcsMnkWlHMB0XO4F3XsjTzIEbmatHKGoT
	PWyfljgSInj6e407TbaFgQxI+WYE8mgXG+EVJSiBNuFhF9l/6NAPbycmw/5ZOXaekCgFPgM3Cgh
	vT/ymtCvReuLHNpWh7d/PKJl2qcg0D9+8PAjSHomJC/UJRCs2/KuyYqJvej9f4/Ehrv8Di16vL0
	0/2OMaCN6fPFzJg==
X-Received: by 2002:a05:600c:c114:b0:4bd:cec4:1357 with SMTP id 5b1f17b1804b1-4bdcf8dab20mr222017485e9.26.1798441478402;
        Sun, 27 Dec 2026 23:04:38 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.54.245])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc9667de5sm354616215e9.3.2026.12.27.23.04.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:04:36 -0800 (PST)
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
Subject: [PATCH v2 1/5] KVM: arm64: timer: Make the cycles to ns conversion overflow safe
Date: Mon, 28 Dec 2026 12:04:12 +0500
Message-ID: <f60ab2d6a468d10204b439ff84b0dd77f9079914.1798440271.git.haseeb.ashraf@siemens.com>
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

kvm_counter_compute_delta() converts the distance to a guest deadline
from counter cycles to nanoseconds with cyclecounter_cyc2ns(), whose
64-bit multiplication can wrap for a far-away deadline, such as an
all-ones CVAL. This can produce a short timeout or zero for an unexpired
timer. The nanoseconds may also not fit in a ktime_t.

Fall back to a wide multiplication when cyc2ns() would overflow, and
bound the result so that it is nonzero for an unexpired timer and can
be added to the current time. Preserve the existing conversion for
ordinary deadlines.

Fixes: 53e724067a4e ("ARM: KVM: arch_timers: Add guest timer core support")
Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
---
 arch/arm64/kvm/arch_timer.c | 43 +++++++++++++++++++++++++++++--------
 1 file changed, 34 insertions(+), 9 deletions(-)

diff --git a/arch/arm64/kvm/arch_timer.c b/arch/arm64/kvm/arch_timer.c
index b2c5ba4..da5546f 100644
--- a/arch/arm64/kvm/arch_timer.c
+++ b/arch/arm64/kvm/arch_timer.c
@@ -28,6 +28,7 @@ static unsigned int host_vtimer_irq;
 static unsigned int host_ptimer_irq;
 static u32 host_vtimer_irq_flags;
 static u32 host_ptimer_irq_flags;
+static u64 cyc2ns_max_cycles;
 
 static DEFINE_STATIC_KEY_FALSE(has_gic_active_state);
 DEFINE_STATIC_KEY_FALSE(broken_cntvoff_key);
@@ -239,20 +240,40 @@ static irqreturn_t kvm_arch_timer_handler(int irq, void *dev_id)
 	return IRQ_HANDLED;
 }
 
+static u64 kvm_counter_cycles_to_ns(struct arch_timer_context *timer_ctx,
+				    u64 cycles, const struct timecounter *tc,
+				    u64 max_cycles)
+{
+	const struct cyclecounter *cc = tc->cc;
+	u64 ns;
+
+	if (cycles <= max_cycles) {
+		ns = cyclecounter_cyc2ns(cc, cycles, tc->mask,
+					 &timer_ctx->ns_frac);
+	} else {
+		u64 ns_per_cycle = (cc->mult + BIT_ULL(cc->shift) - 1) >> cc->shift;
+
+		/*
+		 * A far away deadline, for which cyc2ns() would overflow. Do
+		 * the multiplication wide instead, once the cycles have been
+		 * limited so that the result fits in 64 bits.
+		 */
+		cycles = min(cycles, div64_u64(U64_MAX, ns_per_cycle));
+		ns = mul_u64_u32_shr(cycles, cc->mult, cc->shift);
+	}
+
+	/* An unexpired timer must not look expired, nor overflow a ktime_t */
+	return clamp_t(u64, ns, 1, KTIME_MAX / 2);
+}
+
 static u64 kvm_counter_compute_delta(struct arch_timer_context *timer_ctx,
 				     u64 val)
 {
 	u64 now = kvm_phys_timer_read() - timer_get_offset(timer_ctx);
 
-	if (now < val) {
-		u64 ns;
-
-		ns = cyclecounter_cyc2ns(timecounter->cc,
-					 val - now,
-					 timecounter->mask,
-					 &timer_ctx->ns_frac);
-		return ns;
-	}
+	if (now < val)
+		return kvm_counter_cycles_to_ns(timer_ctx, val - now,
+						timecounter, cyc2ns_max_cycles);
 
 	return 0;
 }
@@ -1454,6 +1475,10 @@ int __init kvm_timer_hyp_init(bool has_gic)
 		return -ENODEV;
 	}
 
+	/* The most cycles that cyc2ns() converts without overflowing */
+	cyc2ns_max_cycles = div_u64(U64_MAX - timecounter->mask,
+				    timecounter->cc->mult);
+
 	err = kvm_irq_init(info);
 	if (err)
 		return err;
-- 
2.43.0

