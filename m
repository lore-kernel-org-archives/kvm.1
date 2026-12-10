Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917719;
	b=CHUU/85lq9TBMZV/AEbneMPyveGC+HNZ9MYlhi/93gtFEQ1pYUto5LncTPw1AIpzQ7+u
	 tfA08sVV1lwDnWGVatTOM6oCEP5+nnEA5zdSfw7+zvKliG3/nkNGQmNn69QAeQtw2Dx7g
	 qR/JzkkRLMrivxc1PpvjWwa7fpdbFwweMHhNMF06ds3nVE2YhrVCjYjpvVwCTyvQMp1x4
	 hs8wFGKRCIKoso4Iyql78tcgVv7kL1ao12SOK0AJOjVjwbGMuZVkgqZtleSXPW4K73pwJ
	 6uDdWHY22t5b861PSxyjvOyrh7b9XDwKVz4l6hMZFg6ecqBlWcl3Io+BoQg1l/AjUXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917719;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=3107dBnlVqAhnqdM9PRfZQLfJugSG+G+U+s97dK4j7k=;
	b=Pkhsq4oJrU1Oyd41X5zJXGwZkvIyUCpEpESik1L1UQhkvfW3WlxrWeOlbnUZ00egb9F6
	 u2vZ1uPZiSnL7s1uaQJWNLVV2aOnn7IYHBr9IcbaZQ1eM54GHVxCpOeCteE2sjbCGsPhM
	 70kKgBPB6njwAiHAbZ7AqsA42C1UHypWv57+6/JIVAUtS15vY0ULc5hUeoLH2J//2UJfN
	 gg2TsOk2BXZl6qgZ3SdJTMWbIAJFFBNLbl6KIcJ4/RSS8k3Amp2rmGlp+qvmVRn99qPs9
	 CRVU41KfxTlzM59mNMTaCI6eW5K4Vo16sQ9seVGkulbxP5C2XHDdSdBKUdEM+6kANew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="KJYp2c/E";
	arc=none smtp.remote-ip=209.85.214.199
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54EDD606A32D
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 15:48:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54EDD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KJYp2c/E
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f03aa5ff3bso32591695ad.1
        for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 07:48:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796917719; x=1797522519; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3107dBnlVqAhnqdM9PRfZQLfJugSG+G+U+s97dK4j7k=;
        b=KJYp2c/ExMux4/oBigRrpugB3sDXOTeL6Z88X4WmbB9MR1QxVCO8hXXhyHxbAuSN/X
         cDCOeXpqGzI2Aj4cjFA2x7dR7wUnUwnADakfohMfWLQuts4VBrycM9/FxAR8gEhwdmmf
         zmzbXOPVhVshgGXJIbKHVfquja1jGAh9VXxNCXRed6U+GLlLJSQTowI6RRTh59orAKAy
         BTkUenLRQ2sLLQGiHRzxfi2adVukdFwtRfWkQjG5L+QmKApgLzgFpfpZU4jDTBmuIWtC
         axIWupiqQp7P5PKMRzfTYLjZ6wL7GztLcUTyRJwAv2RNEFmbcBmnW1EDY9SeSP3KpfuA
         wnfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796917719; x=1797522519;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3107dBnlVqAhnqdM9PRfZQLfJugSG+G+U+s97dK4j7k=;
        b=Y/+U2RePF1MqJOFqOvm5GnG7DLI3VP/gDJGrKhjK1LHjJCZzwWWHbFaFVWJw3Tg9c0
         fOkdYB65n74jGawwEYmRIC8cV8rGz1IQX1KXOKQxfsLyYMQkOeYN55KQrZ3OqVTMHlTW
         D4l4Gzns6uuJeeeYc1MQKncNBmwAdsDz3vjsQj3ENyvZ43D6WhLVNde0bY7pywItHz3Z
         SiFYSUhrxN5X5bs37yQn/zF3QB81KunrSctxJ/SAVceRaSqfEtof91wIkujhlpsfF/J8
         Hb/NUcpzs2adnfpyhzJpWjVTPTgjR9KgNu2MBeKeq75czZfZkEdhTv4J4d9yu+dfitCz
         BlPg==
X-Forwarded-Encrypted: i=1; AL+hErEk5XdRN0WGpQypYisZtjFoItzwo5gpoUMOn93z2fu6QOTbJS9xYwGd0xnqlWtxbgYiCwc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxKlxeb6RnMG5kesdYKebVHJc0rMShzGZz3jGvjNzmtAR9FZW+
	gRTe0V6fBH1PEJdo2aph2wJXIRhTjV6C/lTac02YJEoHRFXVXDsR67fnq9x9N7b5Rg5uNYfvyg3
	jJo18Bw==
X-Received: from pjbsd3.prod.google.com ([2002:a17:90b:5143:b0:3ab:1bc3:c7e6])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90a:e7cc:b0:3aa:6b5d:a00a
 with SMTP id 98e67ed59e1d1-3b86f5512f3mr7134095a91.53.1796917718363; Thu, 10
 Dec 2026 07:48:38 -0800 (PST)
Date: Thu, 10 Dec 2026 07:48:37 -0800
In-Reply-To: <CAGKCzNBfrtn_qZmXLxAErW0C2nCsMWMfwAePDGHrmwMVnKrEMw@mail.gmail.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <CAGKCzNAPwjOex+WC-n8eZmZwyHCo59ZMH69qY9HyJPGBJh_GCg@mail.gmail.com>
 <sashiko-outbox-258092@kernel.org> <CAGKCzNBfrtn_qZmXLxAErW0C2nCsMWMfwAePDGHrmwMVnKrEMw@mail.gmail.com>
Message-ID: <axrJ1cqPON3l743y@seanjc-mac.roam.internal>
Subject: Re: [PATCH] x86/kvmclock: Preserve the scheduler clock across hibernation
From: Sean Christopherson <seanjc@google.com>
To: Brian Cosgrove <cosgroveb@gmail.com>
Cc: sashiko-reviews@lists.linux.dev, kvm@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 09, 2026, Brian Cosgrove wrote:
> Hm yeah. The resume debug message can read the new clock with the old
> offset. I=E2=80=99ll move it after the offset update in a v2 of this patc=
h and give
> folks a few days to review v1.

Before you send v2, can you give my big series to clean up guest-side timek=
eeping
a go?  IIRC, it handles this bug, among many others.

https://lore.kernel.org/all/20260806233609.212337-1-seanjc@google.com
