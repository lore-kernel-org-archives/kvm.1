Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797612437;
	b=0RqFJVT1R5Fo0HnyUEOMjzJqDH3TqX7QVGHPmRq+p/AdxrmCK3ro572Pjga7OO7qX9IR
	 QQuh0s9KPGtcRYbd/5DINr0VWiXS6ZYNnmdwK0WHgtgKWHZpxnN8cw9Xtd6RQshtKDUq0
	 nz2bhEDKYrwOqhxXatpedwah720FeNHoVmO9II7/+Cs8g6aj2f9mZ6wLbsA4DUqWxUz6k
	 lje3vs65h+VzwaeDJ3qv58RYYDavLS/rUAEuzdw6oo8e+Ls8oJitxRroqgz6fYJHObOHH
	 8sLyqC7ymRJdZWC6puk/97I0mkEIJQGH4ipL6t0Dc0HiQawpEw8LikrlvXx3+xOeOXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612437;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding;
	bh=ioc4QuKhLNhDugQUv5k53PFLVW8Nf1WSYKSzZuQJPD8=;
	b=1ljapH50z34gor029S8Jw1abnsdZyrCRxkqoikIq7Lspsz8qB4hery4ln1RrZ4ksQZFx
	 nTukt0KbpHNgwJC57ft/C89K8KKUiEnC/DEpoGtPvkNad2fOTe83AD1axLvHLP9ZFQpxH
	 t5wQ7FrXoNUcZ1AJOxz8Du6TROe2lSAs+cBIb3uVD2KZqcIKr7HbERUEJI/fcEp37M+DB
	 ZOdqS1vp4lISWBgMWzv7YIHRF2C6xyaE976HbA9zWiSw19fhekLOXHhdma2myhO4SJHYc
	 8L3hId/92eg5JA9O0XdtufQ71yCF9lK7Njr0arP3MkB/g/2x9MyU0bdaIQbSAM5VMXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gyLA+WKL;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=dLD5nhxJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C59F606A697
	for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 16:47:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C59F606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gyLA+WKL;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=dLD5nhxJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797612435;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ioc4QuKhLNhDugQUv5k53PFLVW8Nf1WSYKSzZuQJPD8=;
	b=gyLA+WKLtjY0m3S4ieaKnbYQwR/REv2v//idOymKh9QMkn2CaiWcbcKxd942vFD69aX9Dx
	P8VoUw1PxgCeWLw3WfO4p57SC5CCGkKFSCK7sGTf59jyK8c2rgePfq/jrvL5MX3Q1U7hwf
	amSLvVcK0YzPfuoI4InXWd2lueJFk30=
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com
 [209.85.215.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-342-Lxsi5l9XMPyKlAsO9xY7dg-1; Fri, 18 Dec 2026 16:47:13 +0000
X-MC-Unique: Lxsi5l9XMPyKlAsO9xY7dg-1
X-Mimecast-MFC-AGG-ID: Lxsi5l9XMPyKlAsO9xY7dg_1797612432
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cd60e4e8bc3so1653514a12.1
        for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 08:47:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797612432; cv=none;
        d=google.com; s=arc-20260327;
        b=ZOinmlMBqZP4Hl6ZkY9T/hCZdurvx3euwK3NkaXMxqE+hzoxNdHKKZ0J6oh2RokhOG
         4gj4c1o5TVsKMRqmPqQVzbnrdEtdzcsceMyUSqmKp5EO40zYfPCC0fXxuIoiKmVCZt2h
         Yu+cTl2DkOPIrtaWk45nWc4OD40aHiuJMbHBp0Y+V6+8LnSTY3xKWi08DUiloZClRJU5
         E3mHWaEv/bksHTarNZ7BHqwFZP9L753mkr99F14frM0AB8YxyHeaKZxIzECbHBG/bXg+
         F5H9sI8/TBJnEgLA6L225KC5Bgwveg8wwK9G7ey+wEuzxDcnDZ7wy/86RAZ0d08Pz9wG
         pTew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ioc4QuKhLNhDugQUv5k53PFLVW8Nf1WSYKSzZuQJPD8=;
        fh=qaYm4b6GKYlZ0T3gtLZ7fjEfCEC8jMv5XzYe6fOhw1Y=;
        b=cMGealfoYXh7bUno87ykX7Oq1PNu6zzyRIONmP3/q4h+BE3KnkP+Md74y448gibliT
         BzJ1PmoK9gxveu+QVx1VI+hDyPeGv+WoKsgBPA+S9JwDCX/ShLu/L1HmdP+rD7VI2i7i
         CXy9HfqvF1iGpi1DeqNQeOxrwmDz/MFihF5ZVL8Hxh5Y7obx4ViolMO7CZJiwwbVe2IQ
         4YiZnt7nkgY65qxPrCFXFzkpYQ5USZYNoktF9gaMzLLLIkSrvycvHIrxK/A9p9Ya5PED
         kGzrOw4oXVSIqjHhEkIygl0OzUEBezE/rOwhRl6A/vHvzf76+aec0HN7FRSzUgELiKl2
         Ec0w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797612432; x=1798217232; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ioc4QuKhLNhDugQUv5k53PFLVW8Nf1WSYKSzZuQJPD8=;
        b=dLD5nhxJB+YFKeefKKnr1OzEfD48ipH847Xloq3jPZEjyB1b8HQ9AE7a2uX5yTPBke
         0Z9knZ9srA0UJLZlxtC/hSrVIlBL+7SRHoyTpsmchJ+BGGiVddHhAsyGGdrZEB2uJHaz
         BKZFV/YeBna0Ij6gLqaYNdm8k48daIQtUcYZXQjGJE0Ka9q23GFqcrT78AJV/nSiZNau
         S9xT2lcSERDV+ADeqT2M5DGzXeShT3Z6VG00r4gYbJgea5EX8mVXa5EREPWdWtbjJDTo
         Qk5R5jKFSan8FzA18Wmt4+4AStRfzM/sDZINy3jnrtljU9WrGEvbCmyhx7/qFV7HABXk
         06vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612432; x=1798217232;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ioc4QuKhLNhDugQUv5k53PFLVW8Nf1WSYKSzZuQJPD8=;
        b=qdsWJ25/atdQczonQaunft1CEpJS0OY02BJNHZMKXjeK0wsgojJoAKfQ38OWWcO6t/
         R3F79y56ztG2m1D3qMxjNGIa3axQM285h7ROtL8z2HqowIgSvomV3OQPIfBVqsq6iWyJ
         tQIrPOld4JrJnLr4P46BmIjlMaLoMNwbi1hyDb+qWzNXavT9gm5uqoRqAFTm4XtQ5mt/
         21g7WgEMB6czXE39/22qhelWpQwVW9GWptOT+Hik8ZIPkixnNqupzXsInSdcGWkWuxZj
         5thpROag4AMYMsAgJ/3Rnx94TbqWs7qyrMKO3eiZ0SyTge1M0euMA054cTD9zmtlvxx/
         EE7w==
X-Gm-Message-State: AB4q+uH73pCLbfSv/Qyj/lKH9/Ri23yjVetcRqyC5gy8Z1DK6146pSbb
	OOtYxJOz3dcCPK1hkE00LuurReodZI+x2R3WDXObr8lfGgEQI91bD/6aWFnMp8JXioBptUy0vZF
	PmZ5uRv+D4y/SIxReEJgvUJs9IAfgZe7qwY0/D795Z9BW0AN+7+LFypGL+f+/9/vaapMfsaRa0a
	nBsyLtF+Cx1j2IukjodOHfrCUIzDyDrSWZYubC
X-Gm-Gg: AZFdTZfynMusFof2Hoi5L5f6yJ/z52A5jDIO8zNuEFilVuUTxDnocFgdXwf1bQZO0yi
	UYm5EcsCXOSoJhjmBeTMXxz0UR7TrOdIsXqTx9anfnYD3m+QGIkJqLrF6wPBlYDal1AggSBT34v
	ovNRbE5fZ4BLWs5muzMddHF4vDXXbr/ghHxbyFvI+YeTFsxnnPky711uTapS2UoXIMpCWx3a1o2
	uM/4koaDz3LnJssPCAtSOYrRSQxjKKwEEgUwy5EsAC4jX3c9RmS6ZWtLfZCh8z96DCoErF8NOZC
	AC+k8Cx8IAMbDKOF378qL5Jht1QfvUA=
X-Received: by 2002:a05:6a20:a103:b0:41e:8b93:7caf with SMTP id adf61e73a8af0-429e89a4c83mr6647389637.51.1797612432052;
        Fri, 18 Dec 2026 08:47:12 -0800 (PST)
X-Received: by 2002:a05:6a20:a103:b0:41e:8b93:7caf with SMTP id
 adf61e73a8af0-429e89a4c83mr6647362637.51.1797612431516; Fri, 18 Dec 2026
 08:47:11 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216042525.65520-1-seanjc@google.com> <20261216042525.65520-4-seanjc@google.com>
In-Reply-To: <20261216042525.65520-4-seanjc@google.com>
From: Paolo Bonzini <pbonzini@redhat.com>
Date: Fri, 18 Dec 2026 17:46:59 +0100
X-Gm-Features: Aa3M54pEdm6usFDkfrYZUrmsl9-c3C8gFslJYjFJeJ2jgZjlVpuM5cdwwDP0_YU
Message-ID: <CABgObfYiXpx5M=FnN3UNTPyZOuxCWzFuCs6cL8fxgT0mRD0QYg@mail.gmail.com>
Subject: Re: [GIT PULL] KVM: x86: MMU changes for 7.5
To: Sean Christopherson <seanjc@google.com>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 5:25=E2=80=AFAM Sean Christopherson <seanjc@google.=
com> wrote:
>
> Misc bug fixes, including a "fun" one from Yosry where the guest could tr=
ip the
> BUG_ON() in shadow_walk_init_using_root(), though thankfully only with TD=
P=3D0.
>
> This has a minor conflict with the 'misc' branch due to the "tree"-wide c=
leanup
> to use WARN_ON_ONCE() instead of WARN().
>
> diff --cc arch/x86/kvm/mmu/tdp_mmu.c
> index 9169d8dbe43c,7ef5191a501e..97c9d3e6a3d0
> --- arch/x86/kvm/mmu/tdp_mmu.c
> +++ arch/x86/kvm/mmu/tdp_mmu.c
> @@@ -43,14 -43,7 +43,7 @@@ void kvm_mmu_uninit_tdp_mmu(struct kvm
>   #ifdef CONFIG_KVM_PROVE_MMU
>         KVM_MMU_WARN_ON(atomic64_read(&kvm->arch.tdp_mmu_pages));
>   #endif
>  -      WARN_ON(!list_empty(&kvm->arch.tdp_mmu_roots));
>  +      WARN_ON_ONCE(!list_empty(&kvm->arch.tdp_mmu_roots));
> -
> -       /*
> -        * Ensure that all the outstanding RCU callbacks to free shadow p=
ages
> -        * can run before the VM is torn down.  Putting the last referenc=
e to
> -        * zapped roots will create new callbacks.
> -        */
> -       rcu_barrier();
>   }
>
>   static void __tdp_mmu_free_sp(struct kvm_mmu_page *sp)
>
> The following changes since commit 7475ea8b58616b33c04afb976cf0fbaad9dd63=
fb:
>
>   Linux 7.4-rc2 (2026-11-08 16:22:20 -0800)
>
> are available in the Git repository at:
>
>   https://github.com/kvm-x86/linux.git tags/kvm-x86-mmu-7.5
>
> for you to fetch changes up to 8f72243a291dbdb57a6611af8744973b8ecd05fc:
>
>   KVM: nVMX: Drop the TODO to sync only the affected SPTEs for INVVPID (2=
026-12-04 12:48:50 -0800)

Pulled, thanks.

Paolo

> ----------------------------------------------------------------
> KVM x86 MMU changes for 7.5
>
>  - Gracefully handle the should-be-impossible (but currently not impossib=
le)
>    scenario where KVM replaces a shadow-present SPTE with an MMIO SPTE.
>
>  - Synchronize RCU to wait for TDP MMU pages to be fully freed only durin=
g
>    module unload, so that destroying a VM doesn't need to wait on RCU.
>
>  - Prevent hugepage recovery on non-gmem GFNs (a misbehaving userspace ca=
n
>    coerce KVM into attempting recovery).
>
>  - Don't try to sync shadow pages from previous roots when when emulating=
 a
>    TLB invalidation of some kind, as KVM assumes that previous roots were
>    created for the current MMU context.
>
> ----------------------------------------------------------------
> Ackerley Tng (1):
>       KVM: x86/mmu: Prevent hugepage recovery on non-guest_memfd private =
GFNs
>
> Qiliang Yuan (1):
>       KVM: x86/mmu: Wait for freed TDP MMU pages only before destroying c=
aches
>
> Sean Christopherson (1):
>       KVM: x86/mmu: WARN and flush TLBs if TDP MMU replaces present SPTE =
with MMIO SPTE
>
> Yosry Ahmed (4):
>       KVM: x86/mmu: WARN, don't BUG, when walking a cached root with a PA=
E MMU
>       KVM: x86/mmu: Drop for_each_shadow_entry_using_root()
>       KVM: x86/mmu: Don't sync cached roots created for a different MMU c=
ontext
>       KVM: nVMX: Drop the TODO to sync only the affected SPTEs for INVVPI=
D
>
>  arch/x86/kvm/mmu/mmu.c     | 89 ++++++++++++++++++++++++++++++++++------=
------
>  arch/x86/kvm/mmu/tdp_mmu.c |  8 +----
>  arch/x86/kvm/vmx/nested.c  |  2 --
>  3 files changed, 67 insertions(+), 32 deletions(-)
>
