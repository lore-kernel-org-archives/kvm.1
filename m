Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747084;
	b=WHU0oZ42mUsMMGchB60Qrbh4r084XrUimhyJP9Xae3webom/Y6ETJPM89yvasHdtwQgJ
	 Qgno2x8ssKH+zwNhlPaC6FKK2y0yUrUBDaLRq2maOnnLe2JTrPKx7GG6drnNSEoG22XC/
	 kdYNq7nBLn+Yjl2s6bbZuv35wXRQvGYupudtsSuvzm0otsv3NlSOXngNbMxZBAMwtcjCF
	 X6qkmwUCv7ZYLSvzNtlS9+ORjPL928wDFYsJ23tshsTp1niKH6prfpkVkuPUPtTzGCnHP
	 0yUn/cgtz37esJqFJD80/h6tpZ6V1TJ9+ta65Zb+OMNlF4F6pOH25aZr5tk6RvYw1WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747084;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PRw9jLt29n0Qnwcw73rme+bUIycEj55zAQLHl9APzn8=;
	b=IB23JizZrSM+OukGzc1TYcyheWEyNlhs5aR2rln60t5fMMHnJAuqiW3DD31w8FNujNZk
	 RNPKBTr71cIsoxsVCpylJGcBRXNaQKYAew3WDw9Ilwzzdf6aSKr2UUdL1YPKXlJXqf4KP
	 6Tfp11NLafZqNq3wpQ+IZ/QQu3fzjnqZyGh4+BAjUXQulE3+TcrvgvD4U13fwhTsKH8ZX
	 2NfV+rvIpyBGfdtEN09XhNGbpnTjL+eKQihfjx2jDStu5fi5uqKWGQyr7Eqi0+ZVULB+b
	 xaCYRPf2/fYEWBbMagWHTNpuYYpmT1qgxu37kRN5wEqop5IsDzLVi1GMkRhHk8Ri7pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BwRBxsUC;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D4B9606A333
	for <kvm@vger.kernel.org>; Tue,  8 Dec 2026 16:24:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D4B9606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BwRBxsUC
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-15ea896ddc8so6173957c88.0
        for <kvm@vger.kernel.org>; Tue, 08 Dec 2026 08:24:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796747082; x=1797351882; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PRw9jLt29n0Qnwcw73rme+bUIycEj55zAQLHl9APzn8=;
        b=BwRBxsUCR9O8wAXz4T2MBrVeeNoNGLRmvLeKP9M8EHEOtHMtPkUQdFyl60W4caUgkd
         mgEHr5KhmsGsZSBz3OrL4WsRUXKnCfqwtTMZebtsWHZUJ7Ull0zmeqH1wxsZWt9uFgkN
         xFJ+Wfk+4dH+LvI4fyO0Af+LehsYfAGodEiEPZEALvvdLM3++/CF3JmutQRzcArwhE60
         rsLcyUMq2CndTh0dzWwc9OwsttxoA0ZA9ucFKgWU6pYSxrqkaYW1OaoCul47sdV53upd
         EJKi5fcAUN5YixpUoN8cXFUY9ikOIBb9qTrc/bNIJzgYBzcIAO8Nw1laXXoq1H3vHrDY
         KJBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747082; x=1797351882;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PRw9jLt29n0Qnwcw73rme+bUIycEj55zAQLHl9APzn8=;
        b=PP18YDQKHcpaRdn/QeVnFFPwTx4X6DbM+EHcsAkhYjLSLbFID8j0N4Y5p2nL8DoNNq
         AfPjc2yeo6XRciXPyG8j9Cye9GjldFj9CphRvUdtfuoJsDdnusF2q9oQn1VQ6FrOYs53
         pUDA9RjxOyReq1t0Qv5E5E9rfrY18zsk1BJtkj587TKBRwxpURa2UUh6sXTTcLuzstKK
         5ctaEkZBXCaByHiiPllprp2Kq62/arMFHKXb9L+/WPCerEnPgdsQbP00VO08FckAiWtp
         F7zfflvupDP8zhkHUwJ5JDS/bRWTvqn1SJv62/q3UAgJNbn9/K8/B0GK7gQf9uaiuI6c
         E1Qg==
X-Forwarded-Encrypted: i=1; AL+hErH8HKyvOndU8vkaZ7Zz1DobgEcqu0eSqyWNBzbLY2yZjCqPQ+HWXnrPhDRFHkm1uKHfQ60=@vger.kernel.org
X-Gm-Message-State: APuU4Z/4ZhmaVG8kNvEtsHYWfUF3PekuFDOsliuUdM8vmmRCKxvc57Zo
	QABwuseuiX/zSuxFsDJLtdHaEh8/zPatgzE0srEUZSbx0CHAOPShWplT1AY/RTq+3nw=
X-Gm-Gg: AZFdTZexOsh+Gzm7TmsUH7p3ZqukaK4SzJ16+CL1milPhjTBCVlg5mK+40sSgbFBpF4
	vyzP5gkGzYS+njc7lnI2SB/SDNyyAHBUcKlahhYBQG6ri6YkHRkTtBvwi1uP1SRPxNWgDzHxtBt
	XJmnlklJezxmQeiFr45A1m9VLUr0TqzTna6K6+cQySqq1Ub5MvG+fjGPs23z78uvzPQ7Qyhu4DO
	3OMiQF2nmQD4CU/V56PhjLrTTDu8S3EYyTrZKEZT25ArWUGC9+l8czgqsmztDeUiF6KjaaCggdr
	at+p1yWE9KrhSBTByGQHBJdgvQ6aS+pH/u2fOfOizZ18abB54YNhKqVb6823oGOGLe1nqcdSRUN
	65Goihu7KE4iFAUZra5NZ28qyHXe09aqVyvqBOFWw7SyOUl8guFAurQvibjWkyaDjlQa1gk59st
	xV3ssQZ9C8rnCRwb21EpyrWispCoI5gGtZHHLawCEBcyMUPcB9AXah+Kx04tg/D7i87G4i9iQS+
	B08vZAW4VBgjxvwraa9Me0dT9SX/XXeyT9C0SbOMszrHP8MJHhS5gcjxPJbY1iyFqGglvDqsm7M
	s/2xPlDXnZ/DzeuVwe+/PnqiMCCyaA==
X-Received: by 2002:a05:701a:845d:10b0:15e:6541:3099 with SMTP id a92af1059eb24-1b5d70c485fmr15852335c88.7.1796747082143;
        Tue, 08 Dec 2026 08:24:42 -0800 (PST)
Received: from appleA3448 ([192.220.16.113])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875221a4a3sm55284674eec.24.2026.12.08.08.24.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:24:41 -0800 (PST)
From: Yuhan Ren <kh05ifr4nd98@gmail.com>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Vitaly Kuznetsov <vkuznets@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org
Cc: "H. Peter Anvin" <hpa@zytor.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org,
	linux-coco@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] x86/kvmclock: Leak pages on set_memory_decrypted() failure
Date: Tue,  8 Dec 2026 11:24:36 -0500
Message-ID: <20261208162436.76514-1-kh05ifr4nd98@gmail.com>
X-Mailer: git-send-email 2.56.1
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

In kvmclock_init_mem() (reached when num_possible_cpus() > 64), if
set_memory_decrypted() fails on the allocated hvclock_mem pages in a
confidential guest, the error path calls __free_pages(p, order).

When set_memory_decrypted() fails partway through or after modifying
page attributes (for example, when TDX MapGPA fails in
enc_status_change_finish() after the direct map has already been
marked shared, or when SEV-SNP page state conversion fails), the
pages may be left in an indeterminate, unvalidated, or shared state.
Returning them to the buddy allocator risks exposing subsequent private
allocations to the host or causing page-validation faults.

Leak the pages instead of calling __free_pages(), matching other
set_memory_decrypted() callers such as alloc_quote_buf() in tdx-guest.

Fixes: 6a1cac56f41f ("x86/kvm: Use __bss_decrypted attribute in shared variables")
Cc: stable@vger.kernel.org
Signed-off-by: Yuhan Ren <kh05ifr4nd98@gmail.com>
---
Changes in v2:
- Resend via git send-email so the Fixes: tag is not line-wrapped.

Verified against mainline commit 36727e33dc6a ("myri10ge: fix arm64 build
error"). Verified by code inspection; not live-reproduced on a >64 vCPU
confidential guest.

Found during AI-assisted code review; root cause and fix were manually
verified.

 arch/x86/kernel/kvmclock.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/arch/x86/kernel/kvmclock.c b/arch/x86/kernel/kvmclock.c
index cb3d0ca1fa22..8e68128076a8 100644
--- a/arch/x86/kernel/kvmclock.c
+++ b/arch/x86/kernel/kvmclock.c
@@ -251,7 +251,11 @@ static void __init kvmclock_init_mem(void)
 		r = set_memory_decrypted((unsigned long) hvclock_mem,
 					 1UL << order);
 		if (r) {
-			__free_pages(p, order);
+			/*
+			 * A failed decryption transition can leave the pages
+			 * in an indeterminate or shared state. Leak them
+			 * instead of returning them to the buddy allocator.
+			 */
 			hvclock_mem = NULL;
 			pr_warn("kvmclock: set_memory_decrypted() failed. Disabling\n");
 			return;
-- 
2.56.1
