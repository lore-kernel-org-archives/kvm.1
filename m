Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455356;
	b=T1WiiuFrR+8+AhzNIM15KFvf70T3U99mXD9vyHErSCUM9U1pBhF6W3wxuGcI78zNYfWM
	 TFXoX+R/Ez37cixqCVhCISDto2WUQRMLkKOfQWZt264rLKFz/FhRWyncKy6fb/q1SqRO/
	 m72NLNARJRkIw3Q4Bi+Qr3Pb1rgn8oRm1x6ECCg/V3Oo3+Evh5e7E2vm8qJw/kmJVjHou
	 CTYt+IWZq/wpl/JrnRtwD+1e4UTswX0VFpku4Lg6TnQhgQ2HlhFx1kwvt4p2v+YQyiPxI
	 0B4ttmQzUF0mZGqadpAyhHgWX1I5rVDdRESJr/RUzLRRJmlDtxS8sEOHd9UQu63fX2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455356;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fiCNima9iCoLamUDQ/bY/KpblKcOsYfyNKxoRcMOlos=;
	b=x/dHBlbm8YIUtmY8zapM0vxmvg5RII30McimFfR8bqdofkOtVQR29AfeW12SyEDSwBGv
	 PlGZdL2o65mEuY66TkJZeygC8ilSmY8hFPKuNrTK0gqg59bYrQBDFQRviyzMxh4Ne/55J
	 fPc2LZGi92gd988de3tjdYXGRvQwHF69hS/XR+DF+93M1vXBHj/2LgAlsCUWVCo88QQsQ
	 4pQrkRjeuCQ/sdo+P3vH+oOV9FWT1b/J37zpvwy4/i7cXxTIL7xiwtxTxR29U697nh782
	 NVPNmBW4RnnJm7X40NjARc3bq7Uh35lAxDQG1Y51yAV1EBGuIa/DKHaygvcN0ezRPBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HluQVrnO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CCDA606A31F
	for <kvm@vger.kernel.org>; Mon, 28 Dec 2026 10:55:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HluQVrnO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF9EE1F000DB;
	Mon, 28 Dec 2026 10:55:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798455355;
	bh=fiCNima9iCoLamUDQ/bY/KpblKcOsYfyNKxoRcMOlos=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HluQVrnOlhb2wpwgLa2Qd96j2lcB9mjvWDacDZN+7yZjH4PR1GyF98baxqXQq71hc
	 84AFkipgiuKwF8SyeiRgjrfbuVPYX3n0oZViTeHH+WIB6CumYutsvwFXBzyYI8+3Ac
	 mZTpIRuHHSn7haxcBMopDV7p7B9sEDrcDRFRJcJaQNwv5SdKFna6sS6dpZZwnLm6Cp
	 gp09xToI6QtaWduck3FBuviMsEP5E3OOgDtZQpr4PDusOMDQDvIlevzdFTmCmLj8w9
	 AP0f3yuy3jturCu+oIqQJa62CqyXDF7930AGnevVxcGKsPSfEh64/Fqk87C0nOqFw/
	 nLilSTKaluV6Q==
Message-ID: <sashiko-outbox-290250@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND] selftests/tdx: skip when the TDX guest device is
 absent
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eva Kurchatova" <eva.kurchatova@virtuozzo.com>
Cc: x86@kernel.org, kvm@vger.kernel.org
In-Reply-To: <20261228105152.3799387-1-eva.kurchatova@virtuozzo.com>
References: <20261228105152.3799387-1-eva.kurchatova@virtuozzo.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 10:55:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/tdx: missing Fixes trailer for commit 00e07cfbdf0b
--

commit ed698344f74d0f94cafd8ada97f9b369a43753bc
Author: Eva Kurchatova <eva.kurchatova@virtuozzo.com>

> selftests/tdx: skip when the TDX guest device is absent
>
> verify_report fails outside a TDX guest, where /dev/tdx_guest does not
> exist.
>
> Skip only when the device node is missing, so that a real open()
> failure, EPERM or EBUSY, still fails the test instead of being
> reported as a skip.
>
> Signed-off-by: Eva Kurchatova <eva.kurchatova@virtuozzo.com>

[Severity: Low]
This fixes a bug in verify_report() where a missing /dev/tdx_guest causes
a test failure instead of a skip.  Should this include:

  Fixes: 00e07cfbdf0b ("selftests/tdx: Test TDX attestation GetReport suppo=
rt")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228105152.3799=
387-1-eva.kurchatova@virtuozzo.com?part=3D1
