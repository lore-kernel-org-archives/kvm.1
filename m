Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797722989;
	b=rJTob6N40gxrBzNTC7xyBzS3xqjvuCksLV64Az8FGvK/ipsUUurEqeXdwjm3BUS0fbEm
	 MiUHr9pE54Y3AcaCLKBPZ3f+WlBWmTrvbyjMyKKTVe/6Ap/pmzJ+beCs0vOZQAq4uSn8O
	 Js9XFHwFBdCeoxTfpycZEipBZYp6CWjsd6rnfPjBKnjxjkePktYNXa40SDxrv99Oxe27R
	 BuTUyUVgan6hEmOSPmzVT4xl78MMCjq+GPLOyy7ORg925ZpZzzyLpn03taTN/VB10xyVM
	 J/5RPaTCDwXZJgkktSSFdkNaCPicTwoRMFyIK0xNvzv8haAxsVw0ygepdfaoOPBnSyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797722989;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EmAarX9xCmObZOsTQCRba+DWwZmmBbGjDkNWXBsLHJs=;
	b=mcbXQldtPS4p7uIBrorcxcIjI/FDEfXGrng60yKQiBZCeo1pb7VN9jI9m9MigkEjfzYw
	 7JVRJ5FkSW+bVri63N4D9sLNZdaqv05JmgO7/RuvDrm0b1dDakbAZNSXgmoYvxJ7FVnx4
	 10S0jf2ZOXxk5sg8Fbk1DpRkmnYfzDZA0qxkrS9BgEXV+447GUhhpJK0OrbL2022gWnLi
	 D6i/zJyG4xvzwOURLvNJJfnHRvHoVSd80vRMLlR0xn810s4aZ9Qn3PAu03AiDG9i+tznf
	 5jsAIoNmKGBCRwzFuwIaHftAbal+hXxae6suQ3iQP6M8Dec/OYwbVuHXg1wbdV5FYcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mDhd0ASx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7CF7606A338
	for <kvm@vger.kernel.org>; Sat, 19 Dec 2026 23:29:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mDhd0ASx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 981A21F000E7;
	Sat, 19 Dec 2026 23:29:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797722988;
	bh=EmAarX9xCmObZOsTQCRba+DWwZmmBbGjDkNWXBsLHJs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mDhd0ASxPOuHbDnx9ZwrS/KuNUk9Y/XHush0jvDc766f5a5BejjlpzTXXLo1SjUzG
	 E6IzqsMUZ/coLO5zQssphrnoQrYXA0shiJa1HJqNga9Zte2QqvK8xNwLCOFvMalMYV
	 86j3BQWKM9wjVEhmc7Ugi/UIejL8a75oLmQQYKp356d9JYUsw6ze0LKorg0OHoRMtV
	 fLdXWSb2793icgsk2lPDX8mnyqwvkvqd4h5iaW4ElKLP6Ivl8Sk+pblh7YpWQtc6mj
	 Ay5iojkRhI/vjhztzP5HjFyIZ8KCm04dHsfT4ZiCttKz60bqsYFiOqtQpraBXEOTPG
	 m5v9cATraYl7A==
Message-ID: <sashiko-outbox-279937@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] KVM: selftests: Test the sregs round trip with
 CS.L=1 outside long mode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Amirmohammad Eftekhar" <amirmohammad.eftekhar@cispa.de>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261219231613.308122-3-amirmohammad.eftekhar@cispa.de>
References: <20261219231613.308122-1-amirmohammad.eftekhar@cispa.de>
 <20261219231613.308122-3-amirmohammad.eftekhar@cispa.de>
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
Date: Sat, 19 Dec 2026 23:29:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: selftests: standalone sregs_roundtrip_test instead of
  set_sregs_test
--

commit 29cb5abd6d783898e3e28a7f4f970f9f0c54f837
Author: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>

KVM: selftests: Test the sregs round trip with CS.L=3D1 outside long mode

This commit adds a new x86 KVM selftest that enters 32-bit protected mode
with CS.L=3D1 via RSM, nested SVM, and nested VMX, then checks that
KVM_SET_SREGS accepts the state returned by KVM_GET_SREGS on the same
vCPU and on a new vCPU.

> diff --git a/tools/testing/selftests/kvm/Makefile.kvm b/tools/testing/sel=
ftests/kvm/Makefile.kvm
> index 68da5c6cdc438..0efa43d5ce804 100644
> --- a/tools/testing/selftests/kvm/Makefile.kvm
> +++ b/tools/testing/selftests/kvm/Makefile.kvm
> @@ -124,6 +124,7 @@ TEST_GEN_PROGS_x86 +=3D x86/private_mem_kvm_exits_test
>  TEST_GEN_PROGS_x86 +=3D x86/save_restore_pf_stress_test
>  TEST_GEN_PROGS_x86 +=3D x86/set_boot_cpu_id
>  TEST_GEN_PROGS_x86 +=3D x86/set_sregs_test
> +TEST_GEN_PROGS_x86 +=3D x86/sregs_roundtrip_test
>  TEST_GEN_PROGS_x86 +=3D x86/smaller_maxphyaddr_emulation_test
>  TEST_GEN_PROGS_x86 +=3D x86/smm_test
>  TEST_GEN_PROGS_x86 +=3D x86/state_test

[Severity: Low]
Should these cases be folded into x86/set_sregs_test.c instead of adding a
new standalone binary?

x86/set_sregs_test.c already tests KVM_GET_SREGS and KVM_SET_SREGS
validation across multiple VMs, and these CS.L=3D1 cases do not need
different build flags or VM setup.  Keeping them in set_sregs_test avoids
extra build and maintenance overhead for one narrow sregs variant.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219231613.3081=
22-1-amirmohammad.eftekhar@cispa.de?part=3D2
