Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798192632;
	b=gBs+Gq5ML85+Qg7AKBAsv4FogokJ1uLHfdaAowtWJ6vkItMrjsMO9LzOj6i8texyQbZE
	 Qu3MyFaP+qk4yK7FAf2dtRwssu4qPFeTLKI5V4WOvUwgOO7/gHd8KCrvQe5nLLbY5rwcV
	 k3TdSeZNmOH4TwYlcfYk7fOwWX3rTMc+GON3O+xxChkqBgPRFwXNdQf3KMGJFcJH+5UR0
	 SzgXz8H7bLvTBuYV36hkJIvWV5VmL9g6zkHvWvjvTjUlVADXvtj5/QtbAf3yR5SGCggVE
	 0+f/AaZhNtlZobw04Y/vmud39+hzhwgZLmRvRG4qOzhJvtL0sihLycXl50sl+dSomLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798192632;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gu5V2E3ADkp+HBX4e9xp2yr2NUHmf5gXR25oR3jcHeM=;
	b=ehlZHsOECu/NFFmuoRS6etiPunQ5SDTN40E9WVVortp0g7gEd04Pp6ziNJUCyDJOhIrj
	 3nm3DhvQJV1L0QxGWr7gjAbnjsOLwRt8a/OAQElB0lpaQirB5Py/EU1X+Vi1vvDlNoWgy
	 gtE+wHcZMsLObA7NELQwzA9y8Uv23T2ihQa31S7IQPiui8ET8AScXYKZsIdAM7u2hu+Qs
	 jDTiMVxGOMZDvAZOFKNtNRgdXqkgkKbMxIhqZtrN08M/1JoOVZHALnManqIn6DW+dTRfQ
	 BE5W6UW75kK7aYpmOmUN49WIWCZ2Sa7VhQE7xVkFUF7wZtTeDoMXt69JHF7YWutfxAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kjXto9P4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38628606A31A
	for <kvm@vger.kernel.org>; Fri, 25 Dec 2026 09:57:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kjXto9P4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1C661F000D9;
	Fri, 25 Dec 2026 09:57:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798192631;
	bh=gu5V2E3ADkp+HBX4e9xp2yr2NUHmf5gXR25oR3jcHeM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kjXto9P4umn2bQdYTO74NesS6qALUiu1/f+/p/QfE8RqHRgR3CJAW8fz14YwJPrmu
	 TAp1xtb0qPxJ/uG91lY/IrGrrVzLdlKqXt+XKxrzSFOKuqg2F4r7YTtzWaY61in8hq
	 M1ejp8P6RGflj1poo2LpsdUTs5mijqqlWwhWVwOrya2+TPRS4RlEfuJjWOFSHTyiNB
	 MJ7P0DSWyi9b9pcejzpvLFJ/nuAtxuGV+33zYTgD7DMVvd3Dwn+6/rX4BTJFvQGz0G
	 TV0mBvPZUsRA0im1EwckuL/khPKkRlYEpmA3Px8ol0iZNOiPhpHBGGSslVlXVefE2j
	 vxHrJ3SVy1UUQ==
Message-ID: <sashiko-outbox-288145@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] KVM: nVMX: Track a full PML buffer in the page
 fault, not in the vCPU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Amirmohammad Eftekhar" <amirmohammad.eftekhar@cispa.de>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261225094751.4022948-3-amirmohammad.eftekhar@cispa.de>
References: <20261225094751.4022948-1-amirmohammad.eftekhar@cispa.de>
 <20261225094751.4022948-3-amirmohammad.eftekhar@cispa.de>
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
Date: Fri, 25 Dec 2026 09:57:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] KVM: nVMX: missing Signed-off-by trailer in commit message
--

commit abe420c8e97bbf830bbcd952b388ac08d903a524
Author: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>

> KVM: nVMX: Track a full PML buffer in the page fault, not in the vCPU
>
> Pass the information that L1's PML buffer is full along with the rest of
> the page fault, instead of storing it in the vCPU.  The flag in the vCPU =
is
> reset only when the fault is injected into L1, but not all users of the
> page walker do that:
>
>  - emulator_cmpxchg_emulated() ignores the fault and falls back to a plain
>    write, which translates the address again.  The second walk finds the
>    flag still set, and the WARN in nested_vmx_write_pml_buffer() fires.  =
L2
>    can trigger it with a locked instruction on emulated MMIO.
>
>  - load_pdptrs() and KVM_TRANSLATE drop the fault for good, i.e. leave the
>    flag set.  The next EPT Violation that KVM reflects to L1 is then
>    reported as PML-full, even if L1 has stopped using PML by then.
>
> Remove the WARN along with the flag, there's nothing left to go stale.
>
> Fixes: c5f983f6e845 ("nVMX: Implement emulated Page Modification Logging")
> Cc: stable@vger.kernel.org

[Severity: High]
This commit is missing a Signed-off-by trailer from the author, which is
required to certify the Developer Certificate of Origin before a patch can
be applied.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225094751.4022=
948-1-amirmohammad.eftekhar@cispa.de?part=3D2
