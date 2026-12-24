Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798138024;
	b=bLEZSF3LrJbX97UaluFv/yvf8r1G11VdxfTssaAYgmCQGYUNBGLqRtVDiur2SYOGlZ7b
	 0p43eunXOTq8RemnjNWxzAGiwv9kbTy/AAWw8rSWwWD+KQOd5GjqGZABCVg22KgiHh9lb
	 6GLKSAaCzPpTfIKJye1LDkRK6S1n/eXwyIHXiGiCSZB0SOKqyE7YGeFAfpYiB8RN42248
	 aU+o9rTfNrqHwhfWvisTarHc2M0BX4R8a8jX9kY2RTzpIBajybIETOhxhkroc8P8bDzpk
	 3+Z258rd1jkMHnixQVPQz46jms+lwQ98fOkrDpYutR2vh+o2R+k+vnwE2gYJspKi8wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798138024;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=nrbBmZuqjpE+wOl0pNjdRU7Y/BTYd+jiJUMKuU8oqB0=;
	b=5q1Xlwe/wyVLJ+FoOnI2rkSsGRSamPf30ULuB8B89c5xcN4zZWUkm8MuVzssqAPAdDmm
	 BgtLJ8WherJbU1MtzyE4ek/kdx31vI1zw9q6TFyghAPo0XXv5hZkWTNogWB2gbAu+b43k
	 bi3Y5n1GS4YQOr+siFSHlkp6pNfjQ/MgRYjKm9zoBu6CLKY0ra73UCFryBoHHG2ZHtbKa
	 b4ynGP3EdFjPZ2edXVt1aalA1wYeG7IozfA5eUB2OqB6syBoJ+1ndZHR81lsHMVEnhgbB
	 PxHNodKS3evDSwRREqntitY+nv0jBsZYX4+G5o68VSDgQZ9XemTH7SCC0NSg90+nodQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=mCXGuGtF;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 115F0606A31F;
	Thu, 24 Dec 2026 18:47:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 115F0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=mCXGuGtF
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id C647A1A1BEF;
	Thu, 24 Dec 2026 18:47:02 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 99B2C608A0;
	Thu, 24 Dec 2026 18:47:02 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B9C1611550169;
	Thu, 24 Dec 2026 19:46:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798138019; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=nrbBmZuqjpE+wOl0pNjdRU7Y/BTYd+jiJUMKuU8oqB0=;
	b=mCXGuGtFS9bdFu7QJCpwikGkLkEtTDPUCJgi0zI+f0jRhztOU90KVyC3ug68ssMIhn0Nl8
	HsmY0EN1+3m9ZTzV5vLSHWWWnttx6N+4mr0MNmsxJ0I2B8LgwqLLHbT7DmNTdGDdsjgZou
	4PehDKL2z3APeWXYtV23lhtcFbr2rGJYnlv5FsI5nhwf0jucRMYa5n/xNESetw9UEie4TN
	XaXTS14mjnWQmiwosCb0pDRadg12e3AdGYC8PHIKbOy6jUl5bmMMdFuBHwbGrxC02N0jwt
	7EmG9p5JMc2xf2dw7JDx7u3kgfjKFIQIc7iZscHPSqUPgdQqFn0c04IgXhGZWg==
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Date: Thu, 24 Dec 2026 19:45:39 +0100
Subject: [PATCH v2 09/33] MIPS: lantiq: irq: fix trigger type handling of
 external interrupts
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
Message-Id: <20261224-rt-mips-preempt-rt-v2-9-be8ce9341ef3@bootlin.com>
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
 stable+noautosel@kernel.org, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

If a an IRQ type is requested, then ltq_eiu_settype() gets called,
followed by ltq_startup_eiu_irq() which calls again ltq_eiu_settype()
but this time with an hardcoded value of IRQF_TRIGGER_LOW meaning the
initial type is lost.

Use the configured trigger type at startup, defaulting to low level,
and set the flow handler for level types as well.

Fixes: 26365625947f ("MIPS: lantiq: rework external irq code")
Cc: <stable+noautosel@kernel.org> # no one ever noticed
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-281667@kernel.org/
Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
 arch/mips/lantiq/irq.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/arch/mips/lantiq/irq.c b/arch/mips/lantiq/irq.c
index 7a691397ac81..6d5a8aca8974 100644
--- a/arch/mips/lantiq/irq.c
+++ b/arch/mips/lantiq/irq.c
@@ -189,8 +189,8 @@ static int ltq_eiu_settype(struct irq_data *d, unsigned int type)
 				return -EINVAL;
 			}
 
-			if (edge)
-				irq_set_handler_locked(d, handle_edge_irq);
+			irq_set_handler_locked(d, edge ? handle_edge_irq :
+							 handle_level_irq);
 
 			raw_spin_lock_irqsave(&ltq_eiu_lock, flags);
 			ltq_eiu_w32((ltq_eiu_r32(LTQ_EIU_EXIN_C) &
@@ -205,13 +205,14 @@ static int ltq_eiu_settype(struct irq_data *d, unsigned int type)
 
 static unsigned int ltq_startup_eiu_irq(struct irq_data *d)
 {
+	unsigned int type = irqd_get_trigger_type(d);
 	int i;
 
 	ltq_enable_irq(d);
 	for (i = 0; i < exin_avail; i++) {
 		if (d->hwirq == ltq_eiu_irq[i]) {
 			/* by default we are low level triggered */
-			ltq_eiu_settype(d, IRQF_TRIGGER_LOW);
+			ltq_eiu_settype(d, type ?: IRQF_TRIGGER_LOW);
 			/* clear all pending */
 			ltq_eiu_w32(ltq_eiu_r32(LTQ_EIU_EXIN_INC) & ~BIT(i),
 				LTQ_EIU_EXIN_INC);

-- 
2.56.1

