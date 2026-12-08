Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.218.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796765091;
	b=AHjxm6TUz6nMyuT8nnnxVJOBTZc6njcmfeToESDcYusL3A576dQP3I6lzbUoopNMyNKt
	 RvEMhQCI8K8TxVnHtn7m1Unbj/W39In6ChPTyzoM09YPtZssgaC6pgVmfqsQW6uzTCkvh
	 e6aGA2r9Klz4CPoCvGXvjb8pK8EqxZUyEGD+Yzw16NP9VreXgAJAbmo+mPYmhG36A/ljk
	 utMZTl76DaiDm2OvxaixAf2wzm019hiXCok20fdm8+3IbH/37RFu0UcgMJQWM1+Tn/WJS
	 ctEP3HnZ3p9orsOLR6e8S9ZIj2i4YKf1YwDjZpWTC7geEUQqkcdGPKTaemxRQQPxzgw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765091;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FvupitPVbsRbUV1/33jAurX1gO8DLtxMa5O1xxY/r/w=;
	b=Day+bk5/BcadOjiqw3+n8xi4eM233EMXSXgIBlEgiEQBwIZQqp2IOa5No8bB0eNvoKad
	 NbYocy5viql6QRbfFI2z6VpwD4BGnLtsqIZoogNHGcM7ZiwFiTryKt+I6y/jmJKfT2Vnf
	 myypm0L8zIMSSVxMZcL9fiC+/vQHXMG7SKAb6KY8By1Di6F0k57WswL6XzNntByX+N4fh
	 g8t2GsDf1lLnoKQqlwZih/I16EKF/K4AhEKW1E+259Rn89EzkVpU0bO1/IhT2V0HeUZaX
	 MVIMJMwLfWolmAqCnjNZ/Mtmld7II5wdDLsmc3YOV7ctR6zDvd4roYSEnKRSzKu1Biw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="mV/58O4n";
	arc=fail smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BE6B606A330
	for <kvm@vger.kernel.org>; Tue,  8 Dec 2026 21:24:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BE6B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mV/58O4n
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c52640e8b95so32782866b.1
        for <kvm@vger.kernel.org>; Tue, 08 Dec 2026 13:24:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796765090; cv=none;
        d=google.com; s=arc-20260327;
        b=jtimb55x/L1YAQES7IRrF9H9Hcv+4yvR0VXoBRJNRQQ4IEvJbifqUIDyvlHHRIYHnZ
         KnWMcCImIKzkdrJ8Nxu/FSslrdflTa4r3gJ74DMalEB3YoGtyiybndToXDw58/nWixOu
         Q1mcRge2vFjtwc1SLSL68X8RloO1d+stQ6hVvv/G/F+FI9SGNsJPWx8jsVvRZ6qASIlk
         KZedADK2PdTbXvLBO6dbtqsTbcSXuizmlYbOF09zXKfh4jpSN73j8P00rDeaUC7uVE4q
         ce/t6TxOK80yHyJ2AjZ2g2/F3VsVLriaIcvmFaxV6saUKtmaoJ4GvtMTTZW+vfi4FQJi
         RxVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FvupitPVbsRbUV1/33jAurX1gO8DLtxMa5O1xxY/r/w=;
        fh=Dr2m+nV1FKlU18vxz3bRdh0FFWvHn/ROUo8cPeSDCm0=;
        b=WiDApoFi5BQUMu7S1wMjaesg5WwYbDEkh98DpgBL+Bi3l/WvtkoN3HVND0/i4oPQzi
         QhiwAYSKISrxB9DzKY4uupvr1EnDBio/oQirKUYBSUwJIDLjNqh6MRxeV+F7CgaiL3rV
         KCB/12RnbSL41jJ38YoTke5HJ6jQsGPFBHOrvTO3xS0ZpVweufRrn3Z5gEAfK+YDUCHP
         VMgpVORE1K42DttkL1OUkhtf/e54syITClyyUHK4y32hHfHD/rBZDgWxVPDeWnvc4D0S
         hOIVbJenC7Hn45DWCFqzzRJU/qR/wZMqA/xcoNfff5F6/pXRMPS9rwGlBYTyeCu0uvJ/
         nOvA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796765090; x=1797369890; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FvupitPVbsRbUV1/33jAurX1gO8DLtxMa5O1xxY/r/w=;
        b=mV/58O4npZvxv1CXqrqOT/Yuc2Px6nZfCjCxZIdbVvasfkK+s1FvKnoGJ0oMRkvA9p
         /jdb9oklvcIf/yHoYQEhnldVpUbUnRDqnliaEZq0GpHuzZZM76rz7eT2IRt+JoPs+/ty
         /DsJC0L280VijmwajRvN5nUm9ccE0pTOdTnG3VvhxpGP7YHWTfrkLPWo8I8Cz6LgPbnb
         N3ol6CBZEAChMjJV8ahQVSRlZ/VcQqgRAC2wMZJiE6Mz2myWNviaUeJ6qu3R632jLTJW
         Van/JNYJudemcMVfJ2qrQ9YkBCjE1qJEU7czrUGbeaNO82O1ycdjHS/ZTWKTrEJ/7mG2
         yKdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765090; x=1797369890;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FvupitPVbsRbUV1/33jAurX1gO8DLtxMa5O1xxY/r/w=;
        b=bupICTC43y3JD/zvrfMIlB00ohpblRR9Z50SvQ93xubo34xQ91VKUvJM8k3qbkbSNJ
         eQohG/nPhrwSv8k9qgsnye+ekpqC+x9aPzVFxBsZjjPdALLYe6FTCjX/l9bhEV/b8CDK
         Th5G0dzkxwLd8RYvlC4656dMYJuHklYQD7oRfvgH4/JaCtF3CBKAKqs8N1UVIQ18Lofb
         AGJIrLDkllwBI/mjVyD4NXVuH9GODGfMvZQhVY800yAkMQftcI5yv3czQxtPeIKE5S/x
         0hGxKADG6mlSZ9sPcFjxvu9ruMSBDSeB9dwhrpnqt8B4tZ5CcmcKs7OoMaZjvyV4c887
         7W1Q==
X-Forwarded-Encrypted: i=1; AL+hErHLoD0aCUYpJCnOELFH9nK0sDg/Y19YzjKmLNUPs3fCuN5Y10ETeusalw+/1BR0G/Cf3Ck=@vger.kernel.org
X-Gm-Message-State: APuU4Z8/i2+hL1q8u0U9D64tW1CyUeqM3pr0EFn1NVzh9zUvqvLVQjvY
	iAzHkt/m7aNzyMf6rXp8g0s8im6oPRe9C/riPnhL/omi8UPtMDkZSGc6gItMKz4PJTDkEFlLuB8
	0Epyq1AKLA3QyKjj9vqTK9zoZLFT94WUrcXFtS6KV
X-Gm-Gg: AZFdTZdN1bCwznMkhkRFvDxuFprx+/Qy2ZNu1FILfSRTBD6/ujMvHIZ8Qxt0DqlvbiE
	6NxTScyOqTUBWTxmhJ528Fwosoz76m2ZLNbBE9PnFWN25krexvra0QwwV5cWwDFArsZR9Y5YtZM
	n5U4wwc9Zluqjjtkljy1xJ+voT28+0LeWqS8WsVbvOFVJcU7IoC0gdeEENRDyVrUML/5SKBQM7o
	DBSnJW54fh7COiDpPkTv8ZcrE9kZiQ4vaOOEw47nwo6efazBoi48FSE8m7iGQPVjxI2pVAOcBHA
	kJjfqLJ65EQsDfGdqc5I4AIY7IOBQ1HS6DqyqLxp7VWxM2lBbVTisIDkQMX1+Zpb5apRTyy0JhB
	pD41bhZFNm2VVkmFg41+itcpljQPwHBvzv5WdqDBlLIi+7swnUMDG4WQJPjRqcLaR+UGAae/D4u
	yNXDQZk3G4Imm0MY8yhBL7qnmQelPmiyy2hpBJ5xsMz/U9Kozm8jtybz5pOlXCpx0E1MC6/d/q7
	6BMmZRybENpAiFaylru17tq9y0OmgDwRSk8UYv7u7Z6ZK3fcy1p8rA=
X-Received: by 2002:a17:906:f209:b0:c51:268c:a129 with SMTP id
 a640c23a62f3a-c55961bc2c9mr50171666b.25.1796765089320; Tue, 08 Dec 2026
 13:24:49 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261102230445.3993629-1-almasrymina@google.com> <20261102230445.3993629-2-almasrymina@google.com>
In-Reply-To: <20261102230445.3993629-2-almasrymina@google.com>
From: James Houghton <jthoughton@google.com>
Date: Tue, 8 Dec 2026 16:24:11 -0500
X-Gm-Features: Aa3M54p5E0hOfDb-HDMW5r35CiLfuLIF-ueHHfhRHXL6o7GTysS-0Nzt6DwWulA
Message-ID: <CADrL8HV6QRTzGfQTC-CPU1z5690mcLSaV2Fz0Rhgbk0ODW9uyw@mail.gmail.com>
Subject: Re: [PATCH v3 1/3] vfio/pci: pass FAULT_FLAG_WRITE to vmf_insert_pfn_pmd/pud()
To: Mina Almasry <almasrymina@google.com>
Cc: Peter Xu <peterx@redhat.com>, Alex Williamson <alex@shazbot.org>, 
	Andrew Morton <akpm@linux-foundation.org>, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	David Matlack <dmatlack@google.com>, Shuah Khan <shuah@kernel.org>, 
	Kevin Tian <kevin.tian@intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Raghavendra Rao Ananta <rananta@google.com>, Vipin Sharma <vipinsh@google.com>, Alex Mastro <amastro@fb.com>, 
	stable@vger.kernel.org, Ankit Agrawal <ankita@nvidia.com>, 
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 2, 2026 at 6:05=E2=80=AFPM Mina Almasry <almasrymina@google.com=
> wrote:
>
> vfio_pci_vmf_insert_pfn() is the only caller of vmf_insert_pfn_pmd() and
> vmf_insert_pfn_pud() in the kernel that hardcodes write=3Dfalse instead o=
f
> passing vmf->flags & FAULT_FLAG_WRITE (unlike drm, panthor, and mshv).
>
> On x86_64, normal MAP_SHARED | PROT_WRITE VFIO BAR mappings usually mask
> this bug because vma->vm_page_prot already has _PAGE_RW set. However,
> when vma->vm_page_prot starts read-only, insert_pmd() and insert_pud()
> with write=3Dfalse install a read-only huge entry without calling
> pmd_mkdirty()/maybe_pmd_mkwrite() (and similarly for PUD). Subsequent
> write-protection faults enter wp_huge_pmd() or wp_huge_pud(), which call
> vma->vm_ops->huge_fault() to upgrade the entry in place. Because
> vfio_pci_vmf_insert_pfn() passes write=3Dfalse, insert_pmd() and
> insert_pud() see !pmd_none(*pmd) with !write, do nothing, and return
> VM_FAULT_NOPAGE, causing an unrecoverable infinite write page-fault loop
> and host CPU soft lockup on the next userspace or KVM guest MMIO store.
>
> In practice, vma->vm_page_prot is read-only on a writable MAP_SHARED BAR
> mapping in two situations:
>
> 1. Userspace soft-dirty tracking (CONFIG_MEM_SOFT_DIRTY) when a process
>    such as CRIU (during pre-dump/checkpoint), a VMM live-migration loop,
>    a memory profiler, or an unprivileged process holding a VFIO device
>    fd writes "4" (CLEAR_REFS_SOFT_DIRTY) to /proc/<pid>/clear_refs. That
>    clears VM_SOFTDIRTY on all VMAs (including VM_PFNMAP) and calls
>    vma_set_page_prot(), stripping _PAGE_RW from vma->vm_page_prot for
>    subsequent huge faults.
>
> 2. Architectures where shared writable mappings start read-only for
>    software dirty tracking, such as arm64 without hardware DBM
>    (CONFIG_ARM64_HW_AFDBM off or FEAT_HAFDBS absent), where _PAGE_SHARED
>    sets PTE_RDONLY | PTE_WRITE and pgprot_noncached() preserves
>    PTE_RDONLY on MT_DEVICE_nGnRnE mappings until pmd_mkdirty() clears
>    it on a write fault.
>
> This bug was found by code inspection while auditing huge_fault handlers
> and reproduced with a VFIO PCI selftest on a 2 MiB-aligned BAR mapping
> after writing "4" to /proc/self/clear_refs.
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
> Signed-off-by: Mina Almasry <almasrymina@google.com>

Hey Mina, looking forward to a respin of this series. :)

Feel free to add:

Reviewed-by: James Houghton <jthoughton@google.com>
