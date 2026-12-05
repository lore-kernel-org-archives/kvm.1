Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796433076;
	b=gHKEVuaD/b7ufAGvj2L9R5/zl20Xm3BrptPmrGikmmhS4Kot3/LcvV/W4rBGgykVDSzL
	 h4ssgp/l4x3TL8CB265wfHl01TeRxd2Y9il627yn9Pr0tgsD+1FqNL84U12V1iE9Dpjtx
	 s9nrITKt+LUEI8qvOIcW/WKvDVDcvX6vvO56ob1wdHg0UOa5yf8O79AOVuINH+i3GECEO
	 U0YvSdvJ0k04X04AxwLxhNRXJwHknMn7EYrQJvQjApxqdJYFBiEY54zSm1WOGonHv9ixK
	 IGprmHH3tOe/fvF5BXC8x+vZndE40h+C1uKegtjzEvwcNvTx1q/fkxVRFNAAo/MOfPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796433076;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BUBgk5rj4TX7jJYt8oqJvqdLdHfdHK5CHNuCoN1kDe0=;
	b=QTA+E3a8j5xBa07mc9kboywr8YOMtfSRiIJRv+kyCi+KmK/IK8Bz5nu0bwX+ZOQqGGnu
	 i4LtIy53eMyHcsaOZuhFj5NrL/lHUU1WWGgl5ix4N7y+lwcFOiedL9wX3F5ZfWabQhav+
	 7wXLZ2A0ScvUNZnPBFSmI6x+7bRBNl317MxEu07Rt95bpMMWKkDwWqrOLSeCy5aulG2sO
	 B1c2Sq0/b1CnmNRZuR1BdLF4z7jwtXV1Q3MVJ7rb0o/2DFHtmO4mWPfgPiKZBuijp5meN
	 RHjzs6LexOkhw/0mhuN3QRs3Sq3luITzVGt4tu/xY4ANdGiOfszPXcBkJ91hOsaitmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Qny/NumT";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE7CA606A32F;
	Sat,  5 Dec 2026 01:11:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qny/NumT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 148C61F00936;
	Sat,  5 Dec 2026 01:11:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796433076;
	bh=BUBgk5rj4TX7jJYt8oqJvqdLdHfdHK5CHNuCoN1kDe0=;
	h=From:To:Cc:Subject:Date;
	b=Qny/NumTneKkYNu3OTGwTF5K/v7UeHzz/g/ONf5TCRxcaL+GOszy5AUa2se22gZf6
	 klw5UD4+7A0GXOTldhY6gsVa4HRji8B+PSKBNhj8bxeecNhxAqYq+ejWO+Rq7ynULE
	 z4hGbuHgf0yFi3QinaHp7UIYhSpD3/ccuzWljVZJAnwXDqfzN3a7yOFBlHJj/n6DLe
	 e9nf9u7MxXrp6TS54rLdWUwHadLc5Z9QjIRE9bmx5sNnKYCfY+p9j4RFRIoi8TAZj4
	 9T1xOIax4Kz0pqMvteT/tpzxd78GN357xWja82QV6wDSNwFgg+jp1TUeJ34jyJI0e5
	 gr17ZqxgQleeA==
From: Yosry Ahmed <yosry@kernel.org>
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>
Subject: [PATCH 0/3] KVM: nSVM: Nested virtual LBR fix and cleanups
Date: Sat,  5 Dec 2026 01:11:04 +0000
Message-ID: <20261205011107.2050815-1-yosry@kernel.org>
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

A minor fix for a missed virtual LBR state update during save+restore
and a couple of cleanups on top.

Yosry Ahmed (3):
  KVM: nSVM: Update virtual LBR state/intercepts on KVM_SET_NESTED_STATE
  KVM: nSVM: Call svm_update_lbrv() outside nested_vmcb02_prepare_save()
  KVM: nSVM: Explicitly initialize misc_ctl2 in vmcb02

 arch/x86/kvm/svm/nested.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)


base-commit: 4c9f462c7094c480144c98a942af7e935fa87a6a
-- 
2.56.1.987.g2ec0ab4260-goog

