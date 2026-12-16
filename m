Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797461557;
	b=4t4Do6nqonY7Zx74FTz+zRu0dmudwTnB2WCy+lBsvbkkM4D/iKBZNnGCUXpSunKEMMy0
	 1PvpPsZ1dcESpWA2tTjUvCxLijOzv/sdKveQapNmNhdQDca8VO6EFEC2K+9D8J8A7AwRh
	 znJXs9qB/fFargyhsCtbL2F9+gk4o1GYcp0vS6xve9sQm7mwm0w6tIOSR6Jb62zD9gQVV
	 J/ghxYT8AS4c2TGqqiM922LQE6/cJH9BXoQzEnpSDRmKg0dHSwaqlp0Ib5A5vGytjchrz
	 isA/qqjNIbqVbUdfiBekzh6rS4nRFDe0+JvLO01TIMDX5e12n9iNvzcA30G6JO8urXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797461557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=2ihkxbr4MAx6B2aXYzuyDqISyyoeSX9K5aSM7PjrziQ=;
	b=pS7emF9zyAo+Lm8wiYkUkGgaBJQ9fkUAqDxorUlg/19BO74Ynxtfm9SiweCFcgTLoXAb
	 Os5sjn/3x0NuNIrBjvEVj8Wgby6jDtMHULAyZcMqsPc4XbVrh3Mp/YW9dvCjBv1vjQASB
	 2M+eWhdlemoBIOrtuRuI4EMkahgokE4x4/ca77j6zopmeK8yCjZC467ZqW8vZX2B6emHx
	 I58+fijOXC4/wwUHkUrCgK7AYKkYCKcV1lhHxg3eRNv+EY7VF99QsBqySQM5XDPlDnwju
	 tjLUzrk5sUlofzuJV3x+KlfSJhs5OJ/eIYJSuntpZXrRLTcRnGBVx54BiurR15oE0CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--avagin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="DJL/Vnbd";
	arc=none smtp.remote-ip=209.85.160.69
Received: from mail-oa1-f69.google.com (mail-oa1-f69.google.com [209.85.160.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8B6E606A31D
	for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 22:52:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8B6E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--avagin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DJL/Vnbd
Received: by mail-oa1-f69.google.com with SMTP id 586e51a60fabf-4aaa152fbecso152893fac.2
        for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 14:52:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797461555; x=1798066355; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2ihkxbr4MAx6B2aXYzuyDqISyyoeSX9K5aSM7PjrziQ=;
        b=DJL/VnbdAEBnrVyofLDjGN3yZ+p/laDrTVfXtRyNtR68aYUYogoX2BiUpnkvK7L81g
         jlzv44z5uR2SOWtnjNbnNEKCcA0l5UuV4/i3IqKyWzWInP7K17h4CGiy/pXrsIsi5EIl
         zoawC+GdmBb036y5dRnpW3gbN8C4Z+jMFnTzkfQAGwyB7yJEjS5WBfT+vx6c7+LMAK/1
         I32Yb8cT+m1SK8jPy9SvZvZ5CdWNSqKEs/3eT0HozaOTLCf8+zcWwpf5gUOzgw+rxVOS
         efESLEtlV/rNjMLfTT2iOyqx7aqCEjJwuxGV0usiqtJiBz7XVK6vDhwoPNCjHea8/WgP
         iFwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797461555; x=1798066355;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2ihkxbr4MAx6B2aXYzuyDqISyyoeSX9K5aSM7PjrziQ=;
        b=bt/HQMfHUZqK4wyI0BFWdzq6zvQSqfc6LbSG39U1tnUfTZotmDK/BTpb4JTY7jXmtj
         duMHkmU8KUUqaJDNtSgohKakdxw6lau6AZS2NC1ZV1GYIsqzXi0hDfja1IPpKaoHKfUC
         9t//YTn8h+wrz1qi+e0RKkifmOjCAEn1g1Dd0zOkKf4tscvVrauJivMfR8LhPWgBsii9
         daWQHufc41Yujy6lYwuKCslg2uKM1zeIOyMPtY9zsPOz1ssJLObXYNWN4hQRzC9R9Ile
         9geNRhyBB2MTag3+/vQlzh/7Cb/iOWPhVj8Kr7z03LCmyAKcQ6Bux5732mdDOM1JMzVn
         n7lA==
X-Forwarded-Encrypted: i=1; AL+hErG8hDlhNwiYp6c3xE2rHaDf9d5CfSinSqdqfR+XcpHH2QJbcma3DWfA26kbamj0ruBhlJ8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHmG5MWnNZ3L/Fp9w5n5Dc3T5aq8EYcK+GB1BeG0mZX2/vxJhB
	zfb5hUE/00v99FWQt+ri9QHztX2PPZoCzbstV7PKqXhLaZyBdmKBsCsAvCogKntD7HVKWyLPOER
	lDw8rMA==
X-Received: from jaf7.prod.google.com ([2002:a05:6638:c0e7:b0:624:4795:b055])
 (user=avagin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:4f4e:b0:57f:4406:a223
 with SMTP id 5614622812f47-58241fcb421mr2873138b6e.0.1797461555506; Wed, 16
 Dec 2026 14:52:35 -0800 (PST)
Date: Wed, 16 Dec 2026 22:52:13 +0000
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <cover.1797456751.git.avagin@google.com>
Subject: [PATCH 0/3] KVM: Preserve gfn_to_hva_cache on failed init
From: Andrei Vagin <avagin@google.com>
To: Paolo Bonzini <pbonzini@redhat.com>, Sean Christopherson <seanjc@google.com>
Cc: loongarch@lists.linux.dev, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, Andrei Vagin <avagin@google.com>, Jim Mattson <jmattson@google.com>, 
	Yosry Ahmed <yosryahmed@google.com>
Content-Type: text/plain; charset="UTF-8"

A failed kvm_gfn_to_hva_cache_init() currently leaves *ghc partially
overwritten with the new generation, memslot, and error HVA while
ghc->gpa and ghc->len still describe the previous range. Subsequent
cached accesses then fail with -EFAULT until the memslot generation
changes.

This affects both callers that rely on ghc->gpa to decide whether to
re-initialize the cache (such as nVMX's shadow_vmcs12_cache) and
callers that leave their enable/MSR/address state unchanged on error
and continue using the previously active cache (kvm_lapic_set_pv_eoi(),
kvm_pv_enable_async_pf(), and kvm_lapic_set_vapic_addr()).

Cc: Jim Mattson <jmattson@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>
Cc: Sean Christopherson <seanjc@google.com>
Cc: Yosry Ahmed <yosryahmed@google.com>

Andrei Vagin (3):
  LoongArch: KVM: Disable preemption while updating steal-time cache
  KVM: Don't corrupt gfn_to_hva_cache if kvm_gfn_to_hva_cache_init()
    fails
  KVM: selftests: Add test for failed kvm_gfn_to_hva_cache_init()

 arch/loongarch/kvm/vcpu.c                     |  14 +-
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 tools/testing/selftests/kvm/include/x86/vmx.h |   7 +
 .../selftests/kvm/x86/gfn_to_hva_cache_test.c | 217 ++++++++++++++++++
 virt/kvm/kvm_main.c                           |  10 +-
 5 files changed, 246 insertions(+), 3 deletions(-)
 create mode 100644 tools/testing/selftests/kvm/x86/gfn_to_hva_cache_test.c


base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

