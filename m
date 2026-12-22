Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797940572;
	b=Uu251KSBcZH1+1A15fAbuRWZxLPidL+MIZsik9xShUiAetjT2A+pndg+vNMvMYIRRgZA
	 veZ91RCIhE54UcOWl+Gez7nTVmaTscMlWXTbpZIAlrg61FuFxeuROIRTj9n/utIsIJ/BX
	 93CAxhYGdJqBf80a7XbC46GNslY+lPOrb4AZF8aGJtdtqDydeKkGE1ItTL816rbHDdcDy
	 KPvYHeqbPsQ3a2AhDhlzpHcu7/RhUMNURw366NeXZ3IvAylB6vzu3OYu9KVAcM5M9I4+q
	 3yecyZ1MgtIfPC8r5oB2MRzadBNdQPMN+XIaNJy6NNW+ZvHx8TgnfnJAdPTbG9GGXhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797940572;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=i5AvCbfMvdrMx+mGAt+JabDIrpuz51OMtaXVhgTn3qU=;
	b=dU3NpWWWm0whdDUbf9uPhA0b+moECNaiMBUOSkdwbpbpwtfIVIICC41Pg1Z+HJVaETOu
	 DY+McIIbieP6EzGzhmcOKmQrkDbd7OcbMMdUxeXzn9xaOP0DuL8LX2mBmp1LN11O/MweU
	 EHAoRgxL94h4nIrtJ36oJSwnHL0+kAyH31LIggazSNlLh8z+pp8/bN8akQUZOWovh8E6K
	 7ku2YJnCkJauYVFDV1LW/ommRRvIMBK5HqAyOMYTz6iLG5psZgmFIU/lN7Cs2EBiGWkmD
	 2AZHNzWjHrHiN2C3STQvsX9E9wBijZ7zwqq3DlaEVPLX2p2PoXWRq9zt2o8iQy8VkOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I2D40KUM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B253606A68C
	for <kvm@vger.kernel.org>; Tue, 22 Dec 2026 11:56:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I2D40KUM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7FCA1F000D9;
	Tue, 22 Dec 2026 11:56:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797940572;
	bh=i5AvCbfMvdrMx+mGAt+JabDIrpuz51OMtaXVhgTn3qU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I2D40KUMKNAHbOCWhaA9JZq4mVrjbU9sJD3Z8Rr7fedxcpCXneJcjUdpFYpacnd5x
	 c8gy10h/k11nc43h0hJaUnBByPi7McwNgI7QCDPZ6fxLheOO4gLjtv+UZGHFvz27yU
	 kQk+ask27JrtvAuS7/DuxxoqbfPxqvQ4nqdjaYyg+CjhG0ZAlrhuVdSMVIrLmy30pt
	 cBty7ehdmcrtTQJNYWEdP2C/jy06W5H2I8pWbJDcwQPnhKa3nvr80UZI9OHUS1Hzea
	 I3eXpTHg55CTF/opLRf19h9o2lzB+GoDZuwsPFkckacGsATRvLMx8lqHwyycWkaQOO
	 laUbK4w/eTB2w==
Message-ID: <sashiko-outbox-284231@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] KVM: selftests: Add a test for NMIs pending
 across SMM entry
Reply-To: sashiko-reviews@lists.linux.dev
To: "Amirmohammad Eftekhar" <amirmohammad.eftekhar@cispa.de>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261222114817.2449710-3-amirmohammad.eftekhar@cispa.de>
References: <20261222114817.2449710-1-amirmohammad.eftekhar@cispa.de>
 <20261222114817.2449710-3-amirmohammad.eftekhar@cispa.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 11:56:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: selftests: fold narrow SMM NMI case into existing
  x86/smm_test.c
--

commit 04ec8b6efe05233349c1fed47e2c8e4d69c2a7a2
Author: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>

KVM: selftests: Add a test for NMIs pending across SMM entry

This commit adds a new x86 KVM selftest that queues two NMIs and an SMI
before KVM_RUN and verifies that the guest observes exactly one NMI
after the SMI handler executes RSM.

> diff --git a/tools/testing/selftests/kvm/Makefile.kvm b/tools/testing/sel=
ftests/kvm/Makefile.kvm
> index 68da5c6cdc438..93677f0ec396b 100644
> --- a/tools/testing/selftests/kvm/Makefile.kvm
> +++ b/tools/testing/selftests/kvm/Makefile.kvm
> @@ -125,6 +125,7 @@ TEST_GEN_PROGS_x86 +=3D x86/save_restore_pf_stress_te=
st
>  TEST_GEN_PROGS_x86 +=3D x86/set_boot_cpu_id
>  TEST_GEN_PROGS_x86 +=3D x86/set_sregs_test
>  TEST_GEN_PROGS_x86 +=3D x86/smaller_maxphyaddr_emulation_test
> +TEST_GEN_PROGS_x86 +=3D x86/smm_nmi_pending_test
>  TEST_GEN_PROGS_x86 +=3D x86/smm_test
>  TEST_GEN_PROGS_x86 +=3D x86/state_test
>  TEST_GEN_PROGS_x86 +=3D x86/vmx_preemption_timer_test

[Severity: Low]
Could this test case be folded into x86/smm_test.c instead of adding a
new standalone binary?

x86/smm_test.c already checks KVM_CAP_X86_SMM and sets up SMRAM via
setup_smram(), and this case needs no extra prerequisites.  Adding a
helper with its own VM in x86/smm_test.c would avoid the build and
runner overhead of a separate binary for one narrow scenario.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222114817.2449=
710-1-amirmohammad.eftekhar@cispa.de?part=3D2
