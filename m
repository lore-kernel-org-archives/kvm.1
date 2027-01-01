Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798846970;
	b=AmHWH3IvzAnmF5zClxQyqQGxIZ1G6hXgPN+pcDrxL08cBCMhQVAi7fuPX4dULsXXYjCW
	 J/uDX1WG5Nte2jTzjHtlpg8zllpgpPtpyTPHF9nYqsOi75VpQCVFTXs/CKG0NHj42DKop
	 k+gejF6+DlPmJOBUn+39uhE3X00ZOxd+44l/1RPE7xeo7J7ygd6cAHDljM7nbz/s1iaKG
	 EX04rWTnfnKhUQUOwTt5l6St+zgOBVShoumzSJMhVv3z7LFdTI1HOzMDfS+LFebe0+wHX
	 Rere2jsux94EqWja01Lcxg9qOVFXZU7nP2RXUgDHhdpnVzLxZqQOuiX+t1prE2gX2ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798846970;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=qxN6G1ou/ef1i7fyorWjGvKmlk4FmsSAhuuXMgkwPE0=;
	b=vTQ9uY4MnJcPdg8NzqxV4Dv4ZE2w0FFLmL8XAQJlrrABU5LcrzP9d/t1nJDxTur9M179
	 lnqq58a4NrEvxdXobOkXuqd56Qi7042SjUSGlBMoniYDGplDq9Nmk64bQOB3yD77O8vD/
	 w30IrfbqXXFORcQFfQZMIhoTPRTkQkM1/2cpvx80XLy3nZL6sTJxUakVrDOSwfVBNo2jM
	 nFOUgCrbvNs9Gh82LQw1td1UN9oh+vtpWtkQF6TFOkYh/j7wLEepdwrk6m8GfQiayDvR+
	 4FbIqwDWnu5quTK52jtPV7Gc/cEjqEx/d69Xasx0pxTvaDkyzEmvrkoDoiYd9kOhdCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=reusswig.codes;
	spf=pass smtp.mailfrom=reusswig.codes;
	dkim=pass header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=EY4XhpdU;
	arc=none smtp.remote-ip=185.70.43.172
Received: from mail-43172.protonmail.ch (mail-43172.protonmail.ch [185.70.43.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D5C7606A31F
	for <kvm@vger.kernel.org>; Fri,  1 Jan 2027 23:42:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D5C7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=EY4XhpdU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=reusswig.codes;
	s=protonmail3; t=1798846965; x=1799106165;
	bh=qxN6G1ou/ef1i7fyorWjGvKmlk4FmsSAhuuXMgkwPE0=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=EY4XhpdUEpgjwFmac8703lwvpjGp0QLjeQ+JRlw6IyT0wZt8yQAUFdOadWvteOUdT
	 ulz39awQtmGvD+piKDmzaTSuy+is40DWntFRh9phpb7UH9qpVwO23AJ+a4sFStom6r
	 WYfowZMqXaLGTEUGKu0RyyFQXp4wzj7LhxBk4FbgCoYWAOYEZ3D1caZVAIhsk22JHY
	 prEN6YJhnAdaR5Mmb7Dq5QkpcTcxRxJRO+vjCRr5M7Pxc5pw5LOFPcHbvscj8onUnh
	 T7PVKiT1Figd+NwQYT3xXrYRKFHjxosmruQ1+bbZRrZ/cVUurFPFW8AIxr2NYdNXpR
	 voGmF9OpB/npg==
X-Pm-Submission-Id: 4k1L2r2RBtz2ScNj
From: =?UTF-8?q?Dennis=20Reu=C3=9Fwig?= <dennis@reusswig.codes>
To: sashiko-bot@kernel.org
Cc: kvm@vger.kernel.org,
	=?UTF-8?q?Dennis=20Reu=C3=9Fwig?= <dennis@reusswig.codes>
Subject: Re: [PATCH v3 06/12] KVM: x86/mmu: Handle the EPT supervisor shadow-stack bit like a write bit
Date: Sat,  2 Jan 2027 00:42:39 +0100
Message-ID: <20270101234239.111-1-dennis@reusswig.codes>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-295007@kernel.org>
References: <20270101-nested-sss-v3-0-ec62e7267cd1@reusswig.codes> <20270101-nested-sss-v3-6-ec62e7267cd1@reusswig.codes> <sashiko-outbox-295007@kernel.org>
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

> [Severity: Medium]
> Can replacing test_and_clear_bit() with spte_write_protect() here cause a
> torn 64-bit SPTE update on 32-bit x86?
[...]
> For a direct
> EPT guest with eptad=0, the next write fault in fast_page_fault()
> restores saved_bits=0 with PT_WRITABLE_MASK set, installing an R=0, W=1,
> X=0 EPT leaf that causes an EPT misconfiguration and kills the VM.

This can't happen with eptad=0.  KVM only calls __rmap_clear_dirty() if
it uses PML, and vmx_hardware_setup() disables PML when EPT A/D bits are
disabled.

With PML, KVM only saves permissions like this for an L2 whose L1 has
disabled A/D bits in its EPTP.  Losing the saved bits is harmless there,
because fast_page_fault() only handles faults of direct MMUs.  For L2,
KVM creates the SPTE again from L1's EPT on the next fault.

> [Severity: Medium]
> Should this condition also check !is_sss_spte(old_spte) before calling
> mmu_try_to_unsync_pages()?

I left that out on purpose to keep the condition simple.  If the call
fails while KVM syncs the page, KVM clears bit 60, and the next
shadow-stack access of L2 faults once to get it back.  That costs one
extra exit and a TLB flush, but only if L1 changes the EPT entry of a
shadow-stack page that also has a shadow page.

Thanks,
Dennis
