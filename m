Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.38.247.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797704800;
	b=V5y3veMHdn3ZfdKcvE8W7z6ByK5MN0kh4+Qhg0uMW5YU/v0oT24DWyEnOM/S0dD/CxSd
	 pPX9mP3n3wjzJwK05Cghor1J8tIsv0hwP3iNqL/Iq8gLt+JT9Imb5RM/ZF31UmFFK9VXW
	 WNNhFekgbFCexP5EE7CLpYnvj0iDr2OcaxFdePViR7kNMn5f/OuinRiq/GDcjyFi9Ytyi
	 t786k5ogIA6FFqgBJamkLSK2+4kJgy7+guAGu0wfCcM69y8jT4JjgiEGgKmlgPXIZBD7J
	 Yn2xVbJdBolc+MpzFSA/ddu3dAQpGdjXXELYsBjw80M6rrbFK1cBVkIC/IgxplDinsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797704800;
	h=DMARC-Filter:Received:DKIM-Signature:Received:X-Virus-Scanned:
	 X-Spam-Flag:X-Spam-Score:X-Spam-Level:X-Spam-Status:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-Rspamd-Server:
	 X-Rspamd-Queue-Id:X-Rspamd-Action:X-NC-CID;
	bh=ka4lUd/4lgNlpsCX4wPsdVgUh16/MTJ8M8dMGOy4OLQ=;
	b=P2VrDa7+MnXh2dLWeLis9DrZoCAA/iPjxK7TRRaVbwabysB2jbExOVemocOzc4k2fo2g
	 Jk9Yqz9T4oQ73VuMJNA9Mmu4JEHs/CCAZ/yM9aSMRDK6UxEaex2qtUCr+pomF7iFRaQpC
	 +/LOpSbG/2pvgTc7Obb3T34038RiR2+maSyOzW6UZcwu0Zn8gQmpUXFEH7eoMplLsiCBQ
	 b9kEBW6kJaXrNPu5y0SWDQ9cNSTWXSqY33rS2656p6uNG4W9nJeEpueDxdDhuYkqq6PCg
	 hTalAx68orZ/2GbcESy3KDXO5E025IQ8xOKXcSh1EYA12Sn7HtAKUslEjk6ahn26Ang==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=IB0XfsGG;
	arc=none smtp.remote-ip=46.38.247.119
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [46.38.247.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C433606A32F;
	Sat, 19 Dec 2026 18:26:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C433606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=IB0XfsGG
Received: from mors-relay-8404.netcup.net (localhost [127.0.0.1])
	by mors-relay-8404.netcup.net (Postfix) with ESMTPS id 4jsCdy2tjrz8L62;
	Sat, 19 Dec 2026 19:26:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1797704790;
	bh=wiJx8qPahGDaee7vk/WuiepMvRFlmiNTeKnDLtW5Z88=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=IB0XfsGGlqmrAejSAAgrQRN9cE8MU+XhKS/QjnfWIGh7o+HNGkTbkt6ZLEY3chY0C
	 UX4J/19+SylrhT+Xw97hhNeleLj0grbQR+i2qpE6SwWUOLWGBZU+e/gk7BQ+r2rC72
	 Ye3ZtAnxsolo4f/YAhhegM/zPlQbnskxVZ0KwXEv8qegalEtTvy4X/d/Kk8iQ20s6P
	 aV8qtxJRDrlThdOVl5FpbrxEC5JaVey8lPRvWSvvgpOkXNSzcPpbDgPWNDSTl3YWUA
	 +ivswKAEWsFb0z46s31bci6WvYFBLWASJu1hUfxbKcQQlt+F+MNwCAlmdYA0zXFhcZ
	 V4ipenJS2lI3A==
Received: from policy01-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-8404.netcup.net (Postfix) with ESMTPS id 4jsCdy28NVz4xvk;
	Sat, 19 Dec 2026 19:26:30 +0100 (CET)
X-Virus-Scanned: Debian amavisd-new at policy01-mors.netcup.net
X-Spam-Flag: NO
X-Spam-Score: -2.898
X-Spam-Level: 
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy01-mors.netcup.net (Postfix) with ESMTPS id 4jsCdq02kvz8vK8;
	Sat, 19 Dec 2026 19:26:22 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id 88CDE5F77A;
	Sat, 19 Dec 2026 19:26:21 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <cdad483b-fbde-48ea-8550-bae5194543a1@leemhuis.info>
Date: Sat, 19 Dec 2026 19:26:20 +0100
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [REGRESSION, next] build failure in commit 664c6a508d93
To: =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 Anup Patel <anup@brainfault.org>, Paul Walmsley <pjw@kernel.org>,
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>
Cc: Atish Patra <atish.patra@linux.dev>, Alexandre Ghiti <alex@ghiti.fr>,
 kvm@vger.kernel.org, kvm-riscv@lists.infradead.org,
 linux-riscv@lists.infradead.org, regressions@lists.linux.dev,
 linux-next@vger.kernel.org
References: <ayaW_d8BYlI9X970@monoceros>
From: Thorsten Leemhuis <regressions@leemhuis.info>
Content-Language: de-DE, en-US
In-Reply-To: <ayaW_d8BYlI9X970@monoceros>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-PPP-Message-ID: 
 <179770478215.3689737.15139654071368902172@mxe9fb.netcup.net>
X-Rspamd-Server: rspamd-worker-8401
X-Rspamd-Queue-Id: 88CDE5F77A
X-Rspamd-Action: no action
X-NC-CID: xRws7y5Qp2l7+2kObIph0kyn5DGHNuo1iuDNR0QFgk9qPZqY+sg=

On 19.12.26 15:49, Uwe Kleine-König wrote:
> starting with commit next-20261218~57^2~1 = 664c6a508d93 ("RISC-V: KVM:
> Introduce gstage TLB flush and yield callbacks") (which is also in
> next-20261217) a build failure is introduced for an ARCH=riscv allmodconfig build:
> 
>   CC [M]  arch/riscv/kvm/mmu.o
> arch/riscv/kvm/mmu.c: In function ‘kvm_arch_flush_shadow_memslot’:
> arch/riscv/kvm/mmu.c:210:14: error: unused variable ‘flush’ [-Werror=unused-variable]
>   210 |         bool flush;
>       |              ^~~~~
> 
> #regzbot introduced: 664c6a508d930cafd9d3c7d7d63d693eed30a180

FWIW, there was an earlier report:
https://lore.kernel.org/all/20261217183907.GA599975@ax162/

And Anup Patel afaics provided a rough patch for it here:
https://lore.kernel.org/all/20261217183907.GA599975@ax162/

Ciao, Thorsten

#regzbot dup: https://lore.kernel.org/all/20261217183907.GA599975@ax162/
#regzbot monitor: https://lore.kernel.org/all/20261217183907.GA599975@ax162/

> The commit originates from
> 
> 	https://github.com/kvm-riscv/linux.git riscv_kvm_next
> 
> and as of now is still in that branch.
> 
> The fix is to just remove that line.
> 
> I didn't find the mail thread where this commit originates, so this
> report is sent in a new thread.
> 
> Best regards
> Uwe
> 
> 
> _______________________________________________
> linux-riscv mailing list
> linux-riscv@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-riscv

