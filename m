Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436559;
	b=Km4ZUj2QtRq4zfYpB1dunJLw15UV5DCpzDSY68PgMWodRFASaIYyhXMx1bUBizog5rhc
	 6Me8m1WwrX0OKqUFdJQIUxgtfs+7u7EyJU5u1QF6ZBM9EWCcm3p+Lu/Fep6EHR1wPMICX
	 RajRMag08fgt8/0JAmjKQ+PweAmGB2lRavxVdaiHCRqlDmsZl/lpRd3uZp/KfAJD3TLic
	 d8Mmk+RcHpimrLuNvuWdRFk3btjreUhG8BbdUicrmXd9ZbDXqZmDdGa8XVpj/WlnuZqmv
	 +1Mj+xNJGRnUWS0KE3Ga6UUd4VzDV1E1QKAkwPskXszHJYi4GQj8erDKGLoYMgoA2jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436559;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=LLE4IMxGvR6Mk0qr8GD8TAgK5JkLaeBxmeCDS4PseTU=;
	b=E2pKOLVl4qtSE/m5eIUqcbzOT1VAfV6ykggZVdKEzd/Fj+OLlmDcrzfv/doncazpjBlg
	 qSDBDy60ij71qvInF5vw46rwGBnkzYrLzY2BMQkXcwuIsUyrq0fodw0DJOfTrkYLDJXtK
	 ZlnDttaDchGZVkMlZXOu+khVGbani/Ttjjy1b5rDecOuRzrwyxPMEOo8W/HZ4P+W/uNjt
	 E9FBP39u4Kq5Zsg/sGL0iCG35TWD8UAAHAbR0BeL8TWGAN4XxE6rdGjXd1v8LgCxtjEtV
	 K+BX5Ts4qiTDfcoKpdZ6VK32yv42rbJXHsbejRC4NpR2Wtm2RDaMgq6YqHKyOvt8nfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=shazbot.org;
	spf=pass smtp.mailfrom=shazbot.org;
	dkim=pass header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=Kvz6pwSs;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=j3Ki1Ww3;
	arc=none smtp.remote-ip=103.168.172.157
Received: from fhigh-a6-smtp.messagingengine.com (fhigh-a6-smtp.messagingengine.com [103.168.172.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 291CE606A326
	for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 15:55:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 291CE606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=shazbot.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=shazbot.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=Kvz6pwSs;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=j3Ki1Ww3
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 6DB8014001F2
	for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 10:55:58 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Wed, 16 Dec 2026 10:55:58 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=shazbot.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797436558;
	 x=1797522958; bh=LLE4IMxGvR6Mk0qr8GD8TAgK5JkLaeBxmeCDS4PseTU=; b=
	Kvz6pwSsCfLZgCLHbVS4+ewiCeh0UZagdYo0JdU3NRe9Mkb7SSZZZXei7CwyYAQU
	DDxLzqW9BDDcF0irs5wrwQ3ua9Z4bfvJZiHzoK580cb5+Sh2a0ZPbAB/IyJi82WI
	YLba2fiJx/d3LmOCCX2uLYSU/zK4+9JvsYbOQqd7dZi5O5vcxlVaBEy7bvctJn9e
	lZmMLRNpuU7iG1HYgjnKI3bKZPxOnQC6uxTwa3HZC3aKT6IkgyOLNjKPVgcJJUxS
	XKZSirMp2T/s22FZXRviCnehQ6ffWIZ8KyVfraI2pY534e2lQd/PhHTaaQjKHb/a
	FTCyAAbzNsVw5l+zZxL/yQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797436558; x=
	1797522958; bh=LLE4IMxGvR6Mk0qr8GD8TAgK5JkLaeBxmeCDS4PseTU=; b=j
	3Ki1Ww3nalR5rVvepDNgHURhy5WxQgvstPdes7pTkc5W3CUSxjneEvHNAfxhj9oU
	zoUWD3db1cMFd1WJ/pUf27k7l7lErCx4gVwLtpcGkiIgvSNMuSw6poBsvWnk0kKU
	MccQp4l7rmNAuT2UvpBNK8ZYPC0bCFryh7JA4ns89mbkxX33mhuP+S0To3JkuAfa
	NkErCyonllIVk8wDWvNno6SNQZwDKmkQO1lNZ07BVbj+vyo4hIBQXTQfhxhin43Q
	r92OwNlpE1W0yyNlPbpj7i8QbAjPLk9MXyQrhq1MwSDonSpF+MYuq/WG5Z3KWb3P
	dE59IlFiSeKkm+SD++zYw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=shazbot.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797436558; d=shazbot.org;
	mf=PGFsZXhAc2hhemJvdC5vcmc+; rt=PGt2bUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:bHfaLEQyhn1+0aEBTD8wTg5NsHaTqUlmHEIwZl7z74lZ3c5
	4CsZ9b1USATg4dU0m9Bh09qpZ9r+gTztHIc5fXU8O+xmPmVc7LM3fMiPOXc9evcq
	DVkdqAtLUk2vYLDm3pOitCC32Zg0EEmhyoRYCE3FVU5ybaGcJ6LUJd2ZkOa2MqSn
	IU1UrfvOAv1Jv5TK5suShxDUBy4itBC/Zf46XZyp9iCV7uaxqH3iP4myY2v7K3q3
	l61dxEMxpAd56Zw1DH8SI8TmGRWBM/g6tvrPeNldNh+GsGNv+fI5SlEJp3gTRdg5
	8bqinaS7dPDVPBs3BpoWAz/lak9aUphHx0Fv0vA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:R+mJzscGm65odkjRivhhysaUgakJb3BGuG80lZsXuo8=:DSvrv/T/Tiu7ZUBLanp5hPb8xuaIkg5f9vF0OLh4WBE=;
X-ME-Sender: <xms:jrQiayadgSjo_oSi34Yv76DN2mjrL_whC_Aygt6T_jS7XxxlHBS-RQ>
    <xme:jrQiaxvX6TLgO6Ta-QfbxevdrTc2yAAyHF8Oil5ThmZguBiOPCff2G02WGyjm8wTP
    1UD1SZ_SpElJ7goAgqf14b_xagDm-qFz1nCdpSt7JS-kxp09v9GwA>
X-ME-Received: <xmr:jrQia-l6rDUPtskw7QBMNQPgSEV0IeDcToUsI-BcUf8pLZEFSobq_Dn8pjF5JQ>
X-ME-Proxy-Cause: dmFkZTFtCXlFAMfbcif3zP0FqyMJUVR83mVJ9JeNY2DjuWVhIdL2XSMBCBMi9QJy9tLuUS
    SLZzMXRxSl3mqTy+aWNA7pUZrfwur1OmYwf17t/V7sjrJIcTMxj0NzkgtetV5MfETmPoJH
    g+moET8L6qgf2D1kbNmShCnUmLIOQzWv9faeOpP4pkmna4fmS8p08ajBk9LD1zCyFJf5Az
    a2xGovWMccpvWMeCMdlUKwKGiCubC9uFfqpixf+II5WRTuhpaEPiyG9hNh+WLI0gV4Zenl
    IJDnsii0eg225ZGDXv4LYqhjyCZ9UVDJCUoT/GhBU2OK6dBU4yJgprrR1ykluBuuh3sldB
    mFP/WUbAlvl37mxZGLi9l9eUUYnrsWdIHCB3P/DsmEMeAIXFwjrqMqCLDd11lBZdM+sYR8
    9wADyO2+pjl5PPYiFW5fO5xIpj2/XVhe8G6wszYZiIIsfkmqxjPPwOgfOPYp9TbmN73MSr
    02YnQsDNyKuJJyZewOixjHuuQwcXpKE0inmeQPqwYvWySYFaChyu47oCCB+Hl1fDbYQn2I
    f5G7QaVzyP+ntKg5mKT3BCi8w2XTzNgPFzq6oBTvb+AVFXZ7tdPjMVV55kaGCkiTsu7B3p
    yMM3BV3U6atKP1QyTejnWmlNPg3llKczeWbqZ3ihlpwlBnwWM7X621TS4kAA
X-ME-Proxy: <xmx:jrQiaxxq7nZ3VPq26VzW5CH8DJDpy16n8OuGf0AjwWPIHE10wY9aPQ>
    <xmx:jrQiayzyibMasF1vAX7LrUVCZYvUxRUSTw94sOibvwbKm2lU_2VHjw>
    <xmx:jrQia499hew7hqHWWc_uVjVR0G-2CCQG0Vct-HRez3XBG-6VRlmMbA>
    <xmx:jrQia6-iOHKCVTjNI4wQbZQXLUPN-RGZLLXoTfdNooGdVx1CSPq71Q>
    <xmx:jrQia1FwavIMmCCgSU3wydW_q-3A_8Bim3KFBcrNaLpPRk7j8pn_weSZ>
Feedback-ID: i03f14258:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 16 Dec 2026 10:55:56 -0500 (EST)
Date: Wed, 16 Dec 2026 08:55:55 -0700
From: Alex Williamson <alex@shazbot.org>
To: Vipin Sharma <vipinsh@google.com>
Cc: Mina Almasry <almasrymina@google.com>, Peter Xu <peterx@redhat.com>,
 Andrew Morton <akpm@linux-foundation.org>, kvm@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, David
 Matlack <dmatlack@google.com>, Shuah Khan <shuah@kernel.org>, James
 Houghton <jthoughton@google.com>, Jason Gunthorpe <jgg@ziepe.ca>,
 Raghavendra Rao Ananta <rananta@google.com>, Simon Song
 <xinmengs@nvidia.com>, stable@vger.kernel.org, Ankit Agrawal
 <ankita@nvidia.com>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 alex@shazbot.org
Subject: Re: [PATCH v4 1/3] vfio/pci: pass FAULT_FLAG_WRITE to
 vmf_insert_pfn_pmd/pud()
Message-ID: <20261216085555.4c1a2125@shazbot.org>
In-Reply-To: <20261214191255.GA3228929.vipinsh@google.com>
References: <20261211190049.1029532-1-almasrymina@google.com>
	<20261211190049.1029532-2-almasrymina@google.com>
	<20261214103711.64a2227b@shazbot.org>
	<20261214191255.GA3228929.vipinsh@google.com>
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

On Mon, 14 Dec 2026 11:18:44 -0800
Vipin Sharma <vipinsh@google.com> wrote:

> On Mon, Dec 14, 2026 at 10:37:11AM -0700, Alex Williamson wrote:
> > On Fri, 11 Dec 2026 19:00:47 +0000
> > Mina Almasry <almasrymina@google.com> wrote:
> >   
> > > vfio_pci_vmf_insert_pfn() is the only caller of vmf_insert_pfn_pmd() and
> > > vmf_insert_pfn_pud() in the kernel that hardcodes write=false instead of
> > > passing vmf->flags & FAULT_FLAG_WRITE (unlike drm, panthor, and mshv).
> > > 
> > > On x86_64, normal MAP_SHARED | PROT_WRITE VFIO BAR mappings usually mask
> > > this bug because vma->vm_page_prot already has _PAGE_RW set. However,
> > > when vma->vm_page_prot starts read-only, insert_pmd() and insert_pud()
> > > with write=false install a read-only huge entry without calling
> > > pmd_mkdirty()/maybe_pmd_mkwrite() (and similarly for PUD). Subsequent
> > > write-protection faults enter wp_huge_pmd() or wp_huge_pud(), which call
> > > vma->vm_ops->huge_fault() to upgrade the entry in place. Because
> > > vfio_pci_vmf_insert_pfn() passes write=false, insert_pmd() and
> > > insert_pud() see !pmd_none(*pmd) with !write, do nothing, and return
> > > VM_FAULT_NOPAGE, causing an unrecoverable infinite write page-fault loop
> > > and host CPU soft lockup on the next userspace or KVM guest MMIO store.
> > > 
> > > In practice, this livelock is triggered with userspace soft-dirty
> > > tracking (CONFIG_MEM_SOFT_DIRTY) when a process such as CRIU (during
> > > pre-dump/checkpoint), a VMM live-migration loop, a memory profiler, or
> > > an unprivileged process holding a VFIO device fd writes "4"
> > > (CLEAR_REFS_SOFT_DIRTY) to /proc/<pid>/clear_refs. That clears
> > > VM_SOFTDIRTY on all VMAs (including VM_PFNMAP) and calls
> > > vma_set_page_prot(), stripping _PAGE_RW from vma->vm_page_prot for
> > > subsequent huge faults. On architectures with software dirty tracking
> > > such as arm64 without hardware DBM, passing write=true also avoids an
> > > extra minor fault on initial write insertion (since pmd_mkdirty() clears
> > > PTE_RDONLY immediately rather than waiting for a second fault through
> > > huge_pmd_set_accessed()).
> > > 
> > > This bug was found by code inspection while auditing huge_fault handlers
> > > and reproduced with a VFIO PCI selftest on a QEMU pci-testdev 2 MiB and
> > > 1 GiB BAR mapping after writing "4" to /proc/self/clear_refs.
> > > 
> > > Pass vmf->flags & FAULT_FLAG_WRITE to vmf_insert_pfn_pmd() and
> > > vmf_insert_pfn_pud() so write faults properly mark huge PFNMAP entries
> > > dirty and writable.
> > > 
> > > Fixes: f9e54c3a2f5b ("vfio/pci: implement huge_fault support")
> > > Cc: stable@vger.kernel.org
> > > Cc: Ankit Agrawal <ankita@nvidia.com>
> > > Cc: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
> > > Cc: David Matlack <dmatlack@google.com>
> > > Reviewed-by: James Houghton <jthoughton@google.com>
> > > Signed-off-by: Mina Almasry <almasrymina@google.com>
> > > ---
> > > v3 -> v4:
> > > - Rebased onto vfio/next (no code changes).
> > > - Clarified commit message impact for arm64 without hardware DBM (avoids
> > >   an extra minor fault rather than livelocking).
> > > - Collected Reviewed-by from James Houghton.
> > > 
> > > ---
> > >  drivers/vfio/pci/vfio_pci_core.c | 6 ++++--
> > >  1 file changed, 4 insertions(+), 2 deletions(-)
> > > 
> > > diff --git a/drivers/vfio/pci/vfio_pci_core.c b/drivers/vfio/pci/vfio_pci_core.c
> > > index 511dcb49d2f6..98b9d1f84536 100644
> > > --- a/drivers/vfio/pci/vfio_pci_core.c
> > > +++ b/drivers/vfio/pci/vfio_pci_core.c
> > > @@ -1747,6 +1747,8 @@ vm_fault_t vfio_pci_vmf_insert_pfn(struct vfio_pci_core_device *vdev,
> > >  				   unsigned long pfn,
> > >  				   unsigned int order)
> > >  {
> > > +	bool write = vmf->flags & FAULT_FLAG_WRITE;
> > > +
> > >  	lockdep_assert_held_read(&vdev->memory_lock);
> > >  
> > >  	if (vdev->pm_runtime_engaged || !__vfio_pci_memory_enabled(vdev))
> > > @@ -1756,10 +1758,10 @@ vm_fault_t vfio_pci_vmf_insert_pfn(struct vfio_pci_core_device *vdev,
> > >  		return vmf_insert_pfn(vmf->vma, vmf->address, pfn);
> > >  
> > >  	if (IS_ENABLED(CONFIG_ARCH_SUPPORTS_PMD_PFNMAP) && order == PMD_ORDER)
> > > -		return vmf_insert_pfn_pmd(vmf, pfn, false);
> > > +		return vmf_insert_pfn_pmd(vmf, pfn, write);
> > >  
> > >  	if (IS_ENABLED(CONFIG_ARCH_SUPPORTS_PUD_PFNMAP) && order == PUD_ORDER)
> > > -		return vmf_insert_pfn_pud(vmf, pfn, false);
> > > +		return vmf_insert_pfn_pud(vmf, pfn, write);
> > >  
> > >  	return VM_FAULT_FALLBACK;
> > >  }  
> > 
> > Seems we're all happy with the actual fix, while the selftest still has
> > some refinement.  Given we're at the end of the dev cycle, I'm inclined
> > to split the fix here and apply it for v7.5.
> > 
> > Any objection?
> > 
> > Can I trust we won't abandon the selftest if the fix gets merged?  
> 
> My feedback in selftest patches was related to small nits and they can
> come in a separate cleanup series also down the line, I will recommend
> to have the selftests be merged with the change.
> 
> If needed, you can add my Reviewed-by in those two test patches. They
> look good to me.

I don't have David's R-b for the selftests.  Thanks,

Alex
