Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797872882;
	b=k8F0jNDk+zQHAu18fkCRUS6rSoPJgH8FaU8Bkeps3bus3U8ahfD/qu7l3xGYR958kEZ1
	 FkWa+3pUvCk0Tbhz1YUlZTN4xsve43DtRl5cmdVLarDxY0zJiLGVnr1rR5I8Yf6zKu8L+
	 25YUCPBnOqfPRbMABPoHRyZFO+4TJMhgCjVOcqYf8GDZOt90dyi+JV4bJNhl37u8XhhLZ
	 +QDc81aSR5IpFGZpTc58xpFIGidft3SNvTwmG2+l2iBA1dd5LbdcrVqJc48SPYKxuBLKt
	 zr4W6qJ6xX4Rr+6T+aNWq3ZeoRp0/yWG1xSlFfSeT6rsnu3cGRh4RLX9xrlz5Iw4Q+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797872882;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:From:Subject:
	 Cc:To:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=o8783ku/4rw0cRmoj6REPjjiKvibv7wl/rEowJ+D+C8=;
	b=oSnyXHkcPA7QOgdPrQShNP19j7u1rZoWZXVOrHk84IXpK3pG9T1AQ7c4XrHQbNZoNKjr
	 d5RgCY2Xmt+cYKix0m48FQWwANK608nY3gSw5fYjQgzlwrlJJ9Hu8Lf6R31Ierz+7kIEA
	 eYv3SukyYKE4D9cise9fX3qbwx5jWS9OB/9vE7G9wVJOYI0LwzDbDxtimYNPx6KyJh1I1
	 viWzfebsgoijYwQFH/WO4moVF3pXLrBBt8Mw2qE4k8pBL84nXsmA5syZt0nNbmR8wxc+H
	 PEiPJUtJBRfyIUZ3NU4+pzwEGPYRD4HWJXpwZPoHSOgk566pPYpCWdqTReVfjJDhRZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=H83HjSc6;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5273606A333
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 17:08:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5273606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=H83HjSc6
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 6D8D41A1B86;
	Mon, 21 Dec 2026 17:08:00 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 407F560360;
	Mon, 21 Dec 2026 17:08:00 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 01003103C1963;
	Mon, 21 Dec 2026 18:07:54 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797872875; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=o8783ku/4rw0cRmoj6REPjjiKvibv7wl/rEowJ+D+C8=;
	b=H83HjSc6qLGyQo/tp82TGHqnyB+E3hntFU7gPMM5z6T7TSP47SSv80lZVNRj2MOSGlg0Sh
	EB6eHE0gOMO4hBHn3FWRt0NsaO/TpJK9Tp3NwqwSXUALZR/o1trPOjhV+yH49Q4VQR9fLA
	wnUl0QyeGQa5Kk5cSefl3fuAngVhrDl00EwN9TRPf20b1ZaFiF85rKmqve+S80G8nYQHgq
	qgavynG8/w4aj6h9qce4ppkcIfTZVOOF25uA0dAqwyKeDhDW5w80MI/UvpYX5jGYgTZXDz
	x6rSlMjzo98T4jff2I39/EzJ7BxVRtaucI/t61+14X168JEH4Q9T25kFV1R7PA==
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
Date: Mon, 21 Dec 2026 18:07:54 +0100
Message-Id: <DNQKQSAKPS2M.YBOPW7XOBCIW@bootlin.com>
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Subject: Re: [PATCH 07/21] MIPS: lantiq: irq: fix irq_set_handler API misuse
Cc: <linux-rt-devel@lists.linux.dev>, <linux-perf-users@vger.kernel.org>,
 <kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>
To: <sashiko-reviews@lists.linux.dev>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
 <20261218-rt-mips-preempt-rt-v1-7-860f28dc63e9@bootlin.com>
 <sashiko-outbox-281667@kernel.org>
In-Reply-To: <sashiko-outbox-281667@kernel.org>
X-Last-TLS-Session-Version: TLSv1.3

Hello sashiko-bot,

On Mon Dec 21, 2026 at 2:13 PM CET,  wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] mips: lantiq: ltq_eiu_settype() never restores handle_level_irq
> --
>
> commit 37cb775f33b7a5a8038f765d35f90faad07ec8b6
> Author: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>
>
> MIPS: lantiq: irq: fix irq_set_handler API misuse
>
> This commit replaces irq_set_handler(d->hwirq, handle_edge_irq) with
> irq_set_handler_locked(d, handle_edge_irq) in ltq_eiu_settype() to avoid
> relocking irq_desc and passing a hardware IRQ number where a Linux IRQ
> number is expected.
>
>> diff --git a/arch/mips/lantiq/irq.c b/arch/mips/lantiq/irq.c
>> index 961c55933a6de..f54735653c6f0 100644
>> --- a/arch/mips/lantiq/irq.c
>> +++ b/arch/mips/lantiq/irq.c
>> @@ -190,7 +190,7 @@ static int ltq_eiu_settype(struct irq_data *d, unsig=
ned int type)
>>  			}
>> =20
>>  			if (edge)
>> -				irq_set_handler(d->hwirq, handle_edge_irq);
>> +				irq_set_handler_locked(d, handle_edge_irq);
>
> [Severity: High]
> Should ltq_eiu_settype() also restore handle_level_irq for level-triggere=
d
> modes?
>
> Now that irq_set_handler_locked() actually updates desc->handle_irq on d,
> an EIU interrupt stays on handle_edge_irq even when reconfigured for leve=
l
> triggering.
>
> On an edge-triggered request_irq(), __setup_irq() calls __irq_set_trigger=
()
> before irq_startup(), and ltq_startup_eiu_irq() then calls
> ltq_eiu_settype(d, IRQF_TRIGGER_LOW).  That leaves the hardware
> level-triggered while handle_edge_irq remains active.
>
> Because handle_edge_irq() only acks without masking before running
> handle_irq_event(), an asserted level-triggered line can continuously
> re-fire into the ICU and cause an interrupt storm or livelock.

Pre-existing finding, will not fix in V2. Here we are making the
irq_set_handler() work properly. That it has a irq type bug is
unrelated.

Thanks,

--
Th=C3=A9o Lebrun, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

