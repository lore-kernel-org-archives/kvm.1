Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797871328;
	b=jUnUXDXD4FPkrL6h6MzSmpg+0ZE0l7Xnz/j+xfvZ4fY265sCd53MuRyynjsNH/yLdVJE
	 HnclTd+OsF4Vk+Jn8dRzvjHd529OZgWGOAS9ZqrSNJMaCeCnbl8/gvF7iUG8Dx5mmlm0d
	 P/v47v83Y5XCFrcO6XMtmv0iTUKHOqFX54rU2CDnHqqk02w9dG8+smUx2iAWb5/qqeEkf
	 ij/xvTuEdez07iEF082dL3BgGY3PFKCtdXNMdE+8NZFUzNz85DTVGEHD8/AVjaAY1MeyL
	 vM+WKkEZQnk3MaZl4Ln4Q2VLE1drFau2mSLFUEUWCezMIb5iNe1d/ap7fYCu/YkpHDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871328;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:Cc:To:
	 From:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=vB52N2JxtRWGODoEi4uet5O/R8li1NL+svlGtvkasnY=;
	b=V3x4/KdzOrX5uG3E3+66DAt+u9++emtrA8v5oRfi76QuDj/0kOKkBKSxKEBL+ie47J/F
	 /4Qnkr9v8ZT6ofWy6VbCn2I4XE13hlNhTMHCXVcURaOEEzuEXtRxquYucXZlYyq6R+P7y
	 CJcICsxuzgTXrW5OXcolTtK52WgsCW6X8jPogYRiFp6CNWQ2ngNVFv+wL1djpFffLrBju
	 +gO6a6lpBm/SLrKxqWsWEzI9ppo1kf4X5bzcwdzJCz7+RV9D3KdExz7jcdETfAzAcz+f8
	 marF8+1tM0cajcMK9F7Ss+jpl7t2/LseGGHLnM40KwCv4xYCUCO+/OyLjmXABjXFX2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ftJtuWAL;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A6B3606A330;
	Mon, 21 Dec 2026 16:42:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A6B3606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ftJtuWAL
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id A16224E41A76;
	Mon, 21 Dec 2026 16:42:05 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 55B2B60360;
	Mon, 21 Dec 2026 16:42:05 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C9FB3103C1D12;
	Mon, 21 Dec 2026 17:41:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797871318; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=vB52N2JxtRWGODoEi4uet5O/R8li1NL+svlGtvkasnY=;
	b=ftJtuWALCHP35zgRSHQFdWK9XfBd26Teo0c5uuksM8g2sXqNwLaQA2wji1v0ZWxemCRurK
	BP3eyznHqeegOFtH92URyMBWTHP0YN8yzePHMnglGmP8qp9YLMINuA/nfVrArjkkP1ACoM
	O4jU43cV0BSHjP7o08EbNY1Q4XOIoxMgqOrcV0i+2XH9p7DJ5HOhk/zu1o/xOmz4vttcVQ
	qLfjNlo6DO8r+G8vUwEAXphc2lMszS4vI97vtDEOo7rMFFKNMIieneK4AvAsuaZO//DV4y
	OiFs/pTdy7vnNUdE8MjV4NLVaDZSnyImtYvOhi+NVCi8++jRYts08o1i/4XFkQ==
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 21 Dec 2026 17:41:39 +0100
Message-Id: <DNQK6P0PRZ4E.4SXL3K90YULS@bootlin.com>
Subject: Re: [PATCH 13/21] MIPS: Octeon: mark the PCI MSI demultiplexing
 interrupts IRQF_NO_THREAD
Cc: "Thomas Bogendoerfer" <tsbogend@alpha.franken.de>, "Clark Williams"
 <clrkwllms@kernel.org>, "Steven Rostedt" <rostedt@goodmis.org>, "Paul
 Burton" <paulburton@kernel.org>, "James Hogan" <jhogan@kernel.org>, "Peter
 Zijlstra" <peterz@infradead.org>, "Ingo Molnar" <mingo@redhat.com>,
 "Arnaldo Carvalho de Melo" <acme@kernel.org>, "Namhyung Kim"
 <namhyung@kernel.org>, "Mark Rutland" <mark.rutland@arm.com>, "Alexander
 Shishkin" <alexander.shishkin@linux.intel.com>, "Jiri Olsa"
 <jolsa@kernel.org>, "Ian Rogers" <irogers@google.com>, "Adrian Hunter"
 <adrian.hunter@intel.com>, "James Clark" <james.clark@linaro.org>,
 "Dengcheng Zhu" <dzhu@wavecomp.com>, "Maciej W. Rozycki"
 <macro@orcam.me.uk>, "Florian Fainelli" <florian.fainelli@broadcom.com>,
 "Broadcom internal kernel review list"
 <bcm-kernel-feedback-list@broadcom.com>, "Kevin Cernekee"
 <cernekee@gmail.com>, "Jonas Gorski" <jonas.gorski@gmail.com>, "John
 Crispin" <john@phrozen.org>, "Petr Cvek" <petrcvekcz@gmail.com>, "Jiaxun
 Yang" <jiaxun.yang@flygoat.com>, "Wu Zhangjin" <wuzhangjin@gmail.com>,
 "David Daney" <ddaney@caviumnetworks.com>, "Atsushi Nemoto"
 <anemo@mba.ocn.ne.jp>, "Huacai Chen" <chenhuacai@kernel.org>, "Paolo
 Bonzini" <pbonzini@redhat.com>, "Sanjay Lal" <sanjayl@kymasys.com>, "Kevin
 Brodsky" <kevin.brodsky@arm.com>, "Alexander Gordeev"
 <agordeev@linux.ibm.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Qi
 Zheng" <qi.zheng@linux.dev>, <linux-mips@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-rt-devel@lists.linux.dev>,
 <linux-perf-users@vger.kernel.org>, <kvm@vger.kernel.org>, "Vladimir
 Kondratiev" <vladimir.kondratiev@mobileye.com>, "Gregory CLEMENT"
 <gregory.clement@bootlin.com>, =?utf-8?q?Beno=C3=AEt_Monin?=
 <benoit.monin@bootlin.com>, "Tawfik Bayouk" <tawfik.bayouk@mobileye.com>,
 "Thomas Petazzoni" <thomas.petazzoni@bootlin.com>,
 <stable+noautosel@kernel.org>, "Thomas Richard"
 <thomas.richard@bootlin.com>, "Paul Cercueil" <paul.cercueil@bootlin.com>,
 "Maxime Chevallier" <maxime.chevallier@bootlin.com>
To: "Sebastian Andrzej Siewior" <bigeasy@linutronix.de>
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
 <20261218-rt-mips-preempt-rt-v1-13-860f28dc63e9@bootlin.com>
 <20261221150220.TautEY8o@linutronix.de>
In-Reply-To: <20261221150220.TautEY8o@linutronix.de>
X-Last-TLS-Session-Version: TLSv1.3

Hello Sebastian,

On Mon Dec 21, 2026 at 4:02 PM CET, Sebastian Andrzej Siewior wrote:
> On 2026-12-21 14:03:38 [+0100], Th=C3=A9o Lebrun wrote:
>> octeon_msi_interrupt0-3() handlers demultiplex the MSI summary
>> interrupts: they read the pending MSIs, acknowledge the highest one and
>> call do_IRQ() on it. That type of irq demultiplexing was designed to be
>> done in hard irq context, which needs to be explicitly requested using
>> IRQF_NO_THREAD for PREEMPT_RT systems.
>>=20
>> While at it, fix typo "MSI[127:191]" -> "MSI[128:191]".
>
> If it works. irqdomain and such might be the proper way to go. If you
> don't see any issues with threaded-interrupts.

What got sent is the simplest patch that has a chance of working.
No, I see no issues with threaded irqs.

> I would assume that __octeon_msi_do_interrupt() could report multiple
> interrupts in a while loop. This looks that if two are active it will
> return and fire again.

Agreed.


Just to make it clear: I won't act on this review. Maybe someone more
invested in the platform (and with HW access) could send patches to go
the irqdomain route. Anyone? :-)

That will probably be a long term goal if it ever happens, I hope we
don't need to make it a dependency for merging MIPS PREEMPT_RT support.

(CCed some colleagues who work on Octeon platforms, with one who's done
PCI kernel work on it.)

Thanks,

--
Th=C3=A9o Lebrun, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

