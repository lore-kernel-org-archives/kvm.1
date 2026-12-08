Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796688897;
	b=uQbC1xSfZjfLh4RxjkmRA2Y8r6fjATwHkPKo1xa4AiIlmLBUHDZZbYaTKhE48ni2/Y8g
	 yB9DK2zDyedPjNID3LF9OMqofmhTuyJ08Www+18zWiOUXS9EyBMvc9PLfuibIMJSvcp+D
	 ZiPP4qfazgN2oNMVGKcsv7yGoCSDymBFLsw4bYb+DXu8vSP2VEB3vSxnz2Ay+D/mW+J26
	 wWH7qIFJ1XMywulLkvrfWiA96GE/yL8AJEo8/KSfiDnPwqOZfriZbeE9y2YQsUH4vUp8D
	 uY3Q4CwhKXMjuFK4kHgWvkmXfh6mBUlQF2B2D4b2qXvqfiv4+5K4RchpwQZp9VBRnzg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796688897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=WQ+sdtoapbRBh0YeZwsElyyQhGvJMVP095WA4MAvLjE=;
	b=vGHiKdIeMUqqxu4/gu2b48vY2gSOrGUBZb3ifL3OsDSeUG4Z3ZsGZ/PpPvEdHWJWtvi0
	 TLrgVfAo9KMxiGmEIli8RcubjFXSyIoZCPut4b1edZWZo1VdHrawcAyyjCyGpMeIoTAkt
	 X61z5qw9AwVSFyUl+t+pQNB7jopvZm5Yyr0aU3HSdiYd8jXSZmQFdiWk3wRrfzGhikeWr
	 rYx/SeyKikw41UGKB0ubyAJO6rp6nhd39C4rKIJS+Y6N/hIF1QQg3N4R3NygczQOJkivL
	 eG1GVxc4GdS3JTZ8nySUY8Onn5+x7J7R/L+E3Dy1yER1sMXMh4E8UuOGLflHKTB6PRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iS6CZKsS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B92FA606A32D
	for <kvm@vger.kernel.org>; Tue,  8 Dec 2026 00:14:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B92FA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iS6CZKsS
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c5552751333so257555466b.3
        for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 16:14:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796688895; cv=none;
        d=google.com; s=arc-20260327;
        b=pqZ5Bjjypzm4JHUd9zKs06e4TUEka6q4rk6q9H9p35Mp4Tf6rlr9xrp/DPJV1GNDUK
         EKvQB2PO4+7JX6wSp3gPop7qjcsXsm4AtGYCSBVSDHMCzFvG2cSJpHVMf4wuCPOvAKoi
         VIprRk3rkPHs44KoD7ICZvIuviKwPWBX6mo6ZCdCH+u3rhx6v+widbHdfBz0QhOi3jNe
         9nlNnY5G1wqTLarLBjBiITqlFGl7KxS4GSjCQK3xbVboHBslwrEbqtN6meSv0aogkips
         HeihvFX1Pk2eAhhcOGTh/++u0ws6uU4QFdMPd341SXZuTq+Q8H2QR5YwhOTk9tSxhQ8H
         tQqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WQ+sdtoapbRBh0YeZwsElyyQhGvJMVP095WA4MAvLjE=;
        fh=DbrImGxdgpUiMFnv+LUD8ep7reGER67zuJJD5KZrTw0=;
        b=PCRfZvyDlLGu7gk39CeFTvcoPBtNFU/H6Cu3Yf7d5gp94Dh006agNlu5Z8Fnhwx8Jq
         nFkyVAhXT5u5SX4U4Bh1/JegGDnzE74IRlDz5PHFx7/azLK8ki7YiJao4MFBWZPAdRBG
         RBc0YDpj471M/2j0qF/KVSkL2nhvGZ+nBp4itCDYk6HJZV/0kYnHRilIuDjb7j5+FCbH
         WMPUdnjgVnY6hO/mr/rZWK4tHNZuvLQl+rRi3MYlNNOej1tgLYxHDldFd0aQ04F/Ug3R
         XcbmvppXKM0BIrMZtIb59sMgTapQKrClTqAoJAE4jvcO8N4+oOogcwK3UxLrkr5+T5k7
         QQLA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796688895; x=1797293695; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WQ+sdtoapbRBh0YeZwsElyyQhGvJMVP095WA4MAvLjE=;
        b=iS6CZKsSg/EEOYuatq44J6FZxFZ/lu0+19fBTTF6Sake+zKico7FgmII8vwqrYtjie
         DcL66siHU8X5rqIHfGbRO+wrT0zus9d3zn2hAZW4DKWpUufx3FcSw+nrZf2OyqH/ECuo
         YNlgt9+Mw6ZxSFZidurzXiOCRrXT5PvpURKT0DH7zVLUGhHXRRqaBPUARUnDOzurHpre
         +AMijQ8OXRSfN7Cil8xjouR10aSVxQJU39DOibW92ftPQ/PpHLJkOWp5eJs7Qm47xhT5
         kGFThmObeKkBBqgHnlaIGlo6XcknL/ti10LwDUb9h7pHWeFOfH+MYNoP2l/rNIaLKzDt
         r6Cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796688895; x=1797293695;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WQ+sdtoapbRBh0YeZwsElyyQhGvJMVP095WA4MAvLjE=;
        b=xiyMOE26jBwDbvTik6uPHh1m9VGJjNLri6BJKmAsjX2SKQrGlbJTxkVGJmzA5VQmVr
         yPYJLd9dz2Dsvbk/X1/Prd82d0JubSasHk7PnxbVYg6qIR8h16hR1Qk0kd4x46DpY8hB
         v37rKfzfPZ2jV4MQyMYGjpuiOjDcFJaoUDcduBvW+z7kAo8a2EQjAkhk4BIMRonCFvC0
         QKToeoJKHX4jGiJeEi2gB+T2xz0NdQ2Tz//jfmVUgGExD3br8SjoqPrKioucukqvjYyD
         9DFp5lYTfWC+D+azOc5sqE2fgocHgZF+5ZQsJ5ERC9rBsFJ2CbY24uGqPyLsclxa/77J
         p9Yw==
X-Forwarded-Encrypted: i=1; AL+hErGah9hQihOm91AfolXMWTVsj4p1lKKoylpMQDXSOHeiSWAqI6nUpRCYcTYzKTVK8+fq+a8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+xJU6Rqx/rlvkL9hRTlRdgZG9wvFF43S5KpSZynP9XOCqDUgpy
	kdEMzta8XTdjEo9EGUcynhK8LJlpOUJelB2tdO8hc6xyyU4nSG/Eb1gkZegvWz5wwhbn2kei9Fg
	p/mhAtyCs7Pd1NZjo6OpsmgtGkiBr5C8O7CVt3teb
X-Gm-Gg: AZFdTZe6muK/GLDElUkvuI3IYxbujtysECM51mUYhoZmaMqMSj8s8JZUXSjej8FE21t
	RJzGDFhBlaicJtzjC/DB4+m/Kfj2pknUR6UmjLIe1XMS2uCxDpboZe0bvtl5PlaP3Y57WW+Rc+Y
	YOnsMVyHtxczI5U2Hw5egOywY5YK/WTRS3mM+Ja20sWhHyuGoUNubCfdH+zqigCg1NP4zRS4JYU
	x+nZusvFgTxGDHk2bFK7ehcJexps0qGPL/3X8pxDtBjMjVfrbYWtmeW2KNhBsu5ApCfJs6aJbkv
	qOq5NRLOI9lluvFnVJzc8zq61+DROdm3kRhYN5HH9flarpfAM9WsimZ/41YisxSHhfc+tVsHzW8
	6nEDPKNdfcoiz/qw+dTcOjChzvzJCzJabviyCWokTos1IIlrV/gg3jZlfH6Rqd5BtyMcMgURv96
	mhM/sRqGQB6fDvfdl8h67Eib0zReOGPrQmcRgJP0esw9WSII/n0HCCdzy9HKhdU3w3UDipM5v9p
	ne8bSjcaw4=
X-Received: by 2002:a17:907:3e1a:b0:c51:37ec:380f with SMTP id
 a640c23a62f3a-c526185ba9fmr698599066b.0.1796688894746; Mon, 07 Dec 2026
 16:14:54 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208001008.76958-1-seanjc@google.com>
In-Reply-To: <20261208001008.76958-1-seanjc@google.com>
From: James Houghton <jthoughton@google.com>
Date: Mon, 7 Dec 2026 19:14:16 -0500
X-Gm-Features: Aa3M54p1c4jFf0oEpN7TZT6UOmjsTRkFF-_MtDD1Ai4Jv5O29H_TF6ZZV4Wy6n8
Message-ID: <CADrL8HX=wPjVH=jGk95aO4tj8VVeu90sUjSd-nPN5-LaQWex-Q@mail.gmail.com>
Subject: Re: [PATCH] KVM: VMX: Don't WARN if APIC access page isn't backed by
 a refcounted page
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>, kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ulfar Erlingsson <ulfar@google.com>, Stefan Teodorescu <fane@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 7:10=E2=80=AFPM Sean Christopherson <seanjc@google.c=
om> wrote:
>
> Drop the WARN on the APIC access page being backed by a refcounted page,
> because as called out by commit 65af5b974fee ("KVM: VMX: Re-pend
> KVM_REQ_APIC_PAGE_RELOAD if getting backing pfn fails"), userspace can
> muck with the VMA and point it at arbitrary memory.
>
> Fixes: 93091f0fc7b7 ("KVM: VMX: Use __kvm_faultin_page() to get APIC acce=
ss page/pfn")
> Reported-by: Ulfar Erlingsson <ulfar@google.com>
> Cc: Stefan Teodorescu <fane@google.com>
> Signed-off-by: Sean Christopherson <seanjc@google.com>

Feel free to add:

Reviewed-by: James Houghton <jthoughton@google.com>
