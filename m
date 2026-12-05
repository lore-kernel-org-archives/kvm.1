Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796431740;
	b=NEtdSqJVJNsffC5AOkB4l5N2zPDiXF3/oPOjdxQfXL2RhdFrjFMl3FtkV/3f5Hj9Oj4u
	 NqwZDgUDmT4wjyNauW1TyO5EtIvkFF+g5ULcOl78jMXKLvPx0I5e5shs7ts2Rq/srv2zj
	 begbJqW6tTYoLRIw4ArJfAjODi4QaqoW0pTf7twTvzwu4eJxcL4Vj9YMg0yowf5XS3qLp
	 Z9XIkJm0VCSZjXnnAoIHBc2zDdin7R/KokQFxQx58MFkKFGIr9uiZMd0Xnzo7vsS+Az7Y
	 0dOAFQDM6KFG+lCf0eUalwPXjve3whlPaj9aXKzHBmhIgVMOiZbkBzarf+31TJG3asA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796431740;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=J7SWGQ1ByXrc648KKZxwfqRSpGTOdGmbyoRarYKP0sY=;
	b=IOMUaC4soWuMWc5RoJuLfb52jqbJjNCkN9CJ9YiaruqKDfwCSZsb6/kT3jCzn4EPegy5
	 dSq7+MsSyBLBDmPQxqgPUvt0HxyHLt1cD2MiNwWN6VOfyqGKjtG7jyvEcM7Ifdu9UwQa2
	 vy6orEJD30zyfgbLRH/jTxDg1gxgXw+Ns7yTyegBUjaFDGfUMkH5qURChAnTstfv125gF
	 vjIE2gwaGDd9xiNFa3JcCzv45JifZ9epGPDMVnOxA/qV1Kd1BlvdrV17EyNoyy2Iv1Z+0
	 CHGVlVJ66nCc3IYJJTMTMv6qilOrO1lGooxSLIpvYq/ClR5ISlJkmjSTOXBHMgVqCgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="CxrVaDy/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1996F606A339
	for <kvm@vger.kernel.org>; Sat,  5 Dec 2026 00:48:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CxrVaDy/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8752E1F00A13;
	Sat,  5 Dec 2026 00:48:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796431739;
	bh=J7SWGQ1ByXrc648KKZxwfqRSpGTOdGmbyoRarYKP0sY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CxrVaDy/0TA/o/hCUSPxIptPtS6YxxObqxiygUT8q4NpRo5dXMdhCBHRMXxUo8oZv
	 4ePJIlzNUJHWYYxFU0JTROpzE0dKteboGaQbd4s4+5zjpU78DxZ+aPJWxXM/G+WhV4
	 gL5il5S7Jkzw6BZDoRltQV0ZCj0JJW9d0X4o/7Ror1Iip+XA0Cq+0R+iVLx8SJvWD/
	 Hsp5Fvx0mmlkznK7sTSXxwYQc1fBKMO1z0yVFl3mvCCUdGtuZOq9FEd7mWSv5A4z07
	 ifSF5qx5k3YYyYSV7AqYlHdejEIchM7vIKsJGGly+CatqeRWhH7+Ks5T/hiytpekSH
	 tLE3TM9aL4vEQ==
Message-ID: <sashiko-outbox-250853@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 2/9] KVM: selftests: TDX: Add TDX IO writes test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lisa Wang" <wyihan@google.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261205-tdx-selftests-ii-v1-2-dd9f6b6fe20c@google.com>
References: <20261205-tdx-selftests-ii-v1-0-dd9f6b6fe20c@google.com>
 <20261205-tdx-selftests-ii-v1-2-dd9f6b6fe20c@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 00:48:59 +0000
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] KVM: selftests: wrong io.direction constant in
  verify_td_io_write()
- [Low] KVM: selftests: bypass TEST_ASSERT_KVM_EXIT_REASON in
  verify_td_io_write()
--

commit c106bd4329690dadc8ed9e240cb8028cb7d72193
Author: Sagi Shahar <sagis@google.com>

KVM: selftests: TDX: Add TDX IO writes test

This commit adds a tdx_io_write() helper and a selftest in tdx_vm_test.c
that checks valid and invalid TDX guest IO writes.

> diff --git a/tools/testing/selftests/kvm/x86/tdx_vm_test.c b/tools/testin=
g/selftests/kvm/x86/tdx_vm_test.c
> index 6ab8ad52bd4ee..07bfaad422fe6 100644
> --- a/tools/testing/selftests/kvm/x86/tdx_vm_test.c
> +++ b/tools/testing/selftests/kvm/x86/tdx_vm_test.c

[ ... ]

> +TDX_TEST(verify_td_io_write, guest_io_write)
> +{
> +	struct ucall uc;
> +	u32 port_data;
> +
> +	vcpu_run(vcpu);
> +	TEST_ASSERT_EQ(vcpu->run->exit_reason, KVM_EXIT_IO);

[Severity: Low]
Could this reuse TEST_ASSERT_KVM_EXIT_REASON(vcpu, KVM_EXIT_IO) instead of
TEST_ASSERT_EQ()?  The shared KVM selftest helper prints symbolic exit
reason names via exit_reason_str() on failure instead of raw numbers.

> +	TEST_ASSERT_EQ(vcpu->run->io.port, TEST_IO_PORT);
> +	TEST_ASSERT_EQ(vcpu->run->io.size, sizeof(TEST_IO_DATA_VALUE));
> +	TEST_ASSERT_EQ(vcpu->run->io.direction, TDVMCALL_IO_WRITE);

[Severity: Low]
Should this compare vcpu->run->io.direction against KVM_EXIT_IO_OUT instead
of TDVMCALL_IO_WRITE?  KVM populates io.direction with KVM_EXIT_IO_OUT from
the KVM UAPI, whereas TDVMCALL_IO_WRITE is a TDX guest hypercall argument;
the assertion only passes because both happen to evaluate to 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205-tdx-selfte=
sts-ii-v1-0-dd9f6b6fe20c@google.com?part=3D2
