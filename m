Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452771;
	b=uJeGLQRF8EgQbir9KOL8gmeKh9+68RntBdqQ83vU93HrZTMQeAWpOaCDedpk/8GZSUvH
	 dTdQ2/yhSgXQw+AVhu+torG1d692gO9w6FMteDwA45ehpTilZ91aSPz/wpUC9pE2ZVcfI
	 aPPairLdOu5u7XdkZUVF1ZGdDn9aJpxKgf1atual2D4lTFmeodZqa0JE+4DpOZTlhvPrf
	 3yStO5hJScdy3KATzuxKlYDHzFhA1K3b8Zf7KiiwUzbCKJ6shnYr0NSDV4lvhcbf3QsX0
	 DrMz3FXFeO5/97q8sf7OCWvVJCqkUvADIg74VkIDfeFEbR+M488RXOoKlp+6HLkVg/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=QZ0MQfb8BIk7krmgY0g0ISBxtplJG/vdbocZI7C5a6w=;
	b=sWP8kqUNCZok1gEAI1rOVCYb++pj3xWbyIIXDhdXzLBVttN9umduZUNp9x7KLWfYEXA2
	 FkNUBgVdGkCUAd6s1N+kCCIMCGpv2xKqiulfgPSfHuNOXRVrc19OGmqQwsRz/HT2xuJfy
	 qe8zCJTggHqe6jaZOALLLRfXkA9ooN8axICgtnVpYdz4pEIDUo7d0Nc+u8esblTbkfQly
	 8aXTGsD1JjhESv1caFptflS80PUSQ/TseyUvO1DGCBkS2c0+cUQdxp1maa3ts3qm0zUX4
	 pShu0n1OvsnJJnhjh4F9F/fwYJ+di6Y8boijIA2xsZQ+7sz/C85vgLNkP9vimebr7og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aaronlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XN+9CT9+;
	arc=none smtp.remote-ip=74.125.82.71
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A198D606A321
	for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 20:26:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A198D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aaronlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XN+9CT9+
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5fdc87a66so217043c88.1
        for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 12:26:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797452768; x=1798057568; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QZ0MQfb8BIk7krmgY0g0ISBxtplJG/vdbocZI7C5a6w=;
        b=XN+9CT9+EJX3qFLHRgJ3NRNfLwCYV3tBwE4wnPtjg8rP8SGeJkOEM2I/S252bKEGUZ
         YxO2pxNqUILy+xclgWGLpcPAKHguLsRrJqsGhXvnCe9354I7xSavcFxGLOxGO0FSwk8V
         nBDFnetZX0lvcChrkZNOMJerqdK8RQmHTWCY9DW3VCSzVlbbcvgKo41XrzJuTANyrWR1
         I+BilMbaNdfhODi3VQwPj1Em0un8dB3/lnbqXadAh3RMkTaRJNTIpjyto2JR01ac85Ph
         SX50Sdf2Q4wr1qUQSYCz0zmP+vq+ZlkrXwF2llBBdQ7cD3bZo8sOJLd9FqlGY6jYnl7C
         ezZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797452768; x=1798057568;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QZ0MQfb8BIk7krmgY0g0ISBxtplJG/vdbocZI7C5a6w=;
        b=EPGruQ3Iff87yMs3BSLOoUI5rRuXLExiwZRjC8tcAt9+sk9esAuwkouuLcl1mPhwtw
         38t41xSSvdlQpKw1a1U3HTYbCSWyYmFEhZXVw21fgZ/XibHg4ce12bhLdJ8xyUAIajMQ
         lsLpvB5EywtLiTA8WQ3CUqMKP6iWa4K1fpBrHQuCXRQnrkQYrWXBXkRFPbM8EgOzzp0s
         B2v6lyyJQ9Q+m+Ny61sLQwW66MerXeolK6GWVmHMB4Jar3Cd4V/LxtDJw4vUYR2EfJr0
         0tomge5ohkPVUgzNaRggV5K2t/iMlvK4DOlbF8ShMHmc9KK3waDoPjedbtFHQa7Zxxt6
         Kepw==
X-Forwarded-Encrypted: i=1; AL+hErFTDErWgGEWLi8PoEc/b51xDHPWyhgVsqCe8ZnC+VHuVdODARKjMly/xcerss4nWwSayJc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHsR560GaL7C8Fe3FGV9gjQrF3EAVHPJnwf530NGp0XzyWDTutg
	1iR0Q1ZPSQV9oSiP5EYeU614OFGh3K9u5uYxcob+WH2W85l17AZZrOpj6dnJVsnCU2VQlgD5ev8
	Lscmhp8a9VKDrRGEoVYJUFg==
X-Received: from dlbds44.prod.google.com ([2002:a05:7022:252c:b0:1b7:74cc:a591])
 (user=aaronlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7023:cd0:20b0:1b6:2db5:7882 with SMTP id a92af1059eb24-1b8ebdf275cmr3199057c88.9.1797452767377;
 Wed, 16 Dec 2026 12:26:07 -0800 (PST)
Date: Wed, 16 Dec 2026 20:25:50 +0000
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216202556.4078576-1-aaronlewis@google.com>
Subject: [PATCH v2 0/5] vfio/type1: Fix pin leaks for reserved GUP-pinned pages
From: Aaron Lewis <aaronlewis@google.com>
To: alex@shazbot.org, kvm@vger.kernel.org
Cc: vipinsh@google.com, jgg@nvidia.com, dmatlack@google.com, 
	Aaron Lewis <aaronlewis@google.com>
Content-Type: text/plain; charset="UTF-8"

vfio/type1 uses PageReserved(), via is_invalid_reserved_pfn(), to guess
whether a pfn was GUP-pinned or came from a VM_PFNMAP mapping. Reserved
pfns are assumed to be PFNMAP, so they are not accounted in locked_vm
and are never unpinned.

That guess is wrong for reserved pages that GUP does pin, such as
device-dax. ZONE_DEVICE struct pages are marked PG_reserved when they
are initialized, and device-dax, unlike fsdax, can be long-term pinned.
When such memory is DMA mapped, or pinned through vfio_pin_pages(), the
pins are never dropped.

Commit f6c84a52cc41 ("vfio/type1: optimize vfio_pin_pages_remote()")
assumed that long-term GUP never returns reserved pages, so patch 2 also
drops the comment that says so.

This series records how each pfn was obtained instead of inferring it:

- Patch 1 makes vpfn_pages() count only the externally pinned pfns that
  were actually accounted. It fixes a locked_vm imbalance on its own,
  and patch 2 depends on it.
- Patch 2 tracks GUP vs PFNMAP per vfio_dma for the DMA map/unmap path
  and reconciles dma->locked_vm directly when pins are dropped.
- Patch 3 tracks GUP vs PFNMAP per vfio_pfn for external page pinning.
- Patch 4 replaces the per-vfio_dma flags with an interval tree
  (pfnmap_ranges) to close the remaining mixed-mapping pin leak and
  drop put_pfn().
- Patch 5 adds a VFIO selftest (vfio_dma_mapping_devdax_test) covering
  pure DevDax and mixed DevDax + /dev/mem mappings.

A few things to call out:

- Reserved GUP-pinned pages are now charged against RLIMIT_MEMLOCK like
  any other long-term pinned page, so mappings that used to bypass the
  limit can now fail with -ENOMEM.
- Patch 4 is intentionally layered on top of patches 1-3 so we can
  weigh the pros and cons of the three options for the legacy type1
  driver:
  - v1 patch 2 (booleans, no locked_vm reconciliation): smallest change,
    keeps locked_vm faithful to still-pinned pages if a mixed PFNMAP +
    DevDax mapping leaks pins, but introduces a new RLIMIT_MEMLOCK leak
    regression relative to baseline.
  - v2 patch 2 (booleans + locked_vm reconciliation): still minimal and
    avoids any RLIMIT_MEMLOCK leak regression, but mixed mappings still
    fall back to put_pfn() and leak DevDax pins while uncharging
    locked_vm (leaving locked_vm out of sync with the actual pin count).
  - Patch 4 (interval tree of PFNMAP IOVA page ranges): properly fixes
    the mixed-mapping pin leak and drops put_pfn(), keeping both pins
    and locked_vm accurate, at the cost of a larger change to type1 --
    adding another RB tree to struct vfio_dma and a GFP_KERNEL_ACCOUNT
    allocation on the PFNMAP map path (though adjacent runs coalesce
    and pure GUP mappings leave the tree empty).
  Alex, please let me know which direction you prefer -- if patch 4 is
  the way to go, I can fold it into patch 2 in v3.
- Patch 5 is included mainly as a proof-of-concept / reproducer for
  both the locked_vm and mixed-mapping fixes since it relies on
  host-specific DevDax and /dev/mem setup; happy to drop it or refine
  it if you'd like to take it.

Testing
-------

Tested on x86_64 with Intel IOMMU (both vfio_type1_iommu and
vfio_type1v2_iommu), using a 2MiB-aligned DevDax device and a reserved
/dev/mem region (memmap=4M$0x340000000).

Columns:
  VmLck (kB)          Per-process /proc/self/status VmLck
                      (before->mapped->after).  Identical for Patches
                      1-3 and Patches 1-4; returning to 0 confirms the
                      v1 Patch 2 mixed-mapping locked_vm leak is fixed.
  foll_pin (acq/rel)  /proc/vmstat nr_foll_pin_{acquired,released}
                      deltas in 4KiB pages per map/unmap cycle (3 iters
                      per test; Patches 1-3 stop at iter 0 on failure).

                                         foll_pin (acq/rel)
Test case                    VmLck (kB)  Patches 1-3      Patches 1-4
---------------------------  ----------  ---------------  --------------
devdax                       0->2048->0  +512/+512 OK     +512/+512 OK
devdax_then_devmem           0->2048->0  +512/+0 LEAK     +512/+512 OK
devmem_then_devdax           0->2048->0  +512/+0 LEAK     +512/+512 OK
devdax_devmem_anon           0->2052->0  +513/+1 LEAK     +513/+513 OK
devdax_devmem_devdax         0->6140->0  +1535/+511 LEAK  +1535/+1535 OK
devmem_coalesce_then_devdax  0->2048->0  +512/+0 LEAK     +512/+512 OK

Totals (type1 & type1v2): Patches 1-3: 2/12 PASS; Patches 1-4: 12/12 PASS.

Additional checks on Patches 1-4:
- devmem_devdax_devmem (type1 & type1v2, 3 iters): VmLck 0->2048->0,
  foll_pin +512/+512 OK (14/14 PASS for the full
  vfio_dma_mapping_devdax_test suite).  Temporary kernel logging also
  confirmed devmem_coalesce_then_devdax coalesces into 1 interval-tree
  node [0, 1] while devmem_devdax_devmem tracks 2 separate nodes
  [0, 0] and [513, 513].
- vfio_dma_mapping_mmio_test (type1 & type1v2): 6/6 PASS (full,
  partial, and misaligned PCI BAR MMIO mappings).
- Pure 1GiB DevDax (1GiB-aligned, verifying Intel IOMMU 1GiB PUD) and
  pure /dev/mem reserved page (memmap=4M$0x340000000): VmLck
  0->1048576->0 (+262144/+262144) and 0->0->0 (+0/+0), respectively.

Changes since v1
----------------
v1: https://lore.kernel.org/kvm/20261119185659.889654-1-aaronlewis@google.com/

- Patch 1: Added Reviewed-by from Vipin Sharma.
- Patch 2:
  - Reconcile dma->locked_vm directly on unmap/remove/replay unwind to
    fix the mixed-mapping locked_vm leak reported on v1, and drop the
    now-unused do_accounting/unlocked plumbing (and vfio_regions.iova).
  - Explicitly call out the user-visible RLIMIT_MEMLOCK change in the
    commit message (per Vipin/Alex).
  - Kept Fixes: 3565fce3a659 ("mm, x86: get_user_pages() for dax
    mappings"), matching KVM's a78986aae9b2, as that enabled GUP on
    PG_reserved DevDax pages.
  - Held off on splitting out the field/helper renames and flag
    clearing: renaming has_rsvd -> has_pfnmap ahead of the semantic
    change would be misleading, and those flags go away if patch 4 is
    folded into patch 2.
- Patch 3: Update vfio_dma_ext_locked() to check !vpfn->pfnmap.
- Patch 4: New. Track PFNMAP IOVA page ranges in an interval tree to
  close mixed-mapping pin leaks and drop put_pfn().
- Patch 5: New. Add vfio_dma_mapping_devdax_test selftest.

Aaron Lewis (5):
  vfio/type1: Skip reserved PFNs in vpfn_pages()
  vfio/type1: Track GUP vs PFNMAP in DMA map/unmap
  vfio/type1: Track GUP vs PFNMAP in external page pinning
  vfio/type1: Track PFNMAP ranges to fix mixed-mapping pin leaks
  vfio: selftests: Add vfio_dma_mapping_devdax_test

 drivers/vfio/vfio_iommu_type1.c               | 312 ++++++-----
 tools/testing/selftests/vfio/Makefile         |   1 +
 .../vfio/vfio_dma_mapping_devdax_test.c       | 493 ++++++++++++++++++
 3 files changed, 669 insertions(+), 137 deletions(-)
 create mode 100644 tools/testing/selftests/vfio/vfio_dma_mapping_devdax_test.c


base-commit: 1b9f56d5675fb1118f75bdb6d0f58d2d3aefe5c0
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

