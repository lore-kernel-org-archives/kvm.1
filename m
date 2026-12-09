Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796779287;
	b=c+zNJnDQr0EIClGyNf7dbOqpI3KpJJ4EWpAioIEzp+DezBhItwK7OSnL7wqGUHIqCPlZ
	 MyphGc2AtUAN3FcI7XPRE1fcCfH407t/AJclknpjuWKgTCe+bpT4kGYizMoSBm8WQhb3/
	 BTesqEXTtNy2ciW+8sJ8+H/uhWYqjM+cbDcFBRGUfQYSS/JGomI9/ZMR/ZD8H6YFWtUSr
	 roLJkLVvvDLNwgYfrGqszb4xjyW9hJOBSHXuDcQ9RgDlIe9LW+Tuq6nEctwlW6ZjzB4XU
	 EAHeAJs/F7vYfIPHbtToxmPm/Wt8WYmL+KJ9a6nJOTNzHQd5HoScFBcbz47diLm1xdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796779287;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2AvyWxB40j3Wu7IYmu7KlueLnY3XmJCfM33c0TTcAYE=;
	b=HpAUFdPEYvv9YqIH/lyPPbCevB1EjMh+6FaTRV62f00o3d+QldOUolfhfKrjnlwMun+L
	 7ohOrmwUWTxM/vTy0ytA/cFn8PHORzhtQHhKnM+uhfuqN+fnVy5fTn+8rSUOKPnj0aZM9
	 CHnLfEHxM2OELayBuxUw1ACJH67y8IccVDX3ziUlKFDHqXnTFfh7pkLnONfYjd8nI028p
	 2Qm5JKmKOnmPrFCIOab446jSFkNpy5txw2ckXQuTqWq66+uKA2RHB48zuNoMu47ls8P6+
	 Zei8rWtos5NY5+wjY6fGxRtSX9L7TzBnqYqZiieXZ5b+yWWmTE23iNkS7WHuO5bhcPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kVSUpNKE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FCAD606A32D
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 01:21:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kVSUpNKE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 086171F0092B;
	Wed,  9 Dec 2026 01:21:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796779287;
	bh=2AvyWxB40j3Wu7IYmu7KlueLnY3XmJCfM33c0TTcAYE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kVSUpNKEHAU0xMhFc9iu3xUm8gMb4IxeXn4u5blQ95Y8OZOW4PvOQgvGnV4Pv8oPZ
	 9LFDEzL+w4TwzmJfa39shzZ0B3DAbxhM6JMeU+ZHb/pBMAms3TDMLHCUoj8tW1xHeS
	 zavESfoySgnpRDEeOw27uLvptrXu2b1FqlCLhXPa6vRsEaxXtLreq4sYent7nFsTj8
	 +IeBmN9g8GgBiwyElhlz7WuSz2Pbla/A6oeELbQmiuk9QmnehI43PwWfm41rio4X3Y
	 B7y7gB9pRWuu0pDtRPuqYexPBSM3TJ4wEzt+zzHJU77Gj9WRxYd2XvKOEb3d27ss6G
	 IYjN11X3l3s3g==
Message-ID: <sashiko-outbox-257791@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 16/27] KVM: nSVM: Flush both L1 and L2 ASIDs on
 KVM_REQ_TLB_FLUSH
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yosry Ahmed" <yosry@kernel.org>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261209005902.2515312-17-yosry@kernel.org>
References: <20261209005902.2515312-1-yosry@kernel.org>
 <20261209005902.2515312-17-yosry@kernel.org>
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
Date: Wed, 09 Dec 2026 01:21:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: nSVM: svm_flush_tlb_all() checks Hyper-V enlightened TLB on
  active VMCB
--

commit 80d3dc1d8aca056384401a0fbe721b309da902d0
Author: Yosry Ahmed <yosry@kernel.org>

KVM: nSVM: Flush both L1 and L2 ASIDs on KVM_REQ_TLB_FLUSH

This commit updates svm_flush_tlb_all() to set TLB_CONTROL_FLUSH_ASID on
both vmcb01 and vmcb02 and purge all Hyper-V TLB flush FIFOs, instead of
calling svm_flush_tlb_asid().

> diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
> index 228df8cd62260..167a263d75215 100644
> --- a/arch/x86/kvm/svm/svm.c
> +++ b/arch/x86/kvm/svm/svm.c

[ ... ]

> @@ -4327,7 +4322,11 @@ static void svm_flush_tlb_all(struct kvm_vcpu *vcp=
u)
>  	if (WARN_ON_ONCE(svm_hv_is_enlightened_tlb_enabled(vcpu)))
>  		hv_flush_remote_tlbs(vcpu->kvm);
> =20
> -	svm_flush_tlb_asid(vcpu);
> +	kvm_hv_purge_all_tlb_flush_fifos(vcpu);
> +
> +	vmcb_set_flush_asid(svm->vmcb01.ptr);
> +	if (svm->nested.vmcb02.ptr)
> +		vmcb_set_flush_asid(svm->nested.vmcb02.ptr);
>  }

[Severity: Low]
Can svm_flush_tlb_all() miss the Hyper-V enlightened NPT TLB flush for
vmcb01 when serviced while the vCPU is in L2?

svm_hv_init_vmcb() sets enlightened_npt_tlb only on vmcb01, and
svm_hv_is_enlightened_tlb_enabled() checks only the active svm->vmcb.
If kvm_flush_remote_tlbs() falls back to KVM_REQ_TLB_FLUSH while a vCPU
is in L2, the check returns false and skips hv_flush_remote_tlbs().

That leaves vmcb01 with only TLB_CONTROL_FLUSH_ASID, which does not
invalidate NPT mappings under Hyper-V EnlightenedNptTlb.  Once nested
VM-Exit stops unconditionally flushing L1's TLB with separate L1/L2
ASIDs, L1 can resume with stale NPT TLB entries.

Checking enlightened_npt_tlb on vmcb01 instead of only the active VMCB
would avoid skipping the Hyper-V flush while in L2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209005902.2515=
312-1-yosry@kernel.org?part=3D16
