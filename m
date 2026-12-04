Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796344895;
	b=YKjs9H1Bxrbhe3TwfZ8spiZeJ2ICgmDqA9Qr3cyJh2jj1tyUCGmTgJZPSilKZQADgdmq
	 184lVqBlSyArMm07XhEFHhKcbze014A8ecT6UpHpgOm6/9NS9YsHKVCde2tnCdi8u1nmI
	 Ug3UBwwkNjRfzisjEk4zF5ByHddwYG43Zx/v3Q75HuMDBDLVLI9Uyohv+rXs8CH2ItrBL
	 rmnhCiMpL4TQmHzPK3f0bEsXVPehpeqzpbb9lra8G75GDQtVO9OJqxHwjDKACJhHDvEPI
	 /qYnlzRArufHB06LdRg8yWJxJEjBZaFIBmCnrdwTtfRwaQurL8vKhRPyEjG4qigzbEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796344895;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=P5xtA63+kpAgroV8Vi7I2z6zulIx5sN2pG1DItunsVk=;
	b=5OWMkt62KcqMN1T67mT3Mj3fibOQsuyNWOU67SWKrxlybU0IEqJsR1VqupSDNIVAwGd5
	 6AU1LMPm6QaPtyXFKqVqTnPre8GhYJ4ITkZB7BbEPYZHbyDJHLEM11iHUG44o4aorNjH1
	 LN630PTCG18SFIT3KcFHi7EWgVYjyvkIXAhQZTzMoEtY+QDNryGnDIPnNLZS2jLc8EBgM
	 WoUjrhFxf0usfdU252Nqrh45IJDENCtKwyPLs+0qVo6ETaehtOnUZqVbwBZ5p5ZhXrU6x
	 qwcYHMAmPZe8tqp3cL6qMSDI87vX+O9H5VAWBWtVFaITtQCxAewP7tW9OTbcwCG7MNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=reusswig.codes;
	spf=pass smtp.mailfrom=reusswig.codes;
	dkim=pass header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=lCS8HfPn;
	arc=none smtp.remote-ip=109.224.244.108
Received: from mail-244108.protonmail.ch (mail-244108.protonmail.ch [109.224.244.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E7E0606A32C
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 00:41:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E7E0606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=lCS8HfPn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=reusswig.codes;
	s=protonmail3; t=1796344892; x=1796604092;
	bh=P5xtA63+kpAgroV8Vi7I2z6zulIx5sN2pG1DItunsVk=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=lCS8HfPnIIJne1xXahD1YsrSPTXFkF7fub9L6apeyT+VN52Pwi09NiCyQl6J9t6U+
	 ok8wOIQuvuJrJMF89HmindEg5u4j79pVdApiksuwyk7mOgyf+hDdMLjGn8Hvvn9mad
	 TPfAFWrcM3mm4M0mUqYUyt5FzAr12Uie2PLxZzEPqZuktNB8NM50vrKlEOl4JnEFSu
	 2EgwLfQGGxK8NiINgNmDqkK1Nn8ZfxjKD3WNHKUCeZndSztChYmr72rDsbc/g86oKZ
	 UiUESt0uzuzMSK27rX/l04eLAEV+Xk3tjdUk5lfuHMI51lSIvHoJ/WelgN/lt4/Gqy
	 E9O+ivHKgwKJg==
X-Pm-Submission-Id: 4jgXk301yPz1DDL5
From: =?UTF-8?q?Dennis=20Reu=C3=9Fwig?= <dennis@reusswig.codes>
To: sashiko-bot@kernel.org
Cc: kvm@vger.kernel.org,
	=?UTF-8?q?Dennis=20Reu=C3=9Fwig?= <dennis@reusswig.codes>
Subject: Re: [PATCH 10/10] KVM: selftests: Check VMX capabilities for CET in L2 with MBEC
Date: Fri,  4 Dec 2026 01:41:28 +0100
Message-ID: <20261204004128.27906-1-dennis@reusswig.codes>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-248806@kernel.org>
References: <20261204-nested-sss-v1-0-57de06f58b2b@reusswig.codes> <20261204-nested-sss-v1-10-57de06f58b2b@reusswig.codes> <sashiko-outbox-248806@kernel.org>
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
Content-Transfer-Encoding: 8bit

> [Severity: Low]
> Could this check be added to an existing test such as vmx_msrs_test.c or
> vmx_nested_sss_test.c instead of adding a new standalone binary?

Kept separate, because vmx_msrs_test checks the MSR ABI.

> [Severity: Medium]
> Can this assertion fail on hosts or nested L1 environments where hardware
> or the L0 hypervisor does not expose VMX_EPT_SSS_BIT?

Good catch, real bug, fixed in v2.
