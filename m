Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797440063;
	b=fIXbT8beNyj3pmLvMVYdXiBA54toXf6z6jMsjTRKmuq+62PZNWp+YsSfGdkRKcU0/3TS
	 F0CVp2u2XrNQ5rwBBKso3T1Mor8GRpKMNfW/Vzuc/2rCtFRM5Co2CO+t5C+m5nrTtE+Od
	 O3tt/j2BN0Y1quxnst6U+PPIayEx630+Vh8IiNF1lPTp1I0qQyBmVYBCOmy5ou3Zr9Ig1
	 q9l/K+OxMm6OA+5rR1BjZVV180X5cFiWtklesXg6Snwlb0a6TYHMHN0u1BMfZmrTMo5nq
	 wWfp09MbMvaLHjwZ26NVmDzgTU5xStpJpT50zjQayH+E5HFF25Id8737f5B5PA/JY5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440063;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HlXi7UkvPxdMw7G6G/HzvQz1UNjGEas/0k7fRR5WJB8=;
	b=L1tl2p333xFBJHqtliIroqhPEAItHIzP7OQuZkJQXHjdM6qinZawHoECEhI/rt2LXvJy
	 cT6NGi2Qqt9lkA/qu/PQgBStQ279NBT2ruFKABQEMJIYwxeixOcO41zvKN12zYSoAyJFE
	 qoc2RvMpU4jVXcNF0VRy+aMjT/XKQxqixi/hl7HvLgQvjX9jTWuSqOy1vFAc0SncH/RvX
	 mHU/3TtNmbKLdTs8HR3yC0vL+2AonzeDPgodaReifFaH9uaOwVC3vemcz22pukTfO+vKY
	 voJ7Qj2SLjyz2EMU04QOb2qEPZq/tSwRNY2AgXqyxY1gWYxw6P/NYFQxpc7x3wGO0gg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="QcL/HcmN";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9EAC606A327
	for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 16:54:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9EAC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QcL/HcmN
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c516a574bffso414846366b.3
        for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 08:54:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797440061; cv=none;
        d=google.com; s=arc-20260327;
        b=fFYhRIbowlSi5SX9S3xjgJrPC8CTjniijGtgD/hBNXoBq+Sv8LejOYyyqlutBJ1lOk
         RIw9Fdrs+Im56kNiVgkOo3SGBiAk68+ClcnIvECFrMZS0lBq8rMa90f06O56YoeNdHqk
         cZGUGy9wOIYkxZT3Rslk+FVGpcsbx5aqANvO0+JBCw4kSCBF8Nzhiva4H2RcVLay3Emp
         2wLB/XUaCrRUlxstgEUTY+OQAjjKDBauiraKKCTf6ThHHTOynC7+T+wfNITmnkNatptL
         NKW8KZN3BrJP3Lk7waqPi1pqTqHzbRoB3hITJzKupggbIkCKU1qk+AsVU5+l41tDWghy
         fTRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HlXi7UkvPxdMw7G6G/HzvQz1UNjGEas/0k7fRR5WJB8=;
        fh=nEvIEMWbiwP+W3TKL3qvqOd20UPmOSJlYjyZpxdDzo4=;
        b=kTiNGxhr8ReWtX4eW46NNTyWbYfJqSX36ITr8RoiZ429uOOKRSYixEuVIRm7ec2jet
         g20HGbnzg+J/8kl31uxzcyGed6QLoyUjJvxHEcvPyPy8MrBlqB+/oZtyVwKj6/AnFvVG
         ZI5rY4WTSYKP1nBiwzQdGsJd4aPpZ2oBol1WFW8MvbxaxZiMW4iaea5v/wjxaKFdPn0J
         ntQ53VtCU71BqrTrN82q/M75DAs3qFjnyjxvxDUIb4ymZ+jxMT9Gg+ObzarRRJYIFHR3
         G379qN3XC74bSYi2xzZINm0s7gp9OlNv3Mov79l3hjlk0reBxKwpOLUH6vXLvr9YNKFF
         Efnw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797440061; x=1798044861; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HlXi7UkvPxdMw7G6G/HzvQz1UNjGEas/0k7fRR5WJB8=;
        b=QcL/HcmNdqtoya27X0DiqRHZYPvDqC9J3Ms9FfSEmUXfDjYvydFB+QnUiw/ho0jiPg
         1Kz/dI0gl/MqFgQ22jb5+Qk/PVQQF7zqqQwYgkLXU1A0SRx1YEGORpZMPx3KnsejeFyN
         pdT0iSq8wWCZS7GrHsWD9+iFuPILhzt/hO6MoWESc/WYux8FHsZ6JamTOvpPFTxMSlgC
         t9lR8dPU+/Cu/Z0Nt/MzTxfZyNhwjfYXRV6IfpP5zRORBx51NfXJup9TIlsEVQkPPSqF
         S9WhMWZuurPhDcURlVg52pqszi9YoAlElSvoohqNDGPd2fZVn4yArA4N+bzaSugJqs3c
         84fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797440061; x=1798044861;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HlXi7UkvPxdMw7G6G/HzvQz1UNjGEas/0k7fRR5WJB8=;
        b=JU4ar+WR7her48CuSKJiuAWAwkZJRFj884hPz4yQ/WVJzbNp1NzxcluCuZNKFWaoT6
         9N/mRBwrt3WxuYuDy7pzMcCyJ1XwMzFVj3EzKkABjvj4VodU8O3fHBUUJ1PgrWRupNfC
         DgI0OIli/fTjTPtXbxt24rddQ2eKWq3kRLFS862cqDifM4v3aL4S7Pap75tXVauwT2oB
         X5DcTTqLqh70cdfKA1+XRm/IolCF3ntrOT7jwL0b97Jm3b+Nyx/UHlRtNiP+Brj2uY2G
         BpeOgCalQcuLZh6KY9eF7zMP60MtdeZiK7fTu0i9TJT8BOTmIg7EVz8X5s/ij/Hofulw
         dvnA==
X-Forwarded-Encrypted: i=1; AL+hErEpmYmzRM1oLzPfznbAM3tWwWtUPOWfcmlxgSjRCfatAJWyVhNIrBaUPtRp8bDzuGPv/Zs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEo8eHS+gBR+IUjwEIWPWDPT2gNxynMfe24XHFq3J++5Nh2JT2/
	vC9DlibQRM9zegfwu6pcX+LLexvIPr2aXDw/zL+Tx8wMgEtM04nb2DErjqaxJiZjy2Ya38Dsas6
	I+kPTzrCruyZyA0nel0gbDRPTWNgBouQhDZKEstJJ
X-Gm-Gg: AZFdTZecASGZ0crIQGrlNvEPq3ue5FZwvHM+6FQIgwDjSKz7tSLIYOG2dVYq3kOsRMf
	6ruFOXRuGqkQKIgYtL55kwy7hlc/c8+j1lAxZGF1NGc47h2DbppihFfqqa8rXStA4ABMu4Q2Cnl
	Cu1IiKnMWPksezo2Cx8VYcRDR7p7pyGMFsEVw8UQivSFDT2WSJG+a41Eu12PpVDme2Q8xiCH58E
	rh2IoirD2cDo1anx/c76nwg9gAUz+luggnNVv0jzEHS9QxAkZVblfmErsDPz1LydyvnX/bpuvxm
	No4WtQ5Ak8hx2Ny3nDmFm4Q+4dmsDmJBH+IedhkEUbGN7kELXOzOTsoeLMI8RzizdzXigsrOXad
	at5SZP4UEqRcCIfH0CR+DRV5NhDz/qG6kX80tttvT+lZDf3lMvzfSqgzZsV4=
X-Received: by 2002:a17:907:72cb:b0:c55:9a54:405a with SMTP id
 a640c23a62f3a-c567517cb67mr228006966b.40.1797440060419; Wed, 16 Dec 2026
 08:54:20 -0800 (PST)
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
 <20261211190049.1029532-2-almasrymina@google.com> <20261214103711.64a2227b@shazbot.org>
 <20261214191255.GA3228929.vipinsh@google.com> <20261216085555.4c1a2125@shazbot.org>
In-Reply-To: <20261216085555.4c1a2125@shazbot.org>
From: David Matlack <dmatlack@google.com>
Date: Wed, 16 Dec 2026 08:53:52 -0800
X-Gm-Features: Aa3M54oIAxgl_PwqmdGjd8IluW-bslZN6NbrvI9ChdP1d6kXhQSEgsL7THblGM4
Message-ID: <CALzav=cWOqW7kT1fi14vZGhWraBzdRObgG_iBVNJ5A=+7wBQJw@mail.gmail.com>
Subject: Re: [PATCH v4 1/3] vfio/pci: pass FAULT_FLAG_WRITE to vmf_insert_pfn_pmd/pud()
To: Alex Williamson <alex@shazbot.org>
Cc: Vipin Sharma <vipinsh@google.com>, Mina Almasry <almasrymina@google.com>, 
	Peter Xu <peterx@redhat.com>, Andrew Morton <akpm@linux-foundation.org>, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	Shuah Khan <shuah@kernel.org>, James Houghton <jthoughton@google.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Raghavendra Rao Ananta <rananta@google.com>, Simon Song <xinmengs@nvidia.com>, stable@vger.kernel.org, 
	Ankit Agrawal <ankita@nvidia.com>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 7:55=E2=80=AFAM Alex Williamson <alex@shazbot.org> =
wrote:
>
> On Mon, 14 Dec 2026 11:18:44 -0800
> Vipin Sharma <vipinsh@google.com> wrote:
>
> > On Mon, Dec 14, 2026 at 10:37:11AM -0700, Alex Williamson wrote:
> > > On Fri, 11 Dec 2026 19:00:47 +0000
> > > Mina Almasry <almasrymina@google.com> wrote:
> > >
> > > > vfio_pci_vmf_insert_pfn() is the only caller of vmf_insert_pfn_pmd(=
) and
> > > > vmf_insert_pfn_pud() in the kernel that hardcodes write=3Dfalse ins=
tead of
> > > > passing vmf->flags & FAULT_FLAG_WRITE (unlike drm, panthor, and msh=
v).
> > > >
> > > > On x86_64, normal MAP_SHARED | PROT_WRITE VFIO BAR mappings usually=
 mask
> > > > this bug because vma->vm_page_prot already has _PAGE_RW set. Howeve=
r,
> > > > when vma->vm_page_prot starts read-only, insert_pmd() and insert_pu=
d()
> > > > with write=3Dfalse install a read-only huge entry without calling
> > > > pmd_mkdirty()/maybe_pmd_mkwrite() (and similarly for PUD). Subseque=
nt
> > > > write-protection faults enter wp_huge_pmd() or wp_huge_pud(), which=
 call
> > > > vma->vm_ops->huge_fault() to upgrade the entry in place. Because
> > > > vfio_pci_vmf_insert_pfn() passes write=3Dfalse, insert_pmd() and
> > > > insert_pud() see !pmd_none(*pmd) with !write, do nothing, and retur=
n
> > > > VM_FAULT_NOPAGE, causing an unrecoverable infinite write page-fault=
 loop
> > > > and host CPU soft lockup on the next userspace or KVM guest MMIO st=
ore.
> > > >
> > > > In practice, this livelock is triggered with userspace soft-dirty
> > > > tracking (CONFIG_MEM_SOFT_DIRTY) when a process such as CRIU (durin=
g
> > > > pre-dump/checkpoint), a VMM live-migration loop, a memory profiler,=
 or
> > > > an unprivileged process holding a VFIO device fd writes "4"
> > > > (CLEAR_REFS_SOFT_DIRTY) to /proc/<pid>/clear_refs. That clears
> > > > VM_SOFTDIRTY on all VMAs (including VM_PFNMAP) and calls
> > > > vma_set_page_prot(), stripping _PAGE_RW from vma->vm_page_prot for
> > > > subsequent huge faults. On architectures with software dirty tracki=
ng
> > > > such as arm64 without hardware DBM, passing write=3Dtrue also avoid=
s an
> > > > extra minor fault on initial write insertion (since pmd_mkdirty() c=
lears
> > > > PTE_RDONLY immediately rather than waiting for a second fault throu=
gh
> > > > huge_pmd_set_accessed()).
> > > >
> > > > This bug was found by code inspection while auditing huge_fault han=
dlers
> > > > and reproduced with a VFIO PCI selftest on a QEMU pci-testdev 2 MiB=
 and
> > > > 1 GiB BAR mapping after writing "4" to /proc/self/clear_refs.
> > > >
> > > > Pass vmf->flags & FAULT_FLAG_WRITE to vmf_insert_pfn_pmd() and
> > > > vmf_insert_pfn_pud() so write faults properly mark huge PFNMAP entr=
ies
> > > > dirty and writable.
> > > >
> > > > Fixes: f9e54c3a2f5b ("vfio/pci: implement huge_fault support")
> > > > Cc: stable@vger.kernel.org
> > > > Cc: Ankit Agrawal <ankita@nvidia.com>
> > > > Cc: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
> > > > Cc: David Matlack <dmatlack@google.com>
> > > > Reviewed-by: James Houghton <jthoughton@google.com>
> > > > Signed-off-by: Mina Almasry <almasrymina@google.com>
> > > > ---
> > > > v3 -> v4:
> > > > - Rebased onto vfio/next (no code changes).
> > > > - Clarified commit message impact for arm64 without hardware DBM (a=
voids
> > > >   an extra minor fault rather than livelocking).
> > > > - Collected Reviewed-by from James Houghton.
> > > >
> > > > ---
> > > >  drivers/vfio/pci/vfio_pci_core.c | 6 ++++--
> > > >  1 file changed, 4 insertions(+), 2 deletions(-)
> > > >
> > > > diff --git a/drivers/vfio/pci/vfio_pci_core.c b/drivers/vfio/pci/vf=
io_pci_core.c
> > > > index 511dcb49d2f6..98b9d1f84536 100644
> > > > --- a/drivers/vfio/pci/vfio_pci_core.c
> > > > +++ b/drivers/vfio/pci/vfio_pci_core.c
> > > > @@ -1747,6 +1747,8 @@ vm_fault_t vfio_pci_vmf_insert_pfn(struct vfi=
o_pci_core_device *vdev,
> > > >                              unsigned long pfn,
> > > >                              unsigned int order)
> > > >  {
> > > > + bool write =3D vmf->flags & FAULT_FLAG_WRITE;
> > > > +
> > > >   lockdep_assert_held_read(&vdev->memory_lock);
> > > >
> > > >   if (vdev->pm_runtime_engaged || !__vfio_pci_memory_enabled(vdev))
> > > > @@ -1756,10 +1758,10 @@ vm_fault_t vfio_pci_vmf_insert_pfn(struct v=
fio_pci_core_device *vdev,
> > > >           return vmf_insert_pfn(vmf->vma, vmf->address, pfn);
> > > >
> > > >   if (IS_ENABLED(CONFIG_ARCH_SUPPORTS_PMD_PFNMAP) && order =3D=3D P=
MD_ORDER)
> > > > -         return vmf_insert_pfn_pmd(vmf, pfn, false);
> > > > +         return vmf_insert_pfn_pmd(vmf, pfn, write);
> > > >
> > > >   if (IS_ENABLED(CONFIG_ARCH_SUPPORTS_PUD_PFNMAP) && order =3D=3D P=
UD_ORDER)
> > > > -         return vmf_insert_pfn_pud(vmf, pfn, false);
> > > > +         return vmf_insert_pfn_pud(vmf, pfn, write);
> > > >
> > > >   return VM_FAULT_FALLBACK;
> > > >  }
> > >
> > > Seems we're all happy with the actual fix, while the selftest still h=
as
> > > some refinement.  Given we're at the end of the dev cycle, I'm inclin=
ed
> > > to split the fix here and apply it for v7.5.
> > >
> > > Any objection?
> > >
> > > Can I trust we won't abandon the selftest if the fix gets merged?
> >
> > My feedback in selftest patches was related to small nits and they can
> > come in a separate cleanup series also down the line, I will recommend
> > to have the selftests be merged with the change.
> >
> > If needed, you can add my Reviewed-by in those two test patches. They
> > look good to me.
>
> I don't have David's R-b for the selftests.  Thanks,

It is on my todo list for this week to get done before the holidays. I
think picking up the fix for 7.5 rc1 and landing the selftests in a
later rc makes sense.
