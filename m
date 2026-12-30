Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798661601;
	b=pjd+Pgmk5I6lIJKjHhUZ/boGzik05VnWkki7N2VggG8qLrtBKz390Cqzfil8xLWiU9as
	 gOlkYlhvswKQaXsH/BHq0VszW23dxBX72ZRXJhb2Ot1+wMIlcBiVg5VUGWyRj/S26T14V
	 rVcMgXFVga4JYyZLsqO6AwShaWN7NAVSibo6m22m+pLQiRpLN5k/Nl82/G8LAUty8zGwr
	 VHsxiMwdUGjVqMddJsvwz25R/Bo4Yt6pwhpkkYTZ+cihBqxBm0wz4mMm1Syv6PVnfPD5z
	 uCSDJ9BFvdWPuFJ2PgU0vErFzbVnpoY9M0wFDyfyEilGiqsD6Oa0vXXvlWxcIcbA0mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798661601;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hqBLU9RKqyfMUJ8/a+w1mAuYp406t3IFA7l/J3S/9gw=;
	b=sGvZ+8Nao1i69o5Elf0O0CV5vAO7YStVfw+3wEPT49rO/E6e57DTba/ehon+j8oWFCS0
	 snPinDhgPMwKbChZYuejANoPsOXZBJaXEacIioic8Zi3mKawoVZ0VFaPrz1TiiBnJltVR
	 zzwbf/4xjDbnbXaUu2lRoIl8Cb1atxCaGxA/u1iOJhUhmH1hq6OX6FKIDBU7pPIOVXmmt
	 ed+TW8/TRs/r5EJhjpQZh3gRWJzCxowgo0CoinPEW8TzNTgnySEs0KZV5vH9db3hr+ezz
	 TC0f0NDthStLNzRU59PDgX+sCP5fokYGgk1CjYX2WaYVJsW2RwraZKGRUx9jmaQJlpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CKgCOtCJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC119606A31F
	for <kvm@vger.kernel.org>; Wed, 30 Dec 2026 20:13:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CKgCOtCJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A17431F000DB;
	Wed, 30 Dec 2026 20:13:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798661600;
	bh=hqBLU9RKqyfMUJ8/a+w1mAuYp406t3IFA7l/J3S/9gw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CKgCOtCJCOCU8VPqtCm4z3NV6eHmGOlG598PpOaqS4MvXmw6eEIyxssSqajeVDph+
	 Ww8iT43KjwA0pHgbnPbTdD5Dgig4XKS6jhVDVhzM5XoqouNiQpI9L8IuAbA6ZyaSto
	 mrzyWQTfDQ8Y76ctYcZ6gMzUwHvDo/8FFrNwYKOp6aIjwRnwFU0GJhfE77+f+I3JzA
	 NjHoPC4+BVwu5YE/OFui+aCSswFF9gWE/vk3tIMZmY3MocMit1fKfS5D46ZhXs6npf
	 c5aiAQsOfHTXRA7x3tONs6iib7U++A/QKgqTgk+WCzL1e6glm2MOKTWNqaCuYujK89
	 EjAUY+OeJa/WA==
Message-ID: <sashiko-outbox-293280@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] KVM: nVMX: Restore PERF_GLOBAL_CTRL on late
 hardware VM-Fail
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yosry Ahmed" <yosry@kernel.org>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261230195953.608478-4-yosry@kernel.org>
References: <20261230195953.608478-1-yosry@kernel.org>
 <20261230195953.608478-4-yosry@kernel.org>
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
Date: Wed, 30 Dec 2026 20:13:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] KVM: nVMX: PERF_GLOBAL_CTRL mishandled on MSR-load-list loop
  and vmabort
--

commit 7faeea5c901ff3ec8eee4a7b85ca75d63166c3dc
Author: Yosry Ahmed <yosry@kernel.org>

KVM: nVMX: Restore PERF_GLOBAL_CTRL on late hardware VM-Fail

This commit stashes L1's PERF_GLOBAL_CTRL before entering L2 and restores
it at the end of nested_vmx_restore_host_state() when hardware detects a
late VM-Fail.

> diff --git a/arch/x86/kvm/vmx/nested.c b/arch/x86/kvm/vmx/nested.c
> index fbb1182be8b18..27b29e8770328 100644
> --- a/arch/x86/kvm/vmx/nested.c
> +++ b/arch/x86/kvm/vmx/nested.c

[ ... ]

> @@ -5038,6 +5040,18 @@ static void nested_vmx_restore_host_state(struct k=
vm_vcpu *vcpu)
>  		}
>  	}
> =20
> +	/*
> +	 * Unconditionally restore L1's stashed PERF_GLOBAL_CTRL after the
> +	 * MSR-load-list loop so L1's pre-VM-Enter value is recovered whether
> +	 * PERF_GLOBAL_CTRL was loaded via vmcs12's guest field or the
> +	 * VM-Entry MSR-load list.
> +	 */
> +	if (kvm_pmu_has_perf_global_ctrl(vcpu_to_pmu(vcpu))) {
> +		r =3D __kvm_emulate_msr_write(vcpu, MSR_CORE_PERF_GLOBAL_CTRL,
> +					    vmx->nested.pre_vmenter_perf_global_ctrl);
> +		WARN_ON_ONCE(r);
> +	}
> +
>  	return;
> =20
>  vmabort:

[Severity: Medium]
Can restoring PERF_GLOBAL_CTRL after the MSR-load-list loop without skipping
MSR_CORE_PERF_GLOBAL_CTRL inside the loop cause a spurious VMX abort?

If the VM-Entry MSR-load list includes MSR_CORE_PERF_GLOBAL_CTRL and the
VM-Exit list is unreadable or has an invalid differing entry for it, the
loop jumps to vmabort and terminates L1, even though hardware ignores the
VM-Exit list on VM-Fail and KVM already stashed L1's value.

In addition, any goto vmabort from the loop skips this restore and leaves
pmu->global_ctrl clobbered with L2's value.  When both lists hold valid
differing MSR_CORE_PERF_GLOBAL_CTRL entries, the loop also performs a
redundant kvm_emulate_msr_write() that is immediately overwritten here.

Restoring pre_vmenter_perf_global_ctrl before the MSR-load-list loop and
skipping MSR_CORE_PERF_GLOBAL_CTRL inside the loop would avoid all three
issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230195953.6084=
78-1-yosry@kernel.org?part=3D3
