Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797395131;
	b=1Igm/ry7aJsStzRVRjwTnNSCNPT0wrixcfATwTp54V+EWNla0wmSXXCQgfbgAD68mNFI
	 9W1N98wNIEAFEYzEazISpI5n+lITjpUzEo4OyrwtiDUAjgTF0WB5AANqn07iQnvb0z1YO
	 48bfqcuPro84jAUQ+h+MdE4JVN+6RIFlF3hup5YW97Lyf7TMQzHt15niVrff9U9e0ZaLO
	 gpPwD9FEDFt3s2l9OTegC80HN6q2sxRjoCgvZFcKG0xLYn537kPlev+fzV++VfC3cXAYr
	 5l/oKhZcMssjMTcPq/f1mtAkfsIv428fQHqS7BMLeT/tkXvJeGoGfD6USOeA9QXTdDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797395131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Reply-To:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=7h0P9OZ3yxTLH7a+jIRFfxDOnPStvNsvhMXLBEkTG4U=;
	b=A8kIe5Rr4DkdALrm6SxqaTSLoa5nE8Gq3EiPquiobHvODd5s1Kec6ItTQZhYBFQkekvI
	 iZ8QBtTnGJOKzD122a1ftAL22lDRowIhDqSSaMtXlsE5lTScgd7gXRCh/lcQbQoPeclHC
	 nccMih2h5QeJiJZnYc4zEdAgkAPirGiDCEw/yCWZ9udCtq11zL9UL6YgXtGQYAqm46SBO
	 vU9xMlM0Lfi5lQoqSED3Aqkj5P3ttm5LaG5UU3ZgZ6P6uU+2sWTER61Qnhuw+tdyr8q1u
	 8ya67SIvLKGtGPZKu3+NZivNSzLZ0vL62PUhPvXL3HLIxYevZIJiciF6GYrvE08V9nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DZ4ZSoZs;
	arc=none smtp.remote-ip=209.85.161.71
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C30F7606A684
	for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 04:25:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C30F7606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DZ4ZSoZs
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-71f0c240b0fso368530eaf.2
        for <kvm@vger.kernel.org>; Tue, 15 Dec 2026 20:25:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797395130; x=1797999930; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:reply-to:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7h0P9OZ3yxTLH7a+jIRFfxDOnPStvNsvhMXLBEkTG4U=;
        b=DZ4ZSoZsHWSCxFURP8JH1KVCAfMRuV9/echv50iFqcnO5NpHZ27d67a3G8WoF02pUc
         hd+mcI/Dof7HLY/2qaF8Jn9lclRe4mAknw3RS4E/q7YhFCFRjD5bKoQ8NOcY5VWWCQU3
         5Ym5QSjfWWm2mlirfJNJAl+JkHTYlziyXWiba1QsUweeCUI2jC2h4n5i9BBqlKW4O2uc
         7LU1VgA6oCLMJVjkpyxUFrwBCImlh1gZWMXBXZExplmLjkl96JIn9d+YlrK9QGCSwvkN
         3rBQ6AKdoKV0jc6ojRK8OFmoBT2j+g4Nd4pnzg30BU92ksosXXX+ZbN8JhwyObnzJNNn
         D7yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797395130; x=1797999930;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:reply-to:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7h0P9OZ3yxTLH7a+jIRFfxDOnPStvNsvhMXLBEkTG4U=;
        b=oGxXhxwQ3uU/0MPk6yIy1+dPdUj/J0Nn+vzTIRb+2i9lhSCMXnoi8KjmJ0w9GO/cc+
         XCEg9Q8qK0CLLTM6ET9Q583IiCiu76cAiGrE8BclXzBPE0EmBn2m7X5pKeG+KNsm2Tha
         51B1z8d2/kVEqnxxVAqlcaZBNuKX0QIWa2uQNKKMDMPAuvfPFpGLdR92R+1YgqZJdjF+
         /v3VIfXgScDb8Qiehsqj+grYCqKma1p5S2Ux5fvlUykn140lmTOKg3UMvfxphBbU1n5+
         Hwf3cIH+K3Xepoc3B20waDM0b2+v48HhrYSdZgxug6KA/aFY/4OPZPd7uEyyJs3nbiS8
         k7Xw==
X-Gm-Message-State: AB4q+uGOaFWqzv1FE3hOZ4paTkTbvtMo8iujhGvVVV+qC7fNT3UQy/ln
	MZ2VadFFayrGesWx1i0n5gSLdqVflmhaMIckz3uq8yDShx/9xpzvnj13SBIip7jgr6ynucOTrIx
	doHV5lg==
X-Received: from ilef17-n2.prod.google.com ([2002:a05:6e02:6191:20b0:53e:21cf:3e01])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:3381:10b0:6d7:a13d:fd7b
 with SMTP id 006d021491bc7-71f65c6563cmr934068eaf.28.1797395129634; Tue, 15
 Dec 2026 20:25:29 -0800 (PST)
Reply-To: Sean Christopherson <seanjc@google.com>
Date: Tue, 15 Dec 2026 20:25:19 -0800
In-Reply-To: <20261216042525.65520-1-seanjc@google.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216042525.65520-1-seanjc@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216042525.65520-2-seanjc@google.com>
Subject: [GIT PULL] KVM: Generic changes for 7.5
From: Sean Christopherson <seanjc@google.com>
To: Paolo Bonzini <pbonzini@redhat.com>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Sean Christopherson <seanjc@google.com>
Content-Type: text/plain; charset="UTF-8"

The highlights are support for posted writes for I/O eventfd and eliding
VMA-based mmu_notifiers for gmem-only memslots (which is safe now that GPCs
don't piggyback the memslot overlap detection).

And apparently everyone wanted to beat on the dirty ring this cycle?

The following changes since commit 7475ea8b58616b33c04afb976cf0fbaad9dd63fb:

  Linux 7.4-rc2 (2026-11-08 16:22:20 -0800)

are available in the Git repository at:

  https://github.com/kvm-x86/linux.git tags/kvm-x86-generic-7.5

for you to fetch changes up to 5a6d05a6b8f3c7db0c30b792661a66e8ad1cfc87:

  KVM: selftests: Test ioeventfd posted writes with virtio-ccw notify on s390 (2026-12-07 14:58:46 -0800)

----------------------------------------------------------------
KVM generic changes for 7.5

 - Fix a longstanding flaw where KVM would incorrectly trigger async #PF
   handling on fatal GUP errors, e.g. on -EFAULT.

 - Allocate memslot metadata with semi-custom usage of kvzalloc() so that
   creating small memslots doesn't burn 8KiB of data just to store a few
   bytes (literally, in some cases).

 - Skip VMA-based mmu_notifiers for gmem-only memslots now that GPCs have
   their own invalidation mechanism, i.e. don't rely on the common flow to
   detect memslot.

 - Add support for posted writes for I/O eventfds, e.g. so that KVM can
   forward NVMe doorbell writes to userspace without a full exit.

 - Fix a number of dirty ring bugs.

 - Fix a variety of minor bugs and documentation/comment goofs.

----------------------------------------------------------------
Alexandru Elisei (1):
      KVM: Skip gfn-based MMU notifier invalidations for guest_memfd-only memslots

Christian Borntraeger (4):
      KVM: Set up async page faults only for faults that need to wait
      KVM: selftests: Test that KVM_RUN fails for unresolvable host faults
      KVM: selftests: Use UCALL_EXIT_REASON in ioeventfd_posted_write_test
      KVM: selftests: Test ioeventfd posted writes with virtio-ccw notify on s390

Fred Griffoul (2):
      KVM: Add helpers to allocate memslot metadata
      KVM: Use kvzalloc() for memslot metadata that fits in a slab bucket

Fuad Tabba (10):
      Documentation: KVM: Fix references to non-existent identifiers
      Documentation: KVM: Fix lock names and a lock type in locking.rst
      Documentation: KVM: Fix the function that implements halt polling
      Documentation: KVM: Drop the stale number of vCPU request flags
      KVM: Fix comments that refer to non-existent identifiers
      KVM: Fix the range of reserved arch-independent request bits
      KVM: Fix typos in comments
      KVM: Stop KVM_PRE_FAULT_MEMORY when the vCPU's dirty ring is full
      KVM: Warn userspace against ioctls while an exit is pending
      KVM: selftests: Test KVM_PRE_FAULT_MEMORY against a full dirty ring

Hang Nan (1):
      KVM: coalesced_mmio: reject zone sizes that don't fit in an int

James Houghton (4):
      KVM: Don't reset dirty ring entries that KVM hasn't pushed
      KVM: Use smp_store_release() to mark dirty ring entries as dirtied
      KVM: Annotate concurrent accesses to dirty ring indices
      KVM: selftests: Verify KVM doesn't reset unused dirty ring entries

Sean Christopherson (2):
      KVM: Don't WARN on -EIO return from kvm_arch_vcpu_pre_fault_memory()
      KVM: Disallow prefetching PFNs (for SPTEs) via VMAs for gmem-only memslots

Shu Takahashi (Velcore Consulting Inc.) (1):
      KVM: Account dirty ring backing pages to the active memcg

Siddharth Mishra (1):
      KVM: Disable preemption while pushing to the dirty ring

Thanos Makatos (3):
      KVM: Extract logic to get a maybe-unaligned ioeventfd value to a macro
      KVM: Add support for posting writes to userspace on ioeventfd writes
      KVM: selftests: Add testcases for ioeventfd posted writes

 Documentation/virt/kvm/api.rst                     |  74 ++-
 Documentation/virt/kvm/halt-polling.rst            |   2 +-
 Documentation/virt/kvm/locking.rst                 |  10 +-
 Documentation/virt/kvm/review-checklist.rst        |   2 +-
 Documentation/virt/kvm/vcpu-requests.rst           |   3 +-
 arch/x86/kvm/mmu/page_track.c                      |   6 +-
 arch/x86/kvm/x86.c                                 |  10 +-
 include/linux/kvm_dirty_ring.h                     |   9 +-
 include/linux/kvm_host.h                           |  18 +-
 include/linux/kvm_irqfd.h                          |   4 +-
 include/trace/events/kvm.h                         |   4 +-
 include/uapi/linux/kvm.h                           |  17 +-
 tools/testing/selftests/kvm/Makefile.kvm           |   2 +
 tools/testing/selftests/kvm/dirty_log_test.c       |  25 +
 tools/testing/selftests/kvm/faultin_efault_test.c  | 168 +++++
 .../selftests/kvm/ioeventfd_posted_write_test.c    | 694 +++++++++++++++++++++
 .../testing/selftests/kvm/pre_fault_memory_test.c  | 102 +++
 virt/kvm/binary_stats.c                            |   4 +-
 virt/kvm/coalesced_mmio.c                          |  15 +-
 virt/kvm/dirty_ring.c                              |  38 +-
 virt/kvm/eventfd.c                                 | 100 ++-
 virt/kvm/guest_memfd.c                             |   2 +-
 virt/kvm/kvm_main.c                                |  51 +-
 23 files changed, 1252 insertions(+), 108 deletions(-)
 create mode 100644 tools/testing/selftests/kvm/faultin_efault_test.c
 create mode 100644 tools/testing/selftests/kvm/ioeventfd_posted_write_test.c
