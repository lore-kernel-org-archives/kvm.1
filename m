Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778740;
	b=BqJ2KpDNMEkfO+uWCPo7gLK02tbDuKWgY2mlmmDcqwO/XVKaMW1tW+3iK+Mj+nt7BlSR
	 vu1YhijUNaMKAbTOZfGF1C+7sp4x9tQ/1vLEfOyLHubYHMnXQwrxfqRndksHrbyaNcti1
	 cDYuTsR/N8+Libgj+vjdE0WU/HOmz5k9ltRdE6sUdqltWcxM8BlVgbllwkERCxnv1KBdR
	 ZBatycVuUHQtSR1YOCdKg39Y3yTHY/mkDiE361J+eex85O+kdDxyD/uQW91+vid2+vf26
	 h+qWg1smzVf3T9FVcrxQBbNBeU1Str3tRpw1CMW8E4dK7cNubD9QAiCUfgXz3nKjB8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778740;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mt0IsUgaQAq57nxtCBsZLknVx5X31FkzZba80ZkEPiY=;
	b=sX0OaIDRVdMrbfqPG4kU7XDT/RVWPtwX8W1yCv30VKbU4bj+neg8iLUaFi8siXZeaYqh
	 /BrEnDfKIR80tKqxKAf/lbYjW6oxnZ5g5MP/bSGivY5NhY1dbqflAcz88/tcb7ke/rJdx
	 002UqrvErlr50E8rYO3z1fUEQ3DERvqd2k0va+n7yFbeGdydRpOnrhYeBYlZESfYWgO/U
	 m/NYLn9xz5o4QcJI/4kUaBtWZMRjwcuQKaihPdOxeS/TLwos0ATSnZYFCBDj1wTw2ETIY
	 itqqHevlnyr4sJmpQwcEURUSA39IKiTSJVOftfbLc9vgMAOUN7UL7vgv19Mfnld622A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WK8AR+8A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F845606A31A
	for <kvm@vger.kernel.org>; Sun, 20 Dec 2026 14:59:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WK8AR+8A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6697D1F000D9;
	Sun, 20 Dec 2026 14:59:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797778740;
	bh=mt0IsUgaQAq57nxtCBsZLknVx5X31FkzZba80ZkEPiY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=WK8AR+8AYYhi+vxmKAKubg6aMjIXrFMG7NtT1p2xiGakJTJZ8fXhAQ2FMYrFEl74s
	 cWcp2DifjS6BBC3NqM/FPS0MYWxxNQAcRBXO7KM59wbbPZi9DKlckVcnR+OTYp9RHp
	 enxS9N38HEGCxtWmMQ7B/Oum3sFThdBH6KbZk2pYdUzVzJML5EgneI5bWrUz/loVvu
	 SvHVfGg1n/bcuqAroLotg6YPpN+Rneb+4Gx5mc0PWkvKR5mGNyDkn5tU/Gokzner9o
	 /VrSV0LM2xB7pCqcVzpbCh6rGMnjW5d3BMRqxWTJ15ujcsL/m5CHGBP2KEOjYq8bok
	 yP+iuZqQ9Mx8Q==
Message-ID: <sashiko-outbox-280462@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/4] KVM: SVM: Report event vectoring error on NPF
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nikolai Dokutovich" <ndokutovich@gmail.com>, kvm@vger.kernel.org
In-Reply-To: <20261220144818.1169-3-ndokutovich@gmail.com>
References: <20261220144818.1169-1-ndokutovich@gmail.com>
 <20261220144818.1169-3-ndokutovich@gmail.com>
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
Date: Sun, 20 Dec 2026 14:58:59 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] KVM: SVM: premature vectoring exit on stale/zapped SPTE in
  npf_interception()
--

commit 8d8f62fda4a83bbde3beaa968934083edaac5d92
Author: Nikolai Dokutovich <ndokutovich@gmail.com>

KVM: SVM: Report event vectoring error on NPF

This commit updates npf_interception() to prepare a
KVM_INTERNAL_ERROR_DELIVERY_EV exit and return 0 when
svm_check_emulate_instruction() returns X86EMUL_UNHANDLEABLE_VECTORING,
instead of returning 1 and re-entering the guest.

> diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
> index 2dd05cd6b7571..80857efecc07a 100644
> --- a/arch/x86/kvm/svm/svm.c
> +++ b/arch/x86/kvm/svm/svm.c
> @@ -2039,8 +2039,14 @@ static int npf_interception(struct kvm_vcpu *vcpu)
>  	 */
>  	if ((error_code & PFERR_RSVD_MASK) && !is_guest_mode(vcpu)) {
>  		const int emul_type =3D EMULTYPE_PF | EMULTYPE_NO_DECODE;
> +		int r;
> =20
> -		if (svm_check_emulate_instruction(vcpu, emul_type, NULL, 0))
> +		r =3D svm_check_emulate_instruction(vcpu, emul_type, NULL, 0);
> +		if (r =3D=3D X86EMUL_UNHANDLEABLE_VECTORING) {
> +			kvm_prepare_event_vectoring_exit(vcpu, gpa);
> +			return 0;
> +		}
> +		if (r)
>  			return 1;

[Severity: Medium]
Can this spuriously abort a guest with KVM_INTERNAL_ERROR_DELIVERY_EV when
a PFERR_RSVD_MASK #NPF during event vectoring hits a stale MMIO SPTE rather
than an active MMIO region?

When userspace adds or moves a RAM memslot, kvm_swap_active_memslots() bumps
slots->generation without zapping existing MMIO SPTEs.  If the guest then
accesses that newly backed RAM while vectoring an event, hardware raises a
PFERR_RSVD_MASK #NPF with exit_int_info set.

Exiting here bypasses kvm_mmu_page_fault() -> handle_mmio_page_fault(), whi=
ch
would otherwise see the stale generation, return RET_PF_INVALID, and map the
RAM SPTE without needing emulation (and similarly returns RET_PF_RETRY for a
concurrently zapped SPTE).

Gating the KVM_FAST_MMIO_BUS shortcut on !svm_check_emulate_instruction()
and falling through to kvm_mmu_page_fault() would resolve stale or zapped
SPTEs first, while x86_emulate_instruction() already handles
X86EMUL_UNHANDLEABLE_VECTORING for active MMIO SPTEs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220144818.1169=
-1-ndokutovich@gmail.com?part=3D2
