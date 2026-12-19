Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797691783;
	b=s7bJLfyinbn5yirZOPOckZHWb4hRBg1QO17ywLGG4ViRd0Xgfb7PuC5izeXoZ4L9qqcB
	 hoMLeR5iG+uUvEOtOnq47VFZnIN0zFMpyhKVzglW/VmA+5dR++pokzXJgH72bt7bSSfaR
	 Nhwl6Sg8r/SADAMh22UbfyFofknDcm+T9LEah/KYSdR1jSmtd5bHEYuLzxlKN8Vp/XZvy
	 aGfBKhHbldxmYhwNnVs1dv+HgQ3rKp0NCihYtwfKWxRJbR5HNPpdLnbNuH8dqMkWZvJq9
	 abSLZNXUF9gXEDdu4im1Kc8r+626LKPezgk2sn9tD7YdVoAQJHbvoeLi8UXwICW61Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797691783;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=fpUrTTZU2F8VoKX1jhKV2Hp3eI7I3kU0vgXY7NkWQ3A=;
	b=DrjnDWXD9vSqzZw7M5XwNF/x8R1SYEwOkyUmCW3aIlYR2ZXwhsrkX1xVgJXUkcXlW7I5
	 XS988PoEbYyF1sGzpfZl8qpA33Ci66gv/PXlQ8KlFt9vTfUxOlfCyGJLkf5VqI4vs1ItB
	 qvbmnZlHoBozLMyqrCsvhXz9NDf3srDN53VmBw/kArP6u00n0/VUeLz+SZt6oUFk4DlLa
	 I3BwEuPhtmZnwOb87d7ZDU8keXQGRlaRMBtciSoRPz9QOX8WKhICZ+aik3XZDtvEc3zi4
	 T34MtEpZDlSrMljvi6P69Y6e9HXVX1tiprpwfSc/ATTo7/10z4e2e/zucTCPl2OjU2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=bWLTlxzS;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06A38606A333
	for <kvm@vger.kernel.org>; Sat, 19 Dec 2026 14:49:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06A38606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=bWLTlxzS
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso187161f8f.1
        for <kvm@vger.kernel.org>; Sat, 19 Dec 2026 06:49:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797691780; x=1798296580; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fpUrTTZU2F8VoKX1jhKV2Hp3eI7I3kU0vgXY7NkWQ3A=;
        b=bWLTlxzS47mM2NjZpqP+HQ+B5zqtIedB/De5T4RGT3v75odQ6dt1oE17J3NTXOWG2T
         a2/Y69A0ljVuIvRDhi7u1Wz0DwW54l52JxR2zxOsvq3DmD4RMXNe7JIxPoKqV6H4YGBZ
         BYp/nX43iWgrbWEq77EkdZ38TkBUP2Dxszc3e83oRXHBA0rWPFYD2fM0ds0tmcIENKGE
         zTBJ5MWRnzGQcq1I2TnMMfyDDmlRpCgrWSpt7gEYbH7BlNmEawrbutnUncCEM2nsbMvh
         N+CI8hT5tjRFBGDLcTASOnj3Go9xNPbcRvpL1wFhaOw6TZmh+bOKIWjAtYXyhpZAyz3b
         S7hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797691780; x=1798296580;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fpUrTTZU2F8VoKX1jhKV2Hp3eI7I3kU0vgXY7NkWQ3A=;
        b=vpWOZS5AVvEp8P63vbhvWuU6rb2cx1jgGHE3Dh5vRlAC6f9fLKztAx87Z0irvr6+0y
         c7oPJQPLkOtDF9C68rKX7gX9EcWEmm7pwnKyRqdK9VphFRlyoi/S4eFoZlW7r0viaeWI
         NiwkjR4mkFBDgY9SmP7xDg0l2npsXg8FwNwn97TE0vfzHgnEb0jrC8BaVL+KvZAR/laO
         n9NH77ty8SMXNh0X7jvA1R4f4gMDIvb0RnsS9Q9IeZGnAuWMyRcGPTLhLZgNFzeEMByi
         0gWH3P/7/7GH+sAxnc3WlG7Ke6qzmp0BWTJBVMMP+D/YMb09MTHqLKvVkZiKq0LG1nJK
         9tXQ==
X-Forwarded-Encrypted: i=1; AL+hErE9N4qvJnmdud+sjm73KxyuQYDN44q+oX8J8Lvdp0SK6XwpSxe1HX10Hc4dAfmgQzHIQzc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEFYBccDK93zwEbLjf+bSvSOx4C71VNWweqojHvsfqWquv8ZjaD
	PaGWCHAADbYxQuZGT3aMunPJ1sq4IHl9Hx8TnCZevoWL9NZxnkHbPukEMEGqYupH3nQ=
X-Gm-Gg: AZFdTZf2k7nkgQWNRHdoLh/YiLIvp2Kzl5txkU8GGA3U9hr/rxb7XzgIp5h9ApneSGG
	LCqLcBhmhskTErUIMdDCUwiuSq5jYa5SC7raxDwZuJL0BvPYf1Z6DTCGlNbPlMqS3/o7uAePlVD
	SXF+o5BNK7o6Ql5fS6wBwtylJie8EksE1oB7WuaPszW31SuzakhpIOoneK4450PVF23pIJg7Fhy
	ClVkqED/BGYMfAzeaWWzPnoQoKqXGgxGj3qAjNb1eh3rufwLfrXZRKlYFTKyfy1wWuOs8Of/8ot
	r0j4GKcXF24xy5OZU+Gett8I1LeP8VuNjKW0TidKbGWkyFQyuN+lDMPwrALTdBWsAE7wfum25sC
	h+nSvtdIekEPIRUbV65tBY2Km78xegOgW8TK/iy9lbN7zBUgVgQxWsQvOpywzgiGHmHrE99fnOu
	p20iXvf61oM24sisQ7stxrmSz1wArNb3vYfk2xAantC9aQMcuIUkQrlPalCaP0LjfK1YWR0sQfN
	aoab2zm8eGrKAuXwMN47wpj1/uNhkokpeQEINhUes/GRiyu6HV9TVKjVgnaR5txwXrB1fOomtki
	ZrKPpj7LlatNmYCEoonVrDeh6lg53Ymt5Pt8NulbPUKi9AaxeuCObLsK
X-Received: by 2002:adf:e18d:0:b0:48e:6812:5ef1 with SMTP id ffacd0b85a97d-4eee38b9342mr3542681f8f.25.1797691780008;
        Sat, 19 Dec 2026 06:49:40 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e03e7sm4240957f8f.33.2026.12.19.06.49.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 06:49:39 -0800 (PST)
Date: Sat, 19 Dec 2026 15:49:36 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Anup Patel <anup@brainfault.org>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>
Cc: Atish Patra <atish.patra@linux.dev>, Alexandre Ghiti <alex@ghiti.fr>, 
	kvm@vger.kernel.org, kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org, 
	regressions@lists.linux.dev, linux-next@vger.kernel.org
Subject: [REGRESSION, next] build failure in commit 664c6a508d93
Message-ID: <ayaW_d8BYlI9X970@monoceros>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="kyhjju4lpvdomayh"
Content-Disposition: inline


--kyhjju4lpvdomayh
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: [REGRESSION, next] build failure in commit 664c6a508d93
MIME-Version: 1.0

Hello,

starting with commit next-20261218~57^2~1 =3D 664c6a508d93 ("RISC-V: KVM:
Introduce gstage TLB flush and yield callbacks") (which is also in
next-20261217) a build failure is introduced for an ARCH=3Driscv allmodconf=
ig build:

  CC [M]  arch/riscv/kvm/mmu.o
arch/riscv/kvm/mmu.c: In function =E2=80=98kvm_arch_flush_shadow_memslot=E2=
=80=99:
arch/riscv/kvm/mmu.c:210:14: error: unused variable =E2=80=98flush=E2=80=99=
 [-Werror=3Dunused-variable]
  210 |         bool flush;
      |              ^~~~~

#regzbot introduced: 664c6a508d930cafd9d3c7d7d63d693eed30a180

The commit originates from

	https://github.com/kvm-riscv/linux.git riscv_kvm_next

and as of now is still in that branch.

The fix is to just remove that line.

I didn't find the mail thread where this commit originates, so this
report is sent in a new thread.

Best regards
Uwe

--kyhjju4lpvdomayh
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsmmX0ACgkQj4D7WH0S
/k4V/gf/Xzkqa88GNyEmWlv98UUsg5tdvM/fftFW1mLsv0sr4zI7PevWd5RfDkye
iJspcHqfHtr6aqn+bAbHqxHO8iW35kzQsscRSiefjEgFpYMyS9tVvsAo7E/pIaE2
SibxvCd4hszOd4cfCOB/C2JL72GCTXHe+64KvyHFrpbF0Y5MM4mHoZ7GXQxO1Ae+
5s2ofOR59M7fDCw9MbpoeJS0b+oE7H0eVxndsWHvxtXvduQ8pIHEvm5v7A6ipWQR
U9d2034nUL9ZHz7LkJvtejheX+dD7Ke+ip5na+5DyaNNEG4ghXZauOriG/HUp4XB
UYdE5CKd3fgJ9P5mJfXObq8ukDamIA==
=XmFC
-----END PGP SIGNATURE-----

--kyhjju4lpvdomayh--
