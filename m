Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797037343;
	b=0/I9GQgIAaYC2ztmLTxo48Xy5T4YqUNnKsyaGvyNZTNNGFarHLAx9mhVC/bjA4WEyKfw
	 50sHqbFMj6+HYlmqzh7t/yb0+RDujkUwFzzylPeiAmix0z2+TxKq0PMQkuEuNS5OH9eoE
	 +aTp3z39Uvete2LyKKGqxzlX7zTo7ObJBopGxT5XBeylVzdCIG0yjx3TznJTRqGkNxtTg
	 UIyM/n/NytBmOpSA1plYE+/7qZXUqbuC4zGIA5KjdSpPhzVpUMmb1djsQLrduA/iRRbFD
	 PdvnApDDxEhi5TktKJXqUqHVMq+HLBngEH5ZnDs8h8fMPQC0uR25Pdp8inFo1oAL0Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037343;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=GyfV+CBR69XczLay++putKZTlshwSkFwjGqRVXwJxkQ=;
	b=2WA28HZ7ofPdK9PvXnDfuejsIRzGYdwlIyByiA2tOKKnE9nT3poLUF+u3o40V0BZB437
	 rgVxcueK72TZtMRai+FcoSlRlZrgQSMEYYZZFSf0EsXyFmuomU5FJPsV7LyqhhMbtGYNJ
	 IaPqwrkrImAg67z0omqyrqrEyZU5KYGdjVVauh54eZ/cXxMlCk50zcQLsuFHbx44+ItXP
	 fa3vHBxXylYI1FTLNagPQJXppiq39iNBQQoSHa8uCoctML8x/3E6uVx0yEpn3s6K4oR0T
	 MnN1jVQdv2snDYrT2Puz7N6SHgGH9Ug/K5bSE4breVGHJC0d4FUxvie7EgcrlipIklQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=T8HwF0qV;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 695A4606A31A
	for <kvm@vger.kernel.org>; Sat, 12 Dec 2026 01:02:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 695A4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=T8HwF0qV
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f0e8bbc7a4so22835ad.1
        for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 17:02:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797037343; x=1797642143; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GyfV+CBR69XczLay++putKZTlshwSkFwjGqRVXwJxkQ=;
        b=T8HwF0qV6SAWQNVW/dEENqf2PH4qKLobVGwHmAJkZJTeC7pekorhgSpig5dZDPegwo
         T9PoOyUeCeFFStiVQ8oFzvYaSvlFEMCxlavU8JIItOSqHwAhy/g9a0ULKk073zeN37B5
         YHterQnRoXDCPjZq/dU+HYMu4UWDa+yEYacfabTdxmQr6Jnmwnf7vG6HNnTtDuzs0jmA
         kiy4vYRL2fL/kXWq1Jwvnlr5n4F65UvRFhfNuZyJqAFkhjTTNaKbOKxcRXEZ9LP/FT+e
         lDmNriQh7r3jI8lKHJI9482ceVehdya6ff+RAs20hctky9OQVkmRuD7TpqoTAtFv5rAL
         N3DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797037343; x=1797642143;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GyfV+CBR69XczLay++putKZTlshwSkFwjGqRVXwJxkQ=;
        b=qvCn122Eqp5rsXh2X1inZaLjq912vDEcgFnRojdi7ov81p/2G6zkl2rY4DTE1egMXv
         P9FbRVCTOYbgmNUHyPuBq1srBiDDpwqpfFE7pEvNXnwgeHhK+2Yo9OxNOgFDkUz2jv21
         u46F6xcg77VDnmIkF8EkWW7ymQERcWcEWO4CSjTh+2DPJPA8qj762CgFn7zVTVrxXZYY
         yGyrdItQZjRmYnu41WCBkUQOmq75w1sntHYl7T0lOljyE66LTDROaFKumLIMB7EUqkkQ
         XC0QP59WRIgULhc7h+RR3OAvs89mALtNAomvHWqfoXNVEXAXAg4FK+ZpN7fdAIV3Sy6j
         GRhA==
X-Forwarded-Encrypted: i=1; AL+hErF0PEU9lN3lNOHL41b7FZN6U9L7dRXg2Wlo5C8xLhbPcRy7HrRDCsYPEMzmrAQm7ZXlSuc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwBWuFp/b9hzpWIdCTDS8pkrvJ4RBiA+vKKzIZJ1w3l9floR9I
	FCAtXAL2VQd2XFGQp1t8oZghv2TMUDp7wKnjRNgfHr6Zwp1O7ohc3jxWA7695kJj9w==
X-Gm-Gg: AZFdTZci3jmip0mGLneuy2xNIRC/JcJVHjiXpB7w5VYImzV0T81gI08tPSP+BGhuwvy
	81RHwn20VIRd79LgwykYrNEiRxKqTl2oKchC1SmdxstiR+LZ3Ydn6bSknL6WXzhOTBXotxFxlWQ
	RzPVqTuHmF0AX3fVIftpmwAr42FZ/iqMfBakUtOllKeJBD9i4hfoClYjNyHJoGfLfnYPiWsZTgB
	v283JlQOVrY/6cOm9Iog0GCmA6oePTYFQ/HUAcyjWeLbAylETN+LpftZ/1WvpN8BgY5wLZZiRVn
	wFwbx263smkAavkWlksDJJ6adO7J8NUyPzeNSxhgqozx7bnrMpix3moxNGx34BSvrifBqUnyFz8
	QPGA21mrj4EOFnDo1jqjxikbl4ASjPC03L/Pt1dhWGoelq/Q/82OgviH/+0sUhPkuMvyx688Jbs
	lJQWy0CjfdoH91bQ2TIF4PCBD5/WqZJhoXFBvZssHHoTlTmj20TWy7zgeHaFgJqsU4gxcUF7uBh
	VpS49L56H7G/rfOSSTJlqCNYaO7lS+F7BN/AdCJrBWjzvmHyIf5pg3QeNHMb3GLufeS70vFmQb2
	ldqainlbt6WavjG9u5tBAnTaFO6vCOGfaHw8stQbX2TCszszouPWcUe8ktRE16WffpZQ2ZbMXJr
	wK3GXoXGYog==
X-Received: by 2002:a17:902:db03:b0:2f0:18e:8fe4 with SMTP id d9443c01a7336-2f49b316ba1mr1078675ad.15.1797037342005;
        Fri, 11 Dec 2026 17:02:22 -0800 (PST)
Received: from google.com (60.89.247.35.bc.googleusercontent.com. [35.247.89.60])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf05b3edsm5840366a91.7.2026.12.11.17.02.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 17:02:21 -0800 (PST)
Date: Fri, 11 Dec 2026 17:02:17 -0800
From: Vipin Sharma <vipinsh@google.com>
To: Mina Almasry <almasrymina@google.com>
Cc: Alex Williamson <alex@shazbot.org>, Peter Xu <peterx@redhat.com>, 
	Andrew Morton <akpm@linux-foundation.org>, kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, David Matlack <dmatlack@google.com>, 
	Shuah Khan <shuah@kernel.org>, James Houghton <jthoughton@google.com>, 
	Jason Gunthorpe <jgg@ziepe.ca>, Raghavendra Rao Ananta <rananta@google.com>, 
	Simon Song <xinmengs@nvidia.com>, stable@vger.kernel.org, Ankit Agrawal <ankita@nvidia.com>, 
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Subject: Re: [PATCH v4 1/3] vfio/pci: pass FAULT_FLAG_WRITE to
 vmf_insert_pfn_pmd/pud()
Message-ID: <20261212010050.GC1084876.vipinsh@google.com>
References: <20261211190049.1029532-1-almasrymina@google.com>
 <20261211190049.1029532-2-almasrymina@google.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211190049.1029532-2-almasrymina@google.com>

On Fri, Dec 11, 2026 at 07:00:47PM +0000, Mina Almasry wrote:
> vfio_pci_vmf_insert_pfn() is the only caller of vmf_insert_pfn_pmd() and
> vmf_insert_pfn_pud() in the kernel that hardcodes write=false instead of
> passing vmf->flags & FAULT_FLAG_WRITE (unlike drm, panthor, and mshv).
> 
> On x86_64, normal MAP_SHARED | PROT_WRITE VFIO BAR mappings usually mask
> this bug because vma->vm_page_prot already has _PAGE_RW set. However,
> when vma->vm_page_prot starts read-only, insert_pmd() and insert_pud()
> with write=false install a read-only huge entry without calling
> pmd_mkdirty()/maybe_pmd_mkwrite() (and similarly for PUD). Subsequent
> write-protection faults enter wp_huge_pmd() or wp_huge_pud(), which call
> vma->vm_ops->huge_fault() to upgrade the entry in place. Because
> vfio_pci_vmf_insert_pfn() passes write=false, insert_pmd() and
> insert_pud() see !pmd_none(*pmd) with !write, do nothing, and return
> VM_FAULT_NOPAGE, causing an unrecoverable infinite write page-fault loop
> and host CPU soft lockup on the next userspace or KVM guest MMIO store.
> 
> In practice, this livelock is triggered with userspace soft-dirty
> tracking (CONFIG_MEM_SOFT_DIRTY) when a process such as CRIU (during
> pre-dump/checkpoint), a VMM live-migration loop, a memory profiler, or
> an unprivileged process holding a VFIO device fd writes "4"
> (CLEAR_REFS_SOFT_DIRTY) to /proc/<pid>/clear_refs. That clears
> VM_SOFTDIRTY on all VMAs (including VM_PFNMAP) and calls
> vma_set_page_prot(), stripping _PAGE_RW from vma->vm_page_prot for
> subsequent huge faults. On architectures with software dirty tracking
> such as arm64 without hardware DBM, passing write=true also avoids an
> extra minor fault on initial write insertion (since pmd_mkdirty() clears
> PTE_RDONLY immediately rather than waiting for a second fault through
> huge_pmd_set_accessed()).
> 
> This bug was found by code inspection while auditing huge_fault handlers
> and reproduced with a VFIO PCI selftest on a QEMU pci-testdev 2 MiB and
> 1 GiB BAR mapping after writing "4" to /proc/self/clear_refs.
> 
> Pass vmf->flags & FAULT_FLAG_WRITE to vmf_insert_pfn_pmd() and
> vmf_insert_pfn_pud() so write faults properly mark huge PFNMAP entries
> dirty and writable.
> 
> Fixes: f9e54c3a2f5b ("vfio/pci: implement huge_fault support")
> Cc: stable@vger.kernel.org
> Cc: Ankit Agrawal <ankita@nvidia.com>
> Cc: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
> Cc: David Matlack <dmatlack@google.com>
> Reviewed-by: James Houghton <jthoughton@google.com>
> Signed-off-by: Mina Almasry <almasrymina@google.com>

Reviewed-by: Vipin Sharma <vipinsh@google.com>
Tested-by: Vipin Sharma <vipinsh@google.com>

> ---
> v3 -> v4:
> - Rebased onto vfio/next (no code changes).
> - Clarified commit message impact for arm64 without hardware DBM (avoids
>   an extra minor fault rather than livelocking).
> - Collected Reviewed-by from James Houghton.
> 
> ---
>  drivers/vfio/pci/vfio_pci_core.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/vfio/pci/vfio_pci_core.c b/drivers/vfio/pci/vfio_pci_core.c
> index 511dcb49d2f6..98b9d1f84536 100644
> --- a/drivers/vfio/pci/vfio_pci_core.c
> +++ b/drivers/vfio/pci/vfio_pci_core.c
> @@ -1747,6 +1747,8 @@ vm_fault_t vfio_pci_vmf_insert_pfn(struct vfio_pci_core_device *vdev,
>  				   unsigned long pfn,
>  				   unsigned int order)
>  {
> +	bool write = vmf->flags & FAULT_FLAG_WRITE;
> +
>  	lockdep_assert_held_read(&vdev->memory_lock);
>  
>  	if (vdev->pm_runtime_engaged || !__vfio_pci_memory_enabled(vdev))
> @@ -1756,10 +1758,10 @@ vm_fault_t vfio_pci_vmf_insert_pfn(struct vfio_pci_core_device *vdev,
>  		return vmf_insert_pfn(vmf->vma, vmf->address, pfn);
>  
>  	if (IS_ENABLED(CONFIG_ARCH_SUPPORTS_PMD_PFNMAP) && order == PMD_ORDER)
> -		return vmf_insert_pfn_pmd(vmf, pfn, false);
> +		return vmf_insert_pfn_pmd(vmf, pfn, write);
>  
>  	if (IS_ENABLED(CONFIG_ARCH_SUPPORTS_PUD_PFNMAP) && order == PUD_ORDER)
> -		return vmf_insert_pfn_pud(vmf, pfn, false);
> +		return vmf_insert_pfn_pud(vmf, pfn, write);
>  
>  	return VM_FAULT_FALLBACK;
>  }
> -- 
> 2.56.1.987.g2ec0ab4260-goog
> 
