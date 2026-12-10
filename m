Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895538;
	b=oI1D/G3Yu7fr6ejZRg9tOQMmrPH6JU8cY5J5RL/7UTUDJ/8sBnK1SCdM+fZA1L5qSTn/
	 cVHN1xcTvbV5DjqFbMrffJM+mM5olxHbyKHs4CLnnt9ekt5Ew6W8Ym3ibRlOiBNRsfImi
	 jkhX8s9NUC0UnVCpFfT5h2ZftU28v2vHHG3kNIalYTvxHTdSDFr3I8X6hG9KmZY+Nrevv
	 BIUH3QroeP93Jf8guecbNvZPHtN6YU+D+g5F2GnRf4GcAx7t5VwynQce7HjukbXK/w//t
	 PdG9eHMU1Njoa4hw9juSeN5UEyWPPPtznmVeO+cToc8qLUuWvf2Ua4dtES9owF9q1QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895538;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OXQWrrQN1oYk4ReEr7oqlml7F8Kn92UfPRQVii/z2Es=;
	b=PNYbSeriRUs7cU+kaVaw6SYT6fzb22ry70qQGArxI2cWWLw6L1Yf5uY0XS0uURmBux1Z
	 K6bEcIumXLTmaSk5RWxXd4QraVREQ8l8YgKKBSAI7scn5tAB2QrEJ1htg4b/zoSrAEn+2
	 xJ30seQAU0VkBTqamxkx5YK2qX7miHU4YajxH68aHofmKKzabuNlLHbzA6uVD/7FtQr8/
	 1t+XABu2Ad1H6ozoEeCfT1mGn4Cion3I3U1h4h71BIw8HZivYdTYmENuDT20KBI9ajaED
	 rqsUyO5g7ZtpL+Bs+NpeNg3H4G9jhdepQYPkI9mM9T/UFiT2ra+B4euTsbOmNHi5JKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R7GHthTz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA225606A323
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 09:38:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R7GHthTz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 486721F00936;
	Thu, 10 Dec 2026 09:38:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796895538;
	bh=OXQWrrQN1oYk4ReEr7oqlml7F8Kn92UfPRQVii/z2Es=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=R7GHthTzhPxPWIwzg4lQIzX2gQnOMrmaRbURkosQFV02ZTV9dbFWch50DEvZGvEAc
	 jSyXXeVGL/5XxYbFY6858qrv+TvuJME1CBchq4GmtR7f8omKDCkQC0XWbo2fGGuLhI
	 AS6/syk1MjVtsgBwCmPekA7ltybEgMc+5Fe5WRuth7yoXz+0qLLjNX7PFxFqhzFYNl
	 j2Sjs9YjjrmeUGmmke6kYlAdaQsH1Qpn1cAPMRh0jjd3xtW2y6HmDbDvmf4vtjrOpq
	 NsIybGdQt/cFeTf6j5k9p3em5ZR+oPiwRh4ZoFLU0wWzCXQ+FXee+ZCni9Ffv4wx2s
	 mN35vU1DHSH/A==
Message-ID: <sashiko-outbox-260698@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] LoongArch: KVM: Delete the `kvm_is_ifetch_fault`
 function
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xianglai Li" <lixianglai@loongson.cn>, kvm@vger.kernel.org
In-Reply-To: <20261210090206.3696467-1-lixianglai@loongson.cn>
References: <20261210090206.3696467-1-lixianglai@loongson.cn>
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
Date: Thu, 10 Dec 2026 09:38:57 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] LoongArch: KVM: kvm_handle_rdwr_fault() routes TLBI faults to
  MMIO read
--

commit 2b4715cc1dae81c0780956af4c55c7ce90bc3f25
Author: Xianglai Li <lixianglai@loongson.cn>

LoongArch: KVM: Delete the `kvm_is_ifetch_fault` function

This commit deletes kvm_is_ifetch_fault() and removes the instruction-fetch
fault check from kvm_handle_rdwr_fault().

> diff --git a/arch/loongarch/kvm/exit.c b/arch/loongarch/kvm/exit.c
> index 3b6daa946c764..d661593abefe0 100644
> --- a/arch/loongarch/kvm/exit.c
> +++ b/arch/loongarch/kvm/exit.c
> @@ -684,12 +684,6 @@ static int kvm_handle_rdwr_fault(struct kvm_vcpu *vc=
pu, bool write, int ecode)
>  		if (write) {
>  			er =3D kvm_emu_mmio_write(vcpu, inst);
>  		} else {
> -			/* A code fetch fault doesn't count as an MMIO */
> -			if (kvm_is_ifetch_fault(&vcpu->arch)) {
> -				kvm_queue_exception(vcpu, EXCCODE_ADE, EXSUBCODE_ADEF);
> -				return RESUME_GUEST;
> -			}
> -
>  			er =3D kvm_emu_mmio_read(vcpu, inst);
>  		}
>  	}

[Severity: High]
Does removing this check cause stage-2 instruction-fetch faults on unmapped
or MMIO GPAs to fall through into kvm_emu_mmio_read() with a stale
vcpu->arch.badi?

LoongArch hardware already separates instruction-fetch faults (EXCCODE_TLBI)
from data-load faults (EXCCODE_TLBL), and kvm_fault_tables dispatches both
through kvm_handle_read_fault() with ecode passed to
kvm_handle_rdwr_fault().

On EXCCODE_TLBI, hardware does not update LOONGARCH_CSR_BADI and KVM never
clears it on guest entry, so kvm_exc_entry saves a stale instruction word
into vcpu->arch.badi.  If that word decodes as a load, KVM runs a spurious
MMIO read at the faulting GPA, overwrites rd, and advances guest PC.

Decoding a stale host or cross-VM LOONGARCH_CSR_BADI word also acts as an
oracle on that value.  When decoding fails, KVM injects EXSUBCODE_ADEM with
the GPA badv instead of EXSUBCODE_ADEF with GVA pc, leaving the
EXSUBCODE_ADEF branch in _kvm_deliver_exception() unreachable.

Should this check ecode =3D=3D EXCCODE_TLBI instead of removing the guard?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210090206.3696=
467-1-lixianglai@loongson.cn?part=3D1
