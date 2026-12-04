Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796344891;
	b=FJlZWAdlD12L3mJ6bpuDEnCBotVRzMO2FVGLDz51FHSpAWljehaLLoj9jaf3WYX0wCmy
	 Qrr1S+pqyovmGwZ0puyyYobtFMvEm6D2N0fLZGRNdBMEQtwn4XaMyN2C9W4OFqZaxgzlB
	 B2ZmwZnYqKKWbd+v95xbclCzOX8tOdAqsqNniM5/wsPOe1xUhil+sJeyPS414vXdjiSsf
	 oa6NYsqyqI5E5SpehEb4EZhdE+/Bcc7M563i1OOfDOUDhh4OX/8fpmV63ueWtrz0pO9v0
	 g4PRM6l6/3jvOrsf8+wQCnJwM0zz5nwQB5kmFrWnc5PrCUt6TKkM99zulPC8BtPgzSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796344891;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=AaFhMYrP3/C5/d0qiEKpq1rJHg7DWCbbMqUQtqZOcfI=;
	b=QXCmSZFTLbdQe904DpBp9BZ7Luex0R7CaiDJOmFA9sRXwl90syPr+CU5kBM4MHYg9SQ0
	 M+TMpNGj4ACAijiQPjYgU9IDwPLtTADnn6Odrx8zFiqElmBp+x3GEHBtRn19waeCAisJk
	 qdEsYB4temb9wWSn5d2GLPDVT4tzoRQBBsMKvbiCcP7gRFZts7FZ6QWmj6FqbqgDObYuc
	 lTCkU+2XN7q38d5sl1v7RFwIDjLO1qrzSSsxSVjt+ipMJs0mdqrumlMReiPuY1995i7z7
	 vIKS/obPnFHsJuKlrJl7kI2ZKYWAYvbfuRCjNVja9j0Lqw/DtKUcZ8eLP6AKC2N7W/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=reusswig.codes;
	spf=pass smtp.mailfrom=reusswig.codes;
	dkim=pass header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=pvR4h9eI;
	arc=none smtp.remote-ip=109.224.244.106
Received: from mail-244106.protonmail.ch (mail-244106.protonmail.ch [109.224.244.106])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9A37606A322
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 00:41:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9A37606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=pvR4h9eI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=reusswig.codes;
	s=protonmail3; t=1796344888; x=1796604088;
	bh=AaFhMYrP3/C5/d0qiEKpq1rJHg7DWCbbMqUQtqZOcfI=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=pvR4h9eI4vk67ZOBuYRXrQ8hgNF6xwKGW0efzS6IUJL2sTJxAeJVEAXGJJHIR40Yf
	 btQx8DW25SSG84dx3+MqzdgzdzrY8s4lDlipHkMtRC2pS2ADrQ8TVCXPLB/5+e73DP
	 6wx44h4d43v02iNaGCMyPGyfO0zJF3U2JPqCgdthxeOSs97Nv9V8Ih7fRdXQ66j0Vw
	 k4/USrqBMf+rDiNtfhUqcuVyeZcHl6JSn5YQjaCgv2JBtJ+cdPgpZtI/gMxxK2//ua
	 v7khjFJOmvt8VKmD8dlw5Fw6q4mW6tpKmkAR+KlwVWsuMR+QxjZWlpjx0iL2eg4kcn
	 dhtVaLlQ1Wg0Q==
X-Pm-Submission-Id: 4jgXjz3Cmwz2ScdQ
From: =?UTF-8?q?Dennis=20Reu=C3=9Fwig?= <dennis@reusswig.codes>
To: sashiko-bot@kernel.org
Cc: kvm@vger.kernel.org,
	=?UTF-8?q?Dennis=20Reu=C3=9Fwig?= <dennis@reusswig.codes>
Subject: Re: [PATCH 06/10] KVM: nVMX: Advertise supervisor shadow-stack control for nested EPT
Date: Fri,  4 Dec 2026 01:41:25 +0100
Message-ID: <20261204004125.27891-1-dennis@reusswig.codes>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-248809@kernel.org>
References: <20261204-nested-sss-v1-0-57de06f58b2b@reusswig.codes> <20261204-nested-sss-v1-6-57de06f58b2b@reusswig.codes> <sashiko-outbox-248809@kernel.org>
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

> [Severity: High]
> Can allowing VMX_EPTP_SSS_BIT trigger an infinite EPT violation livelock
> on supervisor shadow-stack read faults?

Good catch, real bug, fixed in v2.

> [Severity: Medium]
> Now that VMX_EPT_SSS_BIT is exposed, can dirty logging race with guest
> page-table shadowing and skip a required remote TLB flush on SSS-only
> SPTEs?

Good catch, real bug, fixed in v2.

Setting shadow_mmu_writable_mask on these SPTEs would not work,
though: fast_page_fault() makes an MMU-writable SPTE writable on a
write fault without taking mmu_lock, while bit 60 must not allow
ordinary writes.  v2 adds a separate software bit (MMU-SSS, bit 59)
that is set with bit 60 and that write-protection for shadow paging
checks and clears, with a flush.

> [Severity: High]
> Does advertising VMX_EPT_SSS_BIT alongside 2MB and 1GB nested EPT huge
> pages allow L2 to bypass EPT supervisor shadow-stack isolation?

Good catch, real bug, fixed in v2.
