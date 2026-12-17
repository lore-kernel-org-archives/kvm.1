Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797545102;
	b=5LBgIQ6GLDX/zMdk5lQaUGi3wYVRa1bDaPmwNP1e52Gfal2LYhYzHAVvjDAJvRTKqQ7S
	 zyPTQIfnatKTKg0Uknm7a3n6UxylurVKE9aFRAy83rZzza4UKOQjVSRM5Qc/cBU7rW8Q7
	 E+67f+PTcKGRL7mrHS3HOpuZxisY6Ojg0TSt2wHl3nbL2hKARlBekR/q4sIGfdwllbZoh
	 FPbEOS2F9j53NuR1vzSxEDXfQKsnTdofx0mL06IVnqbKN9IgElZlhjF6BgPxtAWSe2vw3
	 /+dnicIHVO6YYrLSbxHbqPDsNe63K4ciu47CsVq/4bFsCcF4q0s/kRprGzA923+5m1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797545102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=puS/+yXvDREdIdWQbGyCqs3qwIE9xovpswT/98D5Sm4=;
	b=G4xe82ZE4gqfePJ6SvNHfb69CZtnd1x+cKuEuZLzdErOWPjD2leyskDvEBNfYADVFSW1
	 iCfVk+PC3TtAxL8exrkYxGWxOImPRnEmJqyGDhrXLkj+mNYUtDx3f4RMBg4QSPKCFIHK+
	 3jrvt1r1fB2MbRx39k81qagi8XLj6b17Dd89fAdTKg+2DELLoQkskRtJewc0P1gqdTgug
	 YDC2aDmlNouL7aJtaLn9oxA17NXnWRrne0mRdqjLN2b0C6lQEhvgKTZCHBQ2TmZfTGYm6
	 gK8AnumF6CoaC0T4W6ajQtP3uuyotqEnfrr91PriJb/Qs86UR4LqQPcAZPgzV+9jHEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Z/z+btr6";
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06FF4606A32E
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 22:05:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06FF4606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z/z+btr6
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce23d98e37cso570605a12.0
        for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 14:05:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797545101; x=1798149901; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=puS/+yXvDREdIdWQbGyCqs3qwIE9xovpswT/98D5Sm4=;
        b=Z/z+btr62D60nC42d6Pd90hXDHXhNIbBPn4HOnbItUrrnYC3aSokue3v6rCAdp4Jmc
         olG3GjGXkKepgKsbmcfqsIyyKkdz/VgIYdvrF8D1EKhSrCNml3I/hjkgh4EsmSY5LB1g
         NF7oSRq17b99ddKjVNo/QGpudAPVV9CIITdBpAPMCbid9nKMpKCu64E24gwVC7yIkBGY
         Cv07HrvN30rzoBZuecCxHxknU/KefwP+Yqnn/JSJToz4k0KkZoIBTywPANCGAAAjIDbt
         /ikZDfx1DWBpcgEh5YKV57FS1qUVe0jycE0KQHFaMXYgDO/aH8ey/OA7HfBVFzH5BON0
         PGbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797545101; x=1798149901;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=puS/+yXvDREdIdWQbGyCqs3qwIE9xovpswT/98D5Sm4=;
        b=VjQYM4OhGzsdupC7xoSw0fFvi8U1udvcpW5a6iss+DT21J6Zg1XPc8w1YrUFwu8bVP
         tintayN8jwfHt0R5t0A2gWGsX2X36PPvmT0YVANjy22D5ciTumts+o27mCllJtaCYcvO
         kNS1X+K5ZaoMCeeRV7FYM/RelkF/BWvC+Np8mfPHv3Xy4a5hxYoUTIZo4Kf1SNFObIHy
         VdrOGAa+z6zH32WLbsb8Y2FoUt5ChXbCA1jIometf0z1+30S/LZ2iRKaJEqY3L/9yXM+
         +Y4uEglz7404hIPJnFb7iQp96C9uiu4cSItQDO2e12VhOuMEgTPCmum1P1J41RJRPV04
         fKyQ==
X-Forwarded-Encrypted: i=1; AL+hErHN0b/Wo7cD7EYUswRVfqP9Y8e4btpazVDwGSq9jc1XPcaPEsi0oXnYd3S2wjO0+bSLJgQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBMnTsgrdyLa4rZnuyj0TW9DzyI0C5KAvmD+KbmZpnen0rQTVa
	tM9Q9RRnlgoVLtB8bVVSbFoOAbc2f+TZtVIYVoH0CRgv1FwlAnBQa0Xl7O3156Frdg==
X-Gm-Gg: AZFdTZeklWLMn2J2WBARdmWTqMjcJcSHN4OTgsSLf6pqkipwyUtx4UiaLN6nnd0HAns
	7CMddLUw2H4GZTLpRO+dSaDnk8GgLHWtSrXhhY0TfqFPKb3SuCIV9O283TDRxJy7RWdATQ7o3A+
	k77EojdSXEqlPsxVXEYzXV7rFh7w0a1d4sU51DTQDTu/Fa5ClMz1qDgv5FvfEKPrpn09oa3+oJB
	AMPcB97aVpfVAa32HQg/ek6/4kFk9uTllofh6oX9fX9S5+roOdU2qy/j6jbC7QJxtJxCrP7yPsl
	dp9t23hBSvWorpbMKdSAGwX8p4nxAmtBF466YktL+XQSE37n+619on2VJMMpl3JSAcZtcAW8YgO
	2NjOjy6sJ5oq32eT6+WuLXSWXbmRrQJzKP1JcfQ9dcpOZnUdxdnotREAKpWcwop76FprEuMr44L
	c8ndXli384TRsw8L2QCw6C/u/EkAWK4HT47NgsyXdHb+tewCZVAEDldLPP6LDhWWiYwo2iMozAU
	K/IkmAqmvjiYSCVJdvO52vUdMxs1n9F7N0lXvQBftENM8IktYbvSXcM7tGkUIv4VNMZGisK14SA
	HTKrwXA5eLfvAftGwf6PQDub4sOZ4DmrV3D8L28tHgGNQaXLs0JoqbWW0tZAW6niJVgfhkN2JXR
	wJ09IcaB+lFCcv/J7O72Ihq3UzQ6hi8AtSIMO
X-Received: by 2002:a05:6a21:8b0b:b0:3e2:5d77:4bf3 with SMTP id adf61e73a8af0-429e301af8dmr3451732637.0.1797545100796;
        Thu, 17 Dec 2026 14:05:00 -0800 (PST)
Received: from localhost (192.150.203.35.bc.googleusercontent.com. [35.203.150.192])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce403c9413csm692360a12.8.2026.12.17.14.04.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 14:05:00 -0800 (PST)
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
Date: Thu, 17 Dec 2026 14:04:59 -0800
Message-Id: <DNNCK2PV921P.2YTQQAOX6VEWX@google.com>
Cc: <linux-kernel@vger.kernel.org>, <kvm@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>, <linux-doc@vger.kernel.org>
Subject: Re: [PATCH 0/2] vfio: selftests: Add kernel config fragments
From: "David Matlack" <dmatlack@google.com>
To: "Vipin Sharma" <vipinsh@google.com>, "David Matlack"
 <dmatlack@google.com>, "Alex Williamson" <alex@shazbot.org>, "Shuah Khan"
 <shuah@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>
X-Mailer: aerc 0.21.0
References: <20261214-vfio-selftests-config-v1-0-bab31945668e@google.com>
In-Reply-To: <20261214-vfio-selftests-config-v1-0-bab31945668e@google.com>

On Mon Dec 14, 2026 at 11:06 AM PST, Vipin Sharma wrote:
> Add kselftest kernel config fragments for VFIO selftests and document
> how to merge them into a kernel .config. Having these fragments in place
> also gives upcoming VFIO selftests with extra Kconfig requirements --
> such as the BAR write-fault test [1] (CONFIG_MEM_SOFT_DIRTY,
> CONFIG_TRANSPARENT_HUGEPAGE) -- a place to declare them so they do not
> silently skip.

> Vipin Sharma (2):
>       vfio: selftests: Add kernel config fragments
>       vfio: selftests: Document kernel configuration fragments

Thanks!

Reviewed-by: David Matlack <dmatlack@google.com>

Some more things we could do to make VFIO selftests easier to run would
be to handle the vfio-pci module parameters, e.g.:

 - Make vfio_pci.disable_denylist writable from userspace.
 - Have setup.sh enable vfio_pci.disable_denylist and
   vfio_pci.enable_sriov automatically, and cleanup.sh restore them back
   to their original values.
