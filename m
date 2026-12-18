Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797627607;
	b=G8Ina4rKNnayrcWnFoOS3U0LskXhbB/vwhE6U0V5i879kS/3Bje0C3ZoM6at6DN0yADi
	 H2CYXDxYLmAGbqDpp/OH5A9ja8igUY3vU+QprQd/6mm+a2+4cOkegMEKuObVSs/LVVzOK
	 Jkiiyjxb+oVJjT147BND6GRNS9olTM9wasYRqndvO8+su9byC9J6wjZlTaiRZ6jORrVUa
	 ZcPVLSuwqGlLWfNVlXDFDo18B0vmu3xOOuhi9vR2u3oRuNd3Tdxp05E9qBzqA2dmlaPpU
	 HT1kGhr5qRhdSXSe6fQy6z50Zw/0ewOUXQZe8cbcXf/PIa5IZ3qMy/hxSqdAGqAoD9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797627607;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Dtmmu9o5YGUWJp/L9x3LU737kI1MTiP/20AlDSG+rFE=;
	b=M71LyqlJWEEoVoo+UCgt6/z5Bzp+JW9Fo1PnLi6wqonOoDvgIpl81ssN+R+DGZqe0R7/
	 UCOpeRkKQ7XR++I/rvidD/Gc2eO2sZeC+YRE6K6h59J61tDcnT7xx28l6ikaPoVOtCkBK
	 QXPQMluD3zNSE4DZO+Sxhr4R1UAmEkVYEPt+nttnk+uENIhxnEbilJN/RperlQZhi7FoU
	 P6Miiu0RFIc51S97WH0LzMj7CFWOxBPC6t2t0g8z77KaGNS9nMq7ghZbF/cQvlxbqE1cQ
	 xLzW0c+7jpjegwBLFx0P1HxOUFhNtp3a+noui4nVUYeImq497ZFIFhnN5695Rqv9Hhw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Qa/gwX6r";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B6D8606A331;
	Fri, 18 Dec 2026 21:00:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qa/gwX6r
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797627606;
	b=D12STjdFR4N8S64px6WlyD+k/gxb+7JcQL0LwCYfdMTshxYJ/coT3oHn+lZlMi46yKeU
	 G+dNG+5mQLYdW1uz+wvJzaqCgHweHaQqMkCLgrI7mAeVp6LnRhwL3ZlV5o5hIm5bqdJRe
	 XhI/YGnGJDrBWo4YzkuZBMFRB85t/6cn0lcmDZVW7AI+S0KPvxUUeZtTjbQc+W/n4HzYA
	 m7lhG8boNwTL+SnFoW023Qr4NogzKL//4LIb+3oykVZM19VC5A+G06O1hI0hDImKm+qM0
	 Ejhb8cPX8nZ61zpbbI+q/p7SX7YRNuz+j9S2o8QW/FUjvsUhTvTgMZy2Lv+po4H6n5g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797627606;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Dtmmu9o5YGUWJp/L9x3LU737kI1MTiP/20AlDSG+rFE=;
	b=wK5d7iYG+lJc63dtbtAwIhJEV3dLRtpDROe3BfoRrINYGrZLJKOCFYHoU1nOJtUU2gl2
	 gZ/JOWoFCHsyJsdDm01wuBjHuFxcnHTZuPrpqSPEsQHtOFUXyjgV2hhQ9WvyEtr2a/91B
	 hpMdKTssLW5GAFidF+/ghlYE4rrztnDeFSQnDDID1CT6Fx4rZFJOXB7+NDBzyuvlmIofe
	 sdRumw0BiM3mprYs/wAGc8IP2r1HSoPx/uhgA/6M7Dr406u0r5gorJ8yzFL8EwnZk0lil
	 S1aAEcDTPLoueLaDmNKu9YLAHK3CMudifkIxH2YIXq60iqY0ZAsOpOgn17Z0gnXvShg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 519281F000DB;
	Fri, 18 Dec 2026 21:00:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797627606;
	bh=Dtmmu9o5YGUWJp/L9x3LU737kI1MTiP/20AlDSG+rFE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Qa/gwX6riTTVHn2eOVbA5SqpqxqPZprWQoYEOIyH/Nh2hZwaLKLjSgjUmc9t3exI6
	 GDgl6LgPi3SjUrCzuByPUP8DD+X8F6wUhB5LGJRICs0nxCvDlDI1zN8rqUMi4x02HE
	 UKbDQDFBpCEQ/RiV9xFnUITGhYITLRdzP9xn+c7fRWv82a+zE8DIvUm+/PTol2fs0m
	 00mv7BMwDqKdlsQ0V5t8Rgy0HHWWs/gJ2fnoNTMHJ0V6UYq0OSLGyO5m50IltYCIUp
	 eSiMiZjbrCyylBQLzxmwurzIZcnZuGHwpQ6U5l2tRS+2uUIsnrNDH52QwQvs/s5+gY
	 j+dfPtoFOq7Tg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D3018554C7;
	Fri, 18 Dec 2026 21:00:05 +0000 (UTC)
From: Ahmed Abdelfattah via B4 Relay <devnull+me.ahmedabdelfattah.dev@kernel.org>
Date: Fri, 18 Dec 2026 23:00:03 +0200
Subject: [PATCH v3 1/3] KVM: x86: Bail from the WRMSR fastpath if the local
 APIC isn't in-kernel
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261218-kvm-msr-filter-fastpath-v3-1-6ad3cd764325@ahmedabdelfattah.dev>
References: <20261218-kvm-msr-filter-fastpath-v3-0-6ad3cd764325@ahmedabdelfattah.dev>
In-Reply-To: <20261218-kvm-msr-filter-fastpath-v3-0-6ad3cd764325@ahmedabdelfattah.dev>
To: Sean Christopherson <seanjc@google.com>, 
 Paolo Bonzini <pbonzini@redhat.com>
Cc: Alexander Graf <graf@amazon.com>, kvm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Sashiko Bot <sashiko-bot@kernel.org>, 
 Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797627604; l=1836;
 i=me@ahmedabdelfattah.dev; s=20261106; h=from:subject:message-id;
 bh=hFITCnPXs9tlIXEzWS8EwJzSkKP3R7szKWx6I2bbAy8=;
 b=gQrCy8fzmQR+wRWFbXxgASJJDDsh6gWE6HAhAEWfAEp9PhATk2zmykiGPhhWl7vxuYiI23o0H
 Lq3U4/P8bsmDgfRgSPco4sc24Hrs9tTxeH7+HZkeSUhIXbF5pbVgQwb
X-Developer-Key: i=me@ahmedabdelfattah.dev; a=ed25519;
 pk=DHEHKU4PddrkJ/iYMZpwyyXsFyIQ6ySjTttKLrt9YqI=
X-Endpoint-Received: by B4 Relay for me@ahmedabdelfattah.dev/20261106 with
 auth_id=1438
X-Original-From: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
Reply-To: me@ahmedabdelfattah.dev
Content-Transfer-Encoding: 7bit

From: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>

Bail from the WRMSR fastpath if the local APIC isn't emulated in-kernel,
as there is nothing for the fastpath to do without one: both MSRs that
it handles, the x2APIC ICR and MSR_IA32_TSC_DEADLINE, belong to the
local APIC.  Today only the x2APIC ICR case checks for an in-kernel
local APIC.

Without one, kvm_set_lapic_tscdeadline_msr() drops the write to
MSR_IA32_TSC_DEADLINE, but the fastpath still skips the instruction
without consulting the userspace MSR filter.  A filter that denies
writes to the MSR is thus ignored: the guest doesn't get a #GP, and a
VMM that emulates the local APIC in userspace can't intercept the write
to emulate the TSC deadline timer.

Fixes: 1a155254ff93 ("KVM: x86: Introduce MSR filtering")
Reported-by: Sashiko Bot <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-277968@kernel.org
Suggested-by: Sean Christopherson <seanjc@google.com>
Signed-off-by: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
---
 arch/x86/kvm/msrs.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/arch/x86/kvm/msrs.c b/arch/x86/kvm/msrs.c
index c58889cf36f5..ab5307682c4f 100644
--- a/arch/x86/kvm/msrs.c
+++ b/arch/x86/kvm/msrs.c
@@ -927,9 +927,13 @@ static fastpath_t __handle_fastpath_wrmsr(struct kvm_vcpu *vcpu, u32 msr, u64 da
 	if (!kvm_pmu_is_fastpath_emulation_allowed(vcpu))
 		return EXIT_FASTPATH_NONE;
 
+	/* All fastpath MSRs are contingent on an in-kernel local APIC. */
+	if (!lapic_in_kernel(vcpu))
+		return EXIT_FASTPATH_NONE;
+
 	switch (msr) {
 	case APIC_BASE_MSR + (APIC_ICR >> 4):
-		if (!lapic_in_kernel(vcpu) || !apic_x2apic_mode(vcpu->arch.apic) ||
+		if (!apic_x2apic_mode(vcpu->arch.apic) ||
 		    kvm_x2apic_icr_write_fast(vcpu->arch.apic, data))
 			return EXIT_FASTPATH_NONE;
 		break;

-- 
2.55.0


