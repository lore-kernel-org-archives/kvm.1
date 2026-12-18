Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797622976;
	b=0GbxZbuDFC6OOGdu9D2dmgma9d6yky6ccb9L9LbigiaIHINStOlxoDWIO3BHcb4H2Cnh
	 Znf2uRBNMMz195hXiFFXxFgPAr881Z+FhT3T0ZHd+MY9ZMX2DvzORBCRQlIgFDFaGtrkK
	 E2WV50e0uX5uUw+E3i27iiCeSOiroXVQRXpqNl82/4pRF9KLyTVAdKBKLrR4EHYWbRv4U
	 mC5sCxDTOF3h668nlvEprt5z/3lvTOPi19OAPSvEMFCQcS60NBvBHqsqIieEcVshqccLr
	 frJNVUdbjMdoC1zgGUCurAorUO5q6FcXSyi6EFG6tWw/JTE0tzCpXX0b6m6krrPlrCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797622976;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding;
	bh=qCqhko+qdAwPRzRTvolLKS2YlnR5MTpZ+nfAAnRHOKw=;
	b=gBWOfId8lm6R7Edpik6FM/Rtqq2VZYb5ypWxLX+GlK3GNrVe+jShAucLf+oH7NK8f23E
	 gw/xXid5tSX60VPIzqG3nyd9h+JtqVElRmhN5NzCoPaYJyAQ0IP03xHPSv09lIjQQbgSN
	 P81WCBO92Rkerb0q4pDXLgb4++ZTeAjkIyOeQR2Q2M2w8NL3zAjmnl2JPghtxAkS3eq9X
	 663ok6jYLV3sitn0C3Jj7AbBl8gat3uff8plc7NosOXGsQSjtr+jKIkErY34R0kbfwi2g
	 m1f44UmYvBTw3RpHsk7E0F3Pm39Cp/4Wfc734cqzpLRw0o2ai5LgwjNbXi0CHufx5+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="c/p/kPF1";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=EdeKLWYh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BB52606A32F
	for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 19:42:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BB52606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=c/p/kPF1;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=EdeKLWYh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797622974;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qCqhko+qdAwPRzRTvolLKS2YlnR5MTpZ+nfAAnRHOKw=;
	b=c/p/kPF12MXBrncyqPD5pB1JF4xqBksMDkdfS1qys4ejO0pfbdJSgRLWQWf7aZZr91IBw7
	iWIwkV0Kizi9MRGroptrMiHF18/Gl34+DTEsAKvp7EuFgSGgWbOBlzTCznBrVrBIPvkT1i
	1Ak+LRFPGXfrye7sXKcYvtbYj8Bxkv0=
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-683-aCGEmr4xOhuLwPtrzhMe9g-1; Fri, 18 Dec 2026 19:42:52 +0000
X-MC-Unique: aCGEmr4xOhuLwPtrzhMe9g-1
X-Mimecast-MFC-AGG-ID: aCGEmr4xOhuLwPtrzhMe9g_1797622971
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b44bcdb096so2171778a91.2
        for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 11:42:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797622971; cv=none;
        d=google.com; s=arc-20260327;
        b=MzdUoUhIxkXWsYjKrEiKUmRqQBR+gAu8i6AoF41Dy9fGXieFsf+cLGxLujQTGwqpyk
         0ZWAZhKDhr7bO/pSanYXeA7mB4Jdu7FXjbGzJROqTfm/FgWI+k7uG7Te7mX4qzjdWDfA
         vVBguC3naL5wEBWtEEqjKubk6gzFEX104mbieXTHfTIH1T957IBVneT058cRZai6FnI2
         oH3Kg3XMPaNP9WzVh8bOMBFdTYDy9tLMqaWaa/SE0zY1FTvyxk5Z/P9rVOe3LfGVbotA
         wkNAJzV8SGy7bcndWGZ5h0EATSh1j9LEyIIbXy8iufgJJ4Bb+Wl/H9INbI4I8RhFVbhs
         XjjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qCqhko+qdAwPRzRTvolLKS2YlnR5MTpZ+nfAAnRHOKw=;
        fh=qaYm4b6GKYlZ0T3gtLZ7fjEfCEC8jMv5XzYe6fOhw1Y=;
        b=YBmOu3PKuQhT3UT7hcTbSrQwyJw6Z4HtV61aIILIiqm50tDxIr3F/ohicRMD05VVAv
         7BGcCGGtsTqw5Onav9EWYGUphYEQcnA6g8UlZZg1y3VZg7Xyrxob3BUFy/x6nV0wbMAI
         kdp5erjwJtpvEAoHZV7XKcrZpHpseAT7MbHND/E863aRYZ//gv7gWZ51dPuXmRVnCBlj
         zM5KwGNCjOwzi57d/kWiTohmAmxvZIOQJCGciwsblktMeJKWVkl1V3Nf2BpM+7gsyorK
         6L81hfHidzn9idipY+6YX/i5Mzf+zwkuC/g6AbjXTSfSXclV0/WdXRNYvAYg423Jj1KJ
         KZFA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797622971; x=1798227771; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qCqhko+qdAwPRzRTvolLKS2YlnR5MTpZ+nfAAnRHOKw=;
        b=EdeKLWYh1lXLTCh5wwAWhsUqJxw/hdsKfm1QIW6KqQIH5kKqhwSuCK6ElmwK8U6Rnk
         drMOesBxWkh1hIz0RUF4QIUi/f3RiLlqgeJNjAwDIMmfp0GE6xm3174M4IfOK5YrdM4a
         0QfPu+lcTYVMtmTV5ZG4OWcQYXgYUEXAAjuNUX5DD6hX61W+DBgyhcqd9KeGhO9osnEn
         k/OfWkdGipwZ5Sdyt/p6e75nt+eHtqRLBurwiJxKtWc2s3HqwgAna7W5lTd2wV7D4amP
         AdOVLC9xmprP8ahHFYuZKFMYTXAZLlG1FokpJ/csuOmlGzNpAxaxpFuuy6G8Q2pLMFbG
         BQGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797622971; x=1798227771;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qCqhko+qdAwPRzRTvolLKS2YlnR5MTpZ+nfAAnRHOKw=;
        b=kmqOQe08iq/PTWpLsoa0+gng/43+M2d/9vg9TW5cjBMiEMcKQoUN2LDsYuKHZmJsmU
         5PzhZN0qy1g9qLXISw1er9L35oJriQhsqWKa3D4nMd+wjKmnKhqJpK6vCGVyfsBgq/pg
         r0yhQRPvddXxjJrkQ9bMdg8k9+pdzf54SAMXKWHrOsgb4OFPhbip7fxgUDlEXOBuhgyT
         0j746Z2rcPRardJoMEKaGQot6KP9I8VpD0CL4OvKyZrDZzdgemSV4DzuyzmWrmU2TNot
         1P3cZWzPQ1C5IcJ4EtUqu2O3fiH1MFJ7oZHrwbApoh6xUAvbaXMPUSlZdFGFRbjjuUQ2
         SwGw==
X-Gm-Message-State: AB4q+uEqE55PLNbAZXwiQY2XVu0Ip5xFqRl5FTFj8GsKdkH2Tx17tWBt
	xcC3MHT01pCwGjjCXQmmGWRsT2VALU2Q16vuNxqX2wDVMVBRhuyRVUBT/gbXyTV1kPod9E3UB0T
	jAdK/os4CHWa086Ds7ltGkhohqze0okUzhe6bDNJifUtfijjlAyn5cUW2Shx7K6UiCyz4SHflHe
	lVnxe4UtpYpkG2k7XYMCBgSnIC6+bq
X-Gm-Gg: AZFdTZcUufsk/lZyp0iWQuQgyzsEJq08fH2o8SdXeLFZ5Rtyz1jxiZw1lyHVTNCSt36
	4d3LlvpXpkCewAlZlEan9kdio0WFwE3+zB3IsXbsWt9HB6x/JzD6jZUQNRA5rwWjan8meTNe5Xo
	LYcQ+SRcV2p9+JwneJzfLuR3fxmuq5T7CElbjfbjcpxd3tlh2SADV5W5ei5KSBBz7Npp3eju7vS
	b5jcQRx+3KLmGZagFJbKfAjiY4xhE4m0nEk7Sq8tMVtR+AMGTnjat3qDsH2Benlu0+vYNLex8Pz
	Bil5AL9jvmb3+H9ElDoPnJ0LosKPHjk=
X-Received: by 2002:a17:90b:48ca:b0:3ac:9e5e:d195 with SMTP id 98e67ed59e1d1-3b9701ec308mr4572739a91.61.1797622970913;
        Fri, 18 Dec 2026 11:42:50 -0800 (PST)
X-Received: by 2002:a17:90b:48ca:b0:3ac:9e5e:d195 with SMTP id
 98e67ed59e1d1-3b9701ec308mr4572732a91.61.1797622970368; Fri, 18 Dec 2026
 11:42:50 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216042525.65520-1-seanjc@google.com> <20261216042525.65520-7-seanjc@google.com>
In-Reply-To: <20261216042525.65520-7-seanjc@google.com>
From: Paolo Bonzini <pbonzini@redhat.com>
Date: Fri, 18 Dec 2026 20:42:39 +0100
X-Gm-Features: Aa3M54pjPvNpMIFwp3OJvftNhQLBUPhJBp-iCf_sISlMyJjT4gr_llB50eSwH7o
Message-ID: <CABgObfYcFxejfqmJ7WT457b5_iLgFNqKggrEBe9_fLmeCKZYYg@mail.gmail.com>
Subject: Re: [GIT PULL] KVM: Uaccess hardening for 7.5
To: Sean Christopherson <seanjc@google.com>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 5:25=E2=80=AFAM Sean Christopherson <seanjc@google.=
com> wrote:
>
> Fix the underlying bugs/messes that contributed to the now-fixed bugs whe=
re KVM
> would perform uaccesses using the wrong address space, and add more harde=
ning
> to try and prevent such bugs from being introduced in the future.
>
> This will conflict with Linus' tree (KVM fixes that already landed).  The
> resolution from linux-next is right (or both Mark and I got it wrong; hop=
efully
> it's the former).
>
> https://lore.kernel.org/all/axbN3eKahCVhnErQ@sirena.org.uk
>
> The following changes since commit fe6ff8d5d675c01793b9f051d16055dd4aa752=
44:
>
>   Linux 7.4-rc5 (2026-11-29 14:20:14 -0800)
>
> are available in the Git repository at:
>
>   https://github.com/kvm-x86/linux.git tags/kvm-x86-uaccess-7.5
>
> for you to fetch changes up to 26efe7b31b60aca005a6bfef37b494820f675ea7:
>
>   KVM: x86: Rename __x86_set_memory_region() =3D> x86_set_internal_memslo=
t() (2026-12-03 08:39:15 -0800)

Pulled, thanks.

Paolo

> ----------------------------------------------------------------
> KVM uaccess hardening for 7.5
>
> Continue hardening KVM against rogue uaccesses in a dead/dying VM/process=
.
>
> When destroying a VM, nuke the memslots before calling kvm_arch_destroy_v=
m(),
> e.g. to guard against writing to guest memory during kvm_arch_destroy_vm(=
)
> without going through uaccess, and disallow updating memslots from that p=
oint
> forward.
>
> Then, to regain the detection (via WARNs) that is effectively lost by nuk=
ing
> the memslots (which will short-circuit most bad uaccess calls), add check=
s on
> the validity of accessed *before* the memslot check, e.g. to help detect =
KVM
> bugs that might otherwise go silently unnoticed.
>
> Double down on open coding nVMX's vCPU teardown by tearing down the vCPU
> "as-is", instead of forcing a switch to L1 and then doing teardown.  The
> forced switch is quite heinous, as it requires KVM to *load* the vCPU whe=
n
> it's dying due to architectural constraints for active VMCSes.  Not only =
is
> that gross, it was also papering over a bug (hopefully just the one) wher=
e
> KVM was relying on the vCPU load for nested VMX to take vCPUs off the
> posted interrupts wakeup list.
>
> ----------------------------------------------------------------
> Sean Christopherson (20):
>       KVM: x86: Drop dead check on an existing memslot not having any pag=
es
>       KVM: WARN and error out if memslot update encounters existing slot =
with no pages
>       KVM: x86: Unmap VMAs for KVM-internal memslots when the memslot is =
freed
>       KVM: x86: Delete non-SMM internal memslot if creating SMM memslot f=
ails
>       KVM: x86: Process all address spaces when deleting internal memslot
>       KVM: x86: Re-queue APICv update request if inhibiting APIC access p=
age fails
>       KVM: x86: Map a separate VMA for each address space for internal me=
mslots
>       KVM: Disallow setting memslots when the VM is being destroyed
>       KVM: Destroy memslots immediately after mmu_notifiers are unregiste=
red
>       KVM: WARN if KVM attempts to do guest-related uaccess with "wrong" =
process
>       KVM: WARN and reject guest-based uaccess if VM is dying
>       KVM: Pre-check uaccesses in KVM's APIs to read/write guest memory
>       KVM: VMX: Explicility free vmcs01, not the current VMCS, in vCPU fr=
ee paths
>       KVM: nVMX: Don't explicitly VMCLEAR+free() vmcs01's shadow VMCS whe=
n freeing vCPU
>       KVM: nVMX: Cancel the nested VMX Preemption Timer's hrtimer in free=
_nested()
>       KVM: Add lockdep-only APIs to query and assert that a vCPU is unrea=
chable
>       KVM: VMX: Explicitly remove dying vCPUs from the PI wakeup list
>       KVM: nVMX: Don't switch to vmcs01 when freeing a vCPU
>       KVM: nVMX: Don't load+put the vCPU when freeing nested state for a =
dying vCPU
>       KVM: x86: Rename __x86_set_memory_region() =3D> x86_set_internal_me=
mslot()
>
>  arch/x86/kvm/lapic.c           |  42 ++++++++++++++++++++++++-----------=
-------
>  arch/x86/kvm/vmx/nested.c      |  76 +++++++++++++++++++++++++++++++++++=
+----------------------------------------
>  arch/x86/kvm/vmx/posted_intr.c |  68 +++++++++++++++++++++++++++++++++++=
+++++++--------------------------
>  arch/x86/kvm/vmx/posted_intr.h |   1 +
>  arch/x86/kvm/vmx/vmx.c         |  23 ++++++++++++++---------
>  arch/x86/kvm/x86.c             | 110 +++++++++++++++++++++++++++++++++++=
++++++++++++++++++++++++++-------------------------------------------------
>  arch/x86/kvm/x86.h             |   4 ++--
>  include/linux/kvm_host.h       |  22 +++++++++++++++++++---
>  virt/kvm/kvm_main.c            |  70 +++++++++++++++++++++++++++++++++++=
++++++++++++++---------------------
>  9 files changed, 248 insertions(+), 168 deletions(-)
>
