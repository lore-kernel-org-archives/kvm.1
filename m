Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798192672;
	b=zWgQ659O504XqRzAKHLlm257nE7DN4/vGXaPjMh5MwSrf+28iALMGxnHFqHXaeKerIU5
	 mevazF2vcuKJo6X34o9tHtsNiXG9glpKWh5Ng3SAm29V9KGBBMFW4jpKodssa8Ij4wy4f
	 z+pq1nB8IjlRqaOYTxyYVqp60E2Kh/G/NDPPXnAVgactbE3ucRq/Du7oR6DqOtq3TkmXO
	 03+ryqSIEKvYoLCH1DU4b9uBGDHn1hhgxaieEmNhvS2S/txYbx2kXKrIndBtqjuYgjrYD
	 scJwRNhf0vStBURy0/flr9cRWgc/nglcLYnWnawWoVV2Aw6QHgNtBQ/q/+pBhtnrc0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798192672;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fWa8Y2+8KYTy3wSCH6YDdzS6fl7si5h4TxmJj0r88a8=;
	b=ljdVXOat7UeS8qX1KGbsyiZk0c33wEEJm35R1EKPbYuNi8NV8skXaM9du63NDbqjMjiu
	 uw2WWAK5l6ParpqthBhjvnXUxcy0rgECyGk9NbYPh0EJ/gX5YgeNazE8tICyTLBNmHnDf
	 nyIxFJiCxb/wRKHhvVV7OchVr8HKps3ORZuVS4yuOHgH2+rIR97qiOptAnYfvu4LSuFA0
	 14AH9aVe/Q1nFGgaAty54BktZ5iIFmr5SR26f4ftLKL5/mZ0ir5wxLbXexx1OEb1Yexih
	 y6mG3ACzjW0/uUSn95wO7l7ErF68oEVdsD3xCQ6TRue1qXbsqSoUQNVByyXDI9YYdDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jU1tHPuF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86B1E606A31F
	for <kvm@vger.kernel.org>; Fri, 25 Dec 2026 09:57:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jU1tHPuF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 506651F000DA;
	Fri, 25 Dec 2026 09:57:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798192672;
	bh=fWa8Y2+8KYTy3wSCH6YDdzS6fl7si5h4TxmJj0r88a8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jU1tHPuFK9cdAtthFrMv4SUm9K8vGWofVCFAdd13+JSJ/a0K6m0y9m6WoMbtnovIb
	 iONueQ8kTMVaI2eBWOPSq35SmqYqQGc+51eXkXtPnQ2MfFRw66mEkC7FB1hLoiPnVu
	 Eqj73CdKqMHB7sA1aKOlihX+U/Q8t+0Q6UbbPmIrkMFpJHGItyqqfm3hDNJkoepo4z
	 W+BC/0wseJH9gIIuY3N8qQ4F7BOBRBeVR8TPMUoEety7KuEKWxMUjxkd5NxntVhv6z
	 kXKxNCXPYz5867rztgYRZadDW/zAYoRmoTY9gjCmyv9eeDJ4y2rZqsXXzPPQFqw0sk
	 w7Cm3AR19DiJg==
Message-ID: <sashiko-outbox-288146@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] KVM: nVMX: Don't WARN if emulating a write for L2
 fills L1's PML buffer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Amirmohammad Eftekhar" <amirmohammad.eftekhar@cispa.de>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261225094751.4022948-2-amirmohammad.eftekhar@cispa.de>
References: <20261225094751.4022948-1-amirmohammad.eftekhar@cispa.de>
 <20261225094751.4022948-2-amirmohammad.eftekhar@cispa.de>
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
Date: Fri, 25 Dec 2026 09:57:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] KVM: nVMX: missing mandatory Signed-off-by trailer in commit
  message
--

commit 31e1f8d88069521cb75773f51348444e3690d402
Author: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>

> KVM: nVMX: Don't WARN if emulating a write for L2 fills L1's PML buffer
>
> Only sanity check that a nested PML-full exit stems from an EPT Violation
> if the fault came from hardware.  KVM also walks L1's EPT when it emulates
> an instruction for L2, and logs the page in L1's PML buffer just the same
> if the write has to set the dirty bit.  If the buffer is full at that
> point, the last VM-Exit wasn't an EPT Violation, but e.g. due to the INS
> that KVM is emulating, and the WARN fires:
>
>   WARNING: vmx/nested.c:447 at nested_ept_inject_page_fault+0x661/0x7e0 [=
kvm_intel]
>   Call Trace:
>    __kvm_inject_emulated_page_fault+0x141/0x1f0 [kvm]
>    inject_emulated_exception+0x190/0x220 [kvm]
>    x86_emulate_instruction+0x16ea/0x1c10 [kvm]
>    complete_emulated_pio+0x110/0x1f0 [kvm]
>    kvm_arch_vcpu_ioctl_run+0x1ae7/0x1f60 [kvm]
>
> All it takes is an L1 that uses PML and lets L2 access an I/O port or a
> device that KVM or userspace emulates.  Xen does the former while it live
> migrates a guest, as it doesn't intercept port 0x80.
>
> PML-full is the right thing to report to L1 in this case, too, but don't
> take the "NMI unblocking due to IRET" bit from the exit qualification of
> the unrelated VM-Exit.
>
> Fixes: 23ffe4bbf807 ("KVM: nVMX: Add a sanity check that nested PML Full =
stems from EPT Violations")
> Cc: stable@vger.kernel.org

[Severity: High]
This patch is missing a Signed-off-by trailer certifying the Developer's
Certificate of Origin, which is required before it can be merged.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225094751.4022=
948-1-amirmohammad.eftekhar@cispa.de?part=3D1
