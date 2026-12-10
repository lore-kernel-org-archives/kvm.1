Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796932991;
	b=FwxIelYrH/KMn4MEscaCjRPIkHhJCTKORGQ4Rl54XnlkBX2mXve12kuTPIT45d1ywIsL
	 c7fOfoJBUjnG9QCtnZDOem9Z8Qz7Acpt3k7adVb7v5Wj23FCO5+fQLvvN8wfpfrS7Zu63
	 cxkEEa4TdduOdpeyYbwpmcFTKBJvpfvB9iHd4f4HiqMKn/15XCP8/EVEYAA2s+0I2MCK6
	 EZJO+EkstoCPE7IcZYCf3+QSi2C8yjtFfQWRICuhndrU+a/6rI77NFzmISWHLreuCJeGE
	 EelgiDIa6co8ku5L11I3ZOXWfmozfTissgauHA0ZRhdJXIgukFcwCJ+gXtCbI6sGWfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796932991;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=o0tt/+3YQw8IKU296PFdnHTqHq9jvItYuR26OfT2X98=;
	b=IGY0hUG3lrBZD6OWLXEAhBlx3eR3zCix0D3WIsjdQ6WTttpG2zEIDsglfAmOLFzRIeas
	 VXRbOK4p5JxbV4DxUML67e21XJEgIl0BE7GDpjy+9nQoYgWQZy4e1Sf8uJdRcUGKvrslC
	 EpAkMI7OihvvcnalRFjspuA8v1S1IuxIwZoSCh5TAoyAOiwJt5s2yPD0HMhPFxbh6vtCV
	 L0bxMhvYpxmHau2M4ZSKQ+yJ64BSf9/rxIhqqkh428Sz0m6I833WGCd2Stw4N4WxghWms
	 kBg5GJq3MY8cfo9u5iJvdbCf0h8q6H2SeXJtkFzcgK6T3Er1v8ujGu2s0OfqlFNzcfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DoD1a05N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F96E606A6AC;
	Thu, 10 Dec 2026 20:03:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DoD1a05N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 390641F00A04;
	Thu, 10 Dec 2026 20:03:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796932991;
	bh=o0tt/+3YQw8IKU296PFdnHTqHq9jvItYuR26OfT2X98=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DoD1a05NgQlgz96k3Fu0hrx8Ndc7c0Xj8+aaocPUbcG7sfopDH7bhFaInCOIP9kI3
	 riUX9HtC1xtAewAE0bZkJth3BfQ/dU2pH4kQ/EZgT2O2v3qmZVs2gGcOlFAaP2skiY
	 RN0n7foTbr4duI3mPMeHbW/eweYWiL5iM6JDLpwKow5ut6WZOfnffF1qjxVG7SAdn8
	 60ZejCO51F15NfMhNzDoAPjGDgjKiInL06NNfgdf/CbsgOfUI90h/VDeXRIXSVOEGD
	 1GdkcGJ9svdt/XbFIx/+qxQdraHAekrQvAnB6HPEZErJj9m7LcjdU5rrRUOe/Ye5HL
	 ZFWy5xNKl3Zgg==
From: Yosry Ahmed <yosry@kernel.org>
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Nathan Tempelman <natet@google.com>,
	Peter Gonda <pgonda@google.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>
Subject: [PATCH v2 0/4] KVM: SEV: Fix and cleanup ASID->VMCB tracking
Date: Thu, 10 Dec 2026 20:02:59 +0000
Message-ID: <20261210200303.769043-2-yosry@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210200303.769043-1-yosry@kernel.org>
References: <20261210200303.769043-1-yosry@kernel.org>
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

A couple of fixes for dangling VMCB pointers in ASID->VMCB, followed by
updating the tracking to track vCPUs instead.

v1->v2:
- Fix VM migration and mirroring separately [Sean].
- Use vm_pre_destroy hook to clear the tracking for the mirror VM case
  instead of vCPU destruction [Sean].
- Add a new path to track vCPUs instead of VMCBs [Sashiko].
v1: https://lore.kernel.org/kvm/20261207180843.920630-1-yosry@kernel.org/

Yosry Ahmed (4):
  KVM: SEV: Clear per-CPU ASID->VMCB tracking on VM migration
  KVM: SVM: Always register a vm_pre_destroy hook
  KVM: SEV: Always clear ASID->VMCB tracking on SEV VM destruction
  KVM: SEV: Track ASID->vCPU instead of ASID->VMCB

 arch/x86/kvm/svm/avic.c |  2 +-
 arch/x86/kvm/svm/sev.c  | 43 ++++++++++++++++++++++++++++-------------
 arch/x86/kvm/svm/svm.c  | 11 ++++++++---
 arch/x86/kvm/svm/svm.h  |  6 ++++--
 4 files changed, 43 insertions(+), 19 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

