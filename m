Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778877;
	b=qJiKxcgGaibeuOvV/Pg7K5IYaSG5lDb9q7n2I62/WfIfi8KX4WVXHSLGtzB46XGpUWIJ
	 9f75hkMJA/0BkNCZjHGQx9d1UczHa1NPrYpIhP+KK4bXYl1nql3HgbDdTwW4+YF7bdMuM
	 bGDZwr8sV0grTptJCFfEKH5l2EHWHRyS4zsDKkecYBJ/JzP2TZUaX9Xb+lkB+84iSzPqb
	 0eZIuiHjgrZgQYX2zbBV8DtQsLxmgtjd2AaUnub7Rp8EMXbiSPLX7pyPoJzHWlPwqAx2b
	 M1v89+zRGEjmg05p4OyiWVNRHzPIDexyCf1HjFMBxxmQADywptRdH4nwWPdpXQipXiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778877;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3V/E0ZcaOfM01AfxIgwgQaQTBSWeQ5RpFEkGekwyhl0=;
	b=2JTghhPiptGUysZt9SyDstH59zXhyQEyvSTarpwc9p3EWhkwm3wfJb/2nKopCqBEDPBW
	 Zh9vQSHWiPjSzwCq8P7ttOo8ajuenKHR6iCh+/jSqj/EO+v86KfwQJhQbaFY53AtGg8Gk
	 WZLnWrIw+FwWxId/MVkfGzOsdKVT0Wb6/vfby/nnTo6mlAmt5U92YXwLQY+BgaCv3W6t4
	 0+EBBBmkHAC+4t0nH4k//4g0w1oxIVB6gXbldDl+IuaNH+8uNFshuj59oS5oyGj7pRB5j
	 N6SFV8QHIuMq7+Yo046de+QelcS/4WsQ/mOSDgfXO6wvAA00Y5wr4RnxhM3za/0IMzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aOoDzUim;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28713606A31D
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 01:14:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aOoDzUim
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A819A1F0092B;
	Wed,  9 Dec 2026 01:14:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796778876;
	bh=3V/E0ZcaOfM01AfxIgwgQaQTBSWeQ5RpFEkGekwyhl0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aOoDzUimypw7FVIyhmNkLA+37Z+6TUtBz6uaFU8TfsnBFOQDRNhzBEQsr+WHwR2xi
	 xTKsXOJ0iAEIvI+DoskDzHdccKF2nDOkqsgOe2l6namFTcZU/Ml+SKg5c8T9Hfo4FR
	 qdm1S8gpDGWMCTP2a25BG+P9ad9s59RSGyVdPTikYtGBmVbKrNOxJt4fWaSavxnWTZ
	 zd4w07V6q0RUDYBkmQWk3t20O0h7y6dpbV/Z4RceERVN74d7QnOIuo9YRC8EvcUZ7A
	 iPyKf9ahIKFXMPqbtVfcu6YC9XAB7xYRFVUUuSxp9F7rTOoaYh+YeGpLa1tAnjW95J
	 28O56d/sWuZZQ==
Message-ID: <sashiko-outbox-257772@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 11/27] KVM: SVM: Only flush the fallback ASID when
 used by a different vCPU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yosry Ahmed" <yosry@kernel.org>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261209005902.2515312-12-yosry@kernel.org>
References: <20261209005902.2515312-1-yosry@kernel.org>
 <20261209005902.2515312-12-yosry@kernel.org>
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
Date: Wed, 09 Dec 2026 01:14:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] KVM: SVM: unconditional cross-CPU cmpxchg on svm_data in
  svm_vcpu_free()
--

commit 9c862ff899ccbf8005bd2bb186e30ec2580ffed3
Author: Yosry Ahmed <yosry@kernel.org>

KVM: SVM: Only flush the fallback ASID when used by a different vCPU

This commit tracks the last vCPU that used fallback_asid per pCPU in
struct svm_cpu_data so pre_svm_run() only flushes the fallback ASID when
a different vCPU uses it, and clears the pointer in svm_vcpu_free().

> diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
> index 8fbd05d101db5..90847188c1de9 100644
> --- a/arch/x86/kvm/svm/svm.c
> +++ b/arch/x86/kvm/svm/svm.c

[ ... ]

> @@ -1417,6 +1419,11 @@ static void svm_vcpu_free(struct kvm_vcpu *vcpu)
>  	svm_vcpu_free_msrpm(svm->msrpm);
> =20
>  	free_asid(svm->asid);
> +
> +	for_each_possible_cpu(cpu) {
> +		sd =3D per_cpu_ptr(&svm_data, cpu);
> +		cmpxchg(&sd->fallback_asid_vcpu, vcpu, NULL);
> +	}
>  }

[Severity: Medium]
Can this unconditional cmpxchg() loop cause cross-CPU cacheline bouncing
against hot VMRUN paths during VM teardown?

On x86-64, cmpxchg() acquires exclusive ownership of each remote CPU's
svm_data cacheline even when the comparison fails.  Tearing down a
multi-vCPU VM therefore issues O(vCPUs * possible CPUs) remote RFOs even
when fallback_asid was never used.

Because fallback_asid_vcpu shares a cacheline in struct svm_cpu_data with
save_area_pa (read in __svm_vcpu_run()), save_area, and sev_vmcbs, these
remote writes invalidate svm_data out of the L1/L2 caches of active pCPUs
running other guests.

Checking READ_ONCE(sd->fallback_asid_vcpu) =3D=3D vcpu before cmpxchg() (or
tracking whether the vCPU ever used fallback_asid to skip the loop) and
keeping fallback_asid_vcpu out of the svm_data cacheline would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209005902.2515=
312-1-yosry@kernel.org?part=3D11
