Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798873936;
	b=241+z0j5NcFr3qJ8oDR0aTZiCyFMWfNCnPqPZbY/E7/xdnXWC78DS/n4I4gABpMUEjcP
	 xZSjHeni2g1pgCzz2OFKS5bksH2Lci/uNot7kUqCR0DCD8RHZsq/iz2JjPqXmXk6msgw/
	 +39bp0PYd+mMo/KfSLP4pCZ+NVH/szWVruvdRRbCek9FqgOzeIIcTyXsdd9KfgsUQ0ykf
	 cZCVBhAHeGfqe6aA/B9wZM53/dNFnBNMMKfB05N7+1xPuoGXho2igdmeM45RYzoo+F8hy
	 nQzSDyoxA8U1n9nX40Y//APrJ7faQBD55TK6NJRUlo6i7PKOXJQlkxsWhDi2dO9bCdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798873936;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RjihZdbaVMKhDztLw0lJZU+ft3XjFxKGYBRzVY5jmMM=;
	b=TMqOvwbzs4kYzphwaJBVmF659eOlmjel1gU+c8/kzWwymfSoCNFUOrAad6MfYvKqcbI5
	 ZkzSQEOGIi4ptau9wmfnHLoHCLuX9TqPTDj115mN9FBRYfF+Ho0PfhXBhOKf6vXEHb9A3
	 Kx0a6HX5F02YVNuACNLnW/ZJ4yKx1DbP+av8ApHeLpGoksCItkX1D/p77kHpTMokN1BJR
	 XGLiQAdKfUBYQJIpBKyUH99ilfq05+1hgdA0x3UReg/WL+VXnt8XDdblCrm5rdI3Fl9dn
	 j+Y6/zpQaEtD7lzna1AoBRPeh3uV83heUkZ6pKj2yesnzE1Ae2rqgqI8J4jrpW2eJVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w24b5rIg;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E737606A684
	for <kvm@vger.kernel.org>; Sat,  2 Jan 2027 07:12:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E737606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w24b5rIg
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so61761925e9.0
        for <kvm@vger.kernel.org>; Fri, 01 Jan 2027 23:12:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798873935; x=1799478735; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RjihZdbaVMKhDztLw0lJZU+ft3XjFxKGYBRzVY5jmMM=;
        b=w24b5rIgTj6hXo9aT0MP1VjqI3seb2eOk2+RGCFgTyysmezFhiiaIvddba6wcF73i4
         HYdbdAPXmpnJlWC0+L2XY7qmQTwXiHOt3RH8uY6mVi8afFU05X1AiJZF5bABd+YgSMrT
         NDxVzPl/Q942JzMeKuDCjTTmj0ioI5rmsZrFAcdqpKO8fvpg5tFi8JFNZlGiCuUZTJ5h
         NxGQ6rw/ah+aySPIeUHroKm/Wagzc1/ajxXLemhQhZcWh/mxxC9bpUlbnPe5x5JEFtYl
         iLAudXaEcJ80kd+/O3BHDgylH812UGgH3uF8N3SdmB15kzMRTZ8ywhRuqBjqBb04qVTj
         ACjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798873935; x=1799478735;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RjihZdbaVMKhDztLw0lJZU+ft3XjFxKGYBRzVY5jmMM=;
        b=oJX4qIgj6lHRWirRILtFbLWpmo6rmUu2o3ncR8AqwhPPrE36iCgQVH/vIS4zJWgfqI
         CmCtkfgV9RnwsEMeVLWy/YWUu3vvdosq8WdfWzZzZ9WTF+u0niN5ApsK6rSNHqnX2mIQ
         jx3F6X8njrrXqC6LfsuMZTDRy77jHx/MaShe3iZavjKkt11pL2iQ/7ZLjgpYAbJbpV23
         kV9E/RgsNkiX9niIwC8/vA4WQtO1xH2tmah5R95gbLtGJwIZrsIxriM3El3yHrhor8Qp
         SPPnJNsShiYG9tGnEkJtkFlN6B5Vw3OayghL+jIasLRmh44Ay+9e5hokOmzWEh6EgTIP
         fZkg==
X-Forwarded-Encrypted: i=1; AL+hErHlvNxvVMT9rDPLVuMcAi1ePPTxAZMaWuu8SedGFB6NaB4Rzi9Z1F3oBSQCxKcdtvKeHX4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUEskUdGBEz41FA22uSUVr9KrNoOhq52mVlQbtFRrE122iWG/s
	wzBBlwgBoVglQQKSRXnrKrJTZezjAxqXXvKvFA82rEF/oIrxO5bK0nDv
X-Gm-Gg: AZFdTZeT8dPBStcAUBvKk5505GbZtbkMtbhy3838sq3QP3IvthPUtqksamPKSqRi2Ok
	pK890mcIB4bb0/1XOGMRSmKufsPGOAkct/mcr7wnGhjjDpHs3uV3pQfG6buZ6ApR9AxKm/UpNSq
	eYX3LjZTiX9UmDZ+QQCbHC1bthZhPg0PT70Sb8PXfHARvTxRaJeQVHFHxjpJnTn2QqD4/xapkrn
	78EmSo/LOmbO+EON52h7FBNAsaiVtnIezAThFlfmf9kKGCfzvck6QNsrOBG8CWyrhn189oDPl77
	5wlxUIhDtsIXCwKxmdwznQ8dWeMsBAukxiCroOdXjsBCJoM8tycMwsxU0KsV7fjpwzi6N2apa2D
	HtgIbZIRsAirIqE2ZRAmTkiGbFhsygcuBFr3soBGVDOYSeM6GQtYYpxExd9JeU0M8CoKdkZptqk
	IIsXkSKM3Uiyuh85+7n9X77efnu80RFF6iGj9hVcL+qpvte79mKm2z8S7j/EsOPvyNgH18PhQOx
	8hzFmQYYgy9rzm7XZyW8h/lzX9HT6H9pxfIDtyoxY+zJhbeGfl6t+FMcCOIcwigBvgOtju0Hbsa
	1R9F2Cq7zvThx3+Zza3A6grpNrlu4fzQ8F+vbXiKDhcnqsQtXdLtOcD/KozghPuUPIHYhVpBXcb
	looyE7cFuKcF0NA==
X-Received: by 2002:a05:600c:e546:b0:4bd:ad09:abff with SMTP id 5b1f17b1804b1-4bdcf8b0943mr380434625e9.19.1798873934640;
        Fri, 01 Jan 2027 23:12:14 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.16.242])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2a0125d5sm728456775e9.0.2027.01.01.23.12.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 23:12:14 -0800 (PST)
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
Subject: [PATCH v4 1/4] KVM: arm64: timer: Don't report an unexpired timer as expired
Date: Sat,  2 Jan 2027 12:11:55 +0500
Message-ID: <20270102071158.347246-2-haseebashraf091@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270102071158.347246-1-haseebashraf091@gmail.com>
References: <20270102071158.347246-1-haseebashraf091@gmail.com>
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

Do the conversion in 128 bits, so that it cannot wrap, and keep the
fractional ns carried in ns_frac as before. Limit the result to
S64_MAX, and make soft_timer_start() saturate when it adds the delay to
the current time: an all-ones CVAL is further away than a ktime_t can
hold. A result that did not wrap is unchanged.

Fixes: 1c5631c73fc2 ("KVM: arm/arm64: Handle forward time correction gracefully")
Suggested-by: Marc Zyngier <maz@kernel.org>
Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
---
 arch/arm64/kvm/arch_timer.c | 27 ++++++++++++++++++++-------
 1 file changed, 20 insertions(+), 7 deletions(-)

diff --git a/arch/arm64/kvm/arch_timer.c b/arch/arm64/kvm/arch_timer.c
index b2c5ba4..942720e 100644
--- a/arch/arm64/kvm/arch_timer.c
+++ b/arch/arm64/kvm/arch_timer.c
@@ -198,7 +198,7 @@ static inline bool userspace_irqchip(struct kvm *kvm)
 
 static void soft_timer_start(struct hrtimer *hrt, u64 ns)
 {
-	hrtimer_start(hrt, ktime_add_ns(ktime_get(), ns),
+	hrtimer_start(hrt, ktime_add_safe(ktime_get(), ns_to_ktime(ns)),
 		      HRTIMER_MODE_ABS_HARD);
 }
 
@@ -239,19 +239,32 @@ static irqreturn_t kvm_arch_timer_handler(int irq, void *dev_id)
 	return IRQ_HANDLED;
 }
 
+/* A copy of cyclecounter_cyc2ns() that cannot wrap, using 128bit math */
+static u128 cyclecounter_cyc2ns_u128(const struct cyclecounter *cc,
+				     u64 cycles, u64 mask, u64 *frac)
+{
+	u128 ns = cycles;
+
+	ns = (ns * cc->mult) + *frac;
+	*frac = ns & mask;
+	return ns >> cc->shift;
+}
+
 static u64 kvm_counter_compute_delta(struct arch_timer_context *timer_ctx,
 				     u64 val)
 {
 	u64 now = kvm_phys_timer_read() - timer_get_offset(timer_ctx);
 
 	if (now < val) {
-		u64 ns;
+		u128 ns;
+
+		ns = cyclecounter_cyc2ns_u128(timecounter->cc,
+					      val - now,
+					      timecounter->mask,
+					      &timer_ctx->ns_frac);
 
-		ns = cyclecounter_cyc2ns(timecounter->cc,
-					 val - now,
-					 timecounter->mask,
-					 &timer_ctx->ns_frac);
-		return ns;
+		/* Cap the delta to the largest ns range we handle */
+		return (u64)min_t(u128, ns, S64_MAX);
 	}
 
 	return 0;
-- 
2.43.0

