Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=50.125.11.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798744437;
	b=TlKTzoYrffS4IRDq9KnBNod8xLr9Ih13xILLyz1mKN9retOfSFIm1GzyP7HxNJtymvvE
	 Dm4YL9B0w6kJSz8+CryeNvsm8yNLke3L5229Oc2LIGzO5Q57n6/DmPTrIRZnkc0wFnwM/
	 mez6WXEm6brH/ZD4ReP37UBQsCvXxkTNyv1f1fNbUWS6LXnaoVpaogqjcI1qgjEo2awH5
	 k3Ghq+cXk7EdaJVDLWMAUWNBMNHaah5xIoPP7Ey/JnyaUFLSpq1deaCfKXcb79wVdzHZi
	 nLzdW2ylSKip0JXUuwUpEp+tCgZ4tVL87hrCjdHLuqKwMVr9moyrzVx/Zk411BK7QnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798744437;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=XszCRQ3xz2gL14YDYa8ajchI0fa8b1w3N6bC+cTx8V0=;
	b=LAQ3yo0S3xEB2KIZ0wGb2H6FpAr4Zj5msndzkwl1423g0+Vf6qRc8KUs2SQ3rpjJyLyI
	 ym2I38iTKe3i3/xbPZkPeD7xtsN3ivfhR1T5nf7OxgNFNLIOOUx1KGFzvWs/GcKzw5yQ8
	 sHl7CxvQPeFc4PUtUL9q49iZzdj98FkdkzhGd4h3KTe+XHgTT7I5a1aI88b3tjGCaIn0p
	 USuwAvA2R4oTTjGQ6o42jYuoAzJhS1MALcy2JiD325s13cs6jwUGBx23FCbxdfgBMbH5C
	 ApNbJ/V9x5e6zqTTw6a+gwoHbN4NXchkhipPA719/fFzMKnD/MA/Um0dzqG/n+eC2Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nathan2.com;
	spf=pass smtp.mailfrom=nathan2.com;
	dkim=pass header.d=nathan2.com header.i=@nathan2.com header.a=rsa-sha256 header.s=dkim header.b=knmRTcHa;
	arc=none smtp.remote-ip=50.125.11.159
Received: from mail.nathan2.com (unknown [50.125.11.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1234606A31F;
	Thu, 31 Dec 2026 19:13:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1234606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=nathan2.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nathan2.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nathan2.com header.i=@nathan2.com header.a=rsa-sha256 header.s=dkim header.b=knmRTcHa
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A604B246928;
	Thu, 31 Dec 2026 19:13:42 +0000 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nathan2.com; s=dkim;
	t=1798744430; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=XszCRQ3xz2gL14YDYa8ajchI0fa8b1w3N6bC+cTx8V0=;
	b=knmRTcHajqjF2ygHyunRLDBxdzwzuiWSep54X14EDcMEkHfq3lqxHsxfLLowKJmfmHUbEg
	YCFYALYfnlbs5wv3yKTCbsqhKqBy51HtdXLGdPF/j4HVok0hHErulj0/e2cnNCoD2AgEpQ
	ojTnm7yTu04n+6jxBRaRevpQgBGK8pSxKpR9ACgZkjpEAgOn7yu9IBqsLpdH/HDsWhxZVo
	aSvkNTiKEbNYThKb5ao23gqq0mSQAnml677Jw0u+kG+YaQUXxGwtjrpuLha4AphqcZ7yfg
	rRm6X1+zoInAbmKIUjCm+j49pyNBblrDfI4xPg9o02D/PfSf2iXufyzIJldGdg==
From: Nathan Sawyer <nathan@nathan2.com>
To: pbonzini@redhat.com
Cc: bp@alien8.de,
	chao.gao@intel.com,
	corbet@lwn.net,
	dave.hansen@linux.intel.com,
	dennis@reusswig.codes,
	hpa@zytor.com,
	jon@nutanix.com,
	kvm@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	mingo@redhat.com,
	mlevitsk@redhat.com,
	panayotis@panayotis.com,
	rdunlap@infradead.org,
	seanjc@google.com,
	shuah@kernel.org,
	skhan@linuxfoundation.org,
	tglx@kernel.org,
	vkuznets@redhat.com,
	x86@kernel.org
Subject: Re: [PATCH 05/10] KVM: nVMX: Shadow supervisor shadow-stack control of nested EPT
Date: Thu, 31 Dec 2026 19:13:41 +0000
Message-ID: <20261231191341.2875-1-nathan@nathan2.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214100850.34619-1-pbonzini@redhat.com>
References: <20261214100850.34619-1-pbonzini@redhat.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3

On Mon, 14 Dec 2026 11:08:49 +0100, Paolo Bonzini wrote:
> I will review v3 once it's ready.

Hi Dennis, 

Just checking in, are you planning on posting v3 with KVM_PF_SS_MASK/
ACC_SSS_MASK/permissions[32] rework soon?

I have an amd  prototype with nSVM SSSCheck working on windows 11 hyper-v
 zen3+. I was able to spin up a nested windows 11 vm on Proxmox, and I 
would like to base my submission on your shared MMU changes.  

Thanks!
Nathan Sawyer
