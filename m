Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798864706;
	b=LIUL1/uR3TU3eKIYZhfgUjXEH+0h5XyBWf4fW82X9chNrdo8kWs9UcO2/OAK57D5Fiwe
	 JdASMM97DW+1i4bBqGimdoFpzAA1Uvg9rSA2M6P26MOgBIMh2wjctO7shR6aMys/XksEo
	 oXxXD8SzzMycuoLQZlalnOHW/JmkPw+Q9ojtSfuIP9WVySL4FlZTuZTcG0+Zk44BT94Y1
	 iAEK4FMihx7e4GWJ3KyRd/fpZscIouzE2mrktxiy2gX3u2Fab1ERC5AE875T77EJKFEe7
	 86ODJ1dyLCFau7Rhz4z2fv9gnUJC1qrbln9unQNbpbb23MKQxoevcxIuE22zLRpAAFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798864706;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=S4VZoXdZ4Ta978mhZAmtDUjsyygCAyM2TkLuJp6l2Rg=;
	b=dNb30iyTUl3A6SgjdoKyf6MrIEUak/Sjjh7YnIS5OEYXoKqD+c/p2G6A9bW4ACIEgAK/
	 W74iaG7b7f55m1jN8yceo+4EFZYAQNJj9Bdnd81IFMlib+pzQps86WQ40iJWZePyBuVwo
	 ntX4sz2p3vaCQg5xdM1IDypqQKArEl3vaAvjheHYtlsCTcDKOrhxA9wrr92cnFczttkit
	 NVc4/TXrGSoPEffnD0AF9S0fwzqIpGK2BtecMnz+Bh0Wn/5eQiQRWGScSFH7B9QGEeF1f
	 TRjgGjyICcP5o1AnsFE4zXIpET/eTi4Bh7GdmegPAJ6nQk8NkuDGVLjUVAmW6Y+PdRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RftRHvMY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAFF7606A683
	for <kvm@vger.kernel.org>; Sat,  2 Jan 2027 04:38:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAFF7606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RftRHvMY
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-94b098d8ce5so720495885a.3
        for <kvm@vger.kernel.org>; Fri, 01 Jan 2027 20:38:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798864704; cv=none;
        d=google.com; s=arc-20260327;
        b=A90x4QnEMTB2AVRI9k/gtJ1p/dKQ0Z+9K6bm6LKFHJjRINuAb5tplHBmFz+Dm1WTrC
         ze9k0I7Oogb908HdpSb3WoiDGhS6P/+S1jeeC2aM9nZlIa8adcPb0oqkCW6cuiNfvYJh
         RKuepUjVOuNmrf0curdWHOokJrzvhPeLqeC598LY8Baw2LfPZyzctxNC1wDAAI+PCQTm
         a/UczE3hErqzaJscyCE/U6eXidGRe0pE42SWDq6BXEe9QowGpOibJjhHU+ZZHPFQ/2iA
         lCt/qEvZZwCzQ9J1nhGiH74X4KBmbGLjl/5jfqSOM6qS0Q1uVOVn3TEmUKAZz6EXuoQU
         rRgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=S4VZoXdZ4Ta978mhZAmtDUjsyygCAyM2TkLuJp6l2Rg=;
        fh=R5g3/7MxnwM9muu4h89XvrV5HNPRGga2dQ407Tj/K0I=;
        b=d20n/slJe58Tk0krQr9WvXA+x1RCK0tZnvwa5Ilh4qSpFQ1SRuY28AU/2HLb8Hi800
         N7KIwOoxRYi8kl7bQMd0eaKDmDtvWcfSnWHp4p2JRCZHJ/LvonBbGHkccsPvO4Qb8qH4
         cuOWZVx/zX7ySim1THxUEC3Mezh98pn/i5dSAm7eat/EAVsp3U+ly/VBd/sh2U8VX3g4
         Ckx2vIFU+IsGkapJtug2HEZxUOM3rwr3qpAHq6qFGCf7pVk+jtc8s/EgblO14P5m1Ngw
         X3uS2/4pqt99O+upioSJus8vXGn+TGqyEDVAY3ZxBLXTYwhaoPc4P1hB/Yx4bqhZhufw
         QVew==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798864704; x=1799469504; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S4VZoXdZ4Ta978mhZAmtDUjsyygCAyM2TkLuJp6l2Rg=;
        b=RftRHvMYQbUP5Yju/fS8u6KtuFvNqig3hEcOFOAih1CDafR5DDHme+znrf9uAeDMi6
         oItMA/AEE17GzToCvj1Ck83lEl0HAkXkdGBIPs0cV3TJzj/CTroYgEyqIdB11khq/ktU
         7FvxSu/oF3QwSZa2QbWH662Dd2ApbEvRDI9QlXdQ9QohHFaerp8KGmyQRGiA9JB+5yqV
         dxO8RI83RPJ8lbo2OL+EhR5X964YW9PbaAVBXjjM9z7K7Iedj1sLgjtAA33mvv8c50lK
         G39JBEpEpWjqvQZQ0uVjT3xOCS929Yp1vB97t0TDIxv1TDOjHPtJZCw7bY6FKYdsl4Jk
         p9ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798864704; x=1799469504;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=S4VZoXdZ4Ta978mhZAmtDUjsyygCAyM2TkLuJp6l2Rg=;
        b=IfYsz7zmX1ES2Sa3lgjedGpxcGcdx2O0XumnqUOipMqJGgV91CrAQSDoZIDwkywG4w
         Gn34AJyRBqpcF1tWvPWhOyfDdIRZlpz6UFo6wSm+ThPTNgtiPJrozBeeRTPbj1vAnnL6
         /d8iSNZi7UiQqOuDaOuOCxjmlpmg6W9iFvqSDzKD9hDSk3quwaxoMf63mJDsZI0zucFw
         BOEmodPLbfX9R8eZ6M2+JQ4YctzK1ye05ej27OnSyde4cKc1FXaG9xrnNEhNhmSAgGzA
         lxJA3opZLoDjlVZfHSOoEu5C5u0xQ2sYReLFYVKEOYzhnzMUdRjiGJcrZLPrRk7jcHDb
         EGbQ==
X-Forwarded-Encrypted: i=1; AL+hErGZ7cAN0xzE6zcGO7C80tZkTFmA5YzcVwZzgXdzcpy2Hi7SL1lg9nXLLG/a5iNRN32lpoY=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5fptobVphdSJlbVejpiAeNVlT7K9IwnAPjFN8vIAEDaIE+qE+
	BPVzOMiH5MUIIS5Iit/AqJhT3wPy1OoIFq1OAntTzSAPYjOXMBq7hgfcPQHoNSghWlY3sGS+N9b
	KRbLdhc3Fn2Wu+pslLK2b6KEGqNQ+YN8=
X-Gm-Gg: AZFdTZd9YAtF/ajoabixnXaBQBO/kAqB6XKcQaXyEFYseFYJKn/o5ScGVdqFxSKw8x8
	x1uqNNjs5ju2miCpjzI2sn77KHaOCvBWo4tVhH06ZB+nQVbkEXGWs4gmEu7hzyRj5vzeILPFSKR
	R0fkEeSnFvjix9FEGW4vaizUR7IRt2mtgogM3mLe6oYnia4U9WKETV5iddeW5iyk/2tNg5k0CfX
	iWyisCy1u8ytgvrPS263JsdMjwbddmjmjoDV36NMIqFhKN/xg+yn2Wpu57lDXUDMX8qQ8vmhz7q
	j6E2qN1UFLnM4LY/+g1lHRjxJUC9JkOBbDaAb6x3o3/J22trdjO28NmWsxKLKCmsyyZarF90063
	wzJ2TyifabIdnl60WIyMLxIFTHYzoc2WgMzNGHR0avvl+hPsQCl9voOXbTQ==
X-Received: by 2002:a05:620a:a8cb:20b0:953:3dab:e00e with SMTP id
 af79cd13be357-9562d842adamr4224112985a.31.1798864704148; Fri, 01 Jan 2027
 20:38:24 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20270101134009.45637-1-physicalmtea@gmail.com> <010001a2d44ff7c4-1539f6b1-1131-4d53-bd24-2f6d0b4d3956-000000@email.amazonses.com>
In-Reply-To: <010001a2d44ff7c4-1539f6b1-1131-4d53-bd24-2f6d0b4d3956-000000@email.amazonses.com>
From: Jia Jia <physicalmtea@gmail.com>
Date: Sat, 2 Jan 2027 12:37:48 +0800
X-Gm-Features: Aa3M54q_b73ynHg3ByNm9_m43s9nfAYrXmlGnxukX2Dv36hMt-GYRzJSyrM1Y4M
Message-ID: <CAJwVaM+9Hsto5xOScQ7WTx2yLXGaQW3aDC1zdLLchm5Amh43qA@mail.gmail.com>
Subject: Re: [PATCH net] vsock/virtio: trim consumed offset bytes in read_skb()
To: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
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
> On Fri, 01 Jan 2027 13:40:09 +0000, Jia Jia wrote:
> > A partial SOCK_STREAM read advances VIRTIO_VSOCK_SKB_CB(skb)->offset
> > without changing skb->data or skb->len. If the socket is then added to
> > a sockmap with an SK_SKB verdict program, a later data packet triggers
> > virtio_transport_read_skb(). It passes the full skb to
> > sk_psock_verdict_recv(), which ignores the vsock offset.
>
> I can confirm this at runtime. I tested on mainline (4282ca8931bb) over
> loopback, with KASAN and lockdep, and with a verdict program that returns
> SK_PASS. The test reads a part of a packet, adds the socket to a sockmap,
> sends 10 more bytes and compares what arrives.
>
> Without the patch, the bytes that were already read arrive again in all
> eight cases with a partial read. For example, with 400 of 1000 bytes
> read, 1010 bytes arrive instead of 610.
>
> With the patch, the data is right in all cases. This includes linear
> packets and MSG_ZEROCOPY packets with page fragments, cut inside of a
> page and at a page boundary.
>
> Tested-by: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
>
> Thanks,
> Ahmed

Thanks for taking the time to test this, Ahmed.

Jia
