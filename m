Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798054078;
	b=2qrBKJlMvkN/7Inb+EQ4uPZWPc7CPhnnMEICKDh9Pt76D7cupVpjy1t4HYupgfl09MTz
	 rYsu7iIwK86GWgAxJX1gtXVZDjdTLiFulZraQJHFeDLzl6wDFaFtVbhFdprNKdeJOAs5G
	 dn6VP+Rc8O6U27lI4eSPF9O2SuM4xKT4kK7AwJKezLogQc2gNh0NYxfe9XbBqPca/XEkc
	 tkVU9NK5ih8bIsfv0dc0QpkdF9W5aTwEd2YR36UcelHeukhiEILBrnOmky0xl+XNgHrlh
	 EObvCHBZE5q+Xg2O/Fjdjc9CIvw4gXBXYbyrbWjMfc/mhVXsa9STgePxFJJrbkfoKKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798054078;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zzKvA5sWKntLxYG9rxvvJR/XennJssBb7q8SKrEy0M0=;
	b=IcEy+pojf5EwHgZTdJNJuE9Fote+cHpRC8nxseJYAbtOg8E4lDwcpClQx4UgXLyzlIWl
	 NrjEgtHNVbJxJWgC7N5E7NRDJoNR2SHohVKJpz1Omy9dlBaP4NtZ5s0zWKSVidJDENlCb
	 SNr/XfjRU8mqOROGrC2uBhbl+soBwkwE+eLFEYHth4T4t33EbzxHBT+qKKGJhEYPmU7kq
	 Df5EHBPKjTkedOygj97dWH0QwH8r6EDyLfipVScxzonHWGzpy8zC44Ti7FRCX1PbDf/MA
	 WSkPnK/hCXMM9MwDPYbLiFblUnvAGv8/hruSJ/vXb9UrlMwbmtulNYPVB8HwYXegoNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ILgSLt6s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EA8F606A31A
	for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 19:27:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ILgSLt6s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0CD41F000D9;
	Wed, 23 Dec 2026 19:27:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798054078;
	bh=zzKvA5sWKntLxYG9rxvvJR/XennJssBb7q8SKrEy0M0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=ILgSLt6s542M/pNZLMscUbmfbAa6yaywyiIP0D90U9OsWq5sNO6nr7N9BG3edItEY
	 sRDWEjDVh/SCQH4dGtxMt+2EZOtFR/Ld35Lg6voiYdWOISPFSZ2DVlI/N/K4OeFbtr
	 +pJWuR7ZkXPTw1CtnF4bz7usBPsa3PYFwfbFBTrKE9DeFHjq2l1haHmTvMklmJ5Bz6
	 6KFti5s4DNxFFcZW9QC0X5abD9FRRZvGBlfio9bKzhPMfW8Tc7eIFLJ/SrTIOd5ABk
	 8A1TRTIZ7IQGl+rTjkclCLft9XrzW8rAHDNinCE5OkAX28vOuK9xuOU6SDxrjqpqTk
	 WtHeo30dZG6rQ==
Message-ID: <sashiko-outbox-286549@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] x86/kvm: Preserve async #PF flags on kernel faults with
 IRQs disabled
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paolo Bonzini" <pbonzini@redhat.com>, kvm@vger.kernel.org
In-Reply-To: <20261223191858.578468-1-pbonzini@redhat.com>
References: <20261223191858.578468-1-pbonzini@redhat.com>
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
Date: Wed, 23 Dec 2026 19:27:57 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] x86/kvm: commit message misstates where SVM reads async PF flags
--

commit 5d61283a1db47c6aa02923ef40de7ec45bef2b97
Author: Paolo Bonzini <pbonzini@redhat.com>

x86/kvm: Preserve async #PF flags on kernel faults with IRQs disabled

This commit extends the kernel-mode check in __kvm_handle_async_pf() to
also preserve pending async #PF flags when the faulting kernel code had
interrupts disabled, preventing a panic if perf faults while tracing a
VM-Exit before KVM consumes the flags.

> Both the #PF entry path and the VM-Exit path keep interrupts disabled
> until they consume the flags.  Extend the NMI check to leave the flags
> alone if the faulting kernel code had interrupts disabled.  This also
> covers SVM when it reads the flags in handle_exit_irqoff().

[Severity: Low]
Does SVM read the async #PF flags in svm_handle_exit_irqoff()?

In arch/x86/kvm/svm/svm.c, svm_handle_exit_irqoff() only handles machine
checks and interrupts.  SVM calls kvm_read_and_reset_apf_flags() earlier
in svm_vcpu_run() before trace_kvm_exit(), so the commit message
misstates where SVM consumes the flags.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223191858.5784=
68-1-pbonzini@redhat.com?part=3D1
