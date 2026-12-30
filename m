Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798654539;
	b=rr0va6Nvm5Q+75EyztxUm7GdV4E3YfpfriI8iZ+l8khj1Q1ZCF9N5qTxLBi0HBeyD2LO
	 PAR2NzVerxouoljF1hkIixQC9al9UpjmXCgaugE9mQp4L46QtAPgsloFAelffL80QW9g8
	 RKGpwvyrzjCCz2f6WmegQHozGMyZg2cl6MoczpXp0oRlggSLcy5EdOQqYLeA3kj2zI2AJ
	 zQSpIDbfAM+JPpszhU70WqGWX8aGAwBIYg6KjGieCfHAvovskpaB1drQIqz+sdiItaj5a
	 gA9Mph+sNhr5qN1BmOR9iW0efYOVV1r/DlZ5WwMK4jtq2v9jd5Ym0vm2+avMP979/kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798654539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=17ApPyJQWr0+kLacEl+c8puVNYcvZ02d+5S+kMA/Emg=;
	b=EdtHSin/7s3PW3mrZFyQDATuZnADQnWA2X9jPYPTr9Oi9kx9Q3wDbZdr+VCczBEMiUv+
	 HW6cg6OO+zdulBiHUhsZnad9aPvVV+dJN+Bf9TmfIarPhQTYZsl4mWmXy9q2ernB4s3gl
	 DmG/33cn9P7jBa8AFzvrHOwYLFep1rjIbytmJY5L2LsbCmp/zbXepgqOo3aZpAaiF7m8e
	 Dy5iEfJUE727j6eRHSQd3TUCdn+5uxTaJiwfINFyCypBjMr5wtVSeHvkIQ6u1oWboBbiB
	 lvOHn2mjaf0vx9i8hWJ0iNhgPVfNqK49taP+m3NLklECOGr6qZY7id6eIikKXkJ7Mhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=PRqQQHqg;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37B49606A31F
	for <kvm@vger.kernel.org>; Wed, 30 Dec 2026 18:15:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37B49606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=PRqQQHqg
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c59fa9b695aso1069550966b.0
        for <kvm@vger.kernel.org>; Wed, 30 Dec 2026 10:15:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1798654536; x=1799259336; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=17ApPyJQWr0+kLacEl+c8puVNYcvZ02d+5S+kMA/Emg=;
        b=PRqQQHqgaZ8YhTONRNi/mEbbimC40PHHLAy6vuioAdE0/GIVGoSoCCgq3tNjDpLuiQ
         Q0CxGxa/l+kYkT3ht5JHDqJbHYrwDuNyVO/UPdaEVZhR2QGSmQ17gYFzjua/qTcScVWu
         K4McRH787PE5kI4hFgnsS5Smv6FRmd/zBwGoI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798654536; x=1799259336;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=17ApPyJQWr0+kLacEl+c8puVNYcvZ02d+5S+kMA/Emg=;
        b=BJOS6yje2uwvZa0BLRZTkJxkB7kxo+PchDD6iJrUr5ff1DlF/+ysX+UKXPyf2wO7oY
         XgB8LueKxniKgijoBsCar9RJvM2p73Gk4VaPTDPwKhLII9O+7F4m3AGIYVHxeQoL0GoQ
         QYN6mk31SiOIQAmebKz+2gVXw+ZuWmxUb6YClOKlHAW2ckp8A/PGAfl0Z2HQY2FcscFU
         91FatMs6x88sW9MNu3WyrgrZNNK9Zu1OHWbq/AKcP+BiB2sADF8phEcTJcnnqJ4MkHfe
         BeMNDgswMsu7CEJrjve+feB1NS/IgNL9jEFCGTnTY+kvHT8JWYV7VECjHXhguxk2j63B
         Deug==
X-Gm-Message-State: AB4q+uFgl+/NBIh7efJ7KgCxx8+ULVKTCbL6e3ES/+xzuJOP5Zj07g+P
	Em2YkUgq66fnDdSqKTwjTiDsH79JuameA6gJqZGWWvYEGr2urwOwZB+EwOPByj47RxJDKtwchv8
	j7nvcRJY=
X-Gm-Gg: AZFdTZc3BEqlixr1T1IyaqaHGkdoUZomTPLBFo4ixeNwSURZfT9Veu6f4dyBhp5BS7r
	Yd82jkUvz++PpLOZITjVPPuNRN0G8yB3ll5ejo/ipbOXI0LJtmUC/Kogg1UzAnmsxdcRtAmvLGl
	k388wUUO6dWOXNiv2Knza0cQRtRvLavdqU/6oVT2XmVCEjGHPD7shfgfXgvwqGQTptoAi3EDCmx
	aHnZ1/GPyNk3mBT76CfubxTamIOYJJztQwg2dEMoFJ8Vir5FUvW5xhboQis55iOiCQQUEfyvy4U
	9yLI5rR5jrM3pYulbKPZAKVQTE0YvXRtfevh4gQ5auBbbaYc5gZaAac+13/NHPdOyvvbQz9W+xY
	xPpGF1fqk80zzL9FMesjw5abYwUlHSFERb8k6gQ8r6sWxunGPdasvDsswzhlcrZLNDQ83gj5dvI
	AqVRWQJJG7K6UIHCjJ1cmBUIiBHEhHDUAc5/gB8UyGZArx7Zgm34uFYElQlPzyxZeWroAk7D0zo
	ZJ4JP5VdXgP4mlqzu+BRtSTBEONYM+Xdh6t7t32emqgBhZMFyVyuyOQZk7UQUK5Z6XQe2AHXQCU
	WaCUg3nWZrikVohs3dtClOIBKD21sOCsx6QRmu4QBxQlqtGXZVXK5SM6yLRC6w6zpv1bli5fucE
	7IRqpiFzsZCtkGyblE+zaB5pg
X-Received: by 2002:a17:907:608d:b0:c59:c5c1:b42b with SMTP id a640c23a62f3a-c59ea80ccc6mr1669579666b.34.1798654536391;
        Wed, 30 Dec 2026 10:15:36 -0800 (PST)
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com. [209.85.208.53])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b54sm987347866b.23.2026.12.30.10.15.36
        for <kvm@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 10:15:36 -0800 (PST)
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b587538a37so8882218a12.2
        for <kvm@vger.kernel.org>; Wed, 30 Dec 2026 10:15:36 -0800 (PST)
X-Received: by 2002:a17:906:7306:b0:c59:890d:92dc with SMTP id
 a640c23a62f3a-c59ea825042mr1495237266b.39.1798654156906; Wed, 30 Dec 2026
 10:09:16 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261230094131-mutt-send-email-mst@kernel.org>
In-Reply-To: <20261230094131-mutt-send-email-mst@kernel.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Wed, 30 Dec 2026 10:09:00 -0800
X-Gmail-Original-Message-ID: <CAHk-=whqmn=Ogk5aX=SP=1j_OQS4Tgs91JYwksvPBwY71dwHqw@mail.gmail.com>
X-Gm-Features: Aa3M54rXRoFaaGt6sC1UnIAB0Gz6UFVjYeEF06GTc86dMWvVM0USJM-q5mkAUfs
Message-ID: <CAHk-=whqmn=Ogk5aX=SP=1j_OQS4Tgs91JYwksvPBwY71dwHqw@mail.gmail.com>
Subject: Re: [GIT PULL] vhost,virtio: fixes, memcg accounting
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: kvm@vger.kernel.org, virtualization@lists.linux-foundation.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, bobbyeshleman@meta.com, 
	cuitao@kylinos.cn, flyingpenghao@gmail.com, flyingpeng@tencent.com, 
	oss.patchbox@gmail.com, physicalmtea@gmail.com, pulpannie@gmail.com, 
	stable@vger.kernel.org, stjepan.poljak@gmail.com, yangguikun19@qq.com, 
	yhlee@isslab.korea.ac.kr
Content-Type: text/plain; charset="UTF-8"

On Wed, 30 Dec 2026 at 06:41, Michael S. Tsirkin <mst@redhat.com> wrote:
>
> We now correctly account the vhost kernel memory allocations to memcg,
> which is the right thing to do, but of course there's always a
> small risk of some misconfigured userspace somewhere breaking.

So this merge window I've been doing LLM checks of all the pull
requests (ok, so some of them admittedly got more checking than
others, but they all got "some" checking).

And that check actually says that this

> Tao Cui (1):
>       vhost: account the per-device kernel allocations to memcg

is misleading or incorrect.

The commit changes drivers/vhost/{scsi,vdpa}.c but the message talks
about vhost-net and vhost-vsock too.

Following the message-id in that commit, the original patch actually
*did* change those other cases, but this commit only does scsi/vdpa.

I've merged this locally, but I'll hold off on pushing it out for a
while in case you have a quick fix if it was a mistake.

                  Linus
