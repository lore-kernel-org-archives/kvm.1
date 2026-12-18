Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583493;
	b=qITpCzU38iOv1bQZGjS7WuCEld0yko6/vMQNwDi5PMaLsqbbH4Ted+t8gsZ8Hh/usMSj
	 WvSZsjRofT6puhdLZzkhnfLxgoShtOReUQJxmwmUO4dV4oPPdYx1ZOb6Q9gv7qhm8NBEQ
	 K2Duxo1hrnjaTm+rln7AEUkKCeZimseTEHYUNc4khKbCTSkcj/+/RiZmGj5kGTlg3FJs8
	 B+w9dU4QNrI8e0SHImnRUZ+b4vTjOngebCRVUROB66rmSjJRxpdyxCcu35ROrlR7Gd2N+
	 24jnEkxDXSMbGe9kqnOJnCuXVyIXHMnhIbP7tgitIvZUS1omMHciBxBtnaMDNoy4lxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583493;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3dEe8QzWO/hFtHLia1hKq1gRBmEy4m4cyCc0pGku4ro=;
	b=Dgor/9ARTOHwD10G2rQBotBxaj8RTlFpoforLI4/5gsOh2ZNlVHWkIqBq/eZENKJpsVq
	 Rhii74WurXdJ+s8qbHz4kWYo2U7pDzLbYtbFWze/iIYrvOMCEb6qptqTWtPOy36p6Mu+M
	 nDslJ1W0thh6biX7c7vp/tVuSif8d09TyX/nE9ZyrSna5zF/UT/34ZeMDI+Xets4rvmRd
	 /6knwGsEpVMqOv4i40bLkRt9qcmVVocL9xAGuBQOpD1dlI+a7geY7oRkQZfMS9TjSHISv
	 qETJl/M/gXubCy7+zpDRDlQ2fceh3S6IJnyrG5yLstUxsu8pfTuUPy9/mRXWzSE11PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=efBqUL2X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2AA6606A337
	for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 08:44:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=efBqUL2X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 339871F000DE;
	Fri, 18 Dec 2026 08:44:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797583493;
	bh=3dEe8QzWO/hFtHLia1hKq1gRBmEy4m4cyCc0pGku4ro=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=efBqUL2X/QF30U4zWbv4dEqrJ7VwXFm3tQ5xMhV2iDMAXZWiB3KqRkySSp6tJx1PB
	 4aQXrZlIeL9RqHKToAyUtQkXvXQwK0Ll7s/X4F0Z1JWZfQDFZKI6BKMwbrpK5/YYji
	 K0sAhGzxv3kT3h+EGIc9D6rlZOr+O0pZxyP4MO44B+M9RNHonTFZZinW1uikFps3DD
	 tioxo8rgxDwDB3Y/U9fF2E3P1jbZrytku4IFDh8GUwJaAd/RNSD/PRHpGYLlEnoyHw
	 K09pYkRgCuqu+nmVtFQKik2lnbaD/peh4SDdrDmiQZhqtjSvETpchOBF1ZiUw/Dl25
	 Tl9nk0dSG5/Ow==
Message-ID: <sashiko-outbox-277022@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] KVM: x86: Validate LAPIC state before applying it
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zheng Shuhao" <viennaoffh@gmail.com>, kvm@vger.kernel.org
In-Reply-To: <179758163097.14636.10918938598020250854@gmail.com>
References: <179758163097.14636.10918938598020250854@gmail.com>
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
Date: Fri, 18 Dec 2026 08:44:52 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: x86: missing Fixes trailer on kvm_apic_set_state() bug fix
--

commit 202a132aba26ccebdca58fca060248671fdf3fb7
Author: Zheng Shuhao <viennaoffh@gmail.com>

> KVM: x86: Validate LAPIC state before applying it
>
> kvm_apic_set_state() applies restore side effects before validating the
> userspace-supplied LAPIC state.
>
> When KVM_X2APIC_API_USE_32BIT_IDS is enabled, a LAPIC state with an
> APIC ID that does not match the vCPU is rejected with -EINVAL.
> However, kvm_apic_set_state() currently calls
> apicv_pre_state_restore() and updates SPIV before this validation.
>
> On VMX, apicv_pre_state_restore() clears the posted-interrupt
> descriptor state. The SPIV update is also observable through a later
> KVM_GET_LAPIC. Thus, a rejected KVM_SET_LAPIC request can still modify
> LAPIC state.
>
> Validate and fix up the supplied state before applying restore
> side effects. A rejected LAPIC state then leaves SPIV and the
> posted-interrupt state unchanged.
>
> Testing:
> Built tests/kvm-p6-lapic-invalid-set.c with:
>
>   gcc -Wall -Wextra -Werror -O2 \
>       -o kvm-p6-lapic-invalid-set \
>       tests/kvm-p6-lapic-invalid-set.c
>
> Ran the reproducer five times on the unpatched
> 6.18.54.1-microsoft-standard-WSL2 kernel. All five runs reported:
>
>   P6_REPRODUCED: invalid KVM_SET_LAPIC changed SPIV: 0xff -> 0x1ff
>
> The reproducer confirms that the rejected ioctl returns EINVAL but
> still changes SPIV. It does not directly inspect the VMX
> posted-interrupt descriptor or demonstrate a lost posted interrupt.
>
> Signed-off-by: Zheng Shuhao <viennaoffh@gmail.com>

[Severity: Low]
This fixes a bug in kvm_apic_set_state() where a rejected KVM_SET_LAPIC
still mutates SPIV and VMX posted-interrupt state.  Should this include
Fixes tags?

  Fixes: 3713131345fb ("KVM: x86: add KVM_CAP_X2APIC_API")
  Fixes: 9cfec6d097c6 ("KVM: x86: Fix lapic timer interrupt lost after load=
ing a snapshot.")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179758163097.14636.=
10918938598020250854@gmail.com?part=3D1
