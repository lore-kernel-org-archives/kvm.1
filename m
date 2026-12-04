Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796342499;
	b=IPN5HcKUCIMU63VJIBCP/wYIZiUEELQAYOgF0Fw+afopbOyol8in1vpKaub/3a3NJaL6
	 4MRJco7x1e3yCp9Rj0ODXB+rkZLp3fx06vbD9LsXG8UuDmF6iYOIL2zAhfo+YHdB2Ybtv
	 SM6xPUd1ZKFbj1vjpXqun8T6eBkDkdKizfbwatqjIaNF4PR8dlCJ2iBx4O8iT3kwENkRF
	 KdcmMQ/0m/ONpRxGZpWt6hmuKWKK9OGkuCmpsfJhwrslfCwzj6R/8yVO4jqEukeFD1JBe
	 s0jlC4DJHBulnkVe8oAS4deZly8iDGXU24wxb2sNagRPSAuV5oAIF6L8lAJmfwGkn7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342499;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=adDoBtInp0AosEDoTt96Ae3G7Xs4sMIjyIwAqDFYJNM=;
	b=VtiM0bgxu9Ynh9k3/nEqicQmxvN5QqJkTlz5WP6xbGWCoD92ZUCg1VS6My/7crYg1nfz
	 Eh+f3Sqgijmh4kGIPFoEJN1wciVJxf9Pt6E4sQcYsfM8/n1DUCrX9auRIs/EncsBSyKBO
	 G5/8WwY1Nin1B46SRCGkv2ZzhiGbx/XiJylFvJUTzYAChATQfT8PNZuOUg7pE17DVUVe6
	 GXQT2AGCD7pwALEnVUKI0DjvTWmIKm+qsXkNRrtEeRNFFLlZ5UsbkoHZOz41gHA3WYVTd
	 4HEiPW32xjj6WtkMOuRfatwIiEeYGVTSOb2kkCHYPKtiJh6YdPuM+RHc2e8mLbNVJmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fFS0leRY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6793606A32C
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 00:01:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fFS0leRY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 653D41F00897
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 00:01:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796342499;
	bh=adDoBtInp0AosEDoTt96Ae3G7Xs4sMIjyIwAqDFYJNM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=fFS0leRY1iQ1zkugVL3DwcWxfpCIWaJn9rNs5Bqj2QwwzfJdLFfrY2m/fewtbLCi/
	 QLPthkM5VpfdVh7ujIuUWXYVJpjkMFNDUaz+jd2LEHkpBM2Uxuc5WrOJKSGWMkmsnY
	 Z0WQhDY8CapNqj5b78dNENpUoX9Ur0zrBK3nQd5tkyjJxFP+5MGVep/waSSt0f3uWt
	 euXIp4OFGR+ZY2AIpliSt8Q4a/pE6Y3YU6jvmM87R+u75GPHNbh9B50ES4ds++cgFU
	 zDrTBNpcRgsFoId0k4HjpMdqKUvafPi3z1JCDTyuUozGg3U9qbA6aaTBPJUezxVCXG
	 a+kMDqT8vV4ww==
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c5118deebcfso71368666b.1
        for <kvm@vger.kernel.org>; Thu, 03 Dec 2026 16:01:39 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEOKNKWnptkNSGIVR4GLO8ZrWneUZNLk/7ejK0n40O2zvrTKOncE2Pc51Duy+tw6Fls/eA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9e11+rBETG66mGIg/tkKU3IJxZx3OK4P0T05jDNajyNJ4q8UWV
	EbzuQ38ZEvFw5FD26HyRGj5zqwO2BcqKnUVAOnzQQsSg59SicmUR4E/yEwKUuQXe7UYwJ9l0Yf1
	lKJ2Gw78FNSqExEE8qdAaDDtqV5UJu0M=
X-Received: by 2002:a17:907:3c82:b0:c52:4c56:bb56 with SMTP id
 a640c23a62f3a-c5262242d39mr11843966b.29.1796342498326; Thu, 03 Dec 2026
 16:01:38 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261013231728.883001-1-yosry@kernel.org>
In-Reply-To: <20261013231728.883001-1-yosry@kernel.org>
From: Yosry Ahmed <yosry@kernel.org>
Date: Thu, 3 Dec 2026 16:01:27 -0800
X-Gmail-Original-Message-ID: <CAO9r8zOnLJdXtCmMaft40W-RrO9ZrOQmpQEPVUoAjbEDhxAwvg@mail.gmail.com>
X-Gm-Features: Aa3M54pQFycAsJppJe4M7YlfGtxVbpCim59GAaZSUZQsGOm1HWVs9rqPommFZvo
Message-ID: <CAO9r8zOnLJdXtCmMaft40W-RrO9ZrOQmpQEPVUoAjbEDhxAwvg@mail.gmail.com>
Subject: Re: [PATCH 0/4] KVM: x86/mmu: Don't sync cached roots created for a
 different MMU context
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Oct 13, 2026 at 4:17=E2=80=AFPM Yosry Ahmed <yosry@kernel.org> wrot=
e:
>
> When invalidating an address, KVM walks and syncs cached roots using the
> current MMU context, but cached roots may have been created for a
> different context after a nested transition.  With TDP disabled, this
> lets a guest trigger a BUG_ON() and crash the host (see patch 3 for
> details).
>
> Patch 1 downgrades the BUG_ON() to a WARN_ON_ONCE(), patch 2 is prep
> work, patch 3 is the fix, and patch 4 drops a TODO that isn't worth
> pursuing.
>
> Sashiko flagged the issue while reviewing the INVLPGA emulation patch in
> my nested SVM TLB series [1].  The host crash is easy to reproduce with a=
n
> AI-generated repro (with TDP disabled), and no longer triggers with this
> series.
>
> [1] https://lore.kernel.org/kvm/sashiko-outbox-163479@kernel.org/
>
> Yosry Ahmed (4):
>   KVM: x86/mmu: WARN, don't BUG, when walking a cached root with a PAE
>     MMU
>   KVM: x86/mmu: Drop for_each_shadow_entry_using_root()
>   KVM: x86/mmu: Don't sync cached roots created for a different MMU
>     context
>   KVM: nVMX: Drop the TODO to sync only the affected SPTEs for INVVPID

Do I need to send a new version for this?

>
>  arch/x86/kvm/mmu/mmu.c    | 76 ++++++++++++++++++++++++++++-----------
>  arch/x86/kvm/vmx/nested.c |  2 --
>  2 files changed, 55 insertions(+), 23 deletions(-)
>
>
> base-commit: 6bd2905303c58679e303941b7d8ae8c074cd95ce
> --
> 2.56.0.385.gd3acb90ef8-goog
>
