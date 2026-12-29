Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798502989;
	b=td+H0JDI5MLZnq6AEOMwjSGuI1xSamzT9JSJFvfcn+wDgDqh+AcWEvgnKNO42e89zfnx
	 FpHZFJ3qC0ULjtJeDm0bTtoGYfBew93frN9k/edUibO/5vwwILoWTOMbdMpie3GND4JGg
	 IE761ciYtPuGo8pQzgu96G3q6Tp3GlREc3kBnFBaNWsenbMelVKKUTeCTGevPzz3EQO/5
	 2BiV6dMW21ekLRb6fRchOWDznaVyZmeRSnpoipSy34GvgkvwEVml06rX5tdXgpMxtOzao
	 ETgW2y4qP9POHjQXczZZCZeiiM5PAXGYNqS56WRd9C83IBH1Adeajv1UgdmIf5VVnfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798502989;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=3tjhPMClKtR3hVBjDebLZ7/VdABbxcuoqv+yNJOh22I=;
	b=LTpinfLAKf+SJ8dc5jgk/TjHm1t9NthtRNXmY+NVF7ZjbudaDgWpP+bjmEUW/6jwaWkr
	 OMTfmhlcxRo9VnlFDpaWtuk9Kao9UV0mjMerBVwcHdJ8knME8OVzJodce/lDmgip8+Tlw
	 KPKUSjbj8u2i3V5EDK6Tu7MozHBWgFniXIefSZSzpXWUj+1DJs1F4AACjK0a1MsZagZVn
	 O8QMQP8kI8FEqmEOzbc0S4Op4+dE+p1yPkQrUTh87CafXu4Y2MhW16w+4QalLZsvnmtD+
	 UyYKKorYTJeNu0UYxrUIiLFclaukg4BYONDy4OzkfYb2MIpGxtYV2ngGWBU0Sqgu8Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hqmuCcOD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7FEC606A31F;
	Tue, 29 Dec 2026 00:09:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hqmuCcOD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F373D1F000DB;
	Tue, 29 Dec 2026 00:09:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798502989;
	bh=3tjhPMClKtR3hVBjDebLZ7/VdABbxcuoqv+yNJOh22I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hqmuCcODV2BVRdLHCNmzRyT573sEyo+GT9A2+1MtPFh4mxQGluL/5sxPQBYdByyZ5
	 4ueuUk9pfvM/sIplY0uHL3RxSgrogYFn3nNeuMO6FsODanqtRC2XgpRMBIsRkrArgd
	 ilpAoUVPdR7827fEDxFGUwqxP8wml3z+XTAcdihCrkWs8S2upvx14DSFvu4rtAoC/O
	 XpflRSdPT5Efk4pS3yZ82b3A0SwTmKgSmlDmdoGVwGTOJITvKHJKXfQsAs8H5ZiGjr
	 6p7pKjQkHjBCaixrxdPR5xsEmL/+vFIjYRtl5yew7u/D7mHG6bNOdKwlWqSzW568I9
	 Na5vTWi9CF2/w==
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfauth.ams.internal (Postfix) with ESMTP id 06092198003A;
	Mon, 28 Dec 2026 19:09:45 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Mon, 28 Dec 2026 19:09:47 -0500
X-ME-Sender: <xms:Sfoya85dDtC2xsoX0PPsoJf_jRInSEIdRImvYAKBsKCj95SkQKwnyQ>
    <xme:Sfoya7nrYKWUmObQVtvTybhAEvNGtlMu-9sZv8vXw5R9dn1I-TRXX0ofs642zn0lm
    xs0CANNb6JZ3_joAhXNmulVQSwNhAcfJiTkZSjZ6dV9h2NgjxNT8wo>
X-ME-Received: <xmr:Sfoya9N9C44k6K40GbesDTNHakFZmD_StdVKL3V0pjBadJGZpjOmaz7FsA>
X-ME-Proxy-Cause: dmFkZTEc8iGu3oso/OfKKyueY46deMdYU7luF/WoTRr3m4CW3xcpVt6AxGJ6wrYqweq2cq
    YWNXx0K+UUNEP3tC68hwnoUHLBemkDTMiw2cScsX4oqIaUFEFsUbJa0fkY3o1i9AxMoXZz
    qj2mVijlqPKZMBwPVXIJdaSdBapzzQUJO//CK2ZLxDVYrfluaBPkt2Ie/puEvb5qGaUN0d
    EDX1dziKHkOjreEB0JkNhSQvlBoRM3gYl1FnclPm88Q7FG8bKCB6gv87HHmefmpjxFErZi
    kelsk0oxsPL9FYYO0i/eU19atOl8T+XvRAHWHk82YZsitm/ze+1NwuPnOqBj52Vod0JoS6
    P2sTvl7pkVVRNJ3lZ2Tu45yz0iRtszmxAALMT0D/5oCfUuSHZwSSI+Tq6vYmF9wlwMOOcM
    ZFzc6D3PaOgIFsRJciVY+ZpPNoNsdv2IKeYS3Qr2oUZiL4pfpzuWzFWwo4ozXMpm9drhU6
    ZsTDCZT1X4POGrkaXlbuaAEGFfs74vHLBlm/ipngjkblyo/pihK9yEfK6D4GX6tAU4y/86
    HujvBA5dYOzBzab+HHbunKInjcBT94gxrordpe7Jnr7Oa1tu8ufDH0jO7QX6Q+vBaEBBZ8
    TWOoY+IAIKbo3LXJKAujMqvBZOSxBOjgx8RuLyxqHNebwlM5nXLWCunb83Mw
X-ME-Proxy: <xmx:Sfoya9rd30FJ5q7IYck_7UWq0Uslh-OSuo096oENtQbOb4ok0UE8NQ>
    <xmx:Sfoya2vo9n7ZC_3dWm-_sXuxZ8p2igY24PcwRedQzedV9ZhdBiKR2Q>
    <xmx:Sfoyax45X_qqbQ5_ZO1Zl6f79-KJRFQ4V1tPxL4cTEz99simCQnkbQ>
    <xmx:Sfoya_T5kp3K3oPV82YehDe80wzrtKAIkOZkNbyJsDIR7wWGJpdAaw>
    <xmx:Sfoya5myz6fb5qbGkKDH3tDsr6ndXRFSNZUb4vRJ1OUQWCVZGVdM_Cai>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 28 Dec 2026 19:09:44 -0500 (EST)
Date: Mon, 28 Dec 2026 16:09:44 -0800
From: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
To: Eva Kurchatova <eva.kurchatova@virtuozzo.com>
Cc: Rick Edgecombe <rick.p.edgecombe@intel.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, Shuah Khan <shuah@kernel.org>, linux-kernel@vger.kernel.org, 
	x86@kernel.org, linux-coco@lists.linux.dev, kvm@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH RESEND] selftests/tdx: skip when the TDX guest device is
 absent
Message-ID: <azL6OuAisqi_eqZq@shutemov.name>
References: <20261228105152.3799387-1-eva.kurchatova@virtuozzo.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261228105152.3799387-1-eva.kurchatova@virtuozzo.com>

On Mon, Dec 28, 2026 at 12:51:49PM +0200, Eva Kurchatova wrote:
> verify_report fails outside a TDX guest, where /dev/tdx_guest does not
> exist.
> 
> Skip only when the device node is missing, so that a real open()
> failure, EPERM or EBUSY, still fails the test instead of being
> reported as a skip.
> 
> Signed-off-by: Eva Kurchatova <eva.kurchatova@virtuozzo.com>

Acked-by: Kiryl Shutsemau (Meta) <kas@kernel.org>

-- 
  Kiryl Shutsemau / Kirill A. Shutemov
