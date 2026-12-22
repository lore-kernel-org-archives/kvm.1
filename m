Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938056;
	b=nL3vx+pQ3xNk3AzIviVF4qCeU53LfOW9YlazzBXkVVl/12Zc3cDA/xHaWmXTUAvZ7rZy
	 Etn3ALqU8VipO9RAkIZmthPPr8ORY2toObNNqcezC94NT7IfC+Ad9ZbfXWIGcUIFXBlEH
	 fFZEDVqy8P9YU5oNYsiO3urE+px3ZIoARsU2FSDQbkHJnT/XBY/OCMd4N7m51J7y7nfK0
	 P6TEdLKPzBLcg2qhBlO41k5TSQeeJbvo8xlNkx8b2PhlgdZOmiPzoWDmMW8cb3eaSPtOd
	 dA2CTaPXy7g5g2n61w0VdwhvqYR4s7dfv4xs4iLOitJojCiYMaxnPvzpSY8LhLl1v5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938056;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zhPLiYbAnhhM83439r7o7+7k7TQO9n244x6NRi7HVrs=;
	b=GximkO8gyE/SEYnLIpWkF3QT69VlWzQ6fn6EXypzNMwjhwfQZ0ExLnlmWam9f2emcGXc
	 g9zBcWWt/Rrh/TvmlAylume3kmiAL0AOKkQkoiVJtIYAikB93MRXatBpENjyMj0JROvuB
	 KMbTtf8tFYKPGfoQmv2ouLcHhkms1yqbCmZcDRzkGLj6xgBKQiyMvEPS7zPfB0+cHcRT8
	 mDzteRI63UMmNBPr/iXyEyk4ZOjcQi1HPNWoHqA3+/GtNpjeAsnk1v4/Lj3QGuvHX1bek
	 SfIHpFvcuN9I3vJgDLv0++vCgyLAlaOfW+N5CgUgwRgxqzOPibfjLpsHfG/8rFajh2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H34nrkXL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9040B606A31A
	for <kvm@vger.kernel.org>; Tue, 22 Dec 2026 11:14:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H34nrkXL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F1601F000D9;
	Tue, 22 Dec 2026 11:14:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797938056;
	bh=zhPLiYbAnhhM83439r7o7+7k7TQO9n244x6NRi7HVrs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H34nrkXLKwqj5zelx3dPl4HDgE8uQErQF3SuEV8A7I9AZbV/XIN0LcoUFrWk7YRui
	 U2BWV+NuA5tYADyGAeq1rQhWazv12g6r1DK5sosdsXSs1Y8HzAnT8GRw61rXvxUdBs
	 9lYA7gcrkmX+Znr0yaKtuSFnmlcw47s/trFDrZDWwxaJsJUXD7l/cge7p+TJFmft+A
	 CIk/Ts75zJRZ0c8W1NjAEBGwksroIfVVfwdudNIFRvqOuKe4TP8KxLIQheIANdOPMn
	 5qNc46WKK14c1RRRTR61UPG78gNoGBhUZ0LpE94o1g/FAryfYhZCM+R59+MOUfsQEH
	 m8tvCAaOBXvLg==
Message-ID: <sashiko-outbox-284182@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] KVM: selftests: Add a test for NMIs pending across
 SMM entry
Reply-To: sashiko-reviews@lists.linux.dev
To: "Amirmohammad Eftekhar" <amirmohammad.eftekhar@cispa.de>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261222110633.2410650-3-amirmohammad.eftekhar@cispa.de>
References: <20261222110633.2410650-1-amirmohammad.eftekhar@cispa.de>
 <20261222110633.2410650-3-amirmohammad.eftekhar@cispa.de>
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
Date: Tue, 22 Dec 2026 11:14:15 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: selftests: fold narrow SMM NMI case into existing
  x86/smm_test.c
--

commit 200f52840e0f4763ea1374aa8bf77ab44eec3325
Author: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>

KVM: selftests: Add a test for NMIs pending across SMM entry

This commit adds a new x86 KVM selftest that queues two NMIs and an SMI
before KVM_RUN and verifies that the guest receives exactly one NMI after
the SMI handler executes RSM.

> diff --git a/tools/testing/selftests/kvm/Makefile.kvm b/tools/testing/sel=
ftests/kvm/Makefile.kvm
> index 6e70ee45854e6..544f27a6ff370 100644
> --- a/tools/testing/selftests/kvm/Makefile.kvm
> +++ b/tools/testing/selftests/kvm/Makefile.kvm
> @@ -125,6 +125,7 @@ TEST_GEN_PROGS_x86 +=3D x86/save_restore_pf_stress_te=
st
>  TEST_GEN_PROGS_x86 +=3D x86/set_boot_cpu_id
>  TEST_GEN_PROGS_x86 +=3D x86/set_sregs_test
>  TEST_GEN_PROGS_x86 +=3D x86/smaller_maxphyaddr_emulation_test
> +TEST_GEN_PROGS_x86 +=3D x86/smm_nmi_pending_test
>  TEST_GEN_PROGS_x86 +=3D x86/smm_test
>  TEST_GEN_PROGS_x86 +=3D x86/state_test
>  TEST_GEN_PROGS_x86 +=3D x86/vmx_preemption_timer_test

[Severity: Low]
Should this test case be folded into x86/smm_test.c instead of adding a new
standalone test binary?

x86/smm_test.c already checks the same KVM_CAP_X86_SMM requirement and uses
the same SMRAM_GPA and setup_smram() helper.  Since this test has no extra
capability or hardware dependencies, adding it as a self-contained case in
smm_test.c avoids the build and runner overhead of another executable for a
single narrow SMM scenario.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222110633.2410=
650-1-amirmohammad.eftekhar@cispa.de?part=3D2
