Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796620419;
	b=k1mLvOBEXoFQYFIqVuWhsecRjFeMxVTsFO/Tz3c7X5RoV3iDPfNJyj8qsRHKOs23WXaS
	 ypIjk2GzkJImYgSWMzCG121NlXJn5RbHOeuJWxQWL4ylmTxKCrxYWmrN4U44HtUR792jO
	 2xPpIn0T+NviCF6avKRz39go7uPkfCbxeIhYI+YjMlltCxkgz0D0hTeT4oyb6tIbV07q3
	 W1avvKsP+VDFxUoNn/8IMqFr7npSwzagF7c9mPHjYe7AZtUl1AuBjt0VguzWUwyn9mHCJ
	 kN9JtbiNCBtA6MyYB19vWZMOjHfRd2Kcy5XCmobhIV9DYEYGFOZrmhIIBCsdgUbXwLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796620419;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=+lY+5ek3CIXvQcb2s4rsWc30djq9uTAJXVyz0ZRrtEA=;
	b=l6gJzDGWbjO6P+bh+FUQIMu0wLfeuqDoRaMM1QOuunNUVxHOMxf6SeLnV79HMmmp2N/d
	 Ds/zHlWpTahRyjWCaCnBxww9XOnKro5l3z9rRCJsY8cPIKC8qVyTZ7Kf3CVRtPB3ABhSd
	 0K9Ipz+Q6ZEiqRkTOBs+RjQ+BrhwS5hWkcGjVGLekYUEIcu60ngAdu/nxRUl83PmCg0aC
	 D+a2rApCJ/m0ukYmaTdOYZ+y5AhmAAig/keVV31SbwHEP9YZu0anjXzjvASCEyE/QBk9l
	 GRiQWxZoiGDrfriEI/kLCbhqccUQeVkR2X/5c99QMFmFyw1nhDEu/1R7DtGfxtBdueg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZznEVfwH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB397606A31D
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 05:13:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZznEVfwH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE0D91F0093B;
	Mon,  7 Dec 2026 05:13:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796620418;
	bh=+lY+5ek3CIXvQcb2s4rsWc30djq9uTAJXVyz0ZRrtEA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZznEVfwHQ4jaQlC+vH81FC5NAdDUp/4XxoCXzpvTtZlwOIB40FqIG6XUt6ggmPr0/
	 JdXAQS/pcXvs1V7WdppPnWDz6TVXPN+xBtDTqI2X7BwjYpXX94NQtncyG2cOTlXZ4N
	 pdAiq845koHT6ub7QWPq5gWyU7UnFZ1hmU3TzRPGYOaJHnyht4lqXDYfvxG0dvdEo6
	 gClRaslhc1IInhIqTgyHM8DZtfgeegef+TZ20O6nBTc6FB3UTAiuEQZV45N+2v2Wf3
	 SNkb/YxJdhpEBYy2rN8OWOwpm2Wd7PIbrmRw+fRhPt47HsFgyZhaBlP5J87ZO1GUDo
	 idNfxsrmwv5Wg==
Message-ID: <sashiko-outbox-253330@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v5 1/8] x86/sev: Define the #HV doorbell page
 structure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Melody Wang" <huibo.wang@amd.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <9700efd65a1f45745841f10857efcad3c3613990.1794171754.git.huibo.wang@amd.com>
References: <cover.1794171754.git.huibo.wang@amd.com>
 <9700efd65a1f45745841f10857efcad3c3613990.1794171754.git.huibo.wang@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 05:13:38 +0000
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
- [Low] x86/sev: misleading comment and inconsistent naming/literals for
  struct hvdb
--

commit 0539ef7d07571fe1e596f4f58bb6b6a3dcb3bfaf
Author: Melody Wang <huibo.wang@amd.com>

x86/sev: Define the #HV doorbell page structure

This commit adds the struct hvdb_events and struct hvdb definitions for
the SEV-SNP Restricted Injection #HV doorbell page in
arch/x86/include/asm/svm.h, along with build-time size checks in
__unused_size_checks().

> diff --git a/arch/x86/include/asm/svm.h b/arch/x86/include/asm/svm.h
> index aa63431ba92c3..3b77eaac3d076 100644
> --- a/arch/x86/include/asm/svm.h
> +++ b/arch/x86/include/asm/svm.h
> @@ -253,6 +253,39 @@ struct __attribute__ ((__packed__)) vmcb_control_are=
a {
>  #define SVM_TSC_RATIO_MAX	0x000000ffffffffffULL
>  #define SVM_TSC_RATIO_DEFAULT	0x0100000000ULL
> =20
> +/*
> + * Hypervisor doorbell page:
> + *
> + * Used when Restricted Injection is enabled for a VM. One page in size =
that
> + * is shared between the guest and hypervisor to communicate exception a=
nd
> + * interrupt events.
> + */
> +struct hvdb_events {
> +	/* First 64 bytes of HV doorbell page defined in GHCB specification */
> +	union {
> +		struct {
> +			/* Non-maskable event indicators */
> +			u16 vector:		8,
> +			    nmi:		1,
> +			    mce:		1,
> +			    reserved2:		5,
> +			    no_further_signal:	1;
> +		};
> +
> +		u16 pending_events;
> +	};
> +
> +	u8 no_eoi_required;
> +
> +	u8 reserved3[61];
> +} __packed;
> +
> +struct hvdb {
> +	struct hvdb_events events;
> +
> +	/* Remainder of the page is for software use */
> +	u8 reserved[PAGE_SIZE - sizeof(struct hvdb_events)];
> +} __packed;
> =20
>  /* AVIC */
>  #define AVIC_LOGICAL_ID_ENTRY_GUEST_PHYSICAL_ID_MASK	(0xFFULL)
> @@ -569,6 +602,8 @@ static inline void __unused_size_checks(void)
>  	BUILD_BUG_ON(sizeof(struct vmcb_control_area)	!=3D EXPECTED_VMCB_CONTRO=
L_AREA_SIZE);
>  	BUILD_BUG_ON(offsetof(struct vmcb, save)	!=3D EXPECTED_VMCB_CONTROL_ARE=
A_SIZE);
>  	BUILD_BUG_ON(sizeof(struct ghcb)		!=3D EXPECTED_GHCB_SIZE);
> +	BUILD_BUG_ON(sizeof(struct hvdb_events)		!=3D 64);
> +	BUILD_BUG_ON(sizeof(struct hvdb)		!=3D 4096);

[Severity: Low]
In struct hvdb_events, the "Non-maskable event indicators" comment sits
above the whole bitfield starting with vector, even though vector is a
maskable interrupt vector and no_further_signal is a doorbell control
bit; only nmi and mce are non-maskable event indicators.

Also in struct hvdb_events, reserved2 and reserved3[61] start numbering
at 2 with no reserved1, rather than following the reserved_0x... offset
naming and BUILD_BUG_RESERVED_OFFSET() checks used by the other structs
in arch/x86/include/asm/svm.h.

Finally, __unused_size_checks() hardcodes 64 and 4096 instead of using
EXPECTED_*_SIZE and PAGE_SIZE constants matching EXPECTED_GHCB_SIZE
directly above and struct hvdb's own PAGE_SIZE calculation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1794171754.gi=
t.huibo.wang@amd.com?part=3D1
