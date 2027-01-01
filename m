Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798843670;
	b=ZjtyUBd0fHN688o+PZ0nylyzZ7AQNqO2NKozE66/q5NShqMqUQIvkQ7tKf74H4ASMiaN
	 jIKIp2klbkI84npUndFDEsh28nMbC5K9dCbRVFeTOS4X/P2JQL1SEadKSNiUCkoTJvZqO
	 IS8FUAzlkxaL8+CCOwUe/1Fz6bhWto9q36X1ODfaAdH+VFUHH4tvbCrrDACe58G9q2E3w
	 w7tT8AZOhmhDC9AK7I7MVUzr48R1cOD5OKsgaXQycfx0gNQblu82Nr6iu6s+EixvCTsjV
	 jASIZ9+RkdCKY5aG8aCFmiWgsZ37VB19p3CKpWEEUXEjeEK9Uw7tOMDounMe+DeCU1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798843670;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=U8s3/rjN2QpI95XDxinuzdAtE9DnSToIIu5BUYL2o3k=;
	b=Stk553voeW2NlFBkTWU57lO2kRcpT2iHBjzKoSBGUOQk1AEMBHsm+okqvosCNDIlrmcl
	 QUxt3lzXhC3rdeRVTCeqh4HGzxxzk0Wu/DAlZaT1qm5u+Yo57aZfDsuuJlKgQ1ZfjvneA
	 PNG7gK3OV664ehoAOCDURYoFvn2/+qNoeFB4rN6gW621hezgcarhfzldPQyKGz4ittimH
	 CkUMeFdLh5sFqyQm8lCwJ4s+kOl8MtUuRNavaRCEbH1krmykyn/Kiucl7PXL9enb7weL0
	 jIvBGs55zD1ag0ASnYrGtUuU7XWE21rqODHLjDadaia7rqJMH4yT96jGw3295LUGFrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zamaudio.com;
	spf=pass smtp.mailfrom=zamaudio.com;
	dkim=pass header.d=zamaudio.com header.i=@zamaudio.com header.a=rsa-sha256 header.s=protonmail header.b=FPrQ32+X;
	arc=none smtp.remote-ip=185.70.43.18
Received: from mail-4318.protonmail.ch (mail-4318.protonmail.ch [185.70.43.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BBA1606A31F
	for <kvm@vger.kernel.org>; Fri,  1 Jan 2027 22:47:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BBA1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=zamaudio.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zamaudio.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zamaudio.com header.i=@zamaudio.com header.a=rsa-sha256 header.s=protonmail header.b=FPrQ32+X
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=zamaudio.com;
	s=protonmail; t=1798843668; x=1799102868;
	bh=U8s3/rjN2QpI95XDxinuzdAtE9DnSToIIu5BUYL2o3k=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=FPrQ32+XoYXQoXA6qnzeKNrguVEBekpSuxh5FV9yX4I4CB+/pSmKw5W9EnUACtOZy
	 e40g8AWbycMgfli4wv7PBq5V9sh8L9tJNQfhkn8M2tab3Vf46t3E76b6WdaiTLTzzQ
	 GF88s/DcABgNxsluuI9srEkSeaBC92SLVvPe0CwKb+zvlcYdbpfZ4bnDqbj0CF4LdQ
	 6PFFmj5nIOWi12+sgaB2bihxIqI51pE0imoh7u1fAY4OEf5vZvqRJELCFJHZT6ZNKb
	 zSG2hGrj6rQ3zO+HZNDmCSBIsLBVHlCRT8NnR3fHsa+VO2X11EVM5kKHu+YpFIhGQm
	 uHNbqKTAYn41A==
Date: Fri, 01 Jan 2027 22:47:42 +0000
To: damien@zamaudio.com
From: Damien Zammit <damien@zamaudio.com>
Cc: kvm@vger.kernel.org, pbonzini@redhat.com, seanjc@google.com
Subject: RE: [PATCH v2] x86/kvm/i8254: Fix kvm pit one-shot mode
Message-ID: <20270101224710.284482-1-damien@zamaudio.com>
In-Reply-To: <20270101215357.283295-1-damien@zamaudio.com>
References: <20261229073325.230206-1-damien@zamaudio.com> <20270101215357.283295-1-damien@zamaudio.com>
Feedback-ID: 43209410:user:proton
X-Pm-Message-ID: b8dadc6cb0b22826e3e52ef004101f2b3a1aae90
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi,

Clearly, my naive attempts at fixing one-shot PIT have exposed
serious malfunction in current state:

Original patch fixes the wrong polarity of one-shot PIT output.

Second patch (v2) attempted to fix the countdown not waiting
for gate trigger.  There seems to be no way currently to track
if gate rising edge has been triggered for a one-shot timer.
Also, this exposed a similar problem with mode 5.

Can someone with more experience in kvm please suggest a proper fix
that will work across PIT restore and reads?

Thanks,
Damien

