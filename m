Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798138086;
	b=nQnfp6MuHlOHcEk85El4oNc0+DNsY1AXcUXcHYeIvzVh7r7fxlYbGruA1raxGDdzVbqB
	 DLRu7y6BrN0wg3F1/GVT0DBqq2aC0b9XqnJQb8C0lIQH27Mjks42txxvHpL/wTgXal9TU
	 6WxeIM+HBVGi82gEOYc7bE/W+aNo1oQ+HRqBNYuN5z2kQyaIdI0OMprf5kKGEcchmzB+W
	 lF5dLmMgU7Dq0MKSe7BFpJ4rK5YmYykq36n9gF8LPhwKJd+xf+vHVRcjNITt9pNGGyFPA
	 Y2KnIn2GMsP9gjYza4RO8xOqx/Mc7MYB6epqREdyfRLxmIilsk6tSAeFaDJxpZNM5OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798138086;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=+R2d+SPawyI6xYVoooXqf/VyBa9/WdbXCxZEiqe01DI=;
	b=iq6kamXecJX9iK19lHBjXHW9RI6UYovhIuYlznXbEieqLrliXpgTaU01wATesTZOajSt
	 w2A78AfFVsiexw+EdzTrVfILjaqccmorSKm7KRXX3Xsz6CHRpEYTOTznbSoYLzb35QoJ6
	 Uv3N6dMFAgys398c+dUVuaqIOvynajBZGaJu+hCmaMsfpXHYu1Fg2QhID7fl0fiNTdIC3
	 WwP7QDhBWzWm1GmW3OxPomWK1Kj6SzhjlKOWzvSwkAIy6AFYFlEbBgQNtivJL9i636w47
	 eNgzAY+fxinDB63fqvKyBnm25Z06lz64b2uTK2JccHCgktcA8n3WvT8434Fk7t2xDwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=0i4GEpgp;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79CCD606A322
	for <kvm@vger.kernel.org>; Thu, 24 Dec 2026 18:48:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79CCD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=0i4GEpgp
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 08D49C0D61E;
	Thu, 24 Dec 2026 18:48:03 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D5633608A0;
	Thu, 24 Dec 2026 18:48:03 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3ADE11155016A;
	Thu, 24 Dec 2026 19:47:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798138076; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=+R2d+SPawyI6xYVoooXqf/VyBa9/WdbXCxZEiqe01DI=;
	b=0i4GEpgpaQBzFRbFDsQE5jmsqHPz4NQcwgY/01yqB27TUkyCSLUYcxHB2khgCz92AW0/DK
	udG36wQvlWAU3KrGV369mcS6eLXRQdoBJmnN/82kI27GGR0bM6PrhPVDvPu1lDFuzGJo5+
	ZNBKd8dd2EE/aMBA4RaEIMBzQhkcv72eFAsN3pjApADETmlhtjRm5TAZibZE4pfSmIKm+v
	S78KZmxopeY5BRwg6guyXjcBrklDbPMRwRIssOcUAxcO0Y4rP+joNGj/q1Ntbo9ucUXGMO
	HQ85Xc2sPfu36tmML6QqIIsI/uTT2m9e2VjrGVPdbGe5DbtBq32E0xnPTuYS/A==
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Date: Thu, 24 Dec 2026 19:45:50 +0100
Subject: [PATCH v2 20/33] MIPS: SGI-IP28: drop the uninitialised spinlock
 in prom_cleanup()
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
Message-Id: <20261224-rt-mips-preempt-rt-v2-20-be8ce9341ef3@bootlin.com>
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
 =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>, 
 stable+noautosel@kernel.org
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

prom_cleanup() uses an uninitialised spinlock from its stack to disable
irqs using spin_lock_irqsave(). We can do better.

Fixes: 7a2852e49fe2 ("[MIPS] IP28: switch to "normal" mode after PROM no longer needed")
Cc: <stable+noautosel@kernel.org> # did the code even work?
Reviewed-by: Jiaxun Yang <jiaxun.yang@flygoat.com>
Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
 arch/mips/sgi-ip22/ip22-mc.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/arch/mips/sgi-ip22/ip22-mc.c b/arch/mips/sgi-ip22/ip22-mc.c
index 74e5b9e27d6c..a9a1638ecad8 100644
--- a/arch/mips/sgi-ip22/ip22-mc.c
+++ b/arch/mips/sgi-ip22/ip22-mc.c
@@ -12,7 +12,7 @@
 #include <linux/export.h>
 #include <linux/kernel.h>
 #include <linux/memblock.h>
-#include <linux/spinlock.h>
+#include <linux/irqflags.h>
 
 #include <asm/io.h>
 #include <asm/bootinfo.h>
@@ -177,14 +177,13 @@ void __init prom_cleanup(void)
 {
 	u32 mconfig1;
 	unsigned long flags;
-	spinlock_t lock;
 
 	/*
 	 * because ARCS accesses memory uncached we wait until ARCS
 	 * isn't needed any longer, before we switch from slow to
 	 * normal mode
 	 */
-	spin_lock_irqsave(&lock, flags);
+	local_irq_save(flags);
 	mconfig1 = sgimc->mconfig1;
 	/* map ECC register */
 	sgimc->mconfig1 = (mconfig1 & 0xffff0000) | 0x2060;
@@ -198,6 +197,6 @@ void __init prom_cleanup(void)
 	/* restore old config */
 	sgimc->mconfig1 = mconfig1;
 	iob();
-	spin_unlock_irqrestore(&lock, flags);
+	local_irq_restore(flags);
 }
 #endif

-- 
2.56.1

