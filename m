Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797612583;
	b=OdCSu67FZWS9uyVeu56Pctn1fTT2DELxH0hGUJvr1xro0fc1QYgN5bwrDEOQ1aXv7TA9
	 Nol240TSTOAnlNh2J5DdB0WBEpHMvV0Ydpvqn6R6fzZmF5vg8R3ZY8Ra31r4rzH94xgoJ
	 EorDI7yJRRcTFT0ZRz1UjZBG7LuWTVnp66mksHyrRD3qfybhuZ043ggrDmcwPgbDjaJ5O
	 vwbxuz7Prn3BHSk4ITRl/P/duSEV5nVXB32688H7JZtjSC5YaGqm7/jOAXvtzOXcqDYDu
	 OaPuNPJ/xemm1Eyie8VrpTyKvif14go+KDz20w7C11RS6K0fk8pBm2DIy5wpzrzrGtQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612583;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding;
	bh=5QMxeE5KrWtOxGiTCJ5ORmxaBX6T2FYjJBtJ88/Dtgo=;
	b=A3MQhvtTPvmoJyxl7RiGM4p66hVy1isBNdaaalIfFEJzLKolGsdq7NOa6jq1bYOidDot
	 +HJDN7wf0Lyz1V4zUxxgMqoXiTsX+BoSRc7XOGMMHCAVsQSLRYZaGGV5vB8MFUdSHFTfj
	 JJX8hADCdduyJFWYnoFZQ4vLC77uzpfdzkKH+CCPI71uH0/0k1xfOqE3cFQDqHHRt8sMU
	 Tu72t9WeNFL2DYIjjkkOFTOzN33YZbQX5UVpyIdM5DvtCGtw2HEHf06GmocwnDysvNI9F
	 fhbJWyfXtwNU/jMPT2thLf89DCBAc+uhW0biJcw4KBjp5BysZ6cfJ691aBJYg7pTFhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Mr4+hk6h;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=sss63fbl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3443606A32E
	for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 16:49:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3443606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Mr4+hk6h;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=sss63fbl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797612581;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5QMxeE5KrWtOxGiTCJ5ORmxaBX6T2FYjJBtJ88/Dtgo=;
	b=Mr4+hk6hldvLg6mxax1N8837iwblJKOu+3DHTwOkgiK3X0u6LgqlWNRR0Z7PpfcwfNwIip
	XutenrzJFGw4r2smyhHOwlQGbb9MEJ2SwUokx2ZGnVngVRC3xhWCc8+h/0fh7NVDybrnmE
	O0vkj312aoJKGIwNPkI5xP/mKpqtx+A=
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com
 [209.85.214.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-634-ss-okOFuM0GKux5XbYP5MA-1; Fri, 18 Dec 2026 16:49:38 +0000
X-MC-Unique: ss-okOFuM0GKux5XbYP5MA-1
X-Mimecast-MFC-AGG-ID: ss-okOFuM0GKux5XbYP5MA_1797612578
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f033dc37cfso21642595ad.0
        for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 08:49:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797612578; cv=none;
        d=google.com; s=arc-20260327;
        b=IJZWuxGXjJz06rR5Gxx0gfQt4/8z5gSB54JxrfIUi5/dJMb7qlqHsPJQ6BtWCP9cnu
         B8q7Q9AJKyvKFRGuJVw8il0oM7QUm+VWyD3dvdZfiz4VepysbaLVlSKa4J0pBaRWNpdR
         IP84fOjpe7XF7rBDYtVjKGwVtW6RmwfikXa2PmTenTDwPgKaaDgit3cahSI9DU7O+was
         n5rEvvvL0QAkN4d5bmWL7E6ElDn0GbbZlpJ20yMfY12YMHFDqh8zPx5MAInQ4QBN5Msv
         1qkFh4monEUzCHA1KIgXYg5m+7VJVo3bzUkNBDKwvE2QOdR6OL9BALiH68hYjuFI66ax
         GuJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5QMxeE5KrWtOxGiTCJ5ORmxaBX6T2FYjJBtJ88/Dtgo=;
        fh=qaYm4b6GKYlZ0T3gtLZ7fjEfCEC8jMv5XzYe6fOhw1Y=;
        b=XrB4l+XqgEK6IuKnySzFsuyVK2dWrsL8Hj9MbLQH3syBU3KloK/pT5Uwr84GJjE+Tx
         1vfd//VtkXTByNeSnHzlyiTWenZ7N+BYYB/Ol/tJiHZ8wCPrSLWYg3/dXcBgzXaC+KjY
         WFiXKKN76U3xII6Iic7ncaSJJK6qq2Os5T7p7wpQY+4mhNFyu3QfNsLGXmoqnXnUbxTF
         AcITU0NlIa4uALaXuGodFD7uFtuKz+eSE5JevRWeXjU8i5GhYcYrKv+lDIA7k6uHk6a9
         XDmzwAcC7V6ydxQGpEweqjjWQOzREB4BeopAymeZjeMXPrXbYg9+9K1zTy/krh/eP6U9
         9Aag==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797612578; x=1798217378; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5QMxeE5KrWtOxGiTCJ5ORmxaBX6T2FYjJBtJ88/Dtgo=;
        b=sss63fblXOhFXmc+UX46Q45QoV+7rf1NY+PJjASZclf3H0fH/8Osv61dk8gCKdhuQ3
         d3LEI9xCuNb/F2iBT+e5BRI1rk9KNnk/HHelj6IRGWcVsd1aDimOpcD9Y8k/QYlU+Yxc
         6ptQCBiSaLgWKhyk2O8YKZhwmp1QY7cwdzTByaEhFyX4uykowVwbVAk+wQsQKFS2ag3e
         xfPTf6B3V9qE+1Abn8OY3C1tlPrFsqFxQdMicKPKdpSbYHgx3kdu+2AF+MI4h/ftPPz2
         P7sbNo9CahLGVF4+JgSlJVrvuNctbctKe65Gd8KnvB9w48ZLwXZN3eBeEhljZLvvvwP6
         MgoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612578; x=1798217378;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5QMxeE5KrWtOxGiTCJ5ORmxaBX6T2FYjJBtJ88/Dtgo=;
        b=zilsVlEjLYIU/YtVbBLcQUSwFi287kCye1jZv4O3wWXDmgLValAbxmAauhWCOXGkTC
         7B3pCKzEm4ooTfSGRFAND+WrfZC5x4GCFjJjsxWPpB1aHA2L3gNyNPAghhkQsxZONU+z
         yKtMCPyCQZVU64M9xsQ3rpI+MwM+Op0R6IAn6S7/iSLQAX8fkhvjSiLRzsTqNdhJgERU
         d3PI9k3gOjludA76rZAfjxfbA4ZIfo7boGoOlFbYYGPb/tOcp1uVTuVyJqw6n6tX+f9R
         IEDGZk9effudtL8MjHKOstQGGOgdqvkorTL27zi6ve9ITmA2IW40379Ferl4bqdtN9Tn
         ruaQ==
X-Gm-Message-State: AB4q+uGq8MGXvO5jF+IY6yJLazxCVuvEKKYhUdm7dMG4H+HFHSuc3L/Q
	ZZoXCfQUiiy9FeEZfldik+AY9ziuBjyhZdDhv8VU28a5H6kBYYVSTghLXRRGcinMlNW5xMz1DsI
	SoQ0sBmuG5YUG9jVzJdG39nU8PcY0BeR6fGMFRVv/i0aq1u7obKJgi07MhG5/M8aPlaS97D4XfV
	Z1leirhdocd6ApIWdq57voc3aLNXAo
X-Gm-Gg: AZFdTZdWXn1qGC83d4OxW8DvSjMQx0UCpQ3pKtFdoXkhfzO28pRwBjXkdWL/dbo1k2r
	D/E12rYp57zdrysFRr5IogCRJ3glPY2csWUZqKpNNU2jl2VuYLj1HWtK6Rvc3kk618+R5ixNaqS
	2fHDme0khAdI/CuXsK2iwFJZv9L7L72yRVuu3O2nExSx8ZY0tYNxC64dl4scMbRYh8IVv+BwD4s
	r1Ne4dylKKcU40ZZcg0DjWZm6yDMbwdZIBx/uH7Y+YnMdJhl0er6HPCiZh8FveRhchOcJ1KNtkr
	79vBINrWhwzvotMnj28lrH6IVESkdKs=
X-Received: by 2002:a17:903:3245:b0:2e9:9a19:c5b with SMTP id d9443c01a7336-2f548ca1c3bmr53282255ad.47.1797612577645;
        Fri, 18 Dec 2026 08:49:37 -0800 (PST)
X-Received: by 2002:a17:903:3245:b0:2e9:9a19:c5b with SMTP id
 d9443c01a7336-2f548ca1c3bmr53282095ad.47.1797612577142; Fri, 18 Dec 2026
 08:49:37 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216042525.65520-1-seanjc@google.com> <20261216042525.65520-6-seanjc@google.com>
In-Reply-To: <20261216042525.65520-6-seanjc@google.com>
From: Paolo Bonzini <pbonzini@redhat.com>
Date: Fri, 18 Dec 2026 17:49:25 +0100
X-Gm-Features: Aa3M54opZTKt3UQ5zwfYNc5eAnsbVwtJoWD45m3iWcmTKbKS92yPTjsIVwA0dAE
Message-ID: <CABgObfbbdPhRpOS7AGR4aZwrbG1wiAGd_4=pJD3JV55OAdjsqw@mail.gmail.com>
Subject: Re: [GIT PULL] KVM: x86: SVM changes for 7.5
To: Sean Christopherson <seanjc@google.com>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 5:25=E2=80=AFAM Sean Christopherson <seanjc@google.=
com> wrote:
>
> Jim found himself a good AI model (and a few fix from others as well).
>
> The following changes since commit 7475ea8b58616b33c04afb976cf0fbaad9dd63=
fb:
>
>   Linux 7.4-rc2 (2026-11-08 16:22:20 -0800)
>
> are available in the Git repository at:
>
>   https://github.com/kvm-x86/linux.git tags/kvm-x86-svm-7.5
>
> for you to fetch changes up to 985f2fff3ee540d9faec6ddf1385eaed11620533:
>
>   KVM: SVM: Set V_IGN_TPR when enabling a dummy V_IRQ for an IRQ window (=
2026-12-03 08:41:08 -0800)

Pulled, thanks.

Paolo

> ----------------------------------------------------------------
> KVM SVM changes for 7.5
>
>  - Drop KVM's completely broken emulation of MSR_VM_CR and simply treat i=
t as
>    locked at all times.
>
>  - Sync CR8 from the VMCB to the local APIC after marking the VMCB clean =
so
>    that KVM doesn't clobber the dirty bit if the sync itself updates the =
VMCB.
>
>  - Add missing VMRUN consistency checks for CET, and actually disable
>    interception of CET shadow stack MSRs for L2 (when appropriate/safe).
>
>  - Fix a number of minor bugs.
>
> ----------------------------------------------------------------
> Chris Oo (1):
>       KVM: SVM: Sync CR8 to the local APIC after marking the VMCB clean
>
> Jim Mattson (9):
>       KVM: SVM: Stub out MSR_VM_CR to return VM_CR.LOCK and ignore writes
>       KVM: nSVM: Mark all of vmcb01 dirty when restoring nested state
>       KVM: nSVM: Set NMI_VECTOR in synthesized NMI exit_int_info
>       KVM: SVM: Set NMI_VECTOR in event_inj in svm_inject_nmi()
>       KVM: nSVM: Gate CET state copy in svm_copy_vmrun_state() on guest S=
HSTK
>       KVM: nSVM: Mark VMCB_CET dirty on active VMCB in svm_set_msr()
>       KVM: nSVM: Add CET shadow stack MSRs to merge_msrs[]
>       KVM: nSVM: Add missing CET VMRUN consistency checks
>       KVM: SVM: Set V_IGN_TPR when enabling a dummy V_IRQ for an IRQ wind=
ow
>
> Priyanka Mani (1):
>       KVM: nSVM: Check full nested state size before writing to user buff=
er
>
> Sean Christopherson (1):
>       KVM: SEV: Ratelimit all #VMGEXIT-induced info and error messages
>
>  Documentation/virt/kvm/x86/errata.rst |  9 ++++++-
>  arch/x86/kvm/svm/nested.c             | 35 ++++++++++++++++++++-----
>  arch/x86/kvm/svm/sev.c                | 28 ++++++++++----------
>  arch/x86/kvm/svm/svm.c                | 49 ++++++++++-------------------=
------
>  arch/x86/kvm/svm/svm.h                |  1 -
>  5 files changed, 64 insertions(+), 58 deletions(-)
>
