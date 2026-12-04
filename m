Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381359;
	b=fyzVQhWYKACugTR7QGjtiWvoBm2FcfRczEPmezKLFHNvcAjLHB6JI9bKWKldBGIgZUSL
	 GrDRBy8BAAPlRv3kJ/60CaLsAUDQueoQtjcazokUyJgbtnJSl15oaxkWeNG9Cw5Ietq6b
	 orp9u86mAxOs7jQSA3HvJWe8mEIsFPHFvew5wg4RfUMkUNhJk0AgMPhmqrnzPHruC8Kci
	 +i/O5n7i+qoD/WLfW3MNsZHU6u5yF8tj7YehW+Vs0kEbtGQZZXjRShpvRF1q57af3UKM3
	 AMJNLoeaL8aPVWycPfQdvlaPBvyVvA67WIvs8RhgojUw9NK6rkZUQaCbkQmATt51bMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381359;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=q0n75DOSMSzUZmURDmSXgeeMi+N5neriIhCY8HAAulQ=;
	b=EKQTcOtnAGcQb2+qrvm6Wpd2s3aMCALgjNz58cbqh7JCzDOx4GeudWnqyxNl/yWAitZQ
	 oo4+P54cidLDrTnk6VLBkVZASvD5sNOnyXpqnXUFw4jDviQFXO90Jba1XmYtb3seyb+gW
	 hklJ4qbAJ85sMil0bdiskWHNMhksknUHiHNV53QLiw6fncL/TV2LGbvha47aQqAoVA5WT
	 VX041sQom7Z2IZhgE66Z4vZggkzeZZmHU98vcmbXYYdF60GdDcv4eEfC8OV7c0HhQ8QWC
	 c3lncU2gcYi77SdwjWqrw4Wwg3b4WvgM0bfVw7IhldpYk3yq1sRNjuNEX/Ga0KpH/9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tbeUxGiS;
	arc=none smtp.remote-ip=91.218.175.161
Received: from mta0.migadu.com (out-161.mta0.migadu.com [91.218.175.161])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A327606A33E
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 10:49:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A327606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tbeUxGiS
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=DiU30XldxAlntVbIIeFJ+OmbxiJQ/0BVsmmfGhohUik=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796381356; v=1; x=1796986156;
 b=tbeUxGiSO437IPo+otw3FxVxqrfWpJlXYovbgIrtBKwrqLLCgzRmuppDl3fCb0bAP4XNpLaK
 DYIpllWdu1o22XypyZFBXc+LkywVXtH0ZbO8YZsDaepxcpXREs2ofMFglsL6jAUcRVBxrSI1Vi4
 7Mz9bEuBcEINJvPrPFfg5AQg=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id bec7d48b4780af29;
	Fri, 04 Dec 2026 10:49:16 +0000
X-Mizu-Trace-ID: bec7d48b4780af29
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Vincent Donnefort <vdonnefort@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	James Clark <james.clark@linaro.org>,
	Fuad Tabba <tabba@google.com>
Subject: [PATCH 0/2] KVM: arm64: Fix PMU counter overflows for non-protected guests in pKVM
Date: Fri,  4 Dec 2026 10:49:09 +0000
Message-ID: <20261204104911.2797512-1-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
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

Hi folks,

A non-protected guest in pKVM loses PMU counter overflows. When a
counter overflows, the host sets the counter's bit in its copy of
PMOVSSET_EL0, and the next lazy state sync overwrites that copy with the
hyp vCPU's stale one. The guest then takes no overflow interrupt, or
takes it with the overflow bit clear. Patch 1 leaves the PMU registers
out of the sync.

I went through the other writes the host makes without first syncing
the guest's state, and they only touch the timer registers, which the
sync already skips.

Patch 2 adds a test case for counter overflow to vpmu_counter_access,
which fails in pKVM without the fix and passes with it in pKVM, nVHE,
VHE and NV. On a host with more than one PMU type, the test needs
James's fix [1].

Based on Linux 7.4-rc5 (fe6ff8d5d675c; also applies to kvmarm/fixes
012e4bc01e339).

Cheers,
/fuad

[1] https://lore.kernel.org/all/20261125-james-kvm-pin-pmu-test-v1-1-c3ce989233fb@linaro.org/

Fuad Tabba (2):
  KVM: arm64: Don't copy the PMU registers between the host and hyp vCPU
  KVM: arm64: selftests: Test PMU counter overflow in
    vpmu_counter_access

 arch/arm64/kvm/hyp/nvhe/hyp-main.c            |  12 +-
 .../selftests/kvm/arm64/vpmu_counter_access.c | 214 +++++++++++++++++-
 2 files changed, 224 insertions(+), 2 deletions(-)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.47.3

