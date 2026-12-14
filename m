Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269837;
	b=2zLogB0k9kOvNyxZdAnBvnkjigqjr1sdUbqRcIe8+UiXOSNdfszNJFj1eV67I1/x3vk1
	 0DT2TBoRYwxblXjgyoHE1y76/Kg/ymS6YdwZFsCgLoJ++m4+bdPh25Rt7p1eRiFh7Km96
	 JYMcnbINv2oYijqLZP4dYO6XmLok52wZ9GAJFFqx48FQXF9xLQ+0VnGc/vzjwuM/vW34e
	 KpnPaLkT+IDZIgzHwnCYPEMWbsg5lpdXOeNaD9T+cegaHe2e4LLwG3YsvPTrNd9gzCk64
	 dvYwXx/AOw1RyykMTFiQiiP8mw5wq0uYGkBWst7lEQUfRFvi8aNkN+ZgHQuz2B96i3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269837;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=RzOqVX6huhwo+1daauOHMdIKDUNULziCfqqA6mj6Kx8=;
	b=KpfzXo+Z/9Ijr0E4VBdSGWkVqLQBW3bOgR0iXu9s0xZWVa6bRTJj4Q8uTFUp2jlb3dpF
	 HSigY2YkCxHDM0okvTH5Q7ewFcJrbhaWc2qU2NhyksulVho8PWYwDNgYEK//z34U2iF+a
	 FRR46khoFnBf0kzRgHFqS8/0J5PnWkUv8n1vRErAO0/5Fs1RoTHOepSU1zjY9MLWvgbGb
	 PHc2cxB/92PhGtHhToujJd2vrEsE4UgFMiPr2FKIVp5cbDYgO+Nqr3HQl7YfWKWdHasBZ
	 vf6YP4wD78BVNufMq721otZgSyHFAAaHIuSQcY0WejkIyiX3tEM8RRGHgNF1czgNaYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=shazbot.org;
	spf=pass smtp.mailfrom=shazbot.org;
	dkim=pass header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=MzmqGWkq;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=yCf9rjDw;
	arc=none smtp.remote-ip=202.12.124.157
Received: from fhigh-b6-smtp.messagingengine.com (fhigh-b6-smtp.messagingengine.com [202.12.124.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FDBC606A327
	for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 17:37:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FDBC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=shazbot.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=shazbot.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=MzmqGWkq;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=yCf9rjDw
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 991AE7A0601
	for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 12:37:15 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-06.internal (MEProxy); Mon, 14 Dec 2026 12:37:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=shazbot.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797269835;
	 x=1797356235; bh=RzOqVX6huhwo+1daauOHMdIKDUNULziCfqqA6mj6Kx8=; b=
	MzmqGWkqCtiV117UmvsJ9piGIWolgyqLiG/OxwS3ZYrn8twkdc0UFR9zXMUcJMHE
	+ULAkv2wwjnzRegPZ/A1TbpFVzdjbg/ToMlPNFxtsC9LJ9uX0iIDoNq+zBUraODf
	7aAVCq+E0FcrjQm/WsiPHwsMyPk4CCqQAYCAeASlboKLJmRGeXjAbMgrGHvCOFNp
	nhATnBEIvDD6OKMUxaO36a0vTZFAT9cs2yLewVrpPST6S/JES7iJ063UMdx7vI8O
	Iny+51x1t2Ht2ylNhsOuOCbCmVXPO/jS/nxNYlRdCDOkrVn2T2lFFT3ZypwWrt1F
	ZlqdthFlqTALP55ovJ9jew==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797269835; x=
	1797356235; bh=RzOqVX6huhwo+1daauOHMdIKDUNULziCfqqA6mj6Kx8=; b=y
	Cf9rjDwxBZAxvqvZSktJ+40q03yPBcJXSTaiI3HIFMubIMoTd3GeQCmiat+Vz8v6
	cyq0cA2YJOyMfMLCYdTH+sM2HbKAEX76vnUmvSaVh+POBIUzFGU4M6/KgLUA7Vsz
	bTHTi6qeLFqtKkRxYKmqCI5gBPPKNycWWJrvqtarsw8bXNll5Dnl5/gTP1TRt5oz
	mgZTjb3E7RelT0mTy0ydCy9vQq/yXpF2VTM/imbqZm74YtELo2e2PxW476m7gEy/
	Mz7TREKFa/op3DF9SGHdrfZPiFtJ9vF8zqSWOW8E2h3xLFiYt8ZC7JcFK7e7roOY
	Xt6fTLDsHWXeCGYbrAWow==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=shazbot.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797269835; d=shazbot.org;
	mf=PGFsZXhAc2hhemJvdC5vcmc+; rt=PGt2bUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:AvfJmzPFROJ3oFREo8jx51mVCuEO6D4fci8tO75+nZmOhfU
	UjUn3BVK/WHt9KbO/EiBcODJQgYj/shdPUD4qB8OcdmeuKjHAhkKqakR/wJ2fezw
	DsBjq8RC393b5LryE48qJg4iPMQnjjTv9EAdNWP5mTYXyTR55cDTo7g5eGnLABKz
	2la9K/Bbh0T7mYZTdxfUIDgvx5Z+EUz/w7YIeyzHmdHBB0fuCXlAEZaVcm8Hm6dG
	3/q2UD7sgCUtWCD/m6Mu0q3pN5eHHnSQD2Mk14dTaCXqrYuD77l1f4IsabaaWurI
	pN+0zclxrOfqgpFbH1oT4SwcQTmqQMxSkFfpkNQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:a4bKQcaz/x4OPYHA4WN2lmb8SfY3p54VgHffNi90hIA=:nZ4aYbM5DpeQLZmGMFvaEMr34vey2Kp1LW7P5KIyAkk=;
X-ME-Sender: <xms:SikgayEfv6qCnawXvAmF9FJqNn0ZHtmWsto2N1l9kBMG8dHgF0CtHA>
    <xme:Sikgax0lSpn4iHVQq_J-Im_exFKsuvAdcQApdVNKTyT3auvGGsndDUBv7eZ9MCyth
    XE0tVISzu6eqFfwjFGPlVpkx4DWsYYahUeFXXirrIaBnwksN6Q-p9U>
X-ME-Received: <xmr:Sikgay_3obTk1R605Y8AhENC-2KjOKJ6saL9gvdh4XGdBPTWG_-vul34PFzxkw>
X-ME-Proxy-Cause: dmFkZTEcP+ZTZC796AMM2TOw6OQMUfxICFD2Gg2qhYrWrIEeDLCwuOSWQaUfeh5LMT4GWF
    5IYx0ypft6t6CPojaY2JjCny3dbpRLoZ25xHA1RtH1KDQPYTu34hIaHzrJsT0JAXAnJsMW
    j15cl6bPuHE/oAb68AKbNgYUGuHTfq0kOgBD5uRMwf72QrTvqLVa67Ldut4i6XeJRO7Yqu
    0VaeM+0gMm72SlI+/sKTpn+g5ko63apbPpphYDaEECz2Opu+QXR+bnEtAPq6voQ0yWQ/Ym
    mkMBow84fiz2+hhqjCKSkTXlInDnrQMOh4x4Hx4T5HnmaNb01RDQ0LE8cmlF610yJRa5Ht
    orIhSqSHFd45xAr1wBEcMTz+EFvzc27von5en+lreo8IfWNvL8jbw1rnmZny9kxLzBicGy
    1UDyFgQE7ezvajPq7TinwcRvF3zfn7qXqecUuC/VplQBXrqYhId3tRGlmksCA/yWAN28N1
    C/mNYFrhN9CIRG8SS67bqFgL/beYeYjlKZTYSKLBZIjLOmrFUdsdgzatv3MtkR6ydOaRiP
    zJGDVi17zeRcUVZbyVqiV9mU59d9xagGJ9gI5HZu3XSNwV/MsRMS9XXLbmVELULpynWWJo
    srR5MwyRpFd6HSr+si4ryzu9+2W2+k55gFm4OOE1s0qbahXx077tedFLk4qw
X-ME-Proxy: <xmx:Sikga8HExN9zrMRhYFK2bNOQqvjuhH7D04dKEHiKMSbX1xbbBvPC2w>
    <xmx:SikgawhqeJ9o6Ucrki3oX-JO3oQGWiNBq6l7SGFEd68fxzgXF8W4-g>
    <xmx:Sikga5_TIAHpc_4NRGiw38sU3afixt39PIPbaUBRRkXFPJJsq5bQhQ>
    <xmx:Sikga4b6W9Db0OjsA4BkdxYjE1dVrN1Y_IuG4Dky0_v4-rSFfqrotw>
    <xmx:SykgazMCfi7b9xxjyLpw29WQQB6gV625zpCoHz747mf8V4tYzdQDmOjI>
Feedback-ID: i03f14258:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 12:37:13 -0500 (EST)
Date: Mon, 14 Dec 2026 10:37:11 -0700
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
Message-ID: <20261214103711.64a2227b@shazbot.org>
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

Seems we're all happy with the actual fix, while the selftest still has
some refinement.  Given we're at the end of the dev cycle, I'm inclined
to split the fix here and apply it for v7.5.

Any objection?

Can I trust we won't abandon the selftest if the fix gets merged?
Thanks,

Alex
