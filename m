Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798846976;
	b=jRKXdbM/P+OWXulLVworJz7sOOTJyJXijFNqMyyDVq/9Xx7Avy+/lEBsWLZvXyeJOgMz
	 avFTExCxmqdHXU0JAkcf6ZK3PvoaXCKw4T8Vf9uWws75i7tpcc5RzHvwgwUNOg6PjNE34
	 6uiksxzQlqgwy3Xd50MYqU2vnynT7aU9/2G+Ljf0kXgql6hnurP/9VPUHlogUHvtQRY34
	 l/xrm884A+gToJhdGVGbZPVpvOrxJPVv2WBwONGMLoCf9yQJBPjANxpD14hjUbQR+kCHV
	 +HTA+DqokaflzrWgAp0EIztZXC4Nurk2/IO+XWlheXVfeiQQhXqyeZGvdCp02d83a0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798846976;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=r2cwcd0ntFKzvjppH5JS/CBoHq0mmZJtraiV+ntcQBg=;
	b=wgPC1T/I4pVlSTQtbkfnWVmb6CcoxB9JGvYaiYOLz0H87LSY6TziydOTetsJDDYBqHIu
	 F2m/PHJVIX3tw5CVS6U0XJSL1Ie57VUWWJsZCylPPGFSk9HESRfi62/GWQJxqy1LRDwrr
	 6DOzH4ZkIyMw+eRTlMDsS2l0bL4gG/SaE+yAp2AmTUTBz863/RQzZRGX5I0uf+amq4y/K
	 NcIAq3Wujx5/G4Y9htghkq1NThK39+Q2cXW4qICYuWP7kn+yQLZqzNiR0dIDDMMPl34B6
	 g+hvMYIKbVhjOZPgEVnpWJO8WiQdQwPz21FIpDDYofOprc8DInwQMi7Gu16oP7Qz5Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=reusswig.codes;
	spf=pass smtp.mailfrom=reusswig.codes;
	dkim=pass header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=g1UicaEo;
	arc=none smtp.remote-ip=79.135.106.111
Received: from mail-106111.protonmail.ch (mail-106111.protonmail.ch [79.135.106.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 753C4606A31F
	for <kvm@vger.kernel.org>; Fri,  1 Jan 2027 23:42:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 753C4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=g1UicaEo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=reusswig.codes;
	s=protonmail3; t=1798846973; x=1799106173;
	bh=r2cwcd0ntFKzvjppH5JS/CBoHq0mmZJtraiV+ntcQBg=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=g1UicaEoYRIHfocjl2ZXs6Fbc+C0ZQwopIWNQ8z8WPHBgv4Du3C2h66i6NEMmA5xR
	 CQsRO+ROCZEp1wMs74pUS/G/apv7O3O8zFWB4IZnkjYDsaGdulyXFdfYaDAh3pqboW
	 Xo6Y0xG8JkpUa/GnnkyDyS2Vi68xC5GwLKhJA3NAqM5ZTCay8RcQQ6MgInEG/cGagA
	 XnZe5li+3AODBYfUmruzUvukAMkvNDAjlX3cgIhROKq6tUe32LI/We2rutWEQaCjV2
	 EERCiuoyieXGHwj7/Q7b93WrppLX5Li0D5dRd3SSam4+4alf4Ycx953fbWoWFiM03b
	 h7WMzlCye/xKQ==
X-Pm-Submission-Id: 4k1L2z0lYMz1DDKv
From: =?UTF-8?q?Dennis=20Reu=C3=9Fwig?= <dennis@reusswig.codes>
To: sashiko-bot@kernel.org
Cc: kvm@vger.kernel.org,
	=?UTF-8?q?Dennis=20Reu=C3=9Fwig?= <dennis@reusswig.codes>
Subject: Re: [PATCH v3 10/12] KVM: selftests: Add nested EPT supervisor shadow-stack test
Date: Sat,  2 Jan 2027 00:42:49 +0100
Message-ID: <20270101234249.131-1-dennis@reusswig.codes>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-295006@kernel.org>
References: <20270101-nested-sss-v3-0-ec62e7267cd1@reusswig.codes> <20270101-nested-sss-v3-10-ec62e7267cd1@reusswig.codes> <sashiko-outbox-295006@kernel.org>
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
> Can this vm_userspace_mem_region_add() call abort the test instead of
> skipping when the host kernel has CONFIG_TRANSPARENT_HUGEPAGE=n?

Yes, good catch.  In v4, test_huge_page_split() checks thp_configured()
first, so that only this case is skipped on such a kernel.

Thanks,
Dennis
