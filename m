Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798846979;
	b=mt8G3YWm6quelTFZjVwCP+cC6xHF2RP1o7yK7JZf6x3U4TEouTz1WEcTkv290jf6IEjg
	 96nA40jr6rQ6CzYo5dPP/9TBW3GOmuZYLFrleIN/Cd2ODPINxOg/DVE4QySDgpZKpikQ6
	 FW7hv1WOtixkCT1ZR7L0OPIV3w7NLFUIgc/9awQrdaNe7zG5cW/cXdiX9re//k57Uo+Ut
	 aHJjlevQl+7aF1SvcP636NBl736hBvYLasGkRtQ0rzHLbNI+Rcvm00754x9fFvSNmX5Hg
	 AMtTd3wJy53fBpyf8I7kRrJVICvSeLHVi0UWeUPrChpi0abaX5PQvOXyZ4c94eQzELw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798846979;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=mRHJ3BOPuF4STYmi/OzOnWmspRMmEz+XC9iVTYtkcOk=;
	b=w+6BQnyEo3tf6a9ivn1ABaF8debOC1WGNzFx4qvipbojOWKIyMCuir+g0gZhKbd3EX7q
	 Ob7IQzYrTTNGdNLqC0vBDMP2dBqlnIS0geOfO+txr5zyQ+qaGoUlT/bKlputBWPR+1YyP
	 w1lLxCCyBQ+QHNl1fhLeEiQepEgbMU+BdOyKwQqBZT3r/iBK2U7qkdf+QJ6/ZOlcudfpe
	 kcxsJlcUExI2Cz0GwmbdvaJ3tVgxTun5K4IA0umCrKghoGFr2HKKpJpLKFaHCAV0e5J77
	 ExXWAp/k/rUG5cGkJljgKH+G5bYs1gAuIJrbUEBcjCJQH1Q1kYY7ZlW+yQhHk/PqIoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=reusswig.codes;
	spf=pass smtp.mailfrom=reusswig.codes;
	dkim=pass header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=UMh8s8SM;
	arc=none smtp.remote-ip=185.70.43.170
Received: from mail-43170.protonmail.ch (mail-43170.protonmail.ch [185.70.43.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4B4D606A31F
	for <kvm@vger.kernel.org>; Fri,  1 Jan 2027 23:42:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4B4D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=UMh8s8SM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=reusswig.codes;
	s=protonmail3; t=1798846977; x=1799106177;
	bh=mRHJ3BOPuF4STYmi/OzOnWmspRMmEz+XC9iVTYtkcOk=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=UMh8s8SMZ/4pOcNhfXdJZeIB+Q9DBPo3EWRvu1BdzLCe+RVY2Rd7pIE5ZcfFtzBRR
	 Ho+PR+4Xy0qDEI2pMlNOyXzcIqTmpK2c3NxtOrhj0uMiD/Od8ATahqw9eYPZYFyP2d
	 fATVgJY49wjtm5TcDOs/TsHVIC+M7i7sZnXDo/pFHsKI/Mbo+W/S1BDp+ANDbhBhHl
	 eUNSOVnT9U1CpWfOteCeLsyNqtWYbZHKRu/TzlIVUALEUfVyagUQh1VgAu8UUIMUkA
	 PyDZ/SYAmEf797Weztm/H5UGmr7hsFhISjO0iDaipX+/TR/ZPq4h6lJF8+IdnXneXa
	 mVlOtQsQqFrZw==
X-Pm-Submission-Id: 4k1L3431Yhz2ScNc
From: =?UTF-8?q?Dennis=20Reu=C3=9Fwig?= <dennis@reusswig.codes>
To: sashiko-bot@kernel.org
Cc: kvm@vger.kernel.org,
	=?UTF-8?q?Dennis=20Reu=C3=9Fwig?= <dennis@reusswig.codes>
Subject: Re: [PATCH v3 11/12] KVM: selftests: Add nested EPT mode-based execute control test
Date: Sat,  2 Jan 2027 00:42:57 +0100
Message-ID: <20270101234257.151-1-dennis@reusswig.codes>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-295005@kernel.org>
References: <20270101-nested-sss-v3-0-ec62e7267cd1@reusswig.codes> <20270101-nested-sss-v3-11-ec62e7267cd1@reusswig.codes> <sashiko-outbox-295005@kernel.org>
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
> Is it safe to call TEST_FAIL() from sigalrm_handler()?

No, it isn't.  v4 removes the handler, so that SIGALRM simply ends the
test if KVM keeps faulting on the same page.  xapic_tpr_test uses
alarm() the same way.  The test in patch 10 has the same handler, and v4
removes it there too.

Thanks,
Dennis
