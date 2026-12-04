Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385359;
	b=PbSYLJ/I5D7nWgDSZN0jdaTcc0TXgvOf/i232A87tBfkE0c39brj93/CQb/vzawVnoD8
	 KuB568j0VY8NscOxnrpL0TxAodCTWHqkluF1vRG278qcMclN1/I6srVzzn/wIadDKJHVa
	 P1PmYmgfPICAlIkI1Pi3/cYFTAMFKtbgqAUsc/WaXOS17GG9tXKUAUwTfiHTj2K7jHaiT
	 cfpMLx5V500eXaPBT7dbQTo2MCoYm5s7iAFRtaxg8mU14aWsG481rv5bBWYN/Kve6aVOA
	 QkhHeZQjEodNIwssgrz6Q+0zb2LssnINORcVodzjBoEa+JGsdqVjTwEztLukpMqrv7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385359;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=w6T17EY4/v2a0meF++X2rSBodoIMKDQUxWVfvR+F9eY=;
	b=Aj1dwfzxAwCufJOvpBz6+KlmWVk7cVxa4I/ofeV7V5oH8rsjP/aJheeuxSwyACOwTAHr
	 Lqh5gx29KZ3FL4kQ21FP3TW2c/4gByNd7i+03IqM2Bd35BXA3NEXeYC1ai//SQ/6/nau2
	 +0bC/eDFphdG+3Yy31yEsBkjU+W+NMv7Ifutvpqmh+AFTFyF++pQNSGL/4JKJWPcEREHK
	 VIIHunhXMHk2DEVSkGVObifKyT72z9/03toFRnml2dHQf6gw3xtEqf4r+VLFI1qH50ase
	 3vnhri2cRDWIsoIwjoj/CqDNtfvg+02LR1M3luBgQkiSgylCzRzwCvmjdBcgNApX2gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SKs6MF4E;
	arc=none smtp.remote-ip=91.218.175.163
Received: from mta0.migadu.com (out-163.mta0.migadu.com [91.218.175.163])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 756C5606A322
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 11:55:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 756C5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SKs6MF4E
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=GeTGjX8tWuLSN60WtbShk+a41qFM1jXEsffHeA+0v9A=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796385355; v=1; x=1796990155;
 b=SKs6MF4E+zlYW2rat2lsY+quLHlu8tMe8z9EysBZbUqRz75U0XNO8o6p69z7x25h402MpYG8
 HtibO5lhZLpe1RWF9c9U9PEOdNaD0L8qd2z7FLCVL+0uGgR8TRzfx+WvBsPRyiSl6u0FmrykZr0
 mcGoS5AGYi+qMUr8hz9WGIMw=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 704f6e2a017e20a4;
	Fri, 04 Dec 2026 11:55:55 +0000
X-Mizu-Trace-ID: 704f6e2a017e20a4
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: sashiko-bot@kernel.org
Cc: kvmarm@lists.linux.dev,
	kvm@vger.kernel.org,
	Oliver Upton <oupton@kernel.org>,
	Marc Zyngier <maz@kernel.org>,
	Fuad Tabba <tabba@google.com>
Subject: Re: [PATCH 2/2] KVM: arm64: selftests: Test PMU counter overflow in vpmu_counter_access
Date: Fri,  4 Dec 2026 11:55:54 +0000
Message-ID: <20261204115554.2926710-1-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-249654@kernel.org>
References: <20261204104911.2797512-1-fuad.tabba@linux.dev> <20261204104911.2797512-3-fuad.tabba@linux.dev> <sashiko-outbox-249654@kernel.org>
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

On Fri, 04 Dec 2026 11:06:30 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] kvm/arm64: missing CPU pinning in run_overflow_test() breaks
>   big.LITTLE

Known issue, James's patch [1] fixes it.

> - [Low] KVM: arm64: selftests: missing ARMV8_PMU_INCLUDE_EL2 on CHAIN
>   counter

The count is UNPREDICTABLE without it. The fix below (tested) applies on
top of this patch. I'll include it if I respin, or feel free to fold it
in when applying (whichever is easier).

diff --git a/tools/testing/selftests/kvm/arm64/vpmu_counter_access.c b/tools/testing/selftests/kvm/arm64/vpmu_counter_access.c
index 57e2f39863767..7d1cd4acdcb9b 100644
--- a/tools/testing/selftests/kvm/arm64/vpmu_counter_access.c
+++ b/tools/testing/selftests/kvm/arm64/vpmu_counter_access.c
@@ -715,7 +715,7 @@ static void test_chained_counter_overflow(enum overflow_wait wait)
 	int i;
 
 	write_pmevtypern(0, ARMV8_PMU_INCLUDE_EL2 | ARMV8_PMUV3_PERFCTR_CPU_CYCLES);
-	write_pmevtypern(1, ARMV8_PMUV3_PERFCTR_CHAIN);
+	write_pmevtypern(1, ARMV8_PMU_INCLUDE_EL2 | ARMV8_PMUV3_PERFCTR_CHAIN);
 
 	for (i = 0; i < NR_OVERFLOWS; i++) {
 		overflow_stop(CHAIN_LOW | CHAIN_HIGH);

Cheers,
/fuad

[1] https://lore.kernel.org/all/20261125-james-kvm-pin-pmu-test-v1-1-c3ce989233fb@linaro.org/
