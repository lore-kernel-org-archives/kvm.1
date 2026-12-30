Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798589938;
	b=A89Sb33fxDN/v1K8cvR21fStztdzVaF1kMPcVtN3K/+codHOXwScJDnW0TfBF2ULhcWL
	 /qOVqrtaiHfrWFlTECO/0jG6zr8Ww9e8db67c/PgKEn3BPb9z0IdM8/gHQ8JfQhtnwR9N
	 8Ju2Zez7tZrxxvjU1N0SMwwOskiw837HMy6f2CGrE/nD1y1JRv2h/1nl+KsSWyMNVNAvE
	 LB6gXoLtBrykXgBe1GBG4MUCfmwkMcD+ushjFKtUmKN122scXbE+bzYx5OnlMVnghKCqB
	 9rQQU7wGPIT1mKBzexthXOXbXZPJI4MLRS9UGTr/ang9D7BDdwy750VQJpoQ1PZOgOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798589938;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=A3rBt3vjnG5Dw+rxFoS9Tri3be7MMis6dIi6uxtvphg=;
	b=cGqMNtKbEqUe1SkSyDgOB10WMcwERvFYBkjNqgtU5c7mLiY6MkUjlb/RYoQfyuGb3X5Z
	 pkCCgy1XtIKAbyyCkNNCruCViMrF4erXWMFLo7+Uh2VqkfhHtw8Hff3FlWX4huFtV4eEa
	 IuL46kdacd4N+qA5dh8RfB8ogEOvlrZiqtJOY58biWk/DmvS2LhT5Y5pr9hGQTeiSu757
	 db0V5PsLVhSQDpx9a3YaWeJ66lLIPY4+mOMSeVUHd6L3dBL6nVQzVmszim558MT/z0On3
	 kP4kuB8np9ArK4thOLXaZsokxlO7ClrFx0zxa4cFa0bziU+3XHkAxdAtd5WBijCD0Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MIiGEHCF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73794606A31F
	for <kvm@vger.kernel.org>; Wed, 30 Dec 2026 00:18:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MIiGEHCF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1E971F000D9;
	Wed, 30 Dec 2026 00:18:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798589938;
	bh=A3rBt3vjnG5Dw+rxFoS9Tri3be7MMis6dIi6uxtvphg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MIiGEHCFo7yI/xUq5+KowKR5T8NesGYh+7sf0Uv3+WL8xxp2jFg9THrLqzV2wIANm
	 1RJuZPJjWeahdDrYg7Jwy4aOeyO+9BJThqgao5tdIREjHlCxPxZdjx/xNoRlQuQFGN
	 KddOFzjlymlzjEVlvIJ4bPQ+/R0AKozv6IAMl1NH/yVoF6QGD4zLVvPe6GqV4BLbMk
	 gqPJDbTBuRhixwxt2eNMiibIrSc8/z7j4S8eYMzCvM+hRDfSRxn8qOoflenoZ/mtzc
	 /7hCnonz9eIfNgL4MgJtwQcf/OMd+Xp4T9xAjhwgzyxQvxWW1VtxLVAGZy8doVTENn
	 Q91QSt7qlusEA==
Message-ID: <sashiko-outbox-292189@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] KVM: selftests: Test restoring an already expired
 VMX-preemption timer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eva Kurchatova" <eva.kurchatova@virtuozzo.com>, x86@kernel.org
Cc: kvm@vger.kernel.org
In-Reply-To: <20261230001043.484219-3-eva.kurchatova@virtuozzo.com>
References: <20261230001043.484219-1-eva.kurchatova@virtuozzo.com>
 <20261230001043.484219-3-eva.kurchatova@virtuozzo.com>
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
Date: Wed, 30 Dec 2026 00:18:57 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] KVM: selftests: missing Signed-off-by trailer in commit message
- [Low] KVM: selftests: new standalone test instead of extending
  existing test
--

commit 783fb5260b0ef158bb5379e64541cb5cb9bc3993
Author: Eva Kurchatova <eva.kurchatova@virtuozzo.com>

> KVM: selftests: Test restoring an already expired VMX-preemption timer
>
> Add a test that runs L2 with the VMX-preemption timer set to its maximum
> value, uses KVM_SET_NESTED_STATE to move the saved deadline back to L2's
> VM-Enter, i.e. into the past, and verifies that L1 gets a
> VMX-preemption timer exit with L2's RIP unchanged, i.e. before L2
> executes another instruction.
>
> Without "KVM: nVMX: Expire a VMX-preemption timer whose deadline has
> passed", KVM arms the hrtimer with a bogus timeout of up to an hour or
> more and L2 runs on, which the test reports as a guest failure.

[Severity: High]
This commit is missing a Signed-off-by trailer, which is required by the
Developer Certificate of Origin before a patch can be merged.

> diff --git a/tools/testing/selftests/kvm/Makefile.kvm b/tools/testing/sel=
ftests/kvm/Makefile.kvm
> index 68da5c6cdc438..2a30ceeba55c0 100644
> --- a/tools/testing/selftests/kvm/Makefile.kvm
> +++ b/tools/testing/selftests/kvm/Makefile.kvm
> @@ -128,6 +128,7 @@ TEST_GEN_PROGS_x86 +=3D x86/smaller_maxphyaddr_emulat=
ion_test
>  TEST_GEN_PROGS_x86 +=3D x86/smm_test
>  TEST_GEN_PROGS_x86 +=3D x86/state_test
>  TEST_GEN_PROGS_x86 +=3D x86/vmx_preemption_timer_test
> +TEST_GEN_PROGS_x86 +=3D x86/vmx_preemption_timer_expired_test
>  TEST_GEN_PROGS_x86 +=3D x86/svm_vmcall_test
>  TEST_GEN_PROGS_x86 +=3D x86/svm_int_ctl_test
>  TEST_GEN_PROGS_x86 +=3D x86/svm_nested_efer_test

[Severity: Low]
Should this testcase be folded into the existing
tools/testing/selftests/kvm/x86/vmx_preemption_timer_test.c instead of
adding a new standalone binary?

vmx_preemption_timer_test.c already tests the VMX-preemption timer across
KVM_CAP_NESTED_STATE save and restore, so adding a case there would avoid
duplicating the VMX setup and ucall boilerplate for a single variant.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230001043.4842=
19-1-eva.kurchatova@virtuozzo.com?part=3D2
