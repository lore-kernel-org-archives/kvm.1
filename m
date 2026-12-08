Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796708481;
	b=OpkScU4qD22UaahMYrs4hd5R+ffyaZR9K4SAc6r3Q/ONV8kVvHbIcKlGaKciEj1FYUY2
	 ZYk0n5ZRW5xNdkGZB7tpQeBmKsC+p4MB9sBdHc8eQt0aNkEaA0Y/DCh0APjMoDjrKjbJk
	 Fk1qUF++hnSOY3dV9FvqqYmg6YCTQjRgTi9HYf9EOfVux9U0KAeaPJtpqosLTjGPcGLDE
	 rg/joo+gB+ohrfVhbrohkLu4NlCeIB88bJUCtPSSeBQu50BtEbm3G4CA39ZVjvHojiMa1
	 ILehukRv5fxiEy5116DkbUay8uBkseKWB38QYuH/VYu3jiKvd0Rnv15Pv1g0tTiU+aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796708481;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tLczFb1poZphDA25FWOE/yahwJ0iaUOlZC9dLb+DH/I=;
	b=cLBbQd25Gk+n1os4pe63TVuz4/TCkpcrqIxd5aeF02QdTyEdu1lwdRZryFR2OMHc6CNm
	 rWveiwIu9A1KxwVHUnxgkJmqusuYXqxezr/prBuwCUQWD8ebkD7q7Q08PeV3ZcEZ2EcYC
	 sgHYDz9jJLkt4MNXPYxkPEpIUyJlsnQvPpK4hQ0/7YLtWW62Lp8DaYBCuONWyZGsf8Lnd
	 79AbSGVQY8JBZaU/bkhtFncAP5KKLzoRyDsnmIV4fM7+Lgzs4srZEXTZovXW0lKtxer3v
	 ru9LbRqT2Frde6VJ357jb7RVTALW7GRCnYZACC7sGqUjHBPfYsSOh72ajXsxcJ08HOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R33Pw+Go;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66EC4606A32D
	for <kvm@vger.kernel.org>; Tue,  8 Dec 2026 05:41:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R33Pw+Go
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E358A1F00936;
	Tue,  8 Dec 2026 05:41:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796708481;
	bh=tLczFb1poZphDA25FWOE/yahwJ0iaUOlZC9dLb+DH/I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=R33Pw+GoFGRpBO4/WgQK6gIbzJ7ptJIT4+exqfbhmC/0gammP35AJJTqahRgdXREW
	 J8PfmYJfuc+6CGl1SX26JI8iEiI0u/BW2/VE8F8QLQ3+9C7FwTcR1X+HMqns5hwmkN
	 acb3gExTcgBFYAtTqnzXQfSEJ06vOCMAEFgwxV8iA3U9ZPqkKl0lV9k6viJZtVD30J
	 2TFLw56mAetGn28XZXs3yywGrCMdTPoBHMexnASti12YfPSbAJQQ7Dao4k5ixSnsyX
	 PTKMsw7//iCYvTDRQmtoMkprtn4ve02MDSyrBp3v0qMfsYvY2NwvyhL95sqYQh/gDm
	 zTQ2gB1oIOWBA==
Message-ID: <sashiko-outbox-255815@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] RISC-V: KVM: Fix CSR restore after vCPU migration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tan Chi" <tanchi25@mails.ucas.ac.cn>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261208052752.615644-1-tanchi25@mails.ucas.ac.cn>
References: <20261208052752.615644-1-tanchi25@mails.ucas.ac.cn>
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
Date: Tue, 08 Dec 2026 05:41:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: riscv: redundant csr_dirty flag alongside last_csr_cpu in
  kvm_vcpu_arch
--

commit 3e75baa63ef944624a1aad444d1f394381557e56
Author: Tan Chi <tanchi25@mails.ucas.ac.cn>

RISC-V: KVM: Fix CSR restore after vCPU migration

This commit introduces a separate last_csr_cpu field to track the last
host CPU on which guest CSRs were restored, resets it on vCPU reset, and
marks CSRs dirty when finalizing vCPU configuration.

> diff --git a/arch/riscv/kvm/vcpu.c b/arch/riscv/kvm/vcpu.c
> index 1fe48918f524f..def627cfdf279 100644
> --- a/arch/riscv/kvm/vcpu.c
> +++ b/arch/riscv/kvm/vcpu.c

[ ... ]

> @@ -601,7 +603,7 @@ void kvm_arch_vcpu_load(struct kvm_vcpu *vcpu, int cp=
u)
>  	 */
>  	if (vcpu !=3D __this_cpu_read(kvm_former_vcpu))
>  		__this_cpu_write(kvm_former_vcpu, vcpu);
> -	else if (vcpu->arch.last_exit_cpu =3D=3D cpu && !vcpu->arch.csr_dirty)
> +	else if (vcpu->arch.last_csr_cpu =3D=3D cpu && !vcpu->arch.csr_dirty)
>  		goto csr_restore_done;
> =20
>  	vcpu->arch.csr_dirty =3D false;

[Severity: Low]
Can csr_dirty be dropped now that last_csr_cpu is separate from
last_exit_cpu?

Previously csr_dirty was needed because last_exit_cpu is used for TLB
sanitization and cannot be reset to -1 on CSR updates.  Now both fields
are only read here, while kvm_riscv_reset_vcpu() already invalidates
CSRs via last_csr_cpu =3D -1.

Replacing the remaining csr_dirty =3D true sites with last_csr_cpu =3D -1
would unify CSR invalidation on one field and remove csr_dirty.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208052752.6156=
44-1-tanchi25@mails.ucas.ac.cn?part=3D1
