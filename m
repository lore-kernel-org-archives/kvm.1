Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796344884;
	b=jE+TTlK06in2yfT2M3cguy8fCfED0mz+rvK6Cl9AFafGjw9xDk6MKxem4PdhDIxXFfsf
	 4zbsZlFqirQTlEAs7sh5XOCTkpi2hFegt2A0LkMwbYi1tvR6mbJpOVaTbFl4VlGRtKwPp
	 5ve4+F2ckjY1lqTtYekziLSMj7a6Tdm2Brz2KTAkfMfu5Q8EvR8a47nD46Xc+6uG9kAoO
	 sr0riR/pgLPZhrG02N+9gZ0315j9GLTrObWBQ/DlUv32tez/4PLIap3sBngmf3vyGtF7F
	 8MvPrkafBkmRge81843C/abbDLpq9a77d8/J8q04NGLe6gnxqsBhemt5+asGahlEXqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796344884;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=qq/gx2tCg2Bhip8AczF1Ex9MBNiScppXQV1W2yBVXN4=;
	b=3moas4lRfzRBuXW2gWP9V62N9ydhId1d7VRwC7YSDWgalcdOCwsN9CWw9EBWkQom2p5k
	 cfbzQi0cP8HrbhNP9GvmVWeZIz8bb8Ou7Ycl+0Jp9O8x1wEpbffG1J9AW/NJyF76sBELa
	 kn6XkS8NHFxU+T4XQW1LABVT0tS5UTUlb+Ya5njmt4S0g1jv9ffAgJpybie3BFFzcXfGk
	 Fy1HufXGbTshSajeFOJEZHIvHPEFKDtXcfrX1cMFctcxmztbc5Zl/u7jvoJ2G6w6XkQNR
	 kScu+/63eR0lrtmLJn5qu7oc0zoepczsBrxBqvO+aYa2Ci48C8MqXdoVzHxS4THah4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=reusswig.codes;
	spf=pass smtp.mailfrom=reusswig.codes;
	dkim=pass header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=l3kvJQmf;
	arc=none smtp.remote-ip=185.70.43.170
Received: from mail-43170.protonmail.ch (mail-43170.protonmail.ch [185.70.43.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE0DF606A322
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 00:41:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE0DF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=l3kvJQmf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=reusswig.codes;
	s=protonmail3; t=1796344881; x=1796604081;
	bh=qq/gx2tCg2Bhip8AczF1Ex9MBNiScppXQV1W2yBVXN4=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=l3kvJQmfoKQ1p+YnWIfAdReqH3KhQf1CZbjBdKSsSNrwIKHQSXUCZ5Ur5aRSyZMpa
	 0c7MRxRS0CgORkYhtLD6qb+vBVuP0TYPEx+NKQelb8Lm3eRrqwf8wpEe58Jd5DQf1m
	 gOtBOC6PoE2GVcrPBJAsWWFFDtVR83w8bb7xYDbxcWnFT3bRQw2EiFbB0DggMm3JNc
	 xmKwZB92gMtmKOeEsfeSllywM+VHlMAgtOlfxYrB+zxO4ZD4Pvsw+UTDCycjz+6nWC
	 z+ibfbJpkPcabbg88WUat2EneEvpHdVvQbhRV6xP1iHaAoff5CugRHpAqhl9wkX3u7
	 tj1Lxx5u2uetQ==
X-Pm-Submission-Id: 4jgXjq4N2Jz2ScNq
From: =?UTF-8?q?Dennis=20Reu=C3=9Fwig?= <dennis@reusswig.codes>
To: sashiko-bot@kernel.org
Cc: kvm@vger.kernel.org,
	=?UTF-8?q?Dennis=20Reu=C3=9Fwig?= <dennis@reusswig.codes>
Subject: Re: [PATCH 04/10] KVM: x86/mmu: Handle the EPT supervisor shadow-stack bit like a write bit
Date: Fri,  4 Dec 2026 01:41:08 +0100
Message-ID: <20261204004108.27850-1-dennis@reusswig.codes>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-248811@kernel.org>
References: <20261204-nested-sss-v1-0-57de06f58b2b@reusswig.codes> <20261204-nested-sss-v1-4-57de06f58b2b@reusswig.codes> <sashiko-outbox-248811@kernel.org>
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
> Can excluding ACC_EPT_SSS_MASK from role.access cause direct shadow pages to
> alias across SSS=1 and SSS=0 guest huge pages?

Good catch, real bug, fixed in v2.

> [Severity: High]
> Can clearing ACC_EPT_SSS_MASK when !host_writable livelock L2 on supervisor
> shadow-stack read faults?

Good catch, real bug, fixed in v2.

> [Severity: High]
> Can omitting shadow_mmu_writable_mask on SSS-only SPTEs cause
> write-protection to skip a required remote TLB flush?

Good catch, real bug, fixed in v2.

Setting shadow_mmu_writable_mask on these SPTEs would not work,
though: fast_page_fault() makes an MMU-writable SPTE writable on a
write fault without taking mmu_lock, while bit 60 must not allow
ordinary writes.  v2 adds a separate software bit (MMU-SSS, bit 59)
that is set with bit 60 and that write-protection for shadow paging
checks and clears, with a flush.
