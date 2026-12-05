Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796432252;
	b=I2kCEfjyZquo0BW49LFKGHcFXvV1YrpnmOQeqge0987SlLlNbfqPJ6D6pGp1Y8zNfxSq
	 uVqDLJAlVgXizGwzrcYpWM7la5pl/UXcZnxVZ7zAQ4ISgilGc6EbhTSm+GEH2fhDHCd7b
	 cCfiVjERdI0fynXBDAuhpmW91yBfvh9hTbNeSJ/0irOTrkKEI743ab+7GE6BXWd7YlybM
	 CR/BC07WTNO14EcMpaz3jzsRgVZZqQJj0xU6TzYJjUpt+TQXDnjNCDzwRdHkGYwxw0lpS
	 tRscuSFMxyC2r2F1hWwJHjC+XzQMeKgao1WHHC8UdYugUwqCw/iKZpJAN59ypUKKtHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796432252;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=vjOpzSnzQwMHUsjdKc2JIzpMK6K54zZba8TdZLy8IN8=;
	b=hrxdnZ9FUGDji3GRVc3WEFIRoLMu9Q27vLCr6Urgy6p5iBJ19Y7gLpWXlX5kXdGNXAl/
	 fvQWgtWRtT3QbtxTtt/yn3xbynvmEXlKTXXIGbNiKyde92kpcjrRkVqk9SvC4IU4x0Id7
	 sNB+S4xuepN0gaU4+E0nVHGBV0ooFCoM2jCsnCY5ucA5fvcJPngWt5CxjTLvslVWO+Qm7
	 E0CUvCx1tbeO16WEEvlmo+LEMZ7Rn2fqZ+atQS8Q/nuvy6unt8A7ZSnL8X1e9+97pehVQ
	 slNEJLRIMrr9RtFsieHOqV+rK6bhCLWPoW+aOWp1CCdyu4yef5aw5HhCqoZLhxYIL1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fEPcHg1/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BC5A606A322
	for <kvm@vger.kernel.org>; Sat,  5 Dec 2026 00:57:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fEPcHg1/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CBFC41F00936;
	Sat,  5 Dec 2026 00:57:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796432251;
	bh=vjOpzSnzQwMHUsjdKc2JIzpMK6K54zZba8TdZLy8IN8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fEPcHg1/Nt0IRPxUaTdSiWuDlbD96N7pnHCpYq+trg9C1KoudOhiVr+ixy2hcYnJM
	 ox3IVTXI11yyfx/PreLjiPZhYfEQSapSnIm1scqAox7kdHhqYFAz1j5q0remlGLfeT
	 bHw24RPZcZ8qfyjmNRSjkvy5tHLKnyOW1zbvDNh3oXgz+WRp/aB1UB+8EuiaLo+Lql
	 2qMCQ/n5bFsuxQyGXAY/f6eizqZSxVmTyQdOomAdrvFOsoNbDL+YOoONlwz+bBx00x
	 +orG9Ph1vYHwI0zaEYuqD+x8wrra7aahb13dBQDtH9hPsHGCQRkK674fs1BKkkw58v
	 +IT/sJulIsU5g==
Message-ID: <sashiko-outbox-250861@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 9/9] KVM: selftests: TDX: Add TDX CPUID leaf 0x1
 test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lisa Wang" <wyihan@google.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261205-tdx-selftests-ii-v1-9-dd9f6b6fe20c@google.com>
References: <20261205-tdx-selftests-ii-v1-0-dd9f6b6fe20c@google.com>
 <20261205-tdx-selftests-ii-v1-9-dd9f6b6fe20c@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 00:57:31 +0000
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] kvm: verify_td_cpuid() only tests vcpu->id 0 via single-vCPU
  TDX_TEST()
--

commit 351b7289ac815b3b7bcacb25440b065cf62ca0fc
Author: Sagi Shahar <sagis@google.com>

KVM: selftests: TDX: Add TDX CPUID leaf 0x1 test

This commit adds a TDX selftest that runs CPUID leaf 0x1 inside a TD
guest to check KVM's TDX CPUID/XFAM setup and vCPU ID initialization,
along with FMA and AVX feature definitions in processor.h.

> diff --git a/tools/testing/selftests/kvm/x86/tdx_vm_test.c b/tools/testin=
g/selftests/kvm/x86/tdx_vm_test.c
> index 80d1cb1f8d1ac..5de0ffccf0753 100644
> --- a/tools/testing/selftests/kvm/x86/tdx_vm_test.c
> +++ b/tools/testing/selftests/kvm/x86/tdx_vm_test.c
> @@ -255,6 +255,51 @@ TDX_TEST(verify_td_mmio_read, guest_mmio_read)
[ ... ]
> +TDX_TEST(verify_td_cpuid, guest_code_cpuid)
> +{
[ ... ]
> +	/*
> +	 * Verify KVM's TDX CPUID/XFAM setup (KVM_TDX_INIT_VM) and vCPU ID
> +	 * initialization (KVM_TDX_INIT_VCPU) through guest CPUID leaf 0x1.
> +	 */
> +	TEST_ASSERT_EQ(eax, supported_entry->eax);
> +	TEST_ASSERT_EQ(guest_max_addressable_ids, supported_max_addressable_ids=
);
> +	TEST_ASSERT_EQ(guest_initial_apic_id, vcpu->id);

[Severity: Low]
Can this assertion catch broken vCPU ID propagation in KVM_TDX_INIT_VCPU
when vcpu->id is always 0?

TDX_TEST() uses vm_create_shape_with_one_vcpu(), which always creates a
single vCPU with ID 0.  Comparing guest_initial_apic_id against vcpu->id
then passes even if tdx_td_vcpu_init() fails to propagate a non-zero ID
to tdh_vp_init() or EBX[31:24] is zeroed.

Using __vm_create_with_vcpus() to create a multi-vCPU TD would exercise
at least one non-zero vCPU ID.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205-tdx-selfte=
sts-ii-v1-0-dd9f6b6fe20c@google.com?part=3D9
