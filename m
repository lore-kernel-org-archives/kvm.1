Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504786;
	b=2/cu4lhyKKP1kxbZLt//v1IPelePo55+t/IrJa2UbDP2MD7/THAKSvkt4eLhOg7mCLxX
	 ZzEiCeLlFBZJyrqmC1fKOnotiG6UEHTOBKMMa8EinxIQAI5C4jxTt7S/OzW38VTwZoRr5
	 dc6XbqLjiDFyDfWTBQK3GcVGRQauPIIbhz27xUXyCKdvlr+D8n3hx8od4AWgEKM2FmpbJ
	 5pRQISz/bcY9Z46c7VB3sA0HPUX3FtW10FSO/rD2UgKcMN6uF/ihrRGUI46epgvM6Uxca
	 nV7Zoxz2PA94fLYVfo3B9OK0URL35cA899sq4fPNfa5ColxDyrxNqWC2QjpQNgSUSdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504786;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tClyS+E2t8+i5U6dmaXOh1+KM524u/olIE/xEgy7oNw=;
	b=X7EDcFcaunSCNsqEV347PPxq415n5jebfiCjnc2aEPvpJ7RPR5DgGdOUvL/MpnHCkoJa
	 rcKO5hXNBgQFfYPL2LaeUJoTym8D8658T2WY811yabF5+X4eaHIW4l8WNiOaq1EDeVJuq
	 SVtRe0DEcO497qy3iXHVQb/G7YpJObn7FYnsqpD9ZsTIaHAL/xrnfRajxSeMQD4qSOI8r
	 XMTe75PX+c3LSiKg3syHayscd49TZXxP2FbpwlZ7XpMnBYq3uRmqvfMo/sv9XcnolW+1+
	 m8NcAmI3bwfu814qIvslQUMwnQMn0366UxFyAhNo4YHVg8kOqUlUrQs4wjWJ3xh4hUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gYx0OdG7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFE33606A32C
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 10:53:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gYx0OdG7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 409D51F01573;
	Thu, 17 Dec 2026 10:53:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797504786;
	bh=tClyS+E2t8+i5U6dmaXOh1+KM524u/olIE/xEgy7oNw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gYx0OdG7pa4Hyh8vZX6qwmGliE89zM4fATS7KFszJCicREXCBWVd5SQL2BjBbVnLV
	 aj83qb0eoUzy4zFMzw3QzwsVGUin8EnLl172B7XDPMKEabn657mJWknaLAt/ikI6Y9
	 imv3o20GDOPG89Ol3XD4f24MHkj4+V3a/te+UWZXJw/t6BCn+4BPWgZMjAfB6OBlCY
	 r7rDByNOFJNBqjKo6fVe6/rgB7YVQKmBarML3ugxLKIfDrfexq3ZET+Ndsh2At20SL
	 28iPIV7C1g26bjljpwWwMpu1IU1pqjlT2PexrJDabea1a1VBj3oLb4aI7fu04NStxe
	 FDzRK6FWt1nUg==
Message-ID: <sashiko-outbox-275085@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] KVM: x86: Apply the userspace MSR filter in the
 WRMSR fastpath
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ahmed Abdelfattah" <me@ahmedabdelfattah.dev>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261217-kvm-msr-filter-fastpath-v1-1-0b71a18a249b@ahmedabdelfattah.dev>
References: <20261217-kvm-msr-filter-fastpath-v1-0-0b71a18a249b@ahmedabdelfattah.dev>
 <20261217-kvm-msr-filter-fastpath-v1-1-0b71a18a249b@ahmedabdelfattah.dev>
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
Date: Thu, 17 Dec 2026 10:53:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] KVM: x86: __handle_fastpath_wrmsr() calls kvm_msr_allowed()
  unconditionally
--

commit c0a59a1549e51952a948fe8189c21b1f437f6ed1
Author: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>

KVM: x86: Apply the userspace MSR filter in the WRMSR fastpath

This commit adds a kvm_msr_allowed() check to __handle_fastpath_wrmsr() so
that WRMSR writes denied by the userspace MSR filter fall back to the slow
path.

> diff --git a/arch/x86/kvm/msrs.c b/arch/x86/kvm/msrs.c
> index c58889cf36f55..a66632c4753a7 100644
> --- a/arch/x86/kvm/msrs.c
> +++ b/arch/x86/kvm/msrs.c
> @@ -924,7 +924,8 @@ EXPORT_SYMBOL_FOR_KVM_INTERNAL(kvm_emulate_msr_write);
> =20
>  static fastpath_t __handle_fastpath_wrmsr(struct kvm_vcpu *vcpu, u32 msr=
, u64 data)
>  {
> -	if (!kvm_pmu_is_fastpath_emulation_allowed(vcpu))
> +	if (!kvm_pmu_is_fastpath_emulation_allowed(vcpu) ||
> +	    !kvm_msr_allowed(vcpu, msr, KVM_MSR_FILTER_WRITE))
>  		return EXIT_FASTPATH_NONE;
> =20
>  	switch (msr) {

[Severity: Medium]
Does calling kvm_msr_allowed() before switch (msr) add SRCU overhead to
every WRMSR fastpath and non-fastpath exit?

For any MSR outside the x2APIC range, kvm_msr_allowed() unconditionally
takes and releases kvm->srcu (two full smp_mb() barriers) even when no MSR
filter is configured, and scans the filter ranges when one is installed.
Every MSR_IA32_TSC_DEADLINE timer-rearm fastpath exit now pays this cost.

In addition, every non-fastpath, non-x2APIC WRMSR exit hits the default
case and returns EXIT_FASTPATH_NONE, where kvm_emulate_msr_write() calls
kvm_msr_allowed() a second time.

Moving the check into the MSR_IA32_TSC_DEADLINE case avoids the duplicate
lookup on non-fastpath exits, and caching whether writes to that MSR are
allowed in kvm_vm_ioctl_set_msr_filter() (which already synchronizes SRCU
and kicks vCPUs) would keep SRCU out of the fastpath altogether.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-kvm-msr-fi=
lter-fastpath-v1-0-0b71a18a249b@ahmedabdelfattah.dev?part=3D1
