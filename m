Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268601;
	b=qx8RHzGWjlJFq4oemdWEJMJsedxU5/pclGBYqmuCauB21m8JmGo0+bhKgu6SWn8kFatj
	 brK5bFWylcBYLU0fm07/DUcoM8yA4vPEGSIT3jVVNtT+3SOy/O7DIfgh5IGrB807CvdC6
	 6xRagP+wZOLAeEgPhAYtMYl2Klu/KPnMiTQ70Bc4efi8n5/JLmL7fLx3Srv6IUCQGyliz
	 cgY4oUx97XO3P473BUs1fPbUdYVL6slo378FeQcegWrhsZkT4v+/Mvpzbs3wP+RK8i0hd
	 2FAdjG1XhICeAM15b6nZFHe+pc50IO+uwlpjMaahrCsgkP+004UX/gyRhuQ4F5rOsqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268601;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=tmrLlVKZxJSmnnhcVjN9rQO89gQTSkUQdMlP+0eKUg8=;
	b=OrRhMEgB35SHWrBK72pet6ZrpUJmsh2efz9bLRa4L313LZuj7jX2382hXHQ0GT8TSszV
	 5H7R0VS5JjCbS+pdiseA9qTY2Dqy1a+qi7Ymn+LIyFhzpraTeYWLYURYDvAC03NhyRJ+5
	 IF4kSpLXdWqtD5EBaF/H08VP2BddSM/yiSjstCtIE38TGfle5v17NgpOpKUtXUfAbdqeG
	 YOe7o2xJVuGHXvQRNboTenrvqEAZifsi8sBK8PUVnkNl0HeT5JeIP8dm4bbx3vEp/HTDH
	 0A7Y+EsZssEl7QZOqPxXtzG9RfjBo9KAVStyaixENXZgzEiZw7B5eFAx+EuSeyll+nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OAw8OBWZ;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rijG5YSj;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73E21606A686
	for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 17:16:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73E21606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OAw8OBWZ;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rijG5YSj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797268599;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=tmrLlVKZxJSmnnhcVjN9rQO89gQTSkUQdMlP+0eKUg8=;
	b=OAw8OBWZfkuctgmt5WZQfDp8elVp6V30R5/pVvxSaNlGbOGXRtKAExr2k8XcK/KFPvWLEq
	6+ZRQ0x3ucYnfb7t+lb2PLMWl1OP6Y3LCltOSrlRdcNXbHl0fJTIriLqXkPZOrm9BwQrtw
	YtBNYCCehI7uP1CO1+EVH3zKJWT1MpY=
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-228-3QP8nEZGObugxQjWGFa19Q-1; Mon, 14 Dec 2026 17:16:37 +0000
X-MC-Unique: 3QP8nEZGObugxQjWGFa19Q-1
X-Mimecast-MFC-AGG-ID: 3QP8nEZGObugxQjWGFa19Q_1797268596
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38a3b2cd6aaso193249eec.1
        for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 09:16:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797268596; x=1797873396; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tmrLlVKZxJSmnnhcVjN9rQO89gQTSkUQdMlP+0eKUg8=;
        b=rijG5YSjivtcKxIHtn4wJBQXedUCapz0cakjfM+IgP7EdgkmNd+e5q/9PRNJmtGbfw
         jMzKSgi/MizmZjpsIovhOH1hwM7xi6HTcMb9YJqG+3Luwq8VvPrfEWQ35b7hLDlCnO2y
         bjVuZneY0qZ3vPT1bIFbxRnheQ29p153qeH03AX3KV5X78Mf9KYHbYugHYYdK1R4xH3q
         Ot2+9//+ghBzzASxZfyILvTLWjaNZpFYggwAaEsIWMFDCWDN/P+f5I5zUd/J++2F85ct
         kn2q+japT3CxuhXitjHhCCRmq6s6FiO8BMzJevmv2ecwdmdInhI/WKK2H7/6WW9ioW1V
         XGcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797268596; x=1797873396;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tmrLlVKZxJSmnnhcVjN9rQO89gQTSkUQdMlP+0eKUg8=;
        b=BhiODFq083y2HHlXtplKW19DiuQsy+gKyQEDHXumfhXBJa4IWxoRLdwhX2gPLFd/VE
         bJuAlO9fP1kP8/N0lAS9Etg80QeNPmaa/ZJNduOV1TOCfOzFDrcl5Xf2gmS77E62WcXS
         EYYjr/fPNY5HtMB9XkFp18fbJbjWs8TwLfjbwNVIC+NToR3R08FuVuKQq8XREcCkOR7H
         se7Z2Lv+VBn/Dd7k2rNzYTc0+Vxpc70/n8bfyg1GaDMknFFxtPpDFFqC3U9bY48ETk+N
         QKeBIMjqWsjkDqliQFI2ow+Bx5DSbV8IWvS053s5yZv+lIGeW2pRot5/LebZhS6rQxvg
         xT2g==
X-Forwarded-Encrypted: i=1; AL+hErFzj8Q/CwQnUJGX9ciGI1pUNS1PrCpUpwyV5zR2rg9nNW112LN3OsLH+sdDnNMKtCA7XqM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNms+xvBWo9aEJ1yzHKijlMk1taaIYmZ8W9ChdH9cynLMNdF5/
	3y//HD8BROOHdetHWbHl+EHdnZ5vCC8/INW3IIntB0FdDEPJIThCH+mdrqQCC0Yo9JcgXlf5a6x
	NaThMM7oPdyBa5AhMl6dZV+Yp2WgKWYV7VayvQKZ/rLDPk2Xw36uH6w==
X-Gm-Gg: AZFdTZeFcUwmVf3w2x9n+01t9jH5DUfslTuvZWrZ1yYP8yxYfBXBZZqXU42mCIcXRjk
	3ChGJp3Scy+RozAXqyKox+FjIaWaXfEI1nNiwE3fIzyp8VoBKBQgeOv6pUNcH0n3T/CTLTmRK0/
	rdq5KqLiAH95SUF3S7kYLgN1kpCJw77YRUNgLv68hY7+PLUk3N9+LlrcHWfbtHsEC8+8vCX0qZz
	hBJDzcqow5aY0dPZ+Ni6ggKgdTaZbZRWr59CGfPAQs8AloR78+0zocgJ/vsfiS4ZIvDz3JpCYIy
	2o1uLlDUjiF7e8/Fhx2l7la1bWV04zrzB3TUJboQzdXOTucjeZqNVRhJT41cYHCQSoskZa/wbGH
	L70ULIqJZH3gvZxul3V/WmV0xz9qhGPIjWylG51kI5IOQ
X-Received: by 2002:a05:7300:cd91:b0:362:fa87:2aa6 with SMTP id 5a478bee46e88-389f5f906b8mr9031582eec.0.1797268595767;
        Mon, 14 Dec 2026 09:16:35 -0800 (PST)
X-Received: by 2002:a05:7300:cd91:b0:362:fa87:2aa6 with SMTP id 5a478bee46e88-389f5f906b8mr9031545eec.0.1797268595046;
        Mon, 14 Dec 2026 09:16:35 -0800 (PST)
Received: from localhost ([142.188.212.246])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7289021sm27554005eec.2.2026.12.14.09.16.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:16:34 -0800 (PST)
Date: Mon, 14 Dec 2026 12:16:32 -0500
From: Peter Xu <peterx@redhat.com>
To: Mina Almasry <almasrymina@google.com>
Cc: Alex Williamson <alex@shazbot.org>,
	Andrew Morton <akpm@linux-foundation.org>, kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
	David Matlack <dmatlack@google.com>, Shuah Khan <shuah@kernel.org>,
	James Houghton <jthoughton@google.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Raghavendra Rao Ananta <rananta@google.com>,
	Simon Song <xinmengs@nvidia.com>, stable@vger.kernel.org,
	Ankit Agrawal <ankita@nvidia.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Subject: Re: [PATCH v4 1/3] vfio/pci: pass FAULT_FLAG_WRITE to
 vmf_insert_pfn_pmd/pud()
Message-ID: <ayAkcHX6GzG3hU2a@zhexu-thinkpadt14gen5.rmtcaon.csb>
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
Content-Type: text/plain; charset=utf-8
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

Reviewed-by: Peter Xu <peterx@redhat.com>

-- 
Peter Xu
