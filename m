Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013369;
	b=L2euB9fqubBkavvEUYUd0CP/E1nyNjXvIMMoQK6D0BL1KOzmQVAWf6iaStOYDZUTQj9d
	 Y46p9pDA4wfY9uV7bpWg/R91PH8veZbaArdgi2ng19tgWrEhNs3eSDDdXqyGne8B2g0HX
	 GnTMgPI7O4OWX6woPNjluLT9sqUsKtsu0UlOy+PKAf+VBWfl8s4NT1kdXwX+ks4V1clYC
	 kpoyi8AJ3TqmWRosw/XZQ5LhmQyZ0dAtX51Wo/hFB+0U2Zbvp6txqFzguVZjmUia5GfA5
	 Suaa1ZNbIJCMGg0peT55nymuEBYMk7qSiDh+k+J2b8RuK5wxKPn7vgECDaxSnfI374w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=qjgj39iHtL8TrCfI/iHphUbjZ6++2PyqkGQ6z/2+vdE=;
	b=la/op2JkX9R7dA/g8+E3NOfpiQHtehVXOKCr2Gi7LcfYD4VMW0xp+KkXO9DyF+O6lZNC
	 vUmLkiyIBfVgPmNoqs3x4nV9BW6wxj5H4Qxd6J91JfdlChzee2wB4GwNV7DdDOCqNIBgq
	 wVfTTIywCQD6+1P3eyNSRFmx54n8lup5sv/7vkh5k2j6TRS7RWpIb41zoQsaMJOfRx4OU
	 JN7tYbTU+tx/SfDHR2I81of1p4KvFMOMkmkyhecbdclc7/sXbzP/9DQbDmzd/cLD5mGLs
	 Ojp9S3aH3qgJgjAPjcDBd3HJDF/ier9HlhuJ8VKME/zJLb82O98VAvghZUAR0hYUX4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=C0rl+8pN;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B51F260A382F
	for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 18:22:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B51F260A382F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=C0rl+8pN
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4c55ba309c2so1758950b6e.1
        for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 10:22:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797013368; x=1797618168; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qjgj39iHtL8TrCfI/iHphUbjZ6++2PyqkGQ6z/2+vdE=;
        b=C0rl+8pN/e3HNiAe1wpUPVfBCdP4Do8m7M0JLa5uKdwUq26GOdHwkBdTFESZ5/CEZ6
         1du9egEsgdK9Cyxlk5EcRV7KSQj9RXK3zyBZ/qeNuEO9NF3EPcim0w9YonM4HskzyUaU
         PnylOwZqaevBnjZmYxpsptY73d2PLPiYTEhUT3rJazYEGUUOwtFQatFwAz1QqxMFgdYh
         Jg3L/9SOJCTXZiyuxVwqasR6CzAWI21D88tXabBs5p8yu032333Stj9z25E3jPMiF2la
         pAJ0Rii5bIm9oTkh7Vi0M+Ym6SWCf5gcDsYkI5/qlxzobfUA/BGKcvGlMWx9N84hgAdQ
         dZxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013368; x=1797618168;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qjgj39iHtL8TrCfI/iHphUbjZ6++2PyqkGQ6z/2+vdE=;
        b=aMHxSMrc+UsXQCZYig5cHrY5R+uNHEpKPQmVK0rwUY2aTOWTESfIO91Dzar+andL0p
         mwj1FzEae5DtTPDJN3lW0tBs2tnEmTRtgdpxw7O5/sehI8VNaLdhfbqgUbvyH0aG8R0U
         s+S3m1xtRlei1BdL+u1hDb37QFnBDziOoGAM1ew2N6kUkFoixI0L7qjI63UkMlPOeEDq
         eiZAcsCQymZRNEssTqKLA9MvNA2rMvaKT6qbIYP1UfWwHyga0XvCXB6YojZZWYAlfqul
         dFg6+AOVaTNzgub0895+MIkaoXztFGEv70Wd9TcepefZp9eWUwoqkhFI1g7xTpc7MULV
         44AQ==
X-Forwarded-Encrypted: i=1; AL+hErEoi+WPIepF7DZcAcyKakdt2tESw9uDfGVPmcM3BfrnLzrhCMnGcFMppFAn839+e9a+W40=@vger.kernel.org
X-Gm-Message-State: APuU4Z9VaKkofhG/DLddtcs3jce2U4sxkAsRNNS9ZD4lxYXoi7MwTxfx
	L1Ad/ea2q5nnodwxc6bVyRWzZzLiGHD0PoBm6vOEbwlF02orWv+uLr0FdjDKxtHiaznC/f0HF2X
	qlHDbYxxBIRIIvL5ytOgrssDX5w==
X-Received: from jafz12.prod.google.com ([2002:a05:6638:6ccc:b0:624:74eb:fc5e])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:c3ea:b0:57e:dbc0:270b with SMTP id 5614622812f47-57fc638cf36mr3539141b6e.59.1797013367547;
 Fri, 11 Dec 2026 10:22:47 -0800 (PST)
Date: Fri, 11 Dec 2026 18:22:15 +0000
In-Reply-To: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211182238.2460233-9-coltonlewis@google.com>
Subject: [PATCH v11 08/31] perf: arm_pmuv3: Check cntr_mask before using pmccntr
From: Colton Lewis <coltonlewis@google.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Russell King <linux@armlinux.org.uk>, Jonathan Corbet <corbet@lwn.net>, 
	Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, James Clark <james.clark@linaro.org>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Mingwei Zhang <mizhang@google.com>, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Colton Lewis <coltonlewis@google.com>
Content-Type: text/plain; charset="UTF-8"

When the PMU is partitioned, PMCCNTR_EL0 is reserved for the guest and
removed from cpuc->cntr_mask. Move the PMCCNTR_EL0 availability checks
(cpuc->cntr_mask and cpuc->used_mask) into armv8pmu_can_use_pmccntr()
and un-nest the 64-bit user-access fallback check in
armv8pmu_get_event_idx() so host CPU_CYCLES events fall back to
general-purpose event counters when PMCCNTR_EL0 is unavailable.

Tested-by: James Clark <james.clark@linaro.org>
Signed-off-by: Colton Lewis <coltonlewis@google.com>
---
 drivers/perf/arm_pmuv3.c | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/drivers/perf/arm_pmuv3.c b/drivers/perf/arm_pmuv3.c
index 973d4abcb3a6e..9ce915754b0a5 100644
--- a/drivers/perf/arm_pmuv3.c
+++ b/drivers/perf/arm_pmuv3.c
@@ -1013,6 +1013,10 @@ static bool armv8pmu_can_use_pmccntr(struct pmu_hw_events *cpuc,
 	if (cpu_pmu->avoid_pmccntr)
 		return false;
 
+	if (!test_bit(ARMV8_PMU_CYCLE_IDX, cpuc->cntr_mask) ||
+	    test_bit(ARMV8_PMU_CYCLE_IDX, cpuc->used_mask))
+		return false;
+
 	return true;
 }
 
@@ -1025,14 +1029,15 @@ static int armv8pmu_get_event_idx(struct pmu_hw_events *cpuc,
 
 	/* Always prefer to place a cycle counter into the cycle counter. */
 	if (armv8pmu_can_use_pmccntr(cpuc, event)) {
-		if (!test_and_set_bit(ARMV8_PMU_CYCLE_IDX, cpuc->used_mask))
-			return ARMV8_PMU_CYCLE_IDX;
-		else if (armv8pmu_event_is_64bit(event) &&
-			   armv8pmu_event_want_user_access(event) &&
-			   !armv8pmu_has_long_event(cpu_pmu))
-				return -EAGAIN;
+		set_bit(ARMV8_PMU_CYCLE_IDX, cpuc->used_mask);
+		return ARMV8_PMU_CYCLE_IDX;
 	}
 
+	if (armv8pmu_event_is_64bit(event) &&
+	    armv8pmu_event_want_user_access(event) &&
+	    !armv8pmu_has_long_event(cpu_pmu))
+		return -EAGAIN;
+
 	/*
 	 * Always prefer to place a instruction counter into the instruction counter,
 	 * but don't expose the instruction counter to userspace access as userspace
-- 
2.56.1.987.g2ec0ab4260-goog

