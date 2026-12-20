Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797737969;
	b=FpjLRSVLMwahVL/omBceCIMmoHAkhGacJE519DRKDhEDLiqqlNrO8ddJM1edMvCUHLOR
	 lN2MbreSKwgwNRL1Yl6WDZ5zhV0J5WFnP7z0g21qkytokG48WfT5E7XK3qVKOhdCCEbve
	 llBPMRs/zTHqZFC8cnLvWhUKAlj0JZyivIbOn35wMc+WY0Y/XggaD2MrdHWgNniv0gJMW
	 pWC3ExXjh7poBs2P4jMfl3YMw/lvLRiTS2Fl5x9d4kmsJcIa2uTAc3a9c82vDhcTp1mjj
	 nRmFtDWWyDv+f4c23VGYt94ojxk//484dDNOekFCT9sHUMrovfsS8RAubdBDAwfOtHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797737969;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=x0iwZmolbpCWXekmf0pj0CXYx3skq5o5r4rxI3pZpLY=;
	b=ygEZfyzaUW9zW0ag/uNBJCIik8gf4BKoq0G/h7YUWRkVEYlC6gQI0fkzzt+A49J6n85i
	 h4S1W81jJdA7nfyrhPLz+TFJuW/z/MLKt5MPhpYFNTUvHSYWKZwzcZCaNuaOxRrWkOB7H
	 YGpCoh0KKAWc+J5jihbC7QiFjc/4w5lTspQcz/0752S2JaV9nSzvVfsOqD7HN2BII3bE3
	 pSKuezE0QVg9IfQA9d/n1G6YgLFCoCldBm+PVWcIJBxgcwGXnZiyP0ZGt2wCytZwMJx4B
	 d28oa95QOt3d5vgg+UdR55Wwgh97ezzLGHG4Af4+kwU3gmKIatTuufwgUOVEQYzngMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YqAj2V5b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF329606A31A
	for <kvm@vger.kernel.org>; Sun, 20 Dec 2026 03:39:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YqAj2V5b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4AADC1F000D9;
	Sun, 20 Dec 2026 03:39:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797737969;
	bh=x0iwZmolbpCWXekmf0pj0CXYx3skq5o5r4rxI3pZpLY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YqAj2V5b9fO9i6M+AeoZBrTKMsXHRyPnqhB08+IHK9v//Q168Jg2lyd5imTQgcKM7
	 OrGOrqIg/4hX/5cbMWROYeYOBXb66wxGIAQN7LPCb5aC7IpTCN8r9vSfvZ6JJEYr3G
	 OKAyjB/neqPuYTEd5Zp6dsS6QYlj4svDro+njwcC/BqJXdyYkhoS7c3+Ot4V271qi9
	 Wmmx9rGEjC3isnUG15pqCp3zwFHVK313Uf8RlKDNN33/6t2+NvzjTgZIN3zOnZURYz
	 zAqc2nUjoTz26tzu2tlsIUswr3PRAo5IwfyK6tW8pvotzY71xOsEfNyALzbhoMwJiT
	 Ipg4PSXOtf6+A==
Message-ID: <sashiko-outbox-280086@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH] KVM: selftests: Test nested VMCALL with hypercall
 fixup disabled
Reply-To: sashiko-reviews@lists.linux.dev
To: "UYeol Jo" <jouyeol8739@gmail.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261220033027.246200-1-jouyeol8739@gmail.com>
References: <20261220033027.246200-1-jouyeol8739@gmail.com>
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
Date: Sun, 20 Dec 2026 03:39:28 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] KVM: selftests: commit message truncated by stripped #UD comment
  line
- [Low] KVM: selftests: svm_vmcall_test main() reports subtest skips via
  pr_info()
--

commit bda01f823285c30a9ed7f3d60d5a0745441c742a
Author: UYeol Jo <jouyeol8739@gmail.com>

KVM: selftests: Test nested VMCALL with hypercall fixup disabled

This commit extends svm_vmcall_test to also test nested VMCALL with
KVM_X86_QUIRK_FIX_HYPERCALL_INSN disabled, expecting a #UD exit in L1,
and skips the new subtest when running under a hypervisor or when the
quirk cannot be disabled.

> Extend the test to cover the case where
> KVM_X86_QUIRK_FIX_HYPERCALL_INSN is disabled. Configure L1 to intercept
> exit instead of a VMMCALL exit.

[Severity: Low]
A line starting with #UD appears to have been stripped as a git commit
comment here, truncating the sentence and omitting what exception L1
intercepts and expects.  Rewording the sentence so #UD does not start
a line would preserve the description.

> diff --git a/tools/testing/selftests/kvm/x86/svm_vmcall_test.c b/tools/te=
sting/selftests/kvm/x86/svm_vmcall_test.c
> index 7c57fb7e64221..fc0a6af677dc8 100644
> --- a/tools/testing/selftests/kvm/x86/svm_vmcall_test.c
> +++ b/tools/testing/selftests/kvm/x86/svm_vmcall_test.c

[ ... ]

> @@ -63,5 +76,28 @@ int main(int argc, char *argv[])
>  	}
>  done:
>  	kvm_vm_free(vm);
> +}
> +
> +int main(int argc, char *argv[])
> +{
> +	TEST_REQUIRE(kvm_cpu_has(X86_FEATURE_SVM));
> +
> +	test_vmcall(false);
> +
> +	/*
> +	 * When running nested, L0 may patch VMCALL into VMMCALL
> +	 * regardless of the quirk setting in the KVM under test.
> +	 */
> +	if (this_cpu_has(X86_FEATURE_HYPERVISOR)) {
> +		pr_info("Skipping disabled quirk test when running nested\n");
> +		return 0;
> +	}
> +
> +	if (kvm_check_cap(KVM_CAP_DISABLE_QUIRKS2) &
> +	    KVM_X86_QUIRK_FIX_HYPERCALL_INSN)
> +		test_vmcall(true);
> +	else
> +		pr_info("Skipping hypercall fixup disablement test\n");
> +
>  	return 0;
>  }

[Severity: Low]
Should main() report subtest passes and skips through kselftest.h
(ksft_print_header(), ksft_set_plan(), ksft_test_result_pass(),
ksft_test_result_skip(), ksft_finished()) or kselftest_harness.h
instead of pr_info() and returning 0 directly?  With bare pr_info()
and return 0, TAP and kselftest runners cannot distinguish a run
where both subtests passed from one where the disabled-quirk subtest
was skipped.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220033027.2462=
00-1-jouyeol8739@gmail.com?part=3D1
