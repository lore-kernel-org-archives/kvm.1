Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798138059;
	b=vCSepfRQLdw71TvQdcDjnii2qPrn91txmXWJ8N5IiSTUCiGCDT0+64DNdbLLHlaj/tK+
	 I/rNXIqy/KUNnDXXZjgWiH4/uvY4Efh8UgUlRlLx9fL2bsZrDSCFZ6lJWPL5U7jqVUGnd
	 69+uULmQl8pPLkIJOshjK6Gkv3SMPbtFxcSFcAhBeBytdmMzdCCmJJyWYq0mb8E30iCNB
	 r5Y0YHbIyvJf+3nNJDMEsAjndxWUEpAPKmoqUM4zKw9Ks5QALJTXPgVbRfy1fQOO3wD5w
	 u8FxZXLPIVjENNDdwlw7t8hRPinI0zFZGhoELOtPSHFqLE2mnBavTbkkAhsVpzW1SkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798138059;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=t0Npu4PyvAEs/yNRTshvLaL+RgQMeRM2gc/ihFMsOi4=;
	b=oIgsAEYz3T03sQHOGDckXvFHgPg5XpIQFSsrBO2EgCzmup4bgMnEZ3SsBU0CzOgMhQGn
	 uD+iuJn5msAFneMVg5wvqv99eYijbRUG3me02jJe7Cse5JhFmmoCCZzcvakI5CS/KjFL0
	 oe6wsF5BRCvHPBrRxtcxXPPiPHnfwHgayWEPwgBEZ9O4YMLaVt7Acj3d8QfRgJxUHRZA/
	 GuETt4IwqtfvDl3cS+sTqNWmA0PzGiX+UYLYupIo6EI3414qqDigBAygHIyGWrOUYqbbG
	 qPg20ic0LpFWqtGPKsERA73kniQjXuIxsrL8noa6EjgQpeX4iq9NpgXeeAAqGJMnGnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="P/rPu0IB";
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 565D9606A327;
	Thu, 24 Dec 2026 18:47:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 565D9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=P/rPu0IB
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 1DD494E41A96;
	Thu, 24 Dec 2026 18:47:38 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id DD285608A0;
	Thu, 24 Dec 2026 18:47:37 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id EA0CC1155015C;
	Thu, 24 Dec 2026 19:47:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798138055; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=t0Npu4PyvAEs/yNRTshvLaL+RgQMeRM2gc/ihFMsOi4=;
	b=P/rPu0IBIXGyCLZPH6zrcjqzuprs3f2aN4N4QQ42LYx5/5aU9UQJwNP2+bAKZlwY9iwuN9
	2xJ/94jx7khXyQiJ/wNAvZbIEOxZONHljvoOnC5BrMHg1sIUC7L/gDmHuivvuOeMa/gJ7b
	RxjVlybZvE5flxyv9rAB9+o+0O9OHKNwYx5KYmmBAJUwxQav5M5K3HmHFjIl9r9ds5Oue4
	aY/nONYvrIGhZYYbcQZjIHSAaUz6uGyiHUA3e0nXvyP9GS8EwEflTKM/2jAPkQkQG3D7+r
	XqWN7UdZ8U7SnlpNpNjZbWWglxF3tQXNd3vxQ3hc8eg5ZGOrvuNkR0uvzFP58Q==
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Date: Thu, 24 Dec 2026 19:45:47 +0100
Subject: [PATCH v2 17/33] MIPS: mm: tlb-r4k: do not allocate memory for TLB
 uniquification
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261224-rt-mips-preempt-rt-v2-17-be8ce9341ef3@bootlin.com>
References: <20261224-rt-mips-preempt-rt-v2-0-be8ce9341ef3@bootlin.com>
In-Reply-To: <20261224-rt-mips-preempt-rt-v2-0-be8ce9341ef3@bootlin.com>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Adrian Hunter <adrian.hunter@intel.com>, 
 James Clark <james.clark@linaro.org>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 John Crispin <john@phrozen.org>, Jiaxun Yang <jiaxun.yang@flygoat.com>, 
 Huacai Chen <chenhuacai@kernel.org>, Paolo Bonzini <pbonzini@redhat.com>, 
 Paul Cercueil <paul@crapouillou.net>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Linus Walleij <linusw@kernel.org>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, linux-perf-users@vger.kernel.org, 
 linux-gpio@vger.kernel.org, kvm@vger.kernel.org, 
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
 Gregory CLEMENT <gregory.clement@bootlin.com>, 
 =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>, 
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

On CPUs without EHINV, r4k_tlb_uniquify() allocates a buffer with
kmalloc(GFP_ATOMIC) once the slab allocator is up. It runs once for the
boot CPU then in two contexts with irqs off:
- on secondary CPUs, from start_secondary() -> per_cpu_trap_init() ->
  tlb_init();
- on CPU PM exit, from the cpu_pm notifier.

On PREEMPT_RT, the allocator uses sleeping locks meaning zero alloc is
acceptable in this context. As the alloc is only a temporary buffer, it
is pretty easy to fix: allocate with memblock_alloc_raw() on the first
call and never free.

Use memblock_alloc_raw() rather than standard kmalloc() because SLAB
isn't ready on the first call to r4k_tlb_uniquify().

Notice we introduce serialisation on secondary CPU boot or CPU PM exit.
A different tradeoff could be to alloc one buffer per CPU to avoid the
shared resource.

If a later CPU has more TLB entries than the boot CPU, skip the
uniquification with a warning. Can that occur?!

Reviewed-by: Jiaxun Yang <jiaxun.yang@flygoat.com>
Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
 arch/mips/mm/tlb-r4k.c | 35 ++++++++++++++++++++++++-----------
 1 file changed, 24 insertions(+), 11 deletions(-)

diff --git a/arch/mips/mm/tlb-r4k.c b/arch/mips/mm/tlb-r4k.c
index 288fcfb8990a..dd8d002aed78 100644
--- a/arch/mips/mm/tlb-r4k.c
+++ b/arch/mips/mm/tlb-r4k.c
@@ -751,6 +751,11 @@ static void __ref r4k_tlb_uniquify_write(struct tlbent *tlb_vpns, int tlbsize)
 	}
 }
 
+/* Uniquification buffer, shared by all CPUs and protected by tlb_vpns_lock. */
+static struct tlbent *tlb_vpns_buf;
+static int tlb_vpns_buf_entries;
+static DEFINE_RAW_SPINLOCK(tlb_vpns_lock);
+
 /*
  * Initialise all TLB entries with unique values that do not clash with
  * what we have been handed over and what we'll be using ourselves.
@@ -758,17 +763,27 @@ static void __ref r4k_tlb_uniquify_write(struct tlbent *tlb_vpns, int tlbsize)
 static void __ref r4k_tlb_uniquify(void)
 {
 	int tlbsize = current_cpu_data.tlbsize;
-	bool use_slab = slab_is_available();
-	phys_addr_t tlb_vpn_size;
 	struct tlbent *tlb_vpns;
+	unsigned long flags;
 
-	tlb_vpn_size = tlbsize * sizeof(*tlb_vpns);
-	tlb_vpns = (use_slab ?
-		    kmalloc(tlb_vpn_size, GFP_ATOMIC) :
-		    memblock_alloc_raw(tlb_vpn_size, sizeof(*tlb_vpns)));
-	if (WARN_ON(!tlb_vpns))
+	/*
+	 * The boot CPU gets here before the slab allocator is up, so the
+	 * buffer comes from memblock. It is kept for the secondary CPUs and
+	 * for CPU PM exit, which get here with interrupts disabled, where
+	 * memory cannot be allocated on PREEMPT_RT.
+	 */
+	if (!tlb_vpns_buf && !slab_is_available()) {
+		tlb_vpns_buf = memblock_alloc_raw(tlbsize * sizeof(*tlb_vpns),
+						  sizeof(*tlb_vpns));
+		if (tlb_vpns_buf)
+			tlb_vpns_buf_entries = tlbsize;
+	}
+	if (WARN_ON(tlbsize > tlb_vpns_buf_entries))
 		return; /* Pray local_flush_tlb_all() is good enough. */
 
+	raw_spin_lock_irqsave(&tlb_vpns_lock, flags);
+	tlb_vpns = tlb_vpns_buf;
+
 	htw_stop();
 
 	r4k_tlb_uniquify_read(tlb_vpns, tlbsize);
@@ -782,10 +797,8 @@ static void __ref r4k_tlb_uniquify(void)
 	tlbw_use_hazard();
 	htw_start();
 	flush_micro_tlb();
-	if (use_slab)
-		kfree(tlb_vpns);
-	else
-		memblock_free(tlb_vpns, tlb_vpn_size);
+
+	raw_spin_unlock_irqrestore(&tlb_vpns_lock, flags);
 }
 
 /*

-- 
2.56.1

