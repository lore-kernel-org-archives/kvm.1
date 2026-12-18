Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797620090;
	b=Z743iMCybli5I6pMyAden3+Yt3J37e8Tc0TBdrU8VLddMvS+GDVAcgQ6+9eTKhMKxCsg
	 Yx3hQ5k3GDFykgSTRJEPVoNwsvV64orYUhPJdvq5V55wBujFySdAZUmfRJX+PyYsJJPQe
	 8RVJnNxnfm9uwRxpR/LZSEvx1CpeZoGDdJlu75mTWptavYBQlMGFTExJb0yNAiH1ftzHm
	 fXpIJ0vAOBHdg7coOMWYmBUyTDsx5ljJNj1ZZTxRS3imhRWi4sJK1/QpFRB92pZ4uOUl7
	 UuvqBJVjsap1KSoTcyz3H1BaV3T5vOVb491P5kgSbFeai7pUy3ZZU8OaVpQRrvs8dfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620090;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=j5XNwlBcvZGzvQlC7f5F00//IIgYRrMjQU5tnbTJ+xs=;
	b=Icyh9TXhQPrFHrCyYve493BqDDegsRGdU7zdQn/dSdpozbvCwvUK9a0zjh4f5Ld24j69
	 kF35s/l9aGNNU795MMgfUKYL+EE3ZyefhNR7ZbLQfQkjcAjcMw8H+OFmAqBSwADozYbLm
	 /0cwlVk4nGUkm9m/qu1WvQVmhnX15FaOHYok4elNOL0wDesIW+Jf1g7u4DNPkeHDqsWhs
	 JJgD0W7fZFL2k5k8P5O5eREBeoWbebjHNWEl4zn+u8X8y3cmiPDVF1WfQm/sdZeEs6Lmp
	 pfY8X/6guuWv3Ep30uAyD/WGq34t7o+mYFPyc8crCDuCYmqYnWd/SdRxhmNoG6lALNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RWLxGIoG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C753606A32E
	for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 18:54:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RWLxGIoG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A8EB1F000D9;
	Fri, 18 Dec 2026 18:54:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797620089;
	bh=j5XNwlBcvZGzvQlC7f5F00//IIgYRrMjQU5tnbTJ+xs=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=RWLxGIoG4BxMSSm1ynOq0kniVD1OJg/pVMUela7ykwZcnxJVyQCFh3Rr43PhCSFX8
	 BPmpmvi7HTLzVzDul+/p3lKX/wiR3os9PlCPExyA7izI/tAF7AQrq12IAWfjhKWiM2
	 02N4m4Ewe7jCZCzliRbelx3+9Fjx1SiyvtX86dL2znw7IJmkca3A467xLMnH1w28uV
	 Qf+kCptz4sGQUDUxcXx55flW0QWhtld9w1B9JgWsk0MP+Pjay1rb1Z9pxPAgWXgvbW
	 oRzZZDe1qmTtQFHLbVnuqTtHdr5xkqqeRPl8RpMSbzoQSPUMDGDY3oWiEdH8e3eRZ6
	 fid1WvxhvHDVQ==
Message-ID: <sashiko-outbox-278457@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 6/6] x86: KVM: remove the dummy allocation case from
 async page fault handling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paolo Bonzini" <pbonzini@redhat.com>, kvm@vger.kernel.org
In-Reply-To: <20261218183818.345789-7-pbonzini@redhat.com>
References: <20261218183818.345789-1-pbonzini@redhat.com>
 <20261218183818.345789-7-pbonzini@redhat.com>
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
Date: Fri, 18 Dec 2026 18:54:49 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] x86/kvm: kvm_async_pf_task_wake() calls pr_info_once() under
  raw_spin_lock
--

commit d5d8b0b9c157b676e76ebd982b95606083d4bf9f
Author: Paolo Bonzini <pbonzini@redhat.com>

x86: KVM: remove the dummy allocation case from async page fault handling

This commit removes the dummy sleep node allocation from KVM async page fau=
lt
handling and instead ignores unmatched individual wakeups with a one-time
pr_info_once() message.

Link: https://patch.msgid.link/20261105164531.313849-4-pbonzini@redhat.com

> diff --git a/arch/x86/kernel/kvm.c b/arch/x86/kernel/kvm.c
> index d3a0e0d7bb849..ad0b6a4ad0977 100644
> --- a/arch/x86/kernel/kvm.c
> +++ b/arch/x86/kernel/kvm.c

[ ... ]

> @@ -200,53 +185,32 @@ static void kvm_async_pf_task_wake(u32 token)

[ ... ]

>  	raw_spin_lock(&b->lock);
>  	n =3D _find_apf_task(b, token);

[ ... ]

> +	if (n)
>  		apf_task_wake_one(n);
> -	}
> -	raw_spin_unlock(&b->lock);
> +	else
> +		pr_info_once("Async page fault waiter not found. This is probably trig=
gered "
> +			     "by the host and harmless. However, if a userspace task hangs, "
> +			     "please include this message in your bug report.\n");
> =20
> -	/* A dummy token might be allocated and ultimately not used.  */
> -	kfree(dummy);
> +	raw_spin_unlock(&b->lock);
>  }

[Severity: Low]
Should pr_info_once() be called after raw_spin_unlock(&b->lock)?

Holding b->lock across pr_info_once() in hardirq context keeps the raw
spinlock held while vprintk_emit() synchronously flushes legacy consoles
such as a guest serial console.  Another vCPU running apf_task_wake_all()
during the same KVM_SET_MSRS broadcast iterates all buckets and will spin
with interrupts disabled on b->lock for the entire console flush.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218183818.3457=
89-1-pbonzini@redhat.com?part=3D6
