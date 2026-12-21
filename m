Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797878714;
	b=Vo7kvVs8Fk6dRd3Gk3kFpu5aOj2lFFv7SNlzgGLm1KDCZJtUB1zOJftN0RYNIyRiQU/2
	 l0PHeaTZl4bUIZ0FtBPZa/DKTJPlOj6rX4d62jKTQPdACRsicUdXOLnv+I5fXGi4mEC8W
	 DmMCKNGYop60NVigQb+LNIhf+UM75YGY0BQYAmzTTn1T4HVz3W6DhT53EoQ0zjRHlucVo
	 AfO4gCmJHN99Pnl2W6/gokuZ0YCVXdoPhLicw/hQS0PS+pktR9of9Qj9PbkRd1tyuoqIH
	 xNXxdv4NWreviajortkrw4uHSpqIQkb7sedNifTAPsniJyp98EV0qgMmT0BWwGw7/Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797878714;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:To:From:
	 Subject:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=X9KrQh1hiu+lLtP+eKAht87hKMCsX03L2wvbWnqj66Y=;
	b=JX8PgEqIK19PHQ+mNN7LX43v3ZThIuEETAT7PEsNtEWXP6erWPOPmUTxVWZeazEpLP6V
	 zlZBz5QmSHaYFoCEHY/iwKAHhPmfSJOXr48sf7O/hVRemHtpwY+1iMyyv+vo/BnLcRDz4
	 4FI68ftD6zmaPcz/SIAJypCUvq6vrmEXpmYtURjAvyzGzhi4YSTI7HqlYkzOkmRzR9G8D
	 0w04wDNcH8SkoRDZw6xZbJqPvI9MkoZoewM5nkKSTp1VdxU4e8bbrG6uWv46MqiUpsl98
	 WjlkwCHdZjVy4Old1NA9scmx/vqA9aoM1lTBfnJLjA/C3z/mylHK2mWuGjK6JxneIRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=aoNXGMN4;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3321F6073522;
	Mon, 21 Dec 2026 18:45:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3321F6073522
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=aoNXGMN4
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 9F9B54E41A74;
	Mon, 21 Dec 2026 18:45:12 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 56BD260360;
	Mon, 21 Dec 2026 18:45:12 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id AD524103C1CEB;
	Mon, 21 Dec 2026 19:45:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797878711; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=X9KrQh1hiu+lLtP+eKAht87hKMCsX03L2wvbWnqj66Y=;
	b=aoNXGMN4/VfBQzyFqEOd1vwQD13ciMtcUENHLiA1vYf6kdk6h+BfA4pByaK/KaCRSIeetv
	UO6zUAsLiI+WAdw6RCNjIAsdPr4fyIqCMjgPM7+Fo4mOjAHnFU5P4jZmdoxxZuuJzBqymI
	wjsRVcpt4dhC92HChSYLx2xsa35gRttaux32oHMF9sY8by4AAnyT9Pe9z/TTq4+OE7fCim
	T9FNkDsgmKLksvxgPz/x+gFdTY60ejh9V2U1WgLzsEW9i+6wrBFrU2sbP14wR2KUHB/X6x
	TcGC9uRS6GHtXayivr0V/P3tX6Bo9NxIk8YJFa23JRXiWiajVOdsC2p+/0npdw==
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
Date: Mon, 21 Dec 2026 19:45:10 +0100
Message-Id: <DNQMT99154UV.10WX8TW91P599@bootlin.com>
Cc: <linux-rt-devel@lists.linux.dev>, <linux-perf-users@vger.kernel.org>,
 <kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>
To: <sashiko-reviews@lists.linux.dev>
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Subject: Re: [PATCH 18/21] MIPS: KVM: make the CP0_Count hrtimer expire in
 hard interrupt context
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
 <20261218-rt-mips-preempt-rt-v1-18-860f28dc63e9@bootlin.com>
 <sashiko-outbox-281678@kernel.org>
In-Reply-To: <sashiko-outbox-281678@kernel.org>
X-Last-TLS-Session-Version: TLSv1.3

Hello sashiko-bot,

On Mon Dec 21, 2026 at 2:19 PM CET,  wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] MIPS: KVM: commit message misstates VZ vcpu_load() as timer
>   cancel site
> --
>
> commit 5fac22dfc180d903bf6250931eac0a6d2c237a2e
> Author: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>
>
> MIPS: KVM: make the CP0_Count hrtimer expire in hard interrupt context
>
> This commit switches the MIPS KVM comparecount_timer hrtimer to hard
> interrupt context and replaces hrtimer_restart() with
> hrtimer_start_expires() using HRTIMER_MODE_ABS_HARD.
>
>> comparecount_timer is cancelled with irqs disabled, from
>> kvm_arch_vcpu_load() and the VZ vcpu_load()/vcpu_put() callbacks.
>
> [Severity: Low]
> Does the VZ vcpu_load() callback actually cancel comparecount_timer?
>
> kvm_vz_vcpu_load() only calls kvm_vz_restore_timer() ->
> _kvm_vz_restore_stimer(), which updates GTOffset and Guest.CP0_Cause
> without touching comparecount_timer.
>
> The other VZ path that cancels it with irqs disabled is
> _kvm_vz_restore_htimer() via kvm_vz_acquire_htimer(), which calls
> kvm_mips_freeze_hrtimer() under local_irq_save().

Indeed, message is slightly off. It isn't

   comparecount_timer is cancelled with irqs disabled

but

   comparecount_timer can be cancelled with irqs disabled

Thanks,

--
Th=C3=A9o Lebrun, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

