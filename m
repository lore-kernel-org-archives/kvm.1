Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860941;
	b=GMluL9j+uoeEzP+qH1ccPK+6YzbeSaEWWeiSgewrKq9uhccGyJXFeT6yQQ2rM7TtdBTm
	 nCR+oXmo1kgSO3F7TLytx4WKNBOFKML4HLKpRQoXJ+LnCmO1UAd07y2gE+1zkadh/CG/K
	 pyxFqzooUaFNYOzmtkbxKT6bI9060SCsaLKx36KBNPm62tbKy/URBU1MQgVijJbbG1LIw
	 0YzLfoNyI02rnymMTur52YZdyGgQUXt4Tl8CDg+tL8P04YhQ5zDkMB7wtshXuQZt/t2gk
	 yHxuArPAn+uTpIWUnNki6KhLQ9N2B3CtWjy4OAKWbITpIk8JlZspi6vxkVYPgnzM5tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860941;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:From:Subject:
	 Cc:To:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=F4psvu6bUYf88uziESjXZC5fU6OxGNf9Js96GYeSZfA=;
	b=2AJji02O7lMORYCIMo3Lk8iKb2H3ZkmH0M0t/sasOrBAqm4ZrW5fNZOsl7innXh5kTfq
	 1afm/uj8niOXb0q5qu3GvZHinQZhHqjbGqG4sYO1j8Kfy15JOmobP1t26LS6/NqUwslpw
	 qUepKtp/1PqKOvefBrkj2mWke4CICTjs3IQwkF8N8yBdjoLiJuu2KJecnZkr5bAiQGJHs
	 Vi1T0+BL/uwCMohcHdGjrx1R52UssmVtILa3rsTVTegDxEmP14n7JXn9Ca3wBQ1jJlqh0
	 oF9ygWBwKWhVuJu/vA5bPYOe5rKu6anFidKNa3/NR9N3WQ9suqwv4ZXhiaTdTZRx5gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=CNNB7wT4;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9049F606A335
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 13:49:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9049F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=CNNB7wT4
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id C7309C10B72;
	Mon, 21 Dec 2026 13:49:16 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 6931260360;
	Mon, 21 Dec 2026 13:48:57 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 833AD103C10CD;
	Mon, 21 Dec 2026 14:48:32 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797860930; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=F4psvu6bUYf88uziESjXZC5fU6OxGNf9Js96GYeSZfA=;
	b=CNNB7wT4B9eFM1CoqVOHbjulmii8kPFIaz7P23IILcrrGd2DcZP/4F+0F/5gAqbda38RvM
	Hd33hlPpdeTVAEXknKJXqL1n1Cst67oaYTgQ1WMRlMyCBG5lX7LRicZ0Oij7mI1nXgL1zP
	bcepACEuM7vaivaf2LTg/L9P+xmBvBRhAZ7mCqm1Xla2x9eImmnjm/eIRRlPTrAz+O4U4e
	IxqSb1z4CLLK7hbBYYPT1PqyrTT8J147Lmc0n2QXPL2uwdmXAwB8bJudW+ToK03F9C7jb5
	847xZ/HjvLAZMf/27Iw1yDGqpXwxwuNU+H6i7epuLhM10yIiNc17fAwhAiZwdQ==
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
Date: Mon, 21 Dec 2026 14:48:31 +0100
Message-Id: <DNQGI4MKUDJ7.2NN66L7YPZ0AJ@bootlin.com>
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Subject: Re: [PATCH 00/21] MIPS: add PREEMPT_RT support
Cc: <linux-mips@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-rt-devel@lists.linux.dev>, <linux-perf-users@vger.kernel.org>,
 <kvm@vger.kernel.org>, "Vladimir Kondratiev"
 <vladimir.kondratiev@mobileye.com>, "Gregory CLEMENT"
 <gregory.clement@bootlin.com>, =?utf-8?q?Beno=C3=AEt_Monin?=
 <benoit.monin@bootlin.com>, "Tawfik Bayouk" <tawfik.bayouk@mobileye.com>,
 "Thomas Petazzoni" <thomas.petazzoni@bootlin.com>,
 =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>,
 <stable+noautosel@kernel.org>
To: "Thomas Bogendoerfer" <tsbogend@alpha.franken.de>, "Sebastian Andrzej
 Siewior" <bigeasy@linutronix.de>, "Clark Williams" <clrkwllms@kernel.org>,
 "Steven Rostedt" <rostedt@goodmis.org>, "Paul Burton"
 <paulburton@kernel.org>, "James Hogan" <jhogan@kernel.org>, "Peter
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
 Zheng" <qi.zheng@linux.dev>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
In-Reply-To: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
X-Last-TLS-Session-Version: TLSv1.3

On Fri Dec 18, 2026 at 9:42 PM CET, Th=C3=A9o Lebrun wrote:
> Working PREEMPT_RT support has been tested on Mobileye EyeQ5 and EyeQ6H.
> They have clocked a few hours~days each, running part time with runtime
> checks (to detect bugs) and part time without (to measure latency).

You might have noticed this series got sent over a 4 days window. Sorry
about that; the initial batch triggered our email provider's outbound
rate limit.

Now everything is available publicly on lore. However some recipients
might have missed patch 10/21; I preferred that approach rather than
duplicating it on the mailing list archive.

Hopefully 2027 will be the year of the emails.

Patch 10 mbox:
https://lore.kernel.org/all/20261218-rt-mips-preempt-rt-v1-10-860f28dc63e9@=
bootlin.com/raw

Thanks,

--
Th=C3=A9o Lebrun, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

