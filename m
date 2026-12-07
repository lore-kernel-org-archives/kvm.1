Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668897;
	b=S3Ur1O+V4qis+67x+tkFq4EUZh8VukxTZycDdL+AZkfrubdXWrNSKWrSHwtiGl43Xi4B
	 TCnsaFxdE4wcdAGwl4Ok6B7hPa25utBks2qmqKNEnyZQw+sNToOyolP2912wEGqtWrRKD
	 k76TanLMyyFJnRiqsqGrBcekD1tCRFjHowjZBYpvP2hsG63ueo38NiTZfTO34UxeOrHLz
	 VB0ITG/Xgx6xavVhnOjHwVawhMOiwQciFatO1zA/ABkJQVkzUTu6umw+dKy+PCfgbayut
	 +OeJJtOsnmq2jgWkop5WZm69ecPLKMe2yhUANZsW4gc/KTEVJ6/sjbqeChuWjrGf+rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668897;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=uzrepS+zp1nvewlN7aqzJpPXLLP6GTW45xx669j7C8o=;
	b=FtGa9WFI2Fr4RgvOg848IstJJL/hVsg15yW+x+R2ar9913YMJqZZTsN4/isVB1Llw9X4
	 wpdH9QqNPPvNs6ZQ/Xh5bMW2F67CEVmaZLpNtazNXs6frRGqvm1/h/pt8JjpLKy0rCRmw
	 y0BMPCCZxH8yJHFufzcrxnNiNvUw+15GNiyrwPiantrd5WKUn0s/Yf+VQ8hZ6CjRw51pu
	 Te+bnARXBIlhQR1uqImNT/ZjROt/JOjufYJdOrbeaLEgLrZdWaVoKqY4O3I4//GBlooES
	 n22lsakrZkaVsHwpBtIkLV07+VZrnZ/JrN8Gasn88vRj7MnSlTvtYpTA16AJktTVGig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cL0MZsZT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63F3D606A31D
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 18:41:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cL0MZsZT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 228891F00A1F;
	Mon,  7 Dec 2026 18:41:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796668897;
	bh=uzrepS+zp1nvewlN7aqzJpPXLLP6GTW45xx669j7C8o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cL0MZsZTaF1Z29pHoojGLLAEtLlXg88tPDlSpU3tk0WJg6A0hDCRpkRVm80aDUETn
	 XjXsTnLqXUf27NcuD2HI4sUdkxuWGU1ZBlgsvjKoMUJNRnTPoTmn7umjUgquK+Yp4l
	 5iydDTHM7Xc+3r178pTo6Hqt9tJKjjEBgcKOYFnK0xlGIL5A+0xTnlvdTzq0z5je/s
	 +g2zTX5F7gssuog+XvBa2WnSmKBABF6rCdtFQxZ44EToJgzr99iUiTkd30aTqkBhoC
	 ES+pnpAA53EwShoSQJE97n3c8qdy0CtfehUlbtrMZ8cYhDn+i6EUDgYqTM5XxmZ+kn
	 SajBTmJSY3lSQ==
Message-ID: <sashiko-outbox-254760@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] KVM: x86/mmu: Document that skipping roots when zapping
 children is functionally necessary
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sean Christopherson" <seanjc@google.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261207172004.23429-1-seanjc@google.com>
References: <20261207172004.23429-1-seanjc@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 18:41:36 +0000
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
- [Low] KVM: x86/mmu: mmu_page_zap_pte() comment misstates 0/1 return
  value
--

commit 708f4790914ce0cfcdb906174a22bd56eefd5e64
Author: Sean Christopherson <seanjc@google.com>

KVM: x86/mmu: Document that skipping roots when zapping children is functio=
nally necessary

This commit updates the comments in mmu_page_zap_pte() to describe what its
return value tracks and to explain why active roots must be skipped when
recursively zapping nested TDP child shadow pages.

> diff --git a/arch/x86/kvm/mmu/mmu.c b/arch/x86/kvm/mmu/mmu.c
> index b122061b1faba..3a8506e49286c 100644
> --- a/arch/x86/kvm/mmu/mmu.c
> +++ b/arch/x86/kvm/mmu/mmu.c
> @@ -2719,7 +2719,7 @@ static void validate_direct_spte(struct kvm_vcpu *v=
cpu, u64 *sptep,
>  	}
>  }
> =20
> -/* Returns the number of zapped non-leaf child shadow pages. */
> +/* Returns the number of child shadow pages that were added to invalid_l=
ist. */
>  static int mmu_page_zap_pte(struct kvm *kvm, struct kvm_mmu_page *sp,
>  			    u64 *spte, struct list_head *invalid_list)
>  {

[Severity: Low]
Does mmu_page_zap_pte() actually return the number of child shadow pages
added to invalid_list, or only a 0/1 boolean?

Its only non-zero return path returns the result of
kvm_mmu_prepare_zap_page(), whose return type is bool and truncates
nr_zapped from __kvm_mmu_prepare_zap_page() to 1.  When a non-leaf nested
TDP child shadow page has orphaned descendants, multiple pages are added to
invalid_list, yet mmu_page_zap_pte() still returns 1 instead of the count.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207172004.2342=
9-1-seanjc@google.com?part=3D1
