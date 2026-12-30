Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=130.117.225.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798589473;
	b=qUhdV4wTAgYkAehohAk0TPNN4v4Y8+QxZfZC0xwJhGlDsg+Ogiex2vXBzB/qHs/kI1JF
	 UMBE68Qa45bgMmUBTOINg1slTmmjynQJ20LYChFYU/Apnb5SHOMbh1+Qdrt8bVzUa0jDt
	 sjewIiUpebjEqePVIeEaQZCG5Ba5cc6DGqnIu9Sgv3X2/VBLkC5sNK/z3aEFY0u2bfHsU
	 ur7OYhQ1ai7tl9w69BrNAG6jHnnyVCvQhWPbABSa6Swg9SsEv43n0qU0cdep9WD/KaqPb
	 2/gl2xdQs454KNGvTaaEf4+97IGAjBFM2k8ydx6wXznfzaxJfE0GJz6GLZVrYgd2H+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798589473;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Gtg9nKgTFlWhXZJ2hRUbI36a9LLmm1/a5039exfB/MQ=;
	b=30ipj4xzEIxDiDCN/loGCfoCcDPedCIhjad9SrmTZjil/yDCHOV8pH/ImUTTn1BxgccR
	 7/m0EbDwVb1leinD8HZATIUpP6oExl3TGUlmH4TekyyOp6mhtsuuhh9Onb8X6IQQeQO/7
	 2w1qXgH2RmOSLDGV8PpaqTvtUUXLMGrRTFuBi2d1Fe07PORed+qZ1IU7+wyKJGdjEZ57J
	 Kz3kU+TBTvtZp+qpvcKHA7ab0AafBwmqo9idZs0xt5kF2QwgxINBPn4cPSTUnZSt7MmSk
	 cPEzuDCEMiH73RVc3ql3mIt3fx2Vey13vGH2iWPuCNSJSHiM4D6u3b9hkx7F5Ei6T4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=virtuozzo.com;
	spf=pass smtp.mailfrom=virtuozzo.com;
	dkim=pass header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b=udw9mr9H;
	arc=none smtp.remote-ip=130.117.225.111
Received: from relay.virtuozzo.com (relay.virtuozzo.com [130.117.225.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B3D1606A335;
	Wed, 30 Dec 2026 00:11:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B3D1606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b=udw9mr9H
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=virtuozzo.com; s=relay; h=MIME-Version:Message-ID:Date:Subject:From:
	Content-Type; bh=Gtg9nKgTFlWhXZJ2hRUbI36a9LLmm1/a5039exfB/MQ=; b=udw9mr9HIUWu
	lYMyvJGt/EJqC0Lx73mv/WBezVQmO/A0kFYmPexXVhHGMFB4owpAtVTtUhsK1LIGGnrly6DtXrBve
	51DOseC3s1nwsslJxTcpdsfP62+3Z7HfDdB9Sgu6xpTkh0yZFwof088zpgANT6WVhjS/nRidBVuIA
	/0xhpqGGh/k8ae32Y/Cbmkgaxp9wOmISlb8py8NK3+dAkuCee2jJAM62m1nclp/jyYqJoH67DrAG3
	0bHfiFW/Xeoe9DZgQYeG4gaPeTR68WIx5W8M7tWRutFJ4DJtghUJizm8cqBnfu926brLV4gWzWqzC
	3dm5zVC+v6pJ3SIjXkVz4g==;
Received: from ch-vpn.virtuozzo.com ([130.117.225.6] helo=LekKit-T14)
	by relay.virtuozzo.com with esmtp (Exim 4.96)
	(envelope-from <eva.kurchatova@virtuozzo.com>)
	id 1xihGv-003fCM-2O;
	Wed, 30 Dec 2026 01:10:40 +0100
From: Eva Kurchatova <eva.kurchatova@virtuozzo.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	Shuah Khan <shuah@kernel.org>,
	Makarand Sonare <makarandsonare@google.com>,
	Jim Mattson <jmattson@google.com>
Cc: linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH 0/2] KVM: nVMX: Expire a VMX-preemption timer whose deadline has passed
Date: Wed, 30 Dec 2026 02:10:28 +0200
Message-ID: <20261230001043.484219-1-eva.kurchatova@virtuozzo.com>
X-Mailer: git-send-email 2.98.0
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

vmx_calc_preemption_timer_value() lost its check for a deadline that
already passed in commit 8d7fbf01f9af ("KVM: selftests: VMX preemption
timer migration test"). A deadline that passes while L2 isn't running,
in SMM or before KVM_SET_NESTED_STATE restores it, later wraps into a
bogus hrtimer timeout of up to an hour or more, and L2 runs on.

Patch 1 restores the check, patch 2 adds a selftest that restores the
passed deadline and checks that L1 gets the VMX-preemption timer exit
before L2 executes another instruction. The test is fully separate, as
it edits the nested state in place and does not depend on timing.

Tested on kvm-x86/next 692aec42b449 (Intel host). The new test fails
without patch ("L2 ran after its VMX-preemption timer deadline passed")
and passes with it.

Test vmx_preemption_timer_test passes without the patch only when the
guest TSC is stable, otherwise vmx_preemption_timer_test fails with the
TSC marked unstable unless patch 1 is applied. AMD was not tested, the
change is VMX-only. and the AMD path was not yet excercised.

Eva Kurchatova (2):
  KVM: nVMX: Expire a VMX-preemption timer whose deadline has passed
  KVM: selftests: Test restoring an already expired VMX-preemption timer

 arch/x86/kvm/vmx/nested.c                     |  3 +
 tools/testing/selftests/kvm/Makefile.kvm      |  1 +
 .../x86/vmx_preemption_timer_expired_test.c   | 91 +++++++++++++++++++
 3 files changed, 95 insertions(+)
 create mode 100644 tools/testing/selftests/kvm/x86/vmx_preemption_timer_expired_test.c

-- 
2.98.0

