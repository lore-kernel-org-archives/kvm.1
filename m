Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798836229;
	b=HmSfBlq/f1fq5jqN+vQYnjRIELGX8EveGSPdwK5kLstHi72D4b7Ua4Db22pWoIz8q3Vq
	 g9KltMiorhaQjITy/fIhTiODQjgr3TWF0j+rfopDZvsPKngNCkkAbHAE6aAfe+tbS05zE
	 cTyuW3SYmnDojEqGQqek5qbZlpyF7w7BVvJmm3kk+sPsUhFbMJel2AsdSIAPEfBd1negQ
	 Rpn5GVuCn2QCIi5j6ZZ9aOE2X3CVHn31aOZBBLFc28QT5+j7bkt/YnsvMIzMCGncSBlm6
	 BDYHPiqIbeprAoMl+fxPWCrWGzOASn0sLd+xSw3Vq14W6ocnqZ5Bh64FehqlKR1jaEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798836229;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=P1e1gBXTZ9OopLaHKP0Tp9/8Uc/73oPD17ux/CESp2k=;
	b=DO/Y1pVpivl0OUiAlxMMllNkHh7jesSzju5y1byg2pHkRvcsrjA4FcacMzFBCyNhj/Lv
	 D8V0D3JUEeYzYPkbBzFWlns+y2XFOeN9GcMSVd3LQiY5BMZYd1yrbBuDTSEO+TVYZ0o3B
	 159jHjwJqGRPknXd6CxHRfXZaRvR7O0nu14hTR0d9RQEpDTlz6eA1MUwuR2dnxLavcsTM
	 0syLOynY/upMxEsMWhnu6RRxGnHpag4HGP9YQs3waeYbdcfKWaojt2AmZKOWiZ0KLZnMU
	 px/uyTNcQqW/I01O57yUbDoaS7bFH0YBhM5WBBuzuqPyAUAGmCASsJwNlgbEdmCWrxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DDOPKd64;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8F23606A31F
	for <kvm@vger.kernel.org>; Fri,  1 Jan 2027 20:43:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DDOPKd64
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DC9D1F000CA;
	Fri,  1 Jan 2027 20:43:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798836229;
	bh=P1e1gBXTZ9OopLaHKP0Tp9/8Uc/73oPD17ux/CESp2k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DDOPKd64SG8kCM/uG3tESizN4AtrBg8yvs/Em4FqHR2wBIXFlwMIbWibeCGZnav7B
	 8EE4LqR/gTYuMplh4rhQcGUTqaQA8UGH4T+Xtts5pixvEw/W396qtfhG0SwTJBLXtb
	 epLhjDDb+O55ABarw6YOUiSHSIpDqtYE+4HcvKvqBAQE1B3dF7z/ESxEIvFJK/qzK5
	 OQaZc9XE9evXlbkXBj64uVpxbeFhyhYJBrkPdIC55Y0NAQNhwfeMG+zuZ/8CeRMf/e
	 2TTHUeWENjXa6b/yuUyiyxyl9PuSW7FRKuB/ClHiwgj9qLYrndhNRATIAjR8caDeuD
	 BpwMPKVodtNGA==
Message-ID: <sashiko-outbox-295006@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 10/12] KVM: selftests: Add nested EPT supervisor
 shadow-stack test
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?RGVubmlzIFJldcOfd2ln?= <dennis@reusswig.codes>, x86@kernel.org
Cc: kvm@vger.kernel.org
In-Reply-To: <20270101-nested-sss-v3-10-ec62e7267cd1@reusswig.codes>
References: <20270101-nested-sss-v3-0-ec62e7267cd1@reusswig.codes>
 <20270101-nested-sss-v3-10-ec62e7267cd1@reusswig.codes>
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
Date: Fri, 01 Jan 2027 20:43:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] KVM: selftests: test_huge_page_split() aborts when THP is not
  configured
--

commit d7ad25d6f811529f096fc82af2c1bb7ff2c7d48e
Author: Dennis Reu=C3=9Fwig <dennis@reusswig.codes>

KVM: selftests: Add nested EPT supervisor shadow-stack test

This commit adds a new x86 KVM selftest covering nested EPT supervisor
shadow-stack permissions, huge-page aliasing, revocation and splitting,
zero-page shadow-stack reads, and dirty logging.

> diff --git a/tools/testing/selftests/kvm/x86/vmx_nested_sss_test.c b/tool=
s/testing/selftests/kvm/x86/vmx_nested_sss_test.c
> new file mode 100644
> index 0000000000000..7e0422420383e
> --- /dev/null
> +++ b/tools/testing/selftests/kvm/x86/vmx_nested_sss_test.c

[ ... ]

> +static const char *test_huge_page_split(void)
> +{
> +	const char *skip =3D NULL;
> +	u64 pages_4k;
> +	struct kvm_mmu *ept;
> +	struct kvm_vcpu *vcpu;
> +	struct kvm_vm *vm;
> +	gva_t vmx_gva;
> +	u64 *pte;
> +
> +	if (!get_kvm_param_bool("tdp_mmu") || !get_kvm_param_bool("eager_page_s=
plit"))
> +		return "KVM splits huge pages only with tdp_mmu=3D1 and eager_page_spl=
it=3D1";
> +
> +	/* Only the first WARN of the kernel changes the taint. */
> +	if (kernel_taint() & BIT(TAINT_WARN_BIT))
> +		return "the kernel is already tainted by a WARN";
> +
> +	vm =3D vm_create_with_one_vcpu(&vcpu, l1_two_runs_code);
> +	vm_enable_tdp(vm);
> +	vcpu_alloc_vmx(vm, &vmx_gva);
> +	ept =3D &vm->stage2_mmu;
> +
> +	vm_userspace_mem_region_add(vm, VM_MEM_SRC_ANONYMOUS_THP, L2_ONLY_GPA,
> +				    L2_ONLY_SLOT, SIZE_2M / PAGE_SIZE, 0);

[Severity: Medium]
Can this vm_userspace_mem_region_add() call abort the test instead of
skipping when the host kernel has CONFIG_TRANSPARENT_HUGEPAGE=3Dn?

vm_userspace_mem_region_add() -> vm_mem_add() -> get_backing_src_pagesz()
calls get_trans_hugepagesz(), which runs TEST_ASSERT(thp_configured(), ...).
On a host without THP, that aborts the whole binary instead of returning a
skip reason, breaking make run_tests and preventing the remaining subtests
in main() from running.

Checking thp_configured() at the top of test_huge_page_split() and returning
a skip string would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101-nested-sss=
-v3-0-ec62e7267cd1@reusswig.codes?part=3D10
