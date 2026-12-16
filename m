Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455130;
	b=EIZiJsAyroQuJtRKcLnHrBY36fElHmCIqpGGrcl4VQiAoTE+IuuBENG/cyNQZmPd5UI1
	 X+9rcoSsj5EUx2A3Kl+kyGIJjLMj2vAXFnJ+DXFAAysJzZLh73f1w5VYknDk21lPGUsrX
	 2heyr5/a78hITns6yGW1gKc4LPxKOsQhSjVOw0LNCxLLAVpMdaLDFILdaRZfn99jHF2K0
	 83AMAaHHX5gKlX4SiFqF/1WIVCamiDiYKdGk/tIiG4DQ+ASXYDjemrPFz8wY6PZmCpMw2
	 j1DiiuZbhAt3FHPijEMyVJlL4mFeRlcRyOykFqsPq61R157NsVjxuq4czotinTp/rXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455130;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Wkikx607+NsVJyjawTaHj0lZIe84am5+soosVxaC+24=;
	b=dNx25bFf7uzpHp7bqyd/rs4sHEFMF1DCI+mdpN11ripBACrGiYJinh9Dx/tQHOTKLsNy
	 7CkjN5DiJnYaT2mEJwr+kQP076KiTUGrLfsONPVt6fkyiTtdw1TjHayh7YBqJMX9dOIJO
	 3jwqiA5v8DUuMd+6kSofEsgQ/RPrMT+IaMI3ILIVB9sie1UVi8IsteHxbUTRQ8QIjZXYf
	 oJ+XYWO6fUpIHaN1XO6bTDevNq0IoHevOECPA57PbBwDs95rXbVXexMGckUEHv51Nf/l8
	 VaTK7/atQVn3y8B99yR3SGgrKZPWDziUbH1xPzZMvkMLGKpr7zTPsYTJDI48E4+yu0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=shazbot.org;
	spf=pass smtp.mailfrom=shazbot.org;
	dkim=pass header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=QWGAvDUj;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=pbMn6M1c;
	arc=none smtp.remote-ip=202.12.124.150
Received: from fout-b7-smtp.messagingengine.com (fout-b7-smtp.messagingengine.com [202.12.124.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7A41606D9D5
	for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 21:05:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7A41606D9D5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=shazbot.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=shazbot.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=QWGAvDUj;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=pbMn6M1c
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.stl.internal (Postfix) with ESMTP id 3BD881D0013D
	for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 16:05:28 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Wed, 16 Dec 2026 16:05:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=shazbot.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797455127;
	 x=1797541527; bh=Wkikx607+NsVJyjawTaHj0lZIe84am5+soosVxaC+24=; b=
	QWGAvDUj57bLnyv80t0Dl6AYeJHtslEudqy/8KwyqU/+2snVoWhSJiFc63vippLC
	bmgpZP+xU6j0ydQ7xr4cErI9X/A0uUDYiglW8qxh9tsnRju9Gruf7Fv6lCYIstnb
	c8v4+pzy1LV83ZY40tuSIEmWerR6h4HRveS8TnZmGrbCXwg6qhySwchRi4Uindau
	C8k84z7cU8ZAoDXbT2Gv//shRjTcSNsv/zE3pe83BRCvbfv69RQWaFJh/l5HZvUh
	5zPIfpYJRvDdB3Ah8CICKWid4u4zCRHv0MIdxqWvCtKnSqMrSFXG44Zmln2oi/44
	eGsoPOuI2LFFr0MD4Bw/Ag==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797455127; x=
	1797541527; bh=Wkikx607+NsVJyjawTaHj0lZIe84am5+soosVxaC+24=; b=p
	bMn6M1cAOqpxhm2kDdDoWqbNOeMAMHTECKPkFveyJE6bYbDr8kbTKzwF479Uugkc
	s1QKZEpW5SYOtKbc+fqZsHyJlEGfuUDRjUEvmV2NQR2JCJmw331a204do5EVPOeD
	y3eUVrfFm6fj4RWrQCU8WbTpUcxWJjt0Qbkfgd8f8Zj83v7oRrYzSNfnkQ59lozE
	tkhg5TcE/7FvhSNPonXqDrrnAwcwxbnlLOhIT6ml/l9dsHmrqdtdIVBAIxxX0xS5
	6FbiTnGP0bFb6pNk8HHgMMgElqEcUFYpNkrmP/cLBKdjkTG0v8iDdzPvGEHY467O
	PxpmG3FgUx299bfO72hlQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=shazbot.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797455127; d=shazbot.org;
	mf=PGFsZXhAc2hhemJvdC5vcmc+; rt=PGt2bUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:fjy8Kz/Wvze6F8TwybR90OMeyYhxmORCWaNqMdyoLJzad4F
	sH4WiSktYar/ViqQUMe1Al8eOu+u1+KTDl4VdTRI2E1JDmNIoBfRk1uomBZpRO3b
	dpTUGpD5flW2RcTlBgyEyPq7aPoZA3ULr/JDRr0UjZgGSTS4BMQe6Bl50kiwmZhM
	KjW2Z+y0xByaKC6bsL8Qoy4MBQGSXw/nI8NbyFckA24/3ReEFR/A+IVyCGRwVRxn
	cTPNOIf7jltfexhE573F6uwQKLwNELEXDp8gYVgnL6WZEEFMXIBCeP61ysluR2/I
	zotRmScPjs+K5j2lsmHxD9cKYvXBGqvvsvIPh4Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:9bmMUDMk/1V+CBx62EzuK74dYo8BvfhuCjwozdC8XwY=:wA5TiWPj4TqyYOJELrRfpG3ezaP4i+uNEGBXY+MA3RE=;
X-ME-Sender: <xms:F_0ia65cz2iziUPJBL0rQwGREFtqnO22bbpM8KDA-wF5kH_zPJcZAw>
    <xme:F_0iayYIfSEM33Duu_w5vyuifdTKwuhxrqBhN6QSnaanlTbASkyfpO4XU5dX9doqG
    rT6V7slhvZINU8jxuLb7eda0-pipQpfiMdDlgi560K47-69QEJQSvY>
X-ME-Received: <xmr:F_0iawS4koT476hWBhl4FWpAoZKLIk5srcXuq1xRg6KuNXaDj4l8Y_6ZaKp9Ng>
X-ME-Proxy-Cause: dmFkZTEu/wmQrCRQnNSBqYFAr26mYFqtKUKkmrmTod+fRyEPYUFPD54NxW1hx23hZoNrz3
    FvdOxn6WQoz/f3vD7vbr9VkqI78h6FFyobQXWBK559vLZlPdONUlanWkKg09jd/mAi3Q06
    Qv26kigBntw/Xw1VZR+8KSHVDRyu/HWmycC12k2giGsDEbn0TKUUdt3/+F+iMXDXcJosNZ
    gHCYtIORHlvYNuffKC7HDx1oiWaKsvtgGGaUyKSOfp0+bBfjq8yrXj93l5a2oxhdmKD/Oy
    cjuBSMpNHhf80t49vSRBC8339T5sjaVkQmSkQvgvcqcrRQmjANV+YeFy7ThbxOGJAQRLnh
    Hc/Sj/04J0CpBLuq9C16WYFvg0jh/Qwe0Henqoj0pe9n4sYqt/qUx8824KjSaweECSlVTS
    ilXTAzAhDbOhY6fmJY0vxn5P/qqG+RKjvCIY6ok/B5oF2p/J2dYGiQe8v+2S7pXhhuKfQh
    whqMa3aiaw13dNK/5qolPW4dqYn3gk3s8RCtZSLxgtDlTOVQU7Hea7ypw6VRaUPRCMd9vJ
    idd/qpe9Z57w4pe4IxXhthreVhXH1aMCGNZvyGGlAgxEqDebdsnXrNtWOa62AdWrwHCCk/
    riqL82nnCC61p6dNkXl6HC1VQzhz65k0nezEYY+DFbvNJ3ebdufzYp3Sl0qA
X-ME-Proxy: <xmx:F_0ia3I94jB9JmegDaLjl91YZCb66VCrmtB3HbeOaOCDG8oWr6Q6tA>
    <xmx:F_0ia2XTn2QnOdcYOIdtOLHLfuCuXym81B-AnlhF27tYiecfGKRI3g>
    <xmx:F_0iazg-TiNzVloYHyTdEVd0ao3hQ49Nh3JUYCXNEPadYkbFpHnseQ>
    <xmx:F_0ia6vTgx5dCsm7XK9kmUD5BbqpXYG61dQ9h11EUDpioHR-T_6yhQ>
    <xmx:F_0ia_C_Yi-pd4OqV4-7jqOQpu4CabDzH_tTvXKfLQocSaAvIlTz9ekU>
Feedback-ID: i03f14258:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 16 Dec 2026 16:05:25 -0500 (EST)
Date: Wed, 16 Dec 2026 14:04:31 -0700
From: Alex Williamson <alex@shazbot.org>
To: Mina Almasry <almasrymina@google.com>
Cc: Peter Xu <peterx@redhat.com>, Andrew Morton <akpm@linux-foundation.org>,
 kvm@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-kselftest@vger.kernel.org, David Matlack <dmatlack@google.com>, Shuah
 Khan <shuah@kernel.org>, James Houghton <jthoughton@google.com>, Jason
 Gunthorpe <jgg@ziepe.ca>, Raghavendra Rao Ananta <rananta@google.com>,
 Simon Song <xinmengs@nvidia.com>, stable@vger.kernel.org, Ankit Agrawal
 <ankita@nvidia.com>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 alex@shazbot.org
Subject: Re: [PATCH v4 1/3] vfio/pci: pass FAULT_FLAG_WRITE to
 vmf_insert_pfn_pmd/pud()
Message-ID: <20261216140431.3ecf9385@shazbot.org>
In-Reply-To: <20261211190049.1029532-2-almasrymina@google.com>
References: <20261211190049.1029532-1-almasrymina@google.com>
	<20261211190049.1029532-2-almasrymina@google.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 11 Dec 2026 19:00:47 +0000
Mina Almasry <almasrymina@google.com> wrote:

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

Applied only the fix here to vfio next branch for v7.5.  We should
continue pursuing the selftests.  Thanks,

Alex
