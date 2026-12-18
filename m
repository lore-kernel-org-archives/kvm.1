Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797612262;
	b=tAQj2ikbyKBN6jjeGR+mPxbhrpV+kCqVZbB4twGNB4Z2MDgP4Au03Pp/pbbdUXhoSSiR
	 hiyaXw32ryCGFXvEc/5EYBYQlJPO0ju/Mrz8mvpCQCN6+KveVd2/4K9VvvSejM68XKqpf
	 usdY+aiN1bz0jX9JUkyN2j7Ep7GLerUep6/VD/jhSAEkMk59uYKuMXlwjrI77y2cWIUFP
	 YqhREK9Gz7KHBeSyNrcDkfUxtxFCnu+vAoZW+zlmcc5EgfdXQ8FiDT0+jsepWV9XxWh+f
	 8NCuolBZWymSy7qC5zbSR6AT4TkuyFjWCsOcqvkDckHRRVwxN0RDE/C5XH0/oCOrdJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612262;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding;
	bh=ivsmSgwG0UpDh1HN9t0llU8ep1G/tLaBA+6rV7VvmGM=;
	b=zHKHlK69NkvEKtNDKcLn7t58l0RiJwxjMR3c0CSCo/6XNtjoSoKnDRwfMpjlLNmi5Yfe
	 1ntKied/mNieCCUpgXXWEwzyFK+e8CxYtfyiE4gdIoml0ty0kGZeMDbV5Evxlz8ZxD3VR
	 cmSWXpY7VcYNWzF2cFqZe5EMA8r7y3gXywVduIIZBKdcNQHkog0E1BIe3WILZBQm1Uwgo
	 kSIZV4/lKWMKYF9VLTtm4Zuk7JO+0w3rs02Qp+6pewG+GW0AhKYxeDoqGOyBr9pxDTboN
	 XJxgYRgooCOimL0/YwSb1mhZFv0oIOc0KAeKL1ZN4ktA3lfTKljP00HSJ1XNE2idFHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=S6MKGs8m;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=SOVEBGge;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87EBF606A32F
	for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 16:44:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87EBF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=S6MKGs8m;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=SOVEBGge
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797612260;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ivsmSgwG0UpDh1HN9t0llU8ep1G/tLaBA+6rV7VvmGM=;
	b=S6MKGs8mlKc7MPgE3aYF3cDEMuWMbTR9Xa6Ea5M37kYWOiMGx/wC960JrmZyp8SACkm+gs
	u3sHoDgW11bAwhCmWs3Tyb5So78HAL8vGTypHSfTllloCYmpxUk7M3DZ1O6CMliz1li/qe
	+LW9rF8TQcIVWfaNpjk+8WQ7cxWiokY=
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com
 [209.85.214.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-148-Delo3XjiP4WEmeLhmCBfnA-1; Fri, 18 Dec 2026 16:44:18 +0000
X-MC-Unique: Delo3XjiP4WEmeLhmCBfnA-1
X-Mimecast-MFC-AGG-ID: Delo3XjiP4WEmeLhmCBfnA_1797612258
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f20fbb4420so11251285ad.1
        for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 08:44:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797612257; cv=none;
        d=google.com; s=arc-20260327;
        b=eysf7u0GJHWEOikSHMAqqwCgn4SdS/h5ebxcxmqTppCYM5wj+HQNcnMz0D8sKHQ8Yt
         aErEy3bZ5k0bX4HUH1C96pcxQz/6ZBS0FqvcgzQoPsFctrfAFv62F/z9POJMGcjgFpI2
         KMs94BsPknxiY5lJfcvibCOxMoc8EAHr9oi5S9+Eh1KjLjHRdmPUyGzr0HIAZWDIpPG0
         U0XjCY/1/M2ohHPnvuFt9lFA/fnY58h+OTT//Q4RkOdmT9Ic44Ko3j35qytOAIJox8zg
         0GSoRM7oDnl4AZ/FKUrQyXLppXHINWLa1NPoJJ5Jb4Zfb0h4o3R8SQjBhM9QjCOWgbFo
         M9bA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ivsmSgwG0UpDh1HN9t0llU8ep1G/tLaBA+6rV7VvmGM=;
        fh=qaYm4b6GKYlZ0T3gtLZ7fjEfCEC8jMv5XzYe6fOhw1Y=;
        b=qaXpKq9bU7P8Xd1jhToQ3EaHwAgD98uqQ/bEKSqsJ7C/yrM6+4eFOjJVWvgWlA8cH9
         U1c5PQCBDBoAR+b5WAX3vFCbp9joJZw6C2zitixMcm6AbOFzK4BU3SUOtGholc3z6eoF
         FycvlSaagXEIMOtMo87teR/vi2XtA9VcTDaUyTshQ7OnT6fV+kUcS5XFVrtxkePI0157
         Fn/zHRdZ0QKwmoH2MGMmo1bIGWMpLb+WpxvN0QP8nelVzVcSrcqyikbAwp6/xI6HNQ+l
         khF2ngf/ajPuqHb7/ZiQ39bzoHcO1n4oGrP4rygg/sf+KUBG54Hp72CyBxPXCuVLM7nM
         fdTA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797612257; x=1798217057; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ivsmSgwG0UpDh1HN9t0llU8ep1G/tLaBA+6rV7VvmGM=;
        b=SOVEBGgepGiwiXO/+bgWSQNz6rxO+eqzlfUqodldEEVqqzPoR1bIusnEqYdSmPRjf5
         RktFJkyOlK7aV3SlAQwxus2zKNY+A43ia7Z9vE2ud3Rel1qmprzBfmO1SXMRYHR3osMy
         CBnNy+G+zxowp43Z1wPGD2ZWDKt3cdFhyKytpN7n6lilJk1u+Vf1m+f9vkrXaCNmSlGf
         RKXVSgskxe5YCZPoNh4jzYkm3eWUmOs/Z04J2nM6W5HgEQ3VULI1ZmnuYk/0B9BpHrjt
         B2P+vZtGMgiurBFL87ZYl/UWT+9DOlmmO1ZyfaalzSmNk+gjGYNp52wemR63K5gfnooX
         d6kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612257; x=1798217057;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ivsmSgwG0UpDh1HN9t0llU8ep1G/tLaBA+6rV7VvmGM=;
        b=TrVhtyklEMvpBTJl42sBI9kgrHWzL3gPBsOsioukofLIBzXm+ix8X/EYNw8w8Fhzty
         HCyZwn1vxoQUydOKS+n/g/FVwyuBJMyRB/MvL6j0ytzptQgUFoB6XH9GOEqcX54yQK7k
         s4jaLy5t0kQ3WqCDAK/yILFDEg7L/vpYXk3ElfxkmrDDLRtG7XOkwnz4LFPj7ZIJRKLn
         /NegWHbzHdDjputsxe8XoZYg6pIp9/pW48XMK9pwhjgV+1MjNfcn46zvkKfsPNHhkWbA
         XS+q/7iBIaENQVwyeVncYx0wO6x8qK+kJ4+t5dG/at3hlWmmggDdsxJLKVAK6p8ppJLV
         foiA==
X-Gm-Message-State: AB4q+uEI6lAEvRbFhte2/oyWCHEkLqZmD2pENtCePNPcgkJilDa5HhW3
	GurgBAndZ0siP5eI+zrq/DpkbHQjvJMVpbsUWt3nfffuOs5OnOvjpj/ylNKfddZJh4IVrTvr5b5
	aLwk9ZzToyuOl1aJxoaYflxhB/TfEMYzx+xqsy3oZOOlcMvp6hnl4Jdv1Iv/UDgMmPQX21w2ddN
	o29JOQHalWo3HgjzKYNMUTDRuaelAdR2OFG4kd
X-Gm-Gg: AZFdTZcN4IDLjQUTT/AU3n2frKeTO38gc23E8vJD23GtmPgilKhPKHWacAS0LCu0mgl
	CMqFCoCzclxFkU5M1uUucSi/y724zcZOf6a8Ut+LA9tiya+UnanijETBbj4eblWv1A2GJ5tpit7
	rw7dFenC8cEGRP9IgW85t4KE9HQw0ryW2MDwYieEnHn7lH8xNeptAWuXqk7uQ0bIV4znKgfTG4e
	KnTIjg3j2xw+BEFTN3vldvI+YlPn/AlV+Zms86+oeCypAwKV4dlNKTWEEY8DTGIyuzB5qYIcjIM
	Q2bVT/jZGR+UfNRoUT4b3Td9JJgabNE=
X-Received: by 2002:a17:902:f686:b0:2f0:446a:dd3 with SMTP id d9443c01a7336-2f5807e5124mr3270875ad.37.1797612257451;
        Fri, 18 Dec 2026 08:44:17 -0800 (PST)
X-Received: by 2002:a17:902:f686:b0:2f0:446a:dd3 with SMTP id
 d9443c01a7336-2f5807e5124mr3270735ad.37.1797612256894; Fri, 18 Dec 2026
 08:44:16 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216042525.65520-1-seanjc@google.com> <20261216042525.65520-2-seanjc@google.com>
In-Reply-To: <20261216042525.65520-2-seanjc@google.com>
From: Paolo Bonzini <pbonzini@redhat.com>
Date: Fri, 18 Dec 2026 17:44:03 +0100
X-Gm-Features: Aa3M54oQYs4EX41RNZ9gpdUteADrTEUHUksf2PRfXHCgmN9uRYzZJJpq_iHh42s
Message-ID: <CABgObfYz=qsFvHiUucCB8Tm8fB_oRL+uVU1hhdPhHkE8Jdtnpg@mail.gmail.com>
Subject: Re: [GIT PULL] KVM: Generic changes for 7.5
To: Sean Christopherson <seanjc@google.com>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 5:25=E2=80=AFAM Sean Christopherson <seanjc@google.=
com> wrote:
>
> The highlights are support for posted writes for I/O eventfd and eliding
> VMA-based mmu_notifiers for gmem-only memslots (which is safe now that GP=
Cs
> don't piggyback the memslot overlap detection).
>
> And apparently everyone wanted to beat on the dirty ring this cycle?
>
> The following changes since commit 7475ea8b58616b33c04afb976cf0fbaad9dd63=
fb:
>
>   Linux 7.4-rc2 (2026-11-08 16:22:20 -0800)
>
> are available in the Git repository at:
>
>   https://github.com/kvm-x86/linux.git tags/kvm-x86-generic-7.5
>
> for you to fetch changes up to 5a6d05a6b8f3c7db0c30b792661a66e8ad1cfc87:
>
>   KVM: selftests: Test ioeventfd posted writes with virtio-ccw notify on =
s390 (2026-12-07 14:58:46 -0800)

Pulled, thanks.

Paolo

> ----------------------------------------------------------------
> KVM generic changes for 7.5
>
>  - Fix a longstanding flaw where KVM would incorrectly trigger async #PF
>    handling on fatal GUP errors, e.g. on -EFAULT.
>
>  - Allocate memslot metadata with semi-custom usage of kvzalloc() so that
>    creating small memslots doesn't burn 8KiB of data just to store a few
>    bytes (literally, in some cases).
>
>  - Skip VMA-based mmu_notifiers for gmem-only memslots now that GPCs have
>    their own invalidation mechanism, i.e. don't rely on the common flow t=
o
>    detect memslot.
>
>  - Add support for posted writes for I/O eventfds, e.g. so that KVM can
>    forward NVMe doorbell writes to userspace without a full exit.
>
>  - Fix a number of dirty ring bugs.
>
>  - Fix a variety of minor bugs and documentation/comment goofs.
>
> ----------------------------------------------------------------
> Alexandru Elisei (1):
>       KVM: Skip gfn-based MMU notifier invalidations for guest_memfd-only=
 memslots
>
> Christian Borntraeger (4):
>       KVM: Set up async page faults only for faults that need to wait
>       KVM: selftests: Test that KVM_RUN fails for unresolvable host fault=
s
>       KVM: selftests: Use UCALL_EXIT_REASON in ioeventfd_posted_write_tes=
t
>       KVM: selftests: Test ioeventfd posted writes with virtio-ccw notify=
 on s390
>
> Fred Griffoul (2):
>       KVM: Add helpers to allocate memslot metadata
>       KVM: Use kvzalloc() for memslot metadata that fits in a slab bucket
>
> Fuad Tabba (10):
>       Documentation: KVM: Fix references to non-existent identifiers
>       Documentation: KVM: Fix lock names and a lock type in locking.rst
>       Documentation: KVM: Fix the function that implements halt polling
>       Documentation: KVM: Drop the stale number of vCPU request flags
>       KVM: Fix comments that refer to non-existent identifiers
>       KVM: Fix the range of reserved arch-independent request bits
>       KVM: Fix typos in comments
>       KVM: Stop KVM_PRE_FAULT_MEMORY when the vCPU's dirty ring is full
>       KVM: Warn userspace against ioctls while an exit is pending
>       KVM: selftests: Test KVM_PRE_FAULT_MEMORY against a full dirty ring
>
> Hang Nan (1):
>       KVM: coalesced_mmio: reject zone sizes that don't fit in an int
>
> James Houghton (4):
>       KVM: Don't reset dirty ring entries that KVM hasn't pushed
>       KVM: Use smp_store_release() to mark dirty ring entries as dirtied
>       KVM: Annotate concurrent accesses to dirty ring indices
>       KVM: selftests: Verify KVM doesn't reset unused dirty ring entries
>
> Sean Christopherson (2):
>       KVM: Don't WARN on -EIO return from kvm_arch_vcpu_pre_fault_memory(=
)
>       KVM: Disallow prefetching PFNs (for SPTEs) via VMAs for gmem-only m=
emslots
>
> Shu Takahashi (Velcore Consulting Inc.) (1):
>       KVM: Account dirty ring backing pages to the active memcg
>
> Siddharth Mishra (1):
>       KVM: Disable preemption while pushing to the dirty ring
>
> Thanos Makatos (3):
>       KVM: Extract logic to get a maybe-unaligned ioeventfd value to a ma=
cro
>       KVM: Add support for posting writes to userspace on ioeventfd write=
s
>       KVM: selftests: Add testcases for ioeventfd posted writes
>
>  Documentation/virt/kvm/api.rst                     |  74 ++-
>  Documentation/virt/kvm/halt-polling.rst            |   2 +-
>  Documentation/virt/kvm/locking.rst                 |  10 +-
>  Documentation/virt/kvm/review-checklist.rst        |   2 +-
>  Documentation/virt/kvm/vcpu-requests.rst           |   3 +-
>  arch/x86/kvm/mmu/page_track.c                      |   6 +-
>  arch/x86/kvm/x86.c                                 |  10 +-
>  include/linux/kvm_dirty_ring.h                     |   9 +-
>  include/linux/kvm_host.h                           |  18 +-
>  include/linux/kvm_irqfd.h                          |   4 +-
>  include/trace/events/kvm.h                         |   4 +-
>  include/uapi/linux/kvm.h                           |  17 +-
>  tools/testing/selftests/kvm/Makefile.kvm           |   2 +
>  tools/testing/selftests/kvm/dirty_log_test.c       |  25 +
>  tools/testing/selftests/kvm/faultin_efault_test.c  | 168 +++++
>  .../selftests/kvm/ioeventfd_posted_write_test.c    | 694 +++++++++++++++=
++++++
>  .../testing/selftests/kvm/pre_fault_memory_test.c  | 102 +++
>  virt/kvm/binary_stats.c                            |   4 +-
>  virt/kvm/coalesced_mmio.c                          |  15 +-
>  virt/kvm/dirty_ring.c                              |  38 +-
>  virt/kvm/eventfd.c                                 | 100 ++-
>  virt/kvm/guest_memfd.c                             |   2 +-
>  virt/kvm/kvm_main.c                                |  51 +-
>  23 files changed, 1252 insertions(+), 108 deletions(-)
>  create mode 100644 tools/testing/selftests/kvm/faultin_efault_test.c
>  create mode 100644 tools/testing/selftests/kvm/ioeventfd_posted_write_te=
st.c
>
