Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796189280;
	b=1wlLuGz9NOABeQrlnP7TS29S0IvQzZyg/3MEUGOVZkJzzp0lBsYfeqN3c4wIxnWthEPv
	 I0XS8FAl1Q5Dj0TAcJgyyosLHm2VDP0ou3Yet+AwXkxKiClkMVbyDJ8wFWHHAOGVuslvp
	 b7uEzXM/HBvS2CfCZiDTETFaBjb3rIpw6jHh/P/YLbnHS+6as1rC4fMWEbJq92Wc8Q+2v
	 EV0g/ygW2V5grNCZSjoZeEbyk4cnOVnEMEW87QG3xnTeWD5fOdGUelD0itYUwaiZfwRFS
	 o9uDvWt6AqhhDhxoZEHISt2yIXhAMh3OSOYS/M6nUi96G0RXvSknQdDf/c5+/oUTAgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796189280;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Z612Iq5F/ZUbsM4Al7WUcdHvCko2jFz9TeRD7uIFSmQ=;
	b=yJlhXg0pnivLcf0Bq2Houa/KMNcdxsISF2LMcyqsRFxZp2VkTtqYalFTogE9N3OzuciC
	 pq0Kk2GxQi1degAqcvW6bP1BIDe8IyB0KHCe+TYJ0UYkpWftmyKrTZ3za+FPbHWFwuATX
	 BKSQ6B4tYd/a6UQUFuNkVhrBnwjStXYsD0JHSp2cWbXCavd6vMeCNwfYiLvA9e1CbQ8A7
	 RuBj6l3572tL89DRsX3fhiaQYG2R/Or4PIC5f+Nsp6Md5Xz7JUKKunG9qIB9phV5dGaOL
	 nAqRMBkpul5vc/b2GasF0M2ks1px/pbVMThkI79fsEYpxfOhhttoA9BwJOdvrS5Bq7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LFcvCCWi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5C8E606A32F;
	Wed,  2 Dec 2026 05:28:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LFcvCCWi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8D5E1F0089C;
	Wed,  2 Dec 2026 05:27:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796189280;
	bh=Z612Iq5F/ZUbsM4Al7WUcdHvCko2jFz9TeRD7uIFSmQ=;
	h=From:To:Cc:Subject:Date;
	b=LFcvCCWiBJ9dCt6CYA279pw43Kdyq7oumF7S94wsC6pTcWe/ucO0eYitI0mI/eru/
	 attl64mnWMPdxpbQrmPhOL7HYxAzZLu2WTwrvdaOIG2PAwgFnX65zy+1jxBCc7eE1D
	 LDff5JN6JbVoTtHTFKmChTVYzL96bjgBBWHLPO9GIZQIUuTS9i8UEsyWwdKCP6O7af
	 TtIhbQCa2nr4PZ9gPHII/A2kBEk05ZX8IU0aq5QstWtsGacouKeGOcd9LhyBhbjbX2
	 PG9JaKKTZ0XiRo/V0Xs4Yh5xcFP+l5ZyCgNvGd07Siz0f9gBoW1ImGuK9K6x6lhzjr
	 aHtDpc1Rrf2Xw==
From: Yosry Ahmed <yosry@kernel.org>
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Jim Mattson <jmattson@google.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>
Subject: [PATCH v2 0/4] KVM: x86/pmu: Always defer PMU reprogramming on nested transitions
Date: Wed,  2 Dec 2026 05:27:50 +0000
Message-ID: <20261202052754.3170526-1-yosry@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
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

When Host-Only/Guest-Only bits handling was added [1], we went back and
forth between deferring PMU reprogramming vs doing it synchronously.

Deferring all reprogramming is incorrect, because on mode changes (e.g.
VMRUN or WRMSR(EFER.SVME)), this would only update the to-be-emulated
PMCs after the instruction is emulated, which would count the
instruction in the previous mode. Real AMD hardware counts instructions
in the mode they retire in.

We ended up with a hybrid approach where architectural mode changes do
reprogramming synchronously, but force-leaving nested defers it, as it
may not be safe to do it synchronously.

This mini-series unifies all nested transition paths by always
calculating to-be-emulated PMCs synchronously and deferring the rest
(e.g. similar to WRMSR(EVENTSEL)).

The motivation for the series was an unprotected SRCU access from
KVM_SET_SREGS -> svm_set_efer -> svm_pmu_handle_nested_transition() ->
... -> pmc_is_event_allowed(). v2 added prepended a separate
stable-friendly fix (from Sean, pending SoB). The stable-friendly fix
could have been sent out separate from the series, but I kept them
together to retain historical context, and more importantly because I am
lazy.

[1] https://lore.kernel.org/kvm/20260527234711.4175166-1-yosry@kernel.org/

v1 -> v2:
- Prepend Sean's stable-friendly fix (needs SoB).
v1: https://lore.kernel.org/kvm/20261125182703.1694998-1-yosry@kernel.org/

Sean Christopherson (1):
  KVM: x86: Acquire SRCU read lock in KVM_SET_SREGS[2]

Yosry Ahmed (3):
  KVM: x86/pmu: Recalc PMC emulation when deferring counter
    reprogramming
  KVM: x86/pmu: Always defer PMU reprogramming on SVM nested transitions
  KVM: selftests: Set EFER.SVME via KVM_SET_SREGS in
    svm_pmu_host_guest_test

 arch/x86/kvm/pmu.c                            |  1 -
 arch/x86/kvm/pmu.h                            | 32 ++++++++-----------
 arch/x86/kvm/regs.c                           | 13 +++-----
 arch/x86/kvm/svm/nested.c                     | 10 +-----
 arch/x86/kvm/svm/svm.h                        | 18 ++---------
 .../kvm/x86/svm_pmu_host_guest_test.c         | 31 +++++++++++++++---
 6 files changed, 49 insertions(+), 56 deletions(-)


base-commit: cbe54fc3462b3949ab27b9ae81fb9ddb509040c7
-- 
2.56.1.911.g883d8bcb20-goog

