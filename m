Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797882193;
	b=zfnG5BPMiOiN+9CMh2O5pHOQMsWKbdxfmBfqHok4nqonevb0hpMD538kRNtZd0/Zy8Q4
	 a5LVgCSfVvPj2/js/QEEzLzK+I0WSeaYkj8qwy1LP+C3NwZZ0UO6mv9B3O/PhyDuiqYGc
	 do4l5BsKOVwtJ4AlEqyokNtx5Q+HdR6zQ0Ol/8vKJhTW29/ckIB0OHmK0UqxeUU1D9lyY
	 1linQCgt658BdrI+l8TyItVac8JFIpI/pVvKs9ucEinlDXhIG2JMbqX228LI8I94KTEbm
	 doTD4AbUDFkIa8HMuVjCo1hdazYqZYZLl7HFwnm4RXi4RtYpmgsXifrE5Ux2ZiXBXhQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882193;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zdt4JXPngzeso6lh0rrtKVzH/LXca9i4+TWLm6KvHiA=;
	b=uJ0uH0wsPNrk0xrcD/bD5NbWophEDz+8k73EDRvVsJGQFjqztz/k7AkmcNEqFVoqvDCP
	 SRvSKREx5CZ1Pn0+WQIS2CH/cXXBqI+suEY96iaVh8rriszetDAEFD3mybF9INfumrQ48
	 UVfncEjp7KfuVJtSFq9utEQbvNT4yEMzsdZmaqM0DY6ibNNEu+w+IGBtIjW4kd5XPSMnm
	 0yw7L/bmDSQa6At2ZzuhmK2ZdNUE7FO0rEhhRJK/RyruNkUjjT8cPMYFcL7V1fR4tPs9t
	 LtJ1T/rzE5Q1UQpF9x8r4+lSHPWhh+V4b7Y6VIrXizsy9pG+li0JD48RdrmW7pORLkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QCrGIzwe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D3D2606A330
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 19:43:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D3D2606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QCrGIzwe
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6ba4ce91e21so1719a12.1
        for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 11:43:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797882191; cv=none;
        d=google.com; s=arc-20260327;
        b=oQpw+4bLdaWt2Byew3gMuGhUYRr5xb6ZoaIi8isgBBys7ECpGna0+eSM0K7xL1b/4m
         Uh8A5stLzyvhFew0P38nugCoPxU60scKNYehbJpzXm9xwhqgUNFBTapo9FnTVECmuY0r
         hx99P7XZjETSvyFj7hn36YU2Mf5ivspBqS1uAoSNb485zeOvGim+lGqtvvTrrE4UafCA
         bqEUrQ5/mUd7oALReyNi6cWABmmDdHMxRoJYNnVi0h4UiaDbGO9KNzdAKXh7q1TTsqYF
         3+O+Z8ZgmWD3EmasqL2RlmrJmGeG5i4EGjEUxH7IAupCZxLmfgAppaB8iMEoPDL7wnkf
         zU2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zdt4JXPngzeso6lh0rrtKVzH/LXca9i4+TWLm6KvHiA=;
        fh=+9TZsYjh/WjFWaowfIjSUzShGU1+xM4JdkJsuQVrRr0=;
        b=n6JOlEGFT3sBQ8AU12Q1RGlHwQAqGFxjxNjnvAz9ym0jGwyBLEmSakXHkojpznYeiU
         26zWVbevi6lOOcvSVbX7N1+PR8C7ElotbpAlw/POhqjnZ8L/Yy/d+QAeYC4Uqtv9r8Ck
         nQ6E8eJjOgTFMawKK7Z/vVp+WKf/bdECUb8gkGg5u5tTiMWEDjtwArbeVm6o5yLp/Ngu
         psUVBpWsKtMWK4wjZAhYc8lg9qmGFGXNLfqw87Vo45C+qWhxhFo7tCQK1+pUN6pDtDJL
         D57AgTB680w0a54wh9WBqECIk8L6k3M7c4ixBR6qHOCNaBWpoUCVdv0dq35XxTVsBo3m
         3JEw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797882191; x=1798486991; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zdt4JXPngzeso6lh0rrtKVzH/LXca9i4+TWLm6KvHiA=;
        b=QCrGIzweTOufrEAj2QUvHetl2QV+3hDBJa8wuyKaihxSXzBUGsbSQahUd6feoh3V/c
         WjRoaZf+CWbiId6uFmcnN/685YLuXcrkGTL2fk99QEoaJpmRYsjOkfrvOqrG1zyg9ALS
         zJF8gU5dg5AFvZDx6ESeP1EXcHuBZVbJCoJMr56jnIDmxgeqJKA3oa1O3kmm3f84+JT1
         qIlulEoEoFAnY92qMERJZ5YEv2cZmCY52ZH3m/fcXyvmPWKJfdj2I1NW29/Jk8eUuAx3
         hbkCa2TycuxbWHiwJSFPzA6TqQfIrDNNdxq+fIrrFSWbKEAJOGQfEdTCzdPREeMz5c7Q
         aPVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797882191; x=1798486991;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zdt4JXPngzeso6lh0rrtKVzH/LXca9i4+TWLm6KvHiA=;
        b=L0UZWHDkTJ+aWZmIugPQwXR+LGxL8xgIAjqqf/SU2nV8c7sHD+PahXvd+6nkH9cz0B
         am9sPuWr8C9VRX4OwzGNFbwjhfc14JmzAwTGJ5M/aNp0IlreDbhQ6zJbMRbiFFQziqtP
         Hx0v9+ZGlW7GoaYCFc27ihDOjTiNBZWt2wanLT1EsRdo1VDFXJcQzpGOcRzGLXnbPUsL
         T8Sw4mZQV7VRZV9eBfEZa3N/q8LCq0WHGVHnPJAWJEgj+epRNQKXb7pLLhigQFzRIuYX
         J+vYcG5GqyTqjZ4zU0nXzRI0pYz6LcKDOm0A030jgHmEsLNJl2DYlrybbJIaQdhvLlTb
         VWjg==
X-Forwarded-Encrypted: i=1; AL+hErH65OJsB2pSNNJjCO+L9szjdUfVDxzNWCwbplFJnssMJEhwCsDuYIgy8mDHbAah1ttuWIA=@vger.kernel.org
X-Gm-Message-State: AB4q+uENPjeRGhpx4xcRFcEtmKIp5idaxozisT9syoWi3kzOE01wzc4x
	L+AKv9Cy6416lnOk6BJ2fqkfc47BYVDIufCXm9flD7i+K6iuqHiKpg3N1M8jXEFzzpm2DhL0/Z/
	rof2p81VAdVWXOS0p3Ubt2Ovjm8UjPIPdUBNbt4ZF
X-Gm-Gg: AZFdTZchu4IbolRRM5KuZD2Y8b4zTPcC+3mog26D0aTRRuV2IzYWLs0UfUAmoqbe69H
	dmCBgedcVH7+v3w7nT6MCzHVyBOq8Pbt8CXldlnOrHnCVAkNRxbm/MGmsfIurK6Jg8+1RqtiJtI
	/zQfzXQBIo8PToNbYHROOykxH3Eji/cPElUdAdmy8vUX84nVtKhNpS84Y7BWlhfz+46rnx3xwZt
	1IVMkh8963YtBIQxnukGjL/7vc3k0lKTWvonF/SZM7zAE+QaPuu/hK2XtRsHw/ue5IImJfo82R5
	xeg62ndslyDn7E2ywY91JJg0GbpHFYjK+8hBesewm0tjR4ulCpoVeKWpgqjurRLHKRvwHHRvpe9
	3R9dsTpA5RKnC+vzXARdRtZeo06tW4AMtfANkjBSdoi+ebh6Hqwmulj2GUHKbFjcs9mDE1Ou7G3
	sfsAmZRb86RIDtRKVg/OffXreS3tNYrw4rw4UNfY6JGaUCwMt4FGfvdu3sKRfXDpLBQ1fUMw==
X-Received: by 2002:aa7:cb4d:0:b0:6d1:dff1:d7cc with SMTP id
 4fb4d7f45d1cf-6d2b58c054cmr4908a12.33.1797882190451; Mon, 21 Dec 2026
 11:43:10 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211190049.1029532-1-almasrymina@google.com>
 <20261211190049.1029532-2-almasrymina@google.com> <20261216140431.3ecf9385@shazbot.org>
In-Reply-To: <20261216140431.3ecf9385@shazbot.org>
From: Mina Almasry <almasrymina@google.com>
Date: Mon, 21 Dec 2026 11:42:56 -0800
X-Gm-Features: Aa3M54qZE4NuaGOxXdW9Gq_XwplDryKKNP-_7RThNY0UAg9l0FUx7DVeGJf6NIE
Message-ID: <CAHS8izOq82Aap9kGGda6pkhYGF=2YU4saoM4Kh3uNLsyHKQy2g@mail.gmail.com>
Subject: Re: [PATCH v4 1/3] vfio/pci: pass FAULT_FLAG_WRITE to vmf_insert_pfn_pmd/pud()
To: Alex Williamson <alex@shazbot.org>
Cc: Peter Xu <peterx@redhat.com>, Andrew Morton <akpm@linux-foundation.org>, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	David Matlack <dmatlack@google.com>, Shuah Khan <shuah@kernel.org>, 
	James Houghton <jthoughton@google.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Raghavendra Rao Ananta <rananta@google.com>, Simon Song <xinmengs@nvidia.com>, stable@vger.kernel.org, 
	Ankit Agrawal <ankita@nvidia.com>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 1:05=E2=80=AFPM Alex Williamson <alex@shazbot.org> =
wrote:
>
> On Fri, 11 Dec 2026 19:00:47 +0000
> Mina Almasry <almasrymina@google.com> wrote:
>
> > vfio_pci_vmf_insert_pfn() is the only caller of vmf_insert_pfn_pmd() an=
d
> > vmf_insert_pfn_pud() in the kernel that hardcodes write=3Dfalse instead=
 of
> > passing vmf->flags & FAULT_FLAG_WRITE (unlike drm, panthor, and mshv).
> >
> > On x86_64, normal MAP_SHARED | PROT_WRITE VFIO BAR mappings usually mas=
k
> > this bug because vma->vm_page_prot already has _PAGE_RW set. However,
> > when vma->vm_page_prot starts read-only, insert_pmd() and insert_pud()
> > with write=3Dfalse install a read-only huge entry without calling
> > pmd_mkdirty()/maybe_pmd_mkwrite() (and similarly for PUD). Subsequent
> > write-protection faults enter wp_huge_pmd() or wp_huge_pud(), which cal=
l
> > vma->vm_ops->huge_fault() to upgrade the entry in place. Because
> > vfio_pci_vmf_insert_pfn() passes write=3Dfalse, insert_pmd() and
> > insert_pud() see !pmd_none(*pmd) with !write, do nothing, and return
> > VM_FAULT_NOPAGE, causing an unrecoverable infinite write page-fault loo=
p
> > and host CPU soft lockup on the next userspace or KVM guest MMIO store.
> >
> > In practice, this livelock is triggered with userspace soft-dirty
> > tracking (CONFIG_MEM_SOFT_DIRTY) when a process such as CRIU (during
> > pre-dump/checkpoint), a VMM live-migration loop, a memory profiler, or
> > an unprivileged process holding a VFIO device fd writes "4"
> > (CLEAR_REFS_SOFT_DIRTY) to /proc/<pid>/clear_refs. That clears
> > VM_SOFTDIRTY on all VMAs (including VM_PFNMAP) and calls
> > vma_set_page_prot(), stripping _PAGE_RW from vma->vm_page_prot for
> > subsequent huge faults. On architectures with software dirty tracking
> > such as arm64 without hardware DBM, passing write=3Dtrue also avoids an
> > extra minor fault on initial write insertion (since pmd_mkdirty() clear=
s
> > PTE_RDONLY immediately rather than waiting for a second fault through
> > huge_pmd_set_accessed()).
> >
> > This bug was found by code inspection while auditing huge_fault handler=
s
> > and reproduced with a VFIO PCI selftest on a QEMU pci-testdev 2 MiB and
> > 1 GiB BAR mapping after writing "4" to /proc/self/clear_refs.
> >
> > Pass vmf->flags & FAULT_FLAG_WRITE to vmf_insert_pfn_pmd() and
> > vmf_insert_pfn_pud() so write faults properly mark huge PFNMAP entries
> > dirty and writable.
> >
> > Fixes: f9e54c3a2f5b ("vfio/pci: implement huge_fault support")
> > Cc: stable@vger.kernel.org
> > Cc: Ankit Agrawal <ankita@nvidia.com>
> > Cc: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
> > Cc: David Matlack <dmatlack@google.com>
> > Reviewed-by: James Houghton <jthoughton@google.com>
> > Signed-off-by: Mina Almasry <almasrymina@google.com>
> > ---
> > v3 -> v4:
> > - Rebased onto vfio/next (no code changes).
> > - Clarified commit message impact for arm64 without hardware DBM (avoid=
s
> >   an extra minor fault rather than livelocking).
> > - Collected Reviewed-by from James Houghton.
> >
> > ---
> >  drivers/vfio/pci/vfio_pci_core.c | 6 ++++--
> >  1 file changed, 4 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/vfio/pci/vfio_pci_core.c b/drivers/vfio/pci/vfio_p=
ci_core.c
> > index 511dcb49d2f6..98b9d1f84536 100644
> > --- a/drivers/vfio/pci/vfio_pci_core.c
> > +++ b/drivers/vfio/pci/vfio_pci_core.c
> > @@ -1747,6 +1747,8 @@ vm_fault_t vfio_pci_vmf_insert_pfn(struct vfio_pc=
i_core_device *vdev,
> >                                  unsigned long pfn,
> >                                  unsigned int order)
> >  {
> > +     bool write =3D vmf->flags & FAULT_FLAG_WRITE;
> > +
> >       lockdep_assert_held_read(&vdev->memory_lock);
> >
> >       if (vdev->pm_runtime_engaged || !__vfio_pci_memory_enabled(vdev))
> > @@ -1756,10 +1758,10 @@ vm_fault_t vfio_pci_vmf_insert_pfn(struct vfio_=
pci_core_device *vdev,
> >               return vmf_insert_pfn(vmf->vma, vmf->address, pfn);
> >
> >       if (IS_ENABLED(CONFIG_ARCH_SUPPORTS_PMD_PFNMAP) && order =3D=3D P=
MD_ORDER)
> > -             return vmf_insert_pfn_pmd(vmf, pfn, false);
> > +             return vmf_insert_pfn_pmd(vmf, pfn, write);
> >
> >       if (IS_ENABLED(CONFIG_ARCH_SUPPORTS_PUD_PFNMAP) && order =3D=3D P=
UD_ORDER)
> > -             return vmf_insert_pfn_pud(vmf, pfn, false);
> > +             return vmf_insert_pfn_pud(vmf, pfn, write);
> >
> >       return VM_FAULT_FALLBACK;
> >  }
>
> Applied only the fix here to vfio next branch for v7.5.  We should
> continue pursuing the selftests.  Thanks,
>

Thank you sir; continuing to pursue the selftest.

--=20
Thanks,
Mina
