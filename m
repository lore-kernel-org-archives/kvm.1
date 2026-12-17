Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797476641;
	b=MlgYqIkRp7ebDG5bjjC0WFhlBIRleGrh68BjWvJlx0y/KVHoYUNe3bfnFD8gHAZiyspG
	 G4JKoccdBsC3/CDok6zrWRXdwZ19GwLUQFpRthv0v65hpwynBeZfbUj8OfMnx5YcrMGqn
	 SqwhBFMbhzgFQxhKddO7I3AnEHChqIH13AmPtfHHYW4/d8S6oi3rdcklxSXwHwO1kHONV
	 Po45oh51xgs7QGvuMJkhCndhmiHqWQQmVSXCAKZItyYcZp4Eb3Laq5aysX+MmoW2dhoIM
	 ROvniOjgnCLDSh+/vIHuy7JfY6sG7iL9d/MryS50kpnupQv5pyjbwY8PIEfh/SH2jqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797476641;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oC+sAAF+5RmW97jZrS6px3GmpiIfhUd+RkjaUg4q14I=;
	b=C6NURKRSRqQjUZP+qfz1XBXO74ekw2R360Egjg4Dq+Hej/pXsuGFs+ud5Q/0Bzx15FA7
	 566H7UazrD6MXJ5yhnsC6HLDmGIsPTxwjKf92aDG5tyNcSRQGOmDHTv50BQ9QapPz95q0
	 KhGXo545duihe/1BlRgSTVEHsYInjSbQjmiN/0U2ZRV687pLDQ88fkaxcDwVgsjHS1lc5
	 6CaDOsTxCBKASj7xzzL55Z9nh7s5qQ5sBPvLaAGpS01xwsGD5uJovflWrZO/BDBeI+rbn
	 1CsdVR3ABm1CvxkPdgyo1NaZRi8E1NY/xB3Lq9B8laaZslNwvxnDnAIp9mVcKg0uvEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eVn1k4He;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DD79606A31D
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 03:04:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eVn1k4He
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A07901F00936;
	Thu, 17 Dec 2026 03:04:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797476640;
	bh=oC+sAAF+5RmW97jZrS6px3GmpiIfhUd+RkjaUg4q14I=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=eVn1k4HefUpDsecKBu+Ly0/J4qr2d9erUWsny5XBsXc7QbXgpOPtkx64hIeLRN/nH
	 1P9lop6XGWT63WfP9eNb6iKlMeRSnrFf0iZe6iYQETF5kYjbsvKbWVCS9h2GVPeRaM
	 MsgkSmpphZEPK/VoCl14M8dnCnw01OqJv3kboqFV6pVJQ+SxyUVG3g35vZLJOFFyjb
	 Tw+LuLYlaOO35zkt1L786dV9rhPelzExZWVyxEO7l7XZ/bHK+NpXnj7NIGJIuKqHnM
	 K59GhdeV14MaWn6HKKR9S8muxrVvYT6MhifNE/qlzP27d/wXqMsA6wdPrh8PLNPcc6
	 DWg1GTGijd2Ew==
Message-ID: <sashiko-outbox-274390@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 1/5] KVM: x86: nVMX: don't check PID.ON when
 processing nested posted interrupts
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maxim Levitsky" <mlevitsk@redhat.com>, kvm@vger.kernel.org
In-Reply-To: <20261217024854.400060-2-mlevitsk@redhat.com>
References: <20261217024854.400060-1-mlevitsk@redhat.com>
 <20261217024854.400060-2-mlevitsk@redhat.com>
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
Date: Thu, 17 Dec 2026 03:04:00 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] KVM: nVMX: missing compiler barrier after pi_clear_on() on
  x86 SMP
--

commit e69c6890555970c09350d4331ce9d7ee278267e1
Author: Maxim Levitsky <mlevitsk@redhat.com>

KVM: x86: nVMX: don't check PID.ON when processing nested posted interrupts

This commit changes vmx_complete_nested_posted_interrupt() to clear PID.ON
unconditionally before reading PIR, and removes the PID.ON check from
vmx_has_nested_events().

> diff --git a/arch/x86/kvm/vmx/nested.c b/arch/x86/kvm/vmx/nested.c
> index b252168627408..132135a1fda04 100644
> --- a/arch/x86/kvm/vmx/nested.c
> +++ b/arch/x86/kvm/vmx/nested.c
> @@ -4042,8 +4042,16 @@ static int vmx_complete_nested_posted_interrupt(st=
ruct kvm_vcpu *vcpu)
> =20
>  	vmx->nested.pi_pending =3D false;
> =20
> -	if (!pi_test_and_clear_on(vmx->nested.pi_desc))
> -		return 0;
> +	/*
> +	 * Don't test the value of PID.ON.
> +	 * It is valid to trigger a posted interrupt without setting this bit
> +	 */
> +	pi_clear_on(vmx->nested.pi_desc);
> +
> +	/* Ensure that guest sees the change to PID.ON before KVM harvest
> +	 * the PIR
> +	 */
> +	smp_mb__after_atomic();
> =20
>  	max_irr =3D pi_find_highest_vector(vmx->nested.pi_desc);
>  	if (max_irr > 0) {

[Severity: Medium]
Can the compiler reorder the pi_desc->pir reads in pi_find_highest_vector()
ahead of pi_clear_on() here?

pi_clear_on() passes compile-time constant POSTED_INTR_ON to clear_bit().
In arch/x86/include/asm/bitops.h, the __builtin_constant_p(nr) branch of
arch_clear_bit() emits an inline asm andb with no memory clobber, unlike
the previous pi_test_and_clear_on().

On x86 with CONFIG_SMP and CONFIG_KCSAN=3Dn, smp_mb__after_atomic() expands
to a no-op with no barrier(), leaving no compiler barrier between
pi_clear_on() and pi_find_highest_vector().

Since pi_desc->pir and pi_desc->control are disjoint fields and
_find_last_bit() reads pi_desc->pir via plain non-volatile loads, inlining
_find_last_bit() (e.g. CONFIG_KVM_INTEL=3Dy with CONFIG_LTO_CLANG) lets the
compiler hoist the PIR reads ahead of pi_clear_on():

CPU0 (L0)                                 CPU1 (L1)
read pi_desc->pir =3D=3D 0  (hoisted)
                                          set bit in pi_desc->pir
                                          test PID.ON =3D=3D 1 (skip IPI)
pi_clear_on()           (clears PID.ON)   <-- interrupt lost

The posted interrupt for L2 is then permanently dropped.  Keeping
pi_test_and_clear_on() while ignoring its return value, or adding a memory
clobber to the constant-bit branch in arch_clear_bit(), would close this
window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217024854.4000=
60-1-mlevitsk@redhat.com?part=3D1
