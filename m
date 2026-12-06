Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796597049;
	b=oaa2Ngr4TdTeZ3XDSUW/4ZsBZ6VODDFKxjPVm3NTAdiseq6eA8FuXedFpyywQLIzxaW5
	 +W4/GrJ4qPq7Lf+cT9pHCPEmGH4IzAumt4ZEulOayk21HtacYC4KYz4QmbSRYbLqKOvov
	 bZ6UGQRHWldSUlrWwFKwVhE5F1PysiUb8R8panMWi4VYP3IWvlhcP0nu9oQphHPuH+Aae
	 189M67UKdzd4HtCVk/bDsBf5b2WAaPjqipt4Z6/b7DXjq2mriKQaIQ6QQW3R9j90K9NK0
	 yLVu0f40KCfBhNKsDK/CJzYz2BAdXaBLImhbAqAmGUtto2dIV1xjI5xgf+uRlEvPKSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796597049;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=VblDwNTNUR/Ey0wBFca7GHYipEJIIJBOxfcBOhpGO6U=;
	b=k8BCgEeZvuprcX7y0SUBIpfpgwceBS0MceWVAgAiPBIPOs6Gz+Mq1C7++AMkUGmGs1sK
	 oJ8TisZKuhEhWhAte0IJetnP2R9htPvQSAgi2wkOuY+oq+2qbM1l+11en+sp03UclMRQp
	 mqqovZ5HI3rBm4+k4dsiyWH8FaYYkqJ6h77+8lWcsTWiyRZVWsduV5S63FTUyD/7zl5HJ
	 dFG2arSj4q9XkZw/X29LaW5UoEjI73jueN5FIzEwJG0RuEueliZ3AA0YeiSEYyhD6fwYS
	 S2TKB3RDpeX4yaWMIjTUkdrZWVnOMEQVd0X1AbajffAj3gmmf/Y9dFL7ihI4YpAkE3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wqyfk7wO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29278606A31F
	for <kvm@vger.kernel.org>; Sun,  6 Dec 2026 22:44:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wqyfk7wO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 965BD1F0092B;
	Sun,  6 Dec 2026 22:44:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796597048;
	bh=VblDwNTNUR/Ey0wBFca7GHYipEJIIJBOxfcBOhpGO6U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Wqyfk7wOrleFrycogpMUH1F7IpH440UbyNYyiwGqsU73uKQcoZX5KIPcap7D3g+3/
	 odPPMO6bNgcIRy6suYPk27O00oUOj4zRIAA0wOXfpRaFh/4oNlKpJTXPypHRMIQFbs
	 owYLzu6xRRuSUZgbB4ruqBGIzT6VRtjLYdPCo+WVZiPWMo7sppGFX30q01aS0V0Eex
	 puX0LhGt5e1MtJMT/QDKUxXGeBPncp7KgueBfgcpKEt1crvaXphz5s7ukUQrqbbBmO
	 h+2TDHXfshPTr92iWK78aBXOWQvNLtRytm2xUYXSnH0BqdOBf2H7CIlgnlv7DspyJA
	 hi7V+ZpV0VBvA==
Message-ID: <sashiko-outbox-252968@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 08/10] KVM: selftests: Add nested EPT supervisor
 shadow-stack test
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?RGVubmlzIFJldcOfd2ln?= <dennis@reusswig.codes>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261206-nested-sss-v2-8-851d1ce6f418@reusswig.codes>
References: <20261206-nested-sss-v2-0-851d1ce6f418@reusswig.codes>
 <20261206-nested-sss-v2-8-851d1ce6f418@reusswig.codes>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 22:44:08 +0000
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
- [Low] KVM: selftests: hardcoded 32-byte user-mapping window for
  l2_ret_only()
--

commit 6efc6adb660f43a6ba3222042c8e547a00d72e39
Author: Dennis Reu=C3=9Fwig <dennis@reusswig.codes>

KVM: selftests: Add nested EPT supervisor shadow-stack test

This commit adds a VMX selftest verifying nested EPT supervisor
shadow-stack permissions (EPTP bit 7 and EPT bit 60), shadow page table
isolation and revocation for 2M leaves, shadow-stack reads from
never-written pages, and dirty logging of shadow-stack writes.

> diff --git a/tools/testing/selftests/kvm/x86/vmx_nested_sss_test.c b/tool=
s/testing/selftests/kvm/x86/vmx_nested_sss_test.c
> new file mode 100644
> index 0000000000000..2efca0136ba75
> --- /dev/null
> +++ b/tools/testing/selftests/kvm/x86/vmx_nested_sss_test.c

[ ... ]

> +static void test_shadow_stack_read_zero_page(bool eptp_sss, bool user)
> +{

[ ... ]

> +	if (user) {
> +		user_stack =3D vm_alloc_page(vm);
> +		make_user(vm, SS_GVA);
> +		make_user(vm, user_stack);
> +		make_user(vm, (gva_t)l2_ret_only);
> +		make_user(vm, (gva_t)l2_ret_only + 32);
> +	}

[Severity: Low]
Can the hardcoded 32-byte window for l2_ret_only() miss a 4K page crossing
and fail the CPL 3 subtest with #PF instead of #CP?

l2_ret_only() calls vmcall() after its inline asm push/ret without marking
the fallthrough unreachable.  Because vmcall() in include/x86/vmx.h clobbers
all five callee-saved registers (rbx, r12-r15), the compiler emits a
callee-saved prologue before the inline asm.

With build flags such as -fcf-protection=3Dfull or frame pointers, the code=
 up
to ret can exceed 32 bytes.  If l2_ret_only() crosses a 4K page boundary
past offset 32, the second page lacks PTE_USER_MASK and CPL 3 instruction
fetch faults with #PF.

Placing the push/ret sequence in a dedicated user-mapped code page would
avoid relying on this hardcoded offset.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-nested-sss=
-v2-0-851d1ce6f418@reusswig.codes?part=3D8
