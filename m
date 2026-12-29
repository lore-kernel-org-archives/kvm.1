Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798543405;
	b=nFU6baU648UHT8R8HHrf9jNXojjEHV95HHDYVP4xAHNy++5Kn7nOrllI3e1P2KJRU6fS
	 sJvHhCkZqj9mWPf1ongddijAPaCl9BtuOGEDmU1izF26FW0if1GlDQRKa0g4xMehhfIja
	 mSGjUk5bYvba7iSaR9Jd4iOvexnjhlVRbocVzEqrqjDml5gi7agf5dSoe3GnS4SOp6Cq+
	 icovd/wmonLg+FXL7CxEQWr5YV70PYvZ/wXPjSmTdbHPHNLOOY8T540kg62N4kF8f/ikI
	 FjljPayHPxLSyt6Ewpu+12ucB8d3bIEXlteYHBT5xRFsF3NszJ9nwkj0+hIYsrRTbFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798543405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mK1BJEjZHeJhfjidQPX51/cP04mL/MgCS2As9wHuJDA=;
	b=I4BTBd2ujlM2S/7/eyoT8oVHRUpJ0EuqyEnUllPPYii7ofq9Cj+EbjVPt+lo9C6+nsN6
	 vwRQaW5noSPdHVNYB6tcQvYzlaGhcGMnZchDRW7M0xnCY3nzWfUT8UW3A/q0DFopUH+J2
	 XAHNDT2l3+r7poWC8sCAA1szMOl/YT/jFD1rfqFQuZjP2b5kDksbPW7wHm2l/de6HvCZg
	 NxlTAqjA3QHupgPL2k7uJPKAVaqPev0/ihp5zUsxkd3s35SGMrPMWeEm2Js7cDDoZt/N/
	 C6cGmVZv0+bYNslu74/BPP4cqwe+FhtN3THKBW9gLnTz65YVnOgY0kRbP4uUoOlOZnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UryzZgLf;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D9E6606A335
	for <kvm@vger.kernel.org>; Tue, 29 Dec 2026 11:23:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D9E6606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UryzZgLf
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso3702697f8f.2
        for <kvm@vger.kernel.org>; Tue, 29 Dec 2026 03:23:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798543403; x=1799148203; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mK1BJEjZHeJhfjidQPX51/cP04mL/MgCS2As9wHuJDA=;
        b=UryzZgLf1e+vsEmFtzQEGm+TENOs38ot8pZUrKx33sAj321dCY0qWk6/MHsbxGmHzz
         6HO/cTg+xg4BDDSdTnB0epb08ZlMxfwgoXjOwZdblI/hjYTeF0aK1zxW0HSm5qohgWaR
         Tqv1S12QQ7cVnxzRJvWlk6GA7bzi9TdTUTQmYWzkBCBBwsgGu3Sv+jgE82k3gn/9G7Sb
         voNKVfXIy6dfO7lgdjYztvGUPBFBm+AJ6BWrEehcxSDxkzkI4Vj0JsVXAZCS5GEUuCFn
         5yaj5ZLxyq7I1Q88bVBUa3eL5L0v/RrzWI5xzyFSuv7H2w4TbH8W9SrcdPhkSl/uJ7Il
         CSrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798543403; x=1799148203;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mK1BJEjZHeJhfjidQPX51/cP04mL/MgCS2As9wHuJDA=;
        b=WWQgBg8ehCdEbw2pc/PYlVY8mup2hSQ5EVRxGZ2BA+F7Fe+hrBsM0OH+MjDQm2h1pV
         +yt+EazTcbS/nBxKLF6IzRJWo68I137dOVTNoZDrMEF92/ZdmbQARBpyRkTYBcn06wM9
         bbNNvuC3kpShOz5NSwR7TqaNDeOuNRY4vU01Cfu13noKKBYl7NprLqAiVo41Kb/w0kJq
         PIy6Fb6UUed3vz91UjkhwLsAUgeqhFvBfz5YrbRV3a9bCE9UquoAM1r+AlD1p38e1ywS
         5E3ig2JrwzC4Gc7sTNW4g3zaLeZgPD3+3Rapp5lNWPlkS3sqe+rmCe84T8/YPGxGXThO
         O2nQ==
X-Forwarded-Encrypted: i=1; AL+hErFFKeUPjaHeaLOSCGBqwXMNMrmkppKGYayn+SKihBQkgtakggDFt3LdZyZDZ9VBSju7n8c=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvb1D9GGXPC9JWyj22A+4De4+f5sAu8dK6WycGmsH+K+BrUWai
	thsy7hJa9VQ7JgVSNDNGMyjfh+lNVzUYVcVg2jYIkQJCf2TLunkd80CH
X-Gm-Gg: AZFdTZeVSKKvHm5G+A0Q5Uj9wbpCJrmgKilH72tnShHFr6hGlsoU8nOv/UjdIPsVe3y
	m/hTXIejngGLDSgAWxcr5HsoX5XM0MAICt2OxdktDWUiIx1gQ2zCsUuJF0NRAb4B4LXetf5bXNq
	+8lWy3bipqo5d43IvNh6L9DBiYXKXp3xLixJ65an73s0uyRd0y51LlNTtrBMuySvU5uy2xxiJXd
	xZ0znPFcXCpGD7x+J8FqrynNnY2DDokC87JYK5YJZQiQnWjHEipXKsvepvfVwUDImSyFplWybsl
	VmdV+AlgyGEdnt7lAqU09OjglHZU2hQ4EW28EGXpG2nEYc5onwpJNQIs8lW/zJuvmOKHmjtmEvu
	sGKFM0Y/7rFYtHpj2Q18zHipywyjdNxs9qNg3OZvWFwU+nPUWtzW33BdwWJPQ9UNCAMVHa7tb3X
	n9MeakwkprskBM1DvNBvRfrBnekKGOiPMExj1v/8fSExRdEsv81G0ulXB70asSgGsSUKzbinqyc
	TFpZn3OJOOA7HVug2bVnp35NKr2vA/8eZYW2dqnz6fdPeiVCCL/iVgtvDv/KQqoq5IoPFkSwCoV
	jX7EiSQB+Sz57NqiRL2K4OgNSLg4T3m1QXNufifpjtWT3bpnsRziUcGOcFN1chdYcYMJndDEmfz
	TXaEuM3SLrcrhvQ==
X-Received: by 2002:a05:6000:25c7:b0:4f1:61be:3931 with SMTP id ffacd0b85a97d-4f161be53cbmr14729184f8f.34.1798543403074;
        Tue, 29 Dec 2026 03:23:23 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.57.171])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f16cdb738dsm11330416f8f.22.2026.12.29.03.23.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:23:22 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	kvmarm@lists.linux.dev
Cc: Joey Gouly <joey.gouly@arm.com>,
	Haseeb Ashraf <haseeb.ashraf@siemens.com>,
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
Subject: Re: [PATCH v2 1/5] KVM: arm64: timer: Make the cycles to ns conversion overflow safe
Date: Tue, 29 Dec 2026 16:23:14 +0500
Message-ID: <20261229112314.369596-1-haseebashraf091@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <87jyksmpdf.wl-maz@kernel.org>
References: <87jyksmpdf.wl-maz@kernel.org>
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

> What do "early" and "late" mean here?

Relative to the deadline of the guest timer. The host hrtimer is armed
for the ns returned by kvm_counter_compute_delta(). If that is shorter
than the time really left, the hrtimer expires before the guest's
deadline: early. If it is longer, the deadline is missed: late. A
wrapped result can only be shorter than the real one, so the hrtimer
can be early but never late, and kvm_hrtimer_expire() and
kvm_bg_timer_expire() already deal with early by checking the deadline
again and rearming the timer.

> The wrap period of the 1GHz counter is in *years*, as per the
> architecture. How do you end-up with a 31 bit counter?

Sorry, here I did not mean the counter. The 36.7 minutes is the wrap
of the 64-bit product: (cycles * mult) in cyclecounter_cyc2ns(), not
the counter.

At 1GHz, clocks_calc_mult_shift() gives mult = 2^23 and shift = 23,
so cyc2ns() computes (cycles * 2^23) >> 23. The product reaches 2^64
at cycles = 2^41, which is 2^41 ns at 1ns per cycle (~36.7 minutes).
Any deadline further away than that wraps, not only an all-ones CVAL.

> Not sure I get what you mean here. A timer that is sometimes wrong is
> always wrong, so if you think anything needs fixing, please say so.

The bug is that kvm_counter_compute_delta() can return 0 for a timer
that has not expired, because the 64-bit product in cyc2ns() wraps for
a deadline more than ~36.7 minutes away (at 1GHz). 0 is taken for
"expired" by:

- kvm_hrtimer_expire(), which then calls
  kvm_timer_update_irq(vcpu, true, ctx) without looking at
  kvm_timer_pending();
- read_timer_ctl(), which then sets ISTATUS, so the guest sees
  ISTATUS=1 on an unexpired timer;
- kvm_bg_timer_expire() and WFIT, which only wake the vCPU (harmless).

At 1GHz, with an all-ones CVAL, the result is 0 when the counter is
2^41 - 1 (and every 2^41 ticks after that), i.e. for one tick every 36.7
minutes. Any evaluation that lands on it gets it wrong. That is about 1
in 2^41 for an evaluation at a random time. I dismissed it previously,
based on these odds of occurrence.

But the hrtimer recheck is not at a random time. The hrtimer is armed
for the wrapped value, so it fires when a multiple of 2^41 ticks is
left, which is exactly where the result is 0. For example, with
2 * 2^41 + 1000 ticks left, cyc2ns() returns 1000; after 1000 ns there
are 2 * 2^41 ticks left, and the recheck gives 0.

What decides it is the distance left at the recheck, 2 * 2^41 + delta.
A late hrtimer (delta < 0, the usual case) gives just under a period.
The result is 0 only if delta is less than one tick after that point.
That is rare, but much likelier than 1 in 2^41.

This can be fixed with the smallest change that restores the contract
of the function (0 only for an expired timer), such as by the following
diff:

@@ -251,7 +251,13 @@ static u64 kvm_counter_compute_delta(struct arch_timer_context *timer_ctx,
 					 val - now,
 					 timecounter->mask,
 					 &timer_ctx->ns_frac);
-		return ns;
+
+		/*
+		 * 0 means expired. The conversion wraps for a far away
+		 * deadline, which only makes the result too short: the
+		 * callers check again. It must not make it 0.
+		 */
+		return max_t(u64, ns, 1);
 	}
 
 	return 0;

Regards,
Haseeb
