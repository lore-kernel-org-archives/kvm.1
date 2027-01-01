Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798812970;
	b=Ai6nEu2fi7wjTKpGab36ML/co+AwVhrPTs84NZUW4SmfTKtIdpD+ab+7aQ+nc0Y7o2qf
	 6NdCcP9QUGOHdg+6EjaQjBBH3X7gLV4q0bZnfM0qLljkPbJG4oE2pff7hXneoVK5tPFX7
	 OenAtjdFDBZk/riMboed/+GPYnNqJ4WDmfjyTpaRMVzBGJLeylRXmWBpeP6mXxJRodS6T
	 md4clkQS6ux0k8d5Qv/7Y9ypvgW7DKOQP20ze9F0h7lmcMMeES50wUNUsOxJ4agtdLsE9
	 s3lQmqyv+1Bi7JSp+6vmVrMRXwuMSSY2WmFI0L3EUR3HDeVUm1qhqm7vXiK2cTNXT0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798812970;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=TAc1hrfxurT/od5MkmzaJC0XW9EM1gc+8jkconJsSwc=;
	b=xcJcX9sgvZoErUkach6pdUQgyZE9n7S85HizbHKDKrjvWcmuiywKWoHSY9wqOwqlUY8O
	 C5mWb4fj0N7bh7dxlRsvlONRG+tYkt4Jkfc3zYG6B6fhhFENJduaDPgSSBJDfhc2mUd9j
	 Y7NR2uAOCHMk7QahFdfQccOFOFivscKPNZ1oMZWVWHSUlEqeHHPWLEgPc6t75otC1OfgB
	 bQLRb1QYKbPAoGvw+tPq+6EwA65fV0h1Kk4aH2kLHcvjWDs+8ASQVM50KshoF+w4gZmg/
	 GRH5DYsoxW73T/Xv1x10Ck8NLgQRPC7qjeDchcjxwvcRaJTg59w06aMiKOKBYxUIzNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zjmy1epC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BA83606A687
	for <kvm@vger.kernel.org>; Fri,  1 Jan 2027 14:16:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BA83606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zjmy1epC
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-93a40a9a01aso1174315485a.0
        for <kvm@vger.kernel.org>; Fri, 01 Jan 2027 06:16:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798812969; cv=none;
        d=google.com; s=arc-20260327;
        b=I5nICf7le4t90fWXopzOCVuVLAiKwRT1N+y2OTGucJG3WfTVYfrn/6+rishcHhVAyL
         KP1RodCdofShUy4ayGMgeBRB3iT04SuVl3npS9vewjERjRurBJHrMFE6SEK6eK9PUzGK
         F3EbdpP+46Z15MH7Un/pSyvnLZs41sxBfgjKmmkhCnZcSgPgbhsleD0lXUSRhfU9qyG1
         y4oyRhoNJMkom7PZrVpNLV5I0BNEYCOg0QHbFOUnpGAtaObKtgD/yG2j28FtsbKNTbVQ
         CUv7tE1fHtUfepZ46bL42rwEcAorkE3n1+seZ9fGR6bv6OwbNaAnDUXVAo88HvCPqMvS
         0sUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=TAc1hrfxurT/od5MkmzaJC0XW9EM1gc+8jkconJsSwc=;
        fh=ybDricjefMFr/v7VEFK+JEHZr3NvEbJM6teSgHY3r7M=;
        b=l/fciqT+W47K3bmtmLytunlGpE3eLQwrg89fMMpe5qQZ752rks/L2M9/Zdka7Qobns
         KI3gf6PWz/rfHEbAflY/yU/jZ8I7ROWIMFnc/RgojDDo2AkTByM1wBMMZbQUYEdJ2sa8
         ZhR7EjloA60isTaEvMQ+JmaF5Lr46fWjpQusUSDutgPsOEl1czsHD2tEW47sSYC6exDo
         cejZ+D4Xwi7QerDYpfD61Xvnl4GiCheVq9b+zgh7kUmPfuf2VrFq2j4LfR0qyY4LJDEa
         /dJbiXCcA5SUdKkCiriXVyQA8nJVUQJqr1ejTfoSuviGEsjFuuNgtpJcrAyT/fiGC+Y+
         11ow==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798812969; x=1799417769; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TAc1hrfxurT/od5MkmzaJC0XW9EM1gc+8jkconJsSwc=;
        b=Zjmy1epCR4PjO16S/HKobV7UDOq3429jDtGdUPqWCbazeGaGTr9xussRVadz2hqvpN
         P5NFh2kjWarhIF3+zd1nk6plUVaybpBktC1Mt1rE3jn7NmegnwAKAv0OUxkEDVzHzFw0
         wNlqom0trOQxG6QSjQ/s9/kKJvz1J9kQyI5OLspTomVnMXS2ElUNIgdkWPnUiHMIuCsI
         RQIwbppKfWjH+eY5SYHThhJq9gKfouZeaFm4BzgzUAu1Kj3eNPtUjNWKeNokVeg8I4jb
         ll0+UsFS+i9MbHQ1nbQLMshTV3/MDrcYwPowucsoUH44M+lF2NzeRNgvgOMxe0+rv1yS
         UBdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798812969; x=1799417769;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TAc1hrfxurT/od5MkmzaJC0XW9EM1gc+8jkconJsSwc=;
        b=T7zP0RUs/jt8xNr3oG/p/BE97RoLJRMBDq05iSFmnbeYBH6pkUseCwUKUkbRGsxUqO
         aG8SHJhgbb8NVaDKBWDVCKJZ08sDM5GdGvShh4CgMjjzgX7HfYb68gIyLYqhPbQvvO0k
         9LNOxxiXpEGPiCGgkST0xvsol/y6O0pJe7IcN+P22rCnBVC/vUEQzxOoy7HeYP9ZpmXV
         XiU+isZn0Klre3RiENSVjLAR3qx99HpIHDWPVTWX9FRql3zrcb/4Z8cBtVnS1JlaQTsw
         +umOYu9ZTwTpzako4u57WNaOgNFuythyYB9reY45BlxVgKpkYqES8V3tbmoAsa4jRT9f
         miRg==
X-Forwarded-Encrypted: i=1; AL+hErEDSYJVMyAlw91UsJEsDWL9ljehu5/Qa20NSiPBuOo3HSapxZzNTrEUNmnvBpD4GSa5Z1o=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0DBKi9ah/8tuJYTucrxKFQp6tnkuf3ea2vTWEbuJwZr9SN6dk
	uLwJlwfbQEIh7sAhPfI/j6I+59sTpqEnSUYSki+5ORzwGwOESG2qLrpPIuJjtuXtyyDoRgMwM1E
	JBlDqYWbQR8yYa/UTLSk/iyB5aSyUiSA=
X-Gm-Gg: AZFdTZc2Pyrx3obZotrI8RvzN8nzPDKxQRjm3wws6kMNycCnFtNq0Sp/Ec0QhPz0FYY
	C28qoGyfc7z4CLTZAWkBtE/LYy6GgltmogQSetmxMrp7Uh/8lVpkoW95gdmqBP0kYNg8mAxfNcy
	PaVzdg3XF2EJw4Cx/soFI+RC3FkwS6wnrOUvjRm7PBdmZAcZS2oFKyt4WciY+zeattvMXzgUTi2
	t3fEJHSyR7wJX/ib8Nl0xrQqlj2b6i8kc07km+o8FgdxKwM3d5PWDNMYM1cWF9JLfUVPShQH+dK
	AsUGm4xJTIvG4VtFQBakuScXs5r4vWr4XaJrS1jQ8FF1DhOIuU+NS90ocfgmUaXk397p2K7B/Y8
	KP572HRy0BTNLPk3GUbwJvHZQW8GndoGWRtQuplaESGuujSzKYTXEk4ov6w==
X-Received: by 2002:a05:620a:458a:b0:94a:9a16:e3e6 with SMTP id
 af79cd13be357-9562bf080bemr5972194285a.26.1798812969296; Fri, 01 Jan 2027
 06:16:09 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20270101134009.45637-1-physicalmtea@gmail.com> <179881116186.3287.4729949477106795643@kernel.org>
In-Reply-To: <179881116186.3287.4729949477106795643@kernel.org>
From: Jia Jia <physicalmtea@gmail.com>
Date: Fri, 1 Jan 2027 22:15:33 +0800
X-Gm-Features: Aa3M54qVqlpUgPdqbYR9Rgb5H8J-hK5FVOOxspiqrjxeWyAUtAOPUng2IXtADDc
Message-ID: <CAJwVaMJDQ-UkRCi1nbviJS8H8JTO-+3rQxzh9DQoAcpAY1m97A@mail.gmail.com>
Subject: Re: [PATCH net] vsock/virtio: trim consumed offset bytes in read_skb()
To: netdev-bot+sinfo@kernel.org
Cc: Stefano Garzarella <sgarzare@osdev.it>, Bobby Eshleman <bobbyeshleman@meta.com>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, 
	=?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Stefan Hajnoczi <stefanha@redhat.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, virtualization@lists.linux.dev, 
	kvm@vger.kernel.org, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.
>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.

Yes, I reproduced this via /dev/vhost-vsock on next-20260925.
 (KASAN doesn't detect this kind of data duplication)

As described in the commit message, I sent 100 bytes, read 40, then
added the receiving socket to a sockmap with an SK_PASS verdict
program. After sending one more byte to trigger the callback, I
received 101 bytes instead of 61. The 40 bytes already read were
delivered again.

Thanks
