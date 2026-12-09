Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796828540;
	b=iBK5FOT83Y4VXhTvh0rg6CP1RdQ87FVzd5vemzuq9hssFQCi0HhEyaQbWtBrCMOoh6cq
	 ZUUbQlVpYGgu8fxvzG/1OtEGldDFi23pVQsjkgxPXdVVWXdiyOciDdzGPAFDmUef2ZVke
	 sSUzj2Ck0v4w5BE0wbKtiyt7m8c/SkgR28uU1aq73ylMzG0MUNdGGLWCWx4/qGkkqlz3s
	 /FuBi/+cPElhIug0s9JtH974LF0iQur9sUUtH49i+mGpq8uN7j7Bn+yZCm/t9IXcjen/Z
	 Aw+iG2R6OrQ2CwbKJvC75Xq7/c4cGPoTl+tavPC/teG/ssJooPcRp5jUuA9bLh1JnSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828540;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=MYsFCjFGNWt6VnN2292JG+pnjqt6hS8aJwDcorVShBI=;
	b=3C6q9waD9vLCo+CchnyPTOLsz2S0yhxw7/J9d4ilUDvn7gJS6gUcVjCpzsNK0uoAH3pu
	 bYIZw0NWTerAlaqCt+eVUYiAJw/MakytvDIXjK9lJNQBntiX1qXAmvcgOn8zXNieAA3HH
	 O1fIV+Mk83WHbmIAOlCDaX0tOFEh7wh3TytQZJumg0B7OT7Ae8jju1Hw1OD6FIckd8eYE
	 PvRKskf7dCkLv4oh+iLx+rWYOErFwj37WbwW54qLXtXZ/MbaSm2lxZ1hAZE7dtRGtc4Bg
	 IQ1XwTXp/ayCJxOLBCuTOcKBKZ8lt9NIBFpxJ/gRhZaaIfVySD05lV7ibeT4J5MLs6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DpJVrdrj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ED0E606A32D
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 15:02:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2ED0E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DpJVrdrj
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-67be9601f31so838574d50.3
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 07:02:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796828539; cv=none;
        d=google.com; s=arc-20260327;
        b=U9r9rSzc+ZxDmz4+B48EkC+ro4ZiYJzrmQImP8IFU62hma+kgrdtH4ZpVJbLF9l2tJ
         cyR6TPd3W2N12oxZj8QHUnIN6OfQy3B9vfkw+idqNiQQDF22LhxkdRGWD1YyOCa2N867
         YIs+HhG3t/v7Y4DIG/2cCIgGUwCCG6tXqFAZKj7WompvGhmJVlWgKpfESdO9gda3zDDy
         7a8ySryQlH5UIbJrNxuZios9ICZLfKIE068Mw+/KoH0TPDrbcV4daIU31sYv0ZeuDq5U
         7II7eA/AO5wQWFyyO7yiERp3NaT5rcH6rlLIT0as78mOa5v+Y+ziuVcFTS+ytfZRDhL1
         oILg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=MYsFCjFGNWt6VnN2292JG+pnjqt6hS8aJwDcorVShBI=;
        fh=D78CyWS3r7t+Y7ow9pTlENrdkIc8P7CaSNGNkpPg3Ys=;
        b=YzAFGE1yco2jHCnf4fp5xs+mnXgRw0yL9N7kPWCDgSQudn8rPUNvnF9W9wDhgPFxOo
         bPdQqf+P+gP68uk8xfafls7yDaVWfe9fMb+5voAziBu/wbXiIf8CEZ5OB5Q360fdKwEi
         Wfp3ShVMtsuwB4at60pCDmnm3G1xeRhJ7gx8fzzQ7aa92ndTT4SE8L4qILxzSTJhBNnh
         zVdmXdlb6dEAqL5keMlBdIQ43vPiXXSBgTx5XldCHMU/hRpJ01GMookMAL38Yq4c0CYb
         3KOjjGTrfXbQ/Sdnxkp5JPt5M96MNuISoFF//8zSGtMPbcBACf+TvVaoIyp4s930YCfc
         6XXQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796828539; x=1797433339; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:mime-version:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=MYsFCjFGNWt6VnN2292JG+pnjqt6hS8aJwDcorVShBI=;
        b=DpJVrdrjZM2/om/OpaWJ5lSO0injeXs090Ks4K9QHNpAqbYrff1sFMQznZK/rjYShm
         ssXj0fPSEVLqhvPzMrRyZqu0dYzSHgnERv6/9ORT1Cd0XlYmfZr9v+mpPJFiUFWHo7LM
         sRrK7LyfyF4QLzVExV1pEbMlX3FHAphLYhxeIj64MeIvro8GIeSPxthWS23ArvBWQuqV
         JTuKKp2WJT8IWH920ACN/DLCuUL1K9pJTmGgABCp14aKfOYuBmkOVKZouUzkVXzxryoC
         i52PlDm2sWDTVgUkqeBZxRs0xv2BG8Fg1J8T7lE0CVUu0w11F0+OPJx+OD+9CVySzibz
         L0eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828539; x=1797433339;
        h=content-type:to:subject:message-id:date:mime-version:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MYsFCjFGNWt6VnN2292JG+pnjqt6hS8aJwDcorVShBI=;
        b=LguWaDNhtVVXkGcDVsIs2RPQuK6osQusOEDCnhGvqeeqdU93uEov1CzpySIW8PMh5L
         6PN8tVBclAOCAHR8A2g695e37n9MlzF0l6PfLfJ7Rurcu31+AIQ7O5VmsiSQCdB5ueA/
         Di1j9kZE8zrcpspxOay2altIv0BDtYKamZ8xt3RYN38NrVTjYCqT2pfB2rKHbTdqqROQ
         xgwlSbQbPwToLkkcVkuV1o4Tz5+pZ3aQ5GLBH9gDS37iFGZVCvP5kpA6HzZOWf5YYznQ
         /9mm1zHXI9su2IkLJVAiCq8bZ9ywVsS/LuyWih3E0B1cUxHQAIcIDhhTpobXqAubfP+Q
         Sg+g==
X-Forwarded-Encrypted: i=1; AL+hErHD8kZmoh5nLV3v6BOYLyFQPTHAfedHLnxRTwLff2FuQBn/6BXUVNm9yKRs/8zFqgEao7k=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Nfi7T4piolY6N2QTiwnyHb5J8JCtQLNy3bAOeN+99MfjSwifq
	8lD58yrybjVaBI2JkPMoPoYC1TEx0F5DEGZIIjoSirJs/ciNbUjdzd/xp3OCIcB2wjo1C2gxpIw
	2F58N3Uw+B4I2FhAWxAP1rc385t4qot8FBX9S8INX
X-Gm-Gg: AZFdTZe4OSeNHPyWnbrIbJZA6jS/zYiMcEwq8WYGITUmsq3u5+jazG1AdPd/FACzOER
	CmjdeIkwUwG8i/MJ+E3pny0BDlagapx2HjoES+a2ko7cBPdhcXnp+s89GeHHSzWijgSeo8hCjTc
	j6cK2wijcB443sCuAjAynSKbbazpPeSPwHnHXpieIgXSv327wBCdZXl2yGIyQkPbeg/jC6jWB02
	e4sNezJWNqshe0DYN20WUrYRplYMYEXxAMWKj4DrHcCQPaw3+lkK3f02gn8/vQVcb94SZdEvEDe
	8xUU7/SiSnKb8c/7SluhDeirwvkU3tVNESwWhRyf8hsMe6BZLvX6kIJa/kUh+GEJ4ZN47FMQZ6e
	5XNvoejtmpuNAUPB6C0fopTD6I7qWSuwlF93w2zD3BxzN8o1wDXM9qRQ2FtQ9bZiPJ8sDU6dCe0
	vjkyYaag8OxY6j
X-Received: by 2002:a05:690e:a43:b0:679:c916:46eb with SMTP id
 956f58d0204a3-6802da59071mr1119692d50.20.1796828536367; Wed, 09 Dec 2026
 07:02:16 -0800 (PST)
Received: from 176938342045 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 9 Dec 2026 07:02:15 -0800
From: Ackerley Tng <ackerleytng@google.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 9 Dec 2026 07:02:15 -0800
X-Gm-Features: Aa3M54oRHapg-kl_Z5rkjLJjzJgMbsB3dPhGoI2u53ra6IkT--kLdQ5-afPa9rE
Message-ID: <CAEvNRgHb0iGkL+AYEfmdSc6BmUND0M0DTwUjNPxQFnu07SWZEg@mail.gmail.com>
Subject: [Invitation] bi-weekly guest_memfd upstream call on 2026-12-10 (2h earlier!)
To: linux-coco@lists.linux.dev, linux-mm@kvack.org, kvm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

Our next guest_memfd upstream call is scheduled for tomorrow, Thursday,
2026-12-10.

Please note that tomorrow's call will be *2 hours earlier* than the
usual slot:

 - 6:00 - 7:00 AM PST (Portland, GMT-08:00)
 - 3:00 - 4:00 PM CET (Munich, GMT+01:00)
 - 10:00 - 11:00 PM CST (China, GMT+08:00)

On our agenda:

 - Plan for TDX huge pages (Yan Zhao from Intel)

We'll be using the following Google Meet:
https://meet.google.com/wxp-wtju-jzw

The meeting notes can be found at [1], where we also link recordings and
collect current guest_memfd upstream proposals. If you want a Google
calendar invitation that also covers all future meetings, just write me
or David a mail.

To put something to discuss onto the agenda, reply to this mail or add
them to the "Topics/questions for next meeting(s)" section in the
meeting notes as a comment.

[1] https://docs.google.com/document/d/1M6766BzdY1Lhk7LiR5IqVR8B8mG3cr-cxTxOrAosPOk/edit?usp=sharing

Thanks,

Ackerley
