Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796038455;
	b=5jAJNdCfT7SY4hTOs9rQJ2wV+tzgwhl9n6qjYhYTklSM1q56vC9TaTGdKleuGH/Vx8Rc
	 CXmGoc3Tzq6T0GZIC9GO83pb7fdn9vcsFX3voLZiL1zSY+jwwLyVxrfMBr+1Wo9vStlaJ
	 /tqoNXj+0I0iqs69mxBNTjonGDb0g1BtQiyBEC4ZNP1W7FGMyApLTie5R0+HtIw5eLO6Z
	 JZq9QnSijEVPYn5mlaMfq59IP1Nu4IGTPLeNOwoAMuDZB6XbQ7MgE1uEBuOJSFaUnzGE0
	 Jv73lCdkRAN9Vvq38B3Qia5aT0SualH1OcRb23JFIhCOzqU83714/vEfPEDJ5VDxraQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038455;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cdXoGgBzAoVIWj5tW2Nai/BNVWxh5OrUpY/Lt8yEmPE=;
	b=d1MFAjCi5y+km/IguDTumnCjMVjoNQgMkhta2jtxvqT4BeDfU0MyKm8satsSP59zSR3O
	 9JjzFyFBzJGMC+dUM6P9hx7DFEHZXy0RlK4dQE1gOeqCzWOt9kClsFecL+5d5ojNc/cRi
	 0UTiShGSJF9b3v5jrvcQe/DBMdSLXGndH25FQe+gAO5Bm+mCaE3B2ooGox6mWca0+S2xV
	 fK2Pmgy+82YCV7QsQSUNhfmlpj7ZN5/7lG9yH719JUkMIJ2FUpbd8vMhufpRuxlLNycMp
	 VW4DvKxxf7VP2HdvC2JK1nuhG6nJN0cYsl+lziPrrXEq/3SSqwu1ZJiFF+hBNWcec2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nw1VoKYd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9CB8606A320
	for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 11:34:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9CB8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nw1VoKYd
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b30cbfa628so72930337b3.0
        for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 03:34:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796038454; cv=none;
        d=google.com; s=arc-20260327;
        b=I/whQpD2x3wsUrq5L8mc1pChs0mNIVRbaOLSo4mMdOlCgwsDtxeJ5yjezTcGOhXl78
         vHUp4z2JY0uzXMtsDw9Fw9SxZoMPFkbkO/UKhCuiYYbxBnRXIv29ThvZPBw6XaCpVlHO
         0nWCGH8BzGTO+S/+o9BsEFfPGU3WXFVCgBlsP8a3BOCkd4mSkS5AHU8QxDCC67v/c/NR
         4W3Kv7HSV7CcyZVUArB3rsL9x6dPuBeqaYx+dFmV+cyLp/M5QVPCMFqVLmwUHohSpXcR
         SsTg0OF8s2ZmO0KipZXCZ3aypnGzrB1LCwVIZITCaDivKbsmJIambul6y0E2pstPnMtZ
         lA5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cdXoGgBzAoVIWj5tW2Nai/BNVWxh5OrUpY/Lt8yEmPE=;
        fh=MqkdF4y0NkUhPWWiJivsrCsq/B0o7OCDxXLsKBULKSg=;
        b=FfzljVVZEW/PDvUoTV+vD5pIVcZHA5rgj8Z52DrhuscbDdbvMr4K1NVW9DRdPbNrQh
         n3Sp0+dNnILOSkwCl7E92YFh2rJpSf853H5w/sWUfi5KWj8reUUS4w3o3y2MpmY6yhdB
         2SywCT78k+blVbwB9Q0/sBwwTgflttHscJYaimE51j3z8ZTptznfbVzFkjUd1/T4bY1y
         HeZQbQMEHkD+52JgRTgGsTMm9T+Deueug9W2j/NltMOam0wDG6RhteSMdtLep1a0K3Yn
         k9ESON+uSRU9zVCjqbehQTUwNSeysVAxXnwPFbc443KKZsPtBqCwBFOJJM5MOIHu8A2c
         qM2A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796038454; x=1796643254; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cdXoGgBzAoVIWj5tW2Nai/BNVWxh5OrUpY/Lt8yEmPE=;
        b=Nw1VoKYd1RI22YrRliiSdiivE4Y9uLVPGcwXIFr2cySq68JRXtng8p7oYEYe+8sTZ5
         UiwiOU2JHI6ztwDiujv42/dDWb1ItsUNhmg70zK7iDgyByl+8PBsLWutR+pYKWobaPy/
         W8jCX3Vly0PwJ/qtdAk/81kuC9wdLdUVo2ik0GNGkpP6cLYoblwvEqUF6ynlx4fUiw6A
         E0Ef6zPL+IS9/N1n72QeaP3AukBwMzUdYvrs98Mf9V4rVWD9h+jvlFd4FLN23NjWZkYU
         L0luU2yONgpfpXku9wdfPh7vk6bCeDvNJ06lgmch6laO6fw/ROeSkeJJLJjB9Wb9/vi8
         XcoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796038454; x=1796643254;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cdXoGgBzAoVIWj5tW2Nai/BNVWxh5OrUpY/Lt8yEmPE=;
        b=MjvEXPZanYFVH09cLNwi+cn72tZeZ+n6EXXweeiIZ4Bw+Z7QfS/QXujyO7nzVkSuse
         vH9wcFFAzLbB/6j+e4fDmp90uyHlxWCimAXZQ08gVWAXU2iGpkDu3k8hrKaWZqjwwAVG
         5cEPOB9pEEm5HsmT+4136WUWhktH0JgBGzCR2lQ4ZtkiYjJw8/cxlMeaB52xFmvpN5nJ
         jmAJWYlHmsF4/9RUy7Hb3DQOC8z+uUjIXv4vVYZ06GiopoOdBDubHrloIPCtTa7H3GZi
         UlvO4PIy6zJGc5216MHKk9bA507rpOqfS3nATCROQd8duJp/9xtk/IzZbRkDLySpfNw0
         zLQw==
X-Forwarded-Encrypted: i=1; AL+hErHstWo6lV4wiPnCyOSvwWn3XFYwa0ghTsr8k+p2wot7fCPjwNmJgM10XBCCiHvKaFvhe3A=@vger.kernel.org
X-Gm-Message-State: APuU4Z9puHZnVtxjScR5l8P64TKnCv5AKG9dS7aVTTCXKs3S5+Ns7K5q
	FVAFPzQTLmKg0cZ8gQoKV49Z4tSJppMO1Tb4uIpSbC/gbmbQPHtZgmK3jqKIvR9W4o2pHTJGSUE
	+xqapycuj2H/ZIsHZcn91ljO7EDXreEM=
X-Gm-Gg: AZFdTZdTA4CEAB82jZb7l6mHPnThzT5IbcmK77evs8gA1+QagZ8QBAVGovYlNGpbhe4
	f8mql+bGFd67wnrKGQjlRUYfYCrF/0eCloON8Ag8GMLG858LmJMezBmdffqlgCsWBd0+iLYlFxD
	+rOiMmgteJPqRQKwF8zAkr5KUKS8cI8Ghpe5IM67U7RHzyHKD+AMiM/uOYxJwUqEpW8D+d7z9mT
	+3QEEGQBAFzAmTeF/CgTkURGR5QGpr2zEe5GVkHQDkuJacva+9voNJ/jA+hHIPj6sSzx2D3gGa8
	eX2eYw5qPrOnjFcoXmkfwWxwAeLlSaTOFAQXQ8K1RQuuHfhkKGPB3rc5rWXVlRmtMxG6u/rzOQ2
	NkRIygRJXs2yrcHg05S9Ohwj4ABAUNS0WnZK21/hVm9K+34MG+CFOfAz0uULLv49p5mY=
X-Received: by 2002:a05:690c:e17:b0:8b4:ccfc:e38b with SMTP id
 00721157ae682-8b52049683emr139037267b3.24.1796038453848; Mon, 30 Nov 2026
 03:34:13 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1795893747.git.w-yf22@mails.tsinghua.edu.cn> <369a0eac27aee26b517c022307594994f6ace13d.1795893747.git.w-yf22@mails.tsinghua.edu.cn>
In-Reply-To: <369a0eac27aee26b517c022307594994f6ace13d.1795893747.git.w-yf22@mails.tsinghua.edu.cn>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Mon, 30 Nov 2026 19:34:00 +0800
X-Gm-Features: Aa3M54oZDPUpqMM1f5a8_SXFG6aO9GYhZNPYXXv-OWWJxvD7EBaKtgncWfUjbEw
Message-ID: <CAEUhbmWi7E2oWcAVZQVgoqs+en0pewu30iakp3udVe8aYaVgbw@mail.gmail.com>
Subject: Re: [PATCH v2 02/20] hw/char/dw8250: expose the baudbase property
To: Yifan Wang <w-yf22@mails.tsinghua.edu.cn>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org, qemu-block@nongnu.org, 
	kvm@vger.kernel.org, Peter Maydell <peter.maydell@linaro.org>, 
	Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Alistair Francis <alistair@alistair23.me>, Kevin Wolf <kwolf@redhat.com>, 
	Hanna Reitz <hreitz@redhat.com>, Kuan-Wei Chiu <visitorckw@gmail.com>, 
	=?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>, 
	Chao Liu <chao.liu@processmission.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
	bin.meng@processmission.com, tangtao1634@phytium.com.cn
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 3:43=E2=80=AFAM Yifan Wang <w-yf22@mails.tsinghua.e=
du.cn> wrote:
>
> From: Chao Liu <chao.liu@processmission.com>
>
> The RK3588 SoC clocks its UARTs at 24 MHz, so the embedded serial
> device needs a matching baud base to calculate the guest baud rate
> correctly. Alias the serial-mm baudbase property on the DW8250 device
> so that the SoC model can set it.
>
> Signed-off-by: Chao Liu <chao.liu@processmission.com>
> Signed-off-by: Yifan Wang <w-yf22@mails.tsinghua.edu.cn>
> ---
>  hw/char/dw8250.c | 2 ++
>  1 file changed, 2 insertions(+)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>
