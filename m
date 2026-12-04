Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374097;
	b=Sj4UXR0st5Ah3+UbseRZHB/IHyEIdwuX73TfMAwYdMBS3fKeXk/XiLe3yjoEpAkMZO/E
	 CMLfCab2Uk2KFk/j9s8VtXz3GysZB6flLon8lVLA2dMfMLjHa/5qjSMeIn/ALVHaM8cfw
	 m529AGA9eEMUzIc95SGbyTT0OpAZK9pu0wY9uVYcUdyGTmXAwfPwiyp1UYj7aI4lgbLaG
	 IeDuuM6j35/A3j3Ui9A7blKa8EWsN9HiSesRTuDbsORfdKOxAdJA7fZ/mEHSw+//Mr20H
	 Yo/nRijLn79on/HXPA569l5VJxY1SZXfuh2GLj7KyO9EQ9uqTJg/d+dH0zZ5h9X1MuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=KHQKVs8Dmd6T9olc3xYyL8pxqerAAqj+0VSRLpfJqR0=;
	b=ehrWa/jc4hXPacEQjt5Zt7bNnsCzCoO7SxnaOXy0mWmAMA1wXBpvSh6asO8zqFaB5t+V
	 81BqMD0VIbAciPYZ67unpIKuugUKumUkvgg6wGCcbcKrUuuCeHbjep9FOvlNA8gnDC6L7
	 TTtW/k3xo71aoFVCXiDOgbhg2BzFKA1I896IuhD5WsbVlcGUj6hPPtkofFA0Udr38B1R3
	 Kq1qViy3Irk3KZTbfVDwAQBGow9Ed6khKFnv3OvLgWQx6+CuCzzBDeoh5epNkimKxlQNs
	 D2U9px4rhdG7iU+B/EHkVZacJ+7w27DMSQBpV/8L5bDkP2coVotepFCCxKRLmBlnXoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=BBYCZKXH;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AB4D606A687
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 08:48:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AB4D606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=BBYCZKXH
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-492f0a1b685so595252f8f.0
        for <kvm@vger.kernel.org>; Fri, 04 Dec 2026 00:48:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796374095; x=1796978895; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KHQKVs8Dmd6T9olc3xYyL8pxqerAAqj+0VSRLpfJqR0=;
        b=BBYCZKXHGuQSmV7N5cY7UJmWoeoV0MI7K9Cd0juweEbFOwiA1nF9QDmr8GWoyqlaj1
         stR1FAVSYKc6dzv0xFFHCme4Z36OGFME1PXjbhiBWQ1SqvDHVxWN+lAWi9/PpyyVXroD
         1t8KIsh/5ZbCQSeejv9mWljLV/eDgOh13RfsadeRyo4pV1fUOVCPvCFEAZCm+984x6cN
         pyaE74fqvDIkIDuabBmd7fCqnFvKVE5b8JQbVTfUHwqr0McLbMwcdwAuRGlDOhpzCeQo
         gYklJ2/c0nnNvYEiXg6DDMIlirHULFxmDEK4ePNJRRwPdlkKrSpW8sQtloHDaW4meeqs
         MNDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374095; x=1796978895;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KHQKVs8Dmd6T9olc3xYyL8pxqerAAqj+0VSRLpfJqR0=;
        b=BppVOh9nOv3fyfnjj+NutUyk48gXDMGyFZqhDq0s1spVCkLoaWEkWi0YtEK8LkX6Mb
         lBr8XN2/NMIiujGfUNsaI4yPC7DUUjI/v0cOm84zhjpTtskr6aqTrQwgkMh4WEn3Bt2f
         9gI8Kr5No5TKI4BEYdCAEV3VgkPMEsnusoyhjoiK1oZ2uMBWSMCF+FPTFEf4pY+BemU2
         Q28ZuQ9e9wUMy4JkKKzvpEgafWZP27DbuqWXOW5R3P9Wq5Nxflv4ECHupYgq+/tgHRfo
         HL4pwI31v2BlZj+9W3PmptcS37iJRTkf4YJNjWOVk1e82ylpgYAKeQNM7QxDjqVLUfFQ
         09Zg==
X-Forwarded-Encrypted: i=1; AL+hErHhrDG2w57nxUpocuQXpV122L4hQdKe3ne6qZevJqP/Lif6Cw6MSb7YrKObHkMVZu9QcC0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/4VJgrXmlKdMAByqilXY0BHwSAx8u+Nq4fy4pnLe37oPGbQHtt
	R4f6I52w86h5TYh1YSyd1vrSBXkxLKrEt2ueYnyCFimDZVEuCXO6I001imaPTmrXtJg=
X-Gm-Gg: AZFdTZde0GLry6E7XRbqSb/NpGmD/ilYbo69WLwhaT0oihNDIb+WNbwj+WGCjxa3Id1
	J47W28F+uiY+zUpgemqtQpS17JYZXubZFCK8Lkn+jzckATGJXjmCzcWFArhXm+mo/xCI9B5hrbf
	4Lfe4lElIl7dhL+Nh6GWRaHoVC+jKSeBEmO4voTqCplbbu8RieJFDjxmwulLjjjEFB4OyDpFnAw
	K7STjO2HHz+sIWKU2B4K0uSGPVLaajgZAhJmkIdDEDN+Ux5EexoBFS50Ia+90WOMD65ipMt0U90
	4xOLbOJHXfOoi+zJS/+HNCldsvWnL33UFUFsYOMHtwwnCxWGQyiESwkNdr88HDjxcPum0FGNc7G
	UUCyIUfAkA22EEcg5VoHkS8hA332LSL33XdKK0ZxwV5yhKTNhEZgPquZYpzPa7U6YhQ1pD9VHG6
	X6CVTDfJqplDKH/xghp0jWw0qRMxaJTIvyqMJw9AKqvcKk5or3fUrEd8iYoEYi746GrAR5r6mP4
	XtnLzIaH/8DfGgelKiWlrIjrAI5LmjTuvXR3cn0aAlHUgp9v6d3FN8a8VL7hNTIXZGeZCvhsGMg
	pstAdPGrQRg9eoVmVs0=
X-Received: by 2002:a05:6000:387:b0:48f:d7cd:a5af with SMTP id ffacd0b85a97d-4d1dcb0ce87mr2644412f8f.0.1796374094905;
        Fri, 04 Dec 2026 00:48:14 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d168a63852sm4003744f8f.0.2026.12.04.00.48.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:48:14 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Subject: [PATCH v4 0/9] KVM: arm64: Fix kvm_reset_vcpu() and SError
 handling for nested virt
Date: Fri, 04 Dec 2026 11:48:04 +0300
Message-Id: <20261204-double_exception_v4-v4-0-523921511673@pereq.eu>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22MQQqDMBQFryJ/3UCSStVepRRJ4rOmlCj5KoJ49
 ybt1uU85s1OjOjBdC92ilg9+zEkKC8FucGEF4TvEpOW+qa0vIpuXOwHLTaHaU5yu5bC1nUDWfW
 qUYrSc4ro/farPp5/5sW+4eacyoY1DGGjCW7I02k0KXQcX8vrhkSiAAAA
X-Change-ID: 20261203-double_exception_v4-b889e07f1911
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Marcelo Tosatti <mtosatti@redhat.com>, 
 Rusty Russell <rusty@rustcorp.com.au>, James Morse <james.morse@arm.com>, 
 Eric Auger <eric.auger@redhat.com>, Sebastian Ott <sebott@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Dan Carpenter <dan@pereq.eu>, 
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0

Our formal proof work at Pereq found a way to trigger a WARN() by
injecting two SErrors.  That single patch evolved into 8 fixes and
a self test.

Changes in v4:
  Remove a pointless comment from patch 3.
  Add Steffen's R-b tag to patches, 3 and 4.
  Fix a Sashiko bug in the selftest.

Changes in v3:
  PATCH 1: KVM: arm64: nv: Use a vcpu request to reprogram the PMU
  This is a new patch.  Sashiko found a sleeping in atomic bug.  Move
  kvm_pmu_nested_transition() to a vCPU request to fix this as Oliver
  Upton suggested.

  PATCH 3: KVM: arm64: Reset SP_EL1, ELR_EL1 and SPSR_EL1 when resetting a vcpu
  Do this in kvm_reset_vcpu_core() which is the shared helper with s390
  as Suzuki Poulose suggested.

  PATCH 6: KVM: arm64: nv: Replace a pending SError when injecting a new one
  Improve the commit message as Oliver requested

Changes in v2:
  Added 7 new bug fixes and a selftest.
- Link to v2: https://lore.kernel.org/all/20261125-double_exception-v2-0-224689d8a764@pereq.eu/

Included in v1:
  [PATCH v2 7/8] KVM: arm64: nv: Re-inject a stored SError after the exit is handled
- Link to v1: https://patch.msgid.link/20261123-double_exception-v1-1-cd82b59a232d@pereq.eu

Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
Dan Carpenter (9):
      KVM: arm64: nv: Use a vcpu request to reprogram the PMU
      KVM: arm64: Drop an incomplete MMIO access when resetting a vcpu
      KVM: arm64: Reset SP_EL1, ELR_EL1 and SPSR_EL1 when resetting a vcpu
      KVM: arm64: Discard a pending SError when resetting a vcpu
      KVM: arm64: nv: Discard nested SError in kvm_reset_vcpu()
      KVM: arm64: nv: Replace a pending SError when injecting a new one
      KVM: arm64: nv: Don't deliver a pending SError to the wrong guest
      KVM: arm64: nv: Re-inject a stored SError after the exit is handled
      KVM: arm64: selftests: Test that a vcpu reset clears the vcpu's state

 arch/arm64/include/asm/kvm_emulate.h           |   8 +
 arch/arm64/include/asm/kvm_host.h              |   1 +
 arch/arm64/kvm/arm.c                           |   4 +
 arch/arm64/kvm/emulate-nested.c                |  18 ++-
 arch/arm64/kvm/inject_fault.c                  |  10 ++
 arch/arm64/kvm/nested.c                        |  16 +-
 arch/arm64/kvm/reset.c                         |   5 +
 tools/testing/selftests/kvm/Makefile.kvm       |   1 +
 tools/testing/selftests/kvm/arm64/vcpu_reset.c | 211 +++++++++++++++++++++++++
 9 files changed, 262 insertions(+), 12 deletions(-)
---
base-commit: adcad7f4e6332cff3d6d7165f41584899f598534
change-id: 20261203-double_exception_v4-b889e07f1911

Best regards,
--  
Dan Carpenter <dan@pereq.eu>

