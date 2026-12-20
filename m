Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797796667;
	b=ZTmJjwwlatHqS4VebL7R3x2dQRVzBfm01xsEb+43FeHwNuRvzQ3e3qjeCJz4AVPFUNeS
	 nqtPfONDpHot7LNlKqfgyBOH02//2bDFGuH7GbFiGXIUMVhrc/kXvoHot0e5FXWytUY7l
	 e9G9U+mKb7bUU6D72ScBsLzgrASppInRoLO0NnbnMbdHV/zYrpJjkcFultGQT/sRQVNq7
	 ac6pBDnbDngtC2CdMz51AXUcRkyQXHvVuYb3M072CYuKxgBanQwPKUm+EwSdS59FQDnrM
	 1I72lrsxHSA63L4sS0v8STo1FTrQBguSuFvr0KjRO/2wsuJTtOW1RPiI3VsZehd1h+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797796667;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zRhNOB2b33YXSf5uRWJ0LOsXw1KUgO05qjS0+tIFmkI=;
	b=CiI+Y1pd3ku88RV+lwHb0ZPTc36cr65MJRoSuCpBOZKDQ45Ccr/++DeK4+ao1hBkNAVE
	 ueRakV9RuVy+PJ5NeaVQwMnI4ZpCwiM/KMdWDsP2GrDay+uURagKy//At35MIBQJRwD5r
	 kt1QndtrJahqdzjqWbVUMSxPDUf3KX4K2LiAN4j/4HUP1TgfaoNNQQKmJ0TB0FFUFfTZ3
	 A6z65HchP9jdNcaMLk6CahXJ9Uff0K6TyMVtXGHo+4qiFM6n6BD0JMN2UXzJM0QJtWikh
	 MJi5EcNxVCE139PXxB3HnKiY2pvJcb0tOeJkVjrRKwIf9P08Fzs9x+lr9kZUmDVOGPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jjbg6jrT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40C15606A332
	for <kvm@vger.kernel.org>; Sun, 20 Dec 2026 19:57:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jjbg6jrT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFC5C1F000DA;
	Sun, 20 Dec 2026 19:57:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797796667;
	bh=zRhNOB2b33YXSf5uRWJ0LOsXw1KUgO05qjS0+tIFmkI=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=jjbg6jrTbZ/4z1ZruKd+UbOB6G47bKFrugEc/INDiWe78oW1WpBUvIxgQrte8YtTi
	 povgb94cW8Ht/DFwY/7q/hTIk0iFJrwreFa/Jspa8r57gMWmOGTXuqNaGGZ911UJmS
	 3GyPfL8l1TYTJlHyJ5WyK4GrPt0S7zat0hSwDibzfwXThl7S4YM036SB6hm4wjRRy5
	 j2ZwKO+7tERn/WKlCvVgx8m3ucXQHD3CITviMFCnCXB15OntGP0d/sQ34XFCcXeMHN
	 Tur67M6w8lxGrwN3f37vBo+IyJU3h/FmxL/H9imRsupfEjS9DFYEbxPIunwuOniP3S
	 FAX1SyHuph/+Q==
Message-ID: <sashiko-outbox-280655@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/4] KVM: SVM: Report event vectoring error on NPF
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nikolai Dokutovich" <ndokutovich@gmail.com>, kvm@vger.kernel.org
In-Reply-To: <20261220194038.58967-3-ndokutovich@gmail.com>
References: <20261220194038.58967-1-ndokutovich@gmail.com>
 <20261220194038.58967-3-ndokutovich@gmail.com>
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
Date: Sun, 20 Dec 2026 19:57:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] KVM: SVM: npf_interception() misclassifies SEV-SNP private
  stale MMIO faults
--

commit 01f57867f27c517cded42e790bcbd5dce4ddc3c0
Author: Nikolai Dokutovich <ndokutovich@gmail.com>

KVM: SVM: Report event vectoring error on NPF

This commit lets npf_interception() fall through to kvm_mmu_page_fault()
when svm_check_emulate_instruction() returns
X86EMUL_UNHANDLEABLE_VECTORING, and stops setting PFERR_PRIVATE_ACCESS
on reserved-bit NPFs for SEV-SNP guests.

> diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
> index 2dd05cd6b7571..be43c6ece2c86 100644
> --- a/arch/x86/kvm/svm/svm.c
> +++ b/arch/x86/kvm/svm/svm.c

[ ... ]

> @@ -2062,7 +2064,14 @@ static int npf_interception(struct kvm_vcpu *vcpu)
>  			error_code &=3D ~PFERR_USER_MASK;
>  	}
> =20
> -	if (is_sev_snp_guest(vcpu) && (error_code & PFERR_GUEST_ENC_MASK))
> +	/*
> +	 * Reserved-bit #NPFs are MMIO faults, and emulated MMIO is
> +	 * shared-only.  Do not mark them private even if the guest used an
> +	 * encrypted (C-bit=3D1) access, i.e. even if PFERR_GUEST_ENC_MASK is
> +	 * set; doing so would trip KVM_BUG_ON() in kvm_mmu_page_fault().
> +	 */
> +	if (is_sev_snp_guest(vcpu) && (error_code & PFERR_GUEST_ENC_MASK) &&
> +	    !(error_code & PFERR_RSVD_MASK))
>  		error_code |=3D PFERR_PRIVATE_ACCESS;

[Severity: High]
Does suppressing PFERR_PRIVATE_ACCESS on PFERR_RSVD_MASK misclassify
stale MMIO faults for SEV-SNP guests?

SEV-SNP shares one NPT root for shared and private accesses, and memslot
updates bump slots->generation without zapping MMIO SPTEs.  If a private
access hits a stale MMIO SPTE, handle_mmio_page_fault() returns
RET_PF_INVALID and kvm_mmu_do_page_fault() sees fault.is_private=3Dfalse.

For a GPA now backed by a private memslot, kvm_mmu_faultin_pfn() exits
with a bogus shared KVM_EXIT_MEMORY_FAULT and leaves the stale MMIO SPTE
installed, causing KVM_RUN to loop on the same fault.  If the GPA is
backed by a shared memslot, it maps a shared page for an encrypted access.

Keeping PFERR_PRIVATE_ACCESS set here and handling PFERR_RSVD_MASK |
PFERR_PRIVATE_ACCESS in kvm_mmu_page_fault() would preserve the private
attribute across the RET_PF_INVALID fallthrough.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220194038.5896=
7-1-ndokutovich@gmail.com?part=3D2
