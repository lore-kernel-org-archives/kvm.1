Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013369;
	b=UQeG9fpVf+RmrVK7VdDsR48PEj25VqjFNlPj/MdSlxvxshBrAoMa6CQUcRe3l4uniueH
	 uOtSk7tYbH5VsNobZuVXiTgecPboiB0416l6OzixzAnxAKe+TD1iApEBghWhAhTnkU8jS
	 kb/Xll4M+TzZ+9sdrh/4+rSBV1Ryp97X/ooOf9/8y87jN2ngtMc3YzK7SkeesAj4evzsZ
	 IIqgSTRgwWB1DOZoRM17STFyElSrrPVeQn+B16ovlvK/B9lFo4KcylzYEsDlEsArIQUnT
	 WT+YwlOhIzrMBXPP1CrpkB+cF9lii/ITMCQ+yAVtCqzJi0eknvS59EzFBCqS8mWC51Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=uCdvyckXulzNaJtXwZ+OpIpwvCEsre9WBMKXx3fHfOg=;
	b=YKcFjXb50gMKXcBz+RftO6Bn1ZNG8qJ2dUufs1HzTZZfBLL5aHrXp9XYhFZxrB7BUnDc
	 +1hnbwyUajgogCn4ZMxdvkuf6M9BZnI+kW8VhA/t/v++3VZYbig4XEC0UXbQCjuUcgFtc
	 85oCGnkwMAa+kS+9BykLLalnGB7k6w536uWnlZ0g7QcOVEAjgp1P70XBnlVAbdgME9oSo
	 Y85A58A051KbOZleVIYYveH5yF2HKI3agoTetgwQdjYcSYJy4wJF7/cqoJ3YiO9mjlCQv
	 JGRnKmT4FWYJtWgCSgTuXb0EQ6IsFmsCDbn6sDWNxoLmPVuvpZHR7E00WGFI8MfdPng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BU5KZWbs;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81AEA60A5BC4
	for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 18:22:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81AEA60A5BC4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BU5KZWbs
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4ab8b4887d4so1086949b6e.1
        for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 10:22:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797013368; x=1797618168; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uCdvyckXulzNaJtXwZ+OpIpwvCEsre9WBMKXx3fHfOg=;
        b=BU5KZWbs4nMY3QkIM3E6TRnSI+JTVvLEO/Fdc+2oJNGe3PfFuxSZighEtGlsvWGAIC
         9UVivN84BtxICs9tU0kVFth+slIQ77XFtkFiGQcYUFVy/Xu1K16+E/Yd48X1ft9YfqAq
         TdUqwx2mwCeP2RA1hORlB2gR5GmiZz6d+ft63ZlC5RnirY1FMx6HjlnZohutq8nJZPdC
         s5sCYOlBtQHbkJRmUGtIR8nIwDC9aNd61PsH8Ix9op5STJlIu5902BD+tTF95mOpcc3/
         sOPtXj2dZ0xXHeN8nKIYeUNpxCeH0S8wh4kCfXgoeuQAtSpkPfmoJ/3O7/7gqAcgUlQ5
         lemA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013368; x=1797618168;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uCdvyckXulzNaJtXwZ+OpIpwvCEsre9WBMKXx3fHfOg=;
        b=BtP88YeZwHzN6WWEKknDxCvZX+r+0qEeWktwdPlBAuvKpRkbf/zUpZNcuLEzuBhj2Q
         ehhEUEwkPS58xMnZbklgV5BDIVxz5HpgFVOAjUwPndUcjk7AOpwD9qi+L37BJY64QAOL
         TpWP7ApA6gAu7OdJ0K2mYsqETIh2BOqgKlr2er7ZAIpCt+LAByrePoEMqU8hpFuMFvav
         VUNTiKkE3g+4YiUXZt868upnXd+Lv15WCGbaF+nDiQJ88QELRHMChu/mUUJvnQ/xVLsW
         ZaCaZ5UmxhxfQFEAULyOWVMYZtq6fktCisBeG1h4RAY90FR2YXDz8LySjACpM2t7b2pa
         kN+Q==
X-Forwarded-Encrypted: i=1; AL+hErELkT/+9Q0W98BUhSjB9a/+2QoRRcUoNMMU42ORTFJbLq7vqImEbvMF9DY7pUPBaGVpN1k=@vger.kernel.org
X-Gm-Message-State: APuU4Z/eJD4bd0DjU57wNCg/lz6bswsISl9YcEZ7HzTUlenk30Lqv9pv
	EVyvbxIkh9L3kmGqKPjM0BdEV03xx6tFRDD7sMQAT2LLwqBfjV8CfyDK9vu3yzOQQLSF/DRA/rd
	NjNno0XV7VTvABhwkTQ75m9ez3A==
X-Received: from jagi16-n2.prod.google.com ([2002:a05:6639:50:20b0:624:4bba:8ade])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:f07:b0:57f:daa:9b70 with SMTP id 5614622812f47-57fc62bc0c5mr4102304b6e.26.1797013368337;
 Fri, 11 Dec 2026 10:22:48 -0800 (PST)
Date: Fri, 11 Dec 2026 18:22:16 +0000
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
Message-ID: <20261211182238.2460233-10-coltonlewis@google.com>
Subject: [PATCH v11 09/31] perf: arm_pmuv3: Allocate counter indices from high
 to low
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

MDCR_EL2.HPMN assigns low-index general-purpose counters (0..HPMN-1) to
the guest and high-index counters (HPMN..N-1) to the host. Allocate host
event counters from high index to low index to minimize collisions with
guest counter partitions and avoid rescheduling host perf events on vCPU
load when enough upper counters are free.

When allocating a 64-bit chained pair (even counter idx - 1 paired with
odd counter idx), verify that both idx and idx - 1 are present in
cpuc->cntr_mask so an odd HPMN boundary cannot allocate a guest-owned
even counter as the lower half of a host chained event.

Tested-by: James Clark <james.clark@linaro.org>
Signed-off-by: Colton Lewis <coltonlewis@google.com>
---
 drivers/perf/arm_pmuv3.c | 25 ++++++++++++++++---------
 1 file changed, 16 insertions(+), 9 deletions(-)

diff --git a/drivers/perf/arm_pmuv3.c b/drivers/perf/arm_pmuv3.c
index 9ce915754b0a5..667ce27d2347c 100644
--- a/drivers/perf/arm_pmuv3.c
+++ b/drivers/perf/arm_pmuv3.c
@@ -957,10 +957,12 @@ static int armv8pmu_get_single_idx(struct pmu_hw_events *cpuc)
 {
 	int idx;
 
-	for_each_set_bit(idx, cpuc->cntr_mask, ARMV8_PMU_MAX_GENERAL_COUNTERS) {
-		if (!test_and_set_bit(idx, cpuc->used_mask))
+	for (idx = ARMV8_PMU_MAX_GENERAL_COUNTERS - 1; idx >= 0; idx--) {
+		if (test_bit(idx, cpuc->cntr_mask) &&
+		    !test_and_set_bit(idx, cpuc->used_mask))
 			return idx;
 	}
+
 	return -EAGAIN;
 }
 
@@ -972,17 +974,22 @@ static int armv8pmu_get_chain_idx(struct pmu_hw_events *cpuc)
 	 * Chaining requires two consecutive event counters, where
 	 * the lower idx must be even.
 	 */
-	for_each_set_bit(idx, cpuc->cntr_mask, ARMV8_PMU_MAX_GENERAL_COUNTERS) {
+	for (idx = ARMV8_PMU_MAX_GENERAL_COUNTERS - 1; idx >= 0; idx--) {
 		if (!(idx & 0x1))
 			continue;
-		if (!test_and_set_bit(idx, cpuc->used_mask)) {
-			/* Check if the preceding even counter is available */
-			if (!test_and_set_bit(idx - 1, cpuc->used_mask))
-				return idx;
-			/* Release the Odd counter */
-			clear_bit(idx, cpuc->used_mask);
+
+		if (test_bit(idx, cpuc->cntr_mask) &&
+		    test_bit(idx - 1, cpuc->cntr_mask)) {
+			if (!test_and_set_bit(idx, cpuc->used_mask)) {
+				/* Check if the preceding even counter is available */
+				if (!test_and_set_bit(idx - 1, cpuc->used_mask))
+					return idx;
+				/* Release the Odd counter */
+				clear_bit(idx, cpuc->used_mask);
+			}
 		}
 	}
+
 	return -EAGAIN;
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog

