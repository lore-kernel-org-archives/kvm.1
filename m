Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796684089;
	b=Yu8zl+tFE1RCyK+/pzAnGQJHs/ZCDjkQiiqRuvtM7mMuIJDUyf+6NcgDYgsWKGKA39qe
	 57l+LIaRs6v0btjNvflSAOXBE4djXIALAZ26rq6Rg9Ffz4gLAr4P3CPGYZO9My8YaPFri
	 nAvcUauzij//IUAdZJWZEdmHg7k+HdvM4oEZueF7fANnWNddG4zIcLXMvX2DzovS2JDx4
	 3Mc85Yi9r7kZj3Leu6JRq7N54927WchcM3HsgPN7IjvnIaR6fW4ATCLXTilQsQLETvtZ3
	 rak+QH99Pk3ytaGtA9yBE51fNroRlYsVxtF07FuCDdhJo1D15UR6hFjQTPAw8btxG6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796684089;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MM7tYEo297iwKJy2gH5hvhm337xO/QBZWYJd31O5Yto=;
	b=PSYSDDa/qXYnBFRYwYiDXHB/YRd0+9F0sIVbLhymxvp0q2Bin9HpsDR/YJOE9gm1RVLV
	 FmGO65NLcoBw7kAuFKEGe+X94AkjxttCVDRkrHJ69kyLuia/CCTafHaokE+KRPFPKzAqa
	 OSHu+LVmhVizPp2szyFvoPcNCj33eKMh7zTrfIPkxd6jry6RxovhT+1w3ikuPdiQO8i8p
	 kEiScPkCSgphSxOFfxb5fW28PKO/GMb3fdIksEQ2rtwTkYH6Vbl1M1hEux0ZIja8Nkf0V
	 BWZS/sLp8oYKaaetl2Or+OkVA3WuzuvLbwcGH604hlGeYFFi8GoYL3PHj+yX7dtZ7bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="NdK/MtCH";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E04D9606A31D;
	Mon,  7 Dec 2026 22:54:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NdK/MtCH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C2271F00936;
	Mon,  7 Dec 2026 22:54:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796684088;
	bh=MM7tYEo297iwKJy2gH5hvhm337xO/QBZWYJd31O5Yto=;
	h=From:To:Cc:Subject:Date;
	b=NdK/MtCHJtou9XVvLtdTnr+k5PMViNsHecHvEtDFlGaGHl+/Xl/o0LRk488CaFh4t
	 Ys1DQzB85donBGTFcJzpXvgrLZxNQt5U2l5LN9dgl/QJw/eqhlG7qFOpTt5s1/d3vE
	 aUJfUWgLAov4XWZwr2dEfeak157hIe8rBiniDebEE7G/oF56ksMgKxu4y+K2Z2n9QO
	 jzy/mioxNnQwO62YLbSLv24tCg5Yq1RRdrnS8CQNlWsVctt3peStJE4C4oa99e+gUl
	 8YIGWcooPfW5cRUbgB3rC8xjm3vR0PohI9QisPQYnh7AvWf9PUEiYi2fiZD75wEi6t
	 0cFEpsBLUtsjg==
From: Yosry Ahmed <yosry@kernel.org>
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>
Subject: [PATCH v2 0/4] KVM: nSVM: Nested virtual LBR fix and cleanups
Date: Mon,  7 Dec 2026 22:54:38 +0000
Message-ID: <20261207225442.1954184-1-yosry@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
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

A couple of minor fixes for a missed virtual LBR state update during
save+restore and a couple of cleanups on top.

v1 -> v2:
- Added a fix for KVM_BUG_ON() when disabing LBR virtualization on
  SEV-ES guests [Sashiko].

v1: https://lore.kernel.org/kvm/20261205011107.2050815-1-yosry@kernel.org/

Yosry Ahmed (4):
  KVM: SVM: Always enable LBR virtualization for SEV-ES guests
  KVM: nSVM: Update virtual LBR state/intercepts on KVM_SET_NESTED_STATE
  KVM: nSVM: Call svm_update_lbrv() outside nested_vmcb02_prepare_save()
  KVM: nSVM: Explicitly initialize misc_ctl2 in vmcb02

 arch/x86/kvm/svm/nested.c | 10 ++++++++--
 arch/x86/kvm/svm/svm.c    |  3 +++
 2 files changed, 11 insertions(+), 2 deletions(-)


base-commit: c1b9315f601c33327f94f1bd104b88265432421d
-- 
2.56.1.987.g2ec0ab4260-goog

