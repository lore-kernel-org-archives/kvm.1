Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797542737;
	b=NRKv182krOCjSmdmwxhHSepO9TXeoFe6HPdJmm307LM6+s+QoMO12dtjeDLd1cXzr7ws
	 Mo9hHfrZqVvXnPRq2aIEmfIEZV3F2Fqi5XqtaVfVkgplW1okLpGUGCSg1nDuIgPhRMnxo
	 5hrz+nGw03ue0kCsCZ+OmKGFCKAJ8+T8jVrMxtXKmH9bfveuWCcrOngIBLBXQ1ep5r/Tj
	 OvTPGBVKP4OxcA2AApmi/5jXU0oWAXPJ+SwAsBdZVOPJ/QCxcfB6+TydH+20qtV1lopf9
	 7l0ZiHjEoe3ViTSWx0AwcpUu2Q6ZychIY9kmfrA5n8KgfuuwvMah1YPkLx6qU1SgOZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:Cc:X-Mailer:References:In-Reply-To;
	bh=f+mtmrIIn8w4MmfArqQtSAstHmaYEm2SFjZ1hjdCUvI=;
	b=WWCGyJl31FOlpnGz2koipiElb6cN4PBr1Eu//VidnkyK/La2K4haGhSiE9fQn1UiGc2B
	 FtDFxQZvYXsb0ji81Hc23rWXyp+2zHh9T9Gkn/Yv60Fvnkhm5jQR9d5sFIp0aVbhGgVLK
	 zm+ieE6VWXULURRpdYBed5bcSfBVqyseuTdchzRKkb2hdw7j79MRS/jPeJjcbyBlmFVNm
	 vLoqx1HTA4UJ5wIIGlWmwyy5Cdeg3AHnDbOWvFdo/fSJi2+UJzRU2a9S38Vi3r1jsd04+
	 vP5kBcdJQXHD0Z6KbFtfCJguWt/mUUHoY76VL5j5nc5DRuCZK+lfQM06hUhepiBXb6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EO6lgfla;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD848606A32C
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 21:25:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD848606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EO6lgfla
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f037bc348dso8520225ad.0
        for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 13:25:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797542736; x=1798147536; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=f+mtmrIIn8w4MmfArqQtSAstHmaYEm2SFjZ1hjdCUvI=;
        b=EO6lgflaewfwpWoX7RTarc/K3NFXPPtcBzU6V95YNeQ3SLkRnbciT7fZ2ueJXobPF0
         hQZEmy/lOp3ZSRnJTY6o4puzPYpR8asYIPVe2rtvKYvZUyiAXtBHszXNHw2tdCFGfGgD
         TVbno+JrWqRjZnQXo7BgwNCYALt2GOrqNnYO2nKvauv1+pNzAE5aH6ODbtEbyU1uh587
         oXxlChlOpUgjPdGagpESG2cbz84ueGpMzaWN3VE62zmK1SNAXdQHfdcMqrErQ6sAOea/
         eWu8jmp5JsZsWDgAK0ClC6YN+Gx9ZVPZ8xZmGqJ5sKyhgCwuMGvoqz1+f3j72+SZUnxC
         LA6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797542736; x=1798147536;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f+mtmrIIn8w4MmfArqQtSAstHmaYEm2SFjZ1hjdCUvI=;
        b=r5JKj3e1/8LwUsUWCxBSTxOd7IA/T9eTWRDw7aftDibvNt0iGjnMytaoHC9NIL4mBg
         TD9POi2CigRI0NgWIA1k3M+JlpO4TpKvH8OFLqOnPkb6gW9AsNoJh0eFkXnL/EcoaTRc
         C3ifK/giacwTYxq4MBBrGb4XtHcatW3rBaSTMp1wQR9WntU+6G7EG/Kp5obj9TKE8+7W
         Pqlf9bZU3Kv+erfACbI82/qekbHZSUEkxmInybHzlJizLbsbHNplKfSvjq9NpBwmvYx4
         oprBzId5lUxcYrl23++G2z4ornxMRF9d34W1fzjSm0L+afk56o5c9p1CnfHPgwhX1Igu
         HYgw==
X-Forwarded-Encrypted: i=1; AL+hErF1DxfNNHzwreoAtsmAWHsddZu8jACYOr493xpctf6RC8Gvve5FkPEjSmZ6+2+dd02Xyvg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJ6yqEtlDOsO7+jCf/z3/T29VAjczsllBiu1boWjXDIF8k6mhQ
	Lz8bOZrDZlIGSxdVFzQCLm8HtlePGBzS8q3yVhplvAN39nLw1KSLqEY3EbBxeMgQkA==
X-Gm-Gg: AZFdTZfVltPRzzZ6Z+pC6xXnqf9+jlFs5D7QwCnrEl+QPn+/1NETsGLvlne/V/z/s8G
	HGQ27tVdXiyFXOFsQNbSy+eeOj1RfqrgWqPz+TU58L3HtoQjqWbPeUHbr1nDgU2fm4kZUNkPWq0
	XV216XOxjLcNcg33TT206ae/DcOMg7NsarobBcL9hDU6g75UaIDT6t5H1TKvW4RU6zM7jSAoe33
	GE+8l3nzA5HXR8PkqeBj6FVM+GhzMrwnyRjZTxkgHGMiUbaFMaxYoo+NxsR6zxUCepVH7QrBjv4
	sQUFyhNr9noFboTw82TnPVMeFe/I1N5nWO1Z18yUBBkLs9OI3jf9s2kf4pD3an7fh9XAEhvvkxz
	vrITbZ+gtGpkdlgqvbYGqjQ0rSd1SiNFEWpiZJzRcGHEBISB1W2iFWbzXV0+dXVh1UsmSuux9G+
	xQWqvSecSB2eBml+NEJkQXLITuGbDuTajTiTY15WOMjSfzkQG4VJ1lMhRSAYViy7hZzupmJzhXv
	OkEyoSzA/ARKx6RnDKdeSSudQq4QpHhqf/Q9w0jvn+NqOg4QfQjDP3U6fVQg5ZnGpihZpCjCujx
	Hol5Bwb9EffjnD/zKxZXbrI2jnhOrRm6XNZ/ilBukl5Mo4nP6fDwwekTrHMs/YutPmw6UFKWRle
	Ka6KGlgPLbA==
X-Received: by 2002:a17:902:f792:b0:2f5:33a4:4671 with SMTP id d9443c01a7336-2f56b692cc5mr802555ad.52.1797542735506;
        Thu, 17 Dec 2026 13:25:35 -0800 (PST)
Received: from localhost (33.79.127.34.bc.googleusercontent.com. [34.127.79.33])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a56d11sm82262935ad.33.2026.12.17.13.25.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 13:25:34 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 17 Dec 2026 13:25:33 -0800
Message-Id: <DNNBPVNBB9C9.C8HJEKDYWXVK@google.com>
Subject: Re: [PATCH v4 3/3] vfio: selftests: Test BAR write faults after
 clear_refs
From: "David Matlack" <dmatlack@google.com>
To: "Mina Almasry" <almasrymina@google.com>, "Alex Williamson"
 <alex@shazbot.org>, "Peter Xu" <peterx@redhat.com>, "Andrew Morton"
 <akpm@linux-foundation.org>, <kvm@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>
Cc: "David Matlack" <dmatlack@google.com>, "Shuah Khan" <shuah@kernel.org>,
 "James Houghton" <jthoughton@google.com>, "Jason Gunthorpe" <jgg@ziepe.ca>,
 "Raghavendra Rao Ananta" <rananta@google.com>, "Simon Song"
 <xinmengs@nvidia.com>, "Matt Evans" <matt@ozlabs.org>
X-Mailer: aerc 0.21.0
References: <20261211190049.1029532-1-almasrymina@google.com>
 <20261211190049.1029532-4-almasrymina@google.com>
In-Reply-To: <20261211190049.1029532-4-almasrymina@google.com>

On Fri Dec 11, 2026 at 11:00 AM PST, Mina Almasry wrote:
> +static int read_hpage_pmd_size(u64 *size)
> +{
> +	unsigned long long val;
> +	FILE *f;
> +	int ret;
> +
> +	f =3D fopen("/sys/kernel/mm/transparent_hugepage/hpage_pmd_size", "r");

+1 to Vipin's suggestion to move this into lib/sysfs.c, following the
sysfs_*_get() naming there.

> +static int read_vma_smaps_info(void *vaddr, struct vma_smaps_info *info)

[...]

> +static void clear_soft_dirty_refs(void)
> +{
> +	int fd;
> +
> +	fd =3D open("/proc/self/clear_refs", O_WRONLY);

Same for the procfs accesses. Move read_vma_smaps_info() and
clear_soft_dirty_refs() into a new lib/procfs.c (with libvfio/procfs.h),
alongside lib/sysfs.c, so other tests can use them and the test itself
stays focused on the fault sequences. Use a procfs_ prefix for them,
like the sysfs_ helpers (e.g.  procfs_smaps_info_get() and
procfs_clear_soft_dirty()).

> +	/*
> +	 * clear_soft_dirty_refs() stripped write permissions from
> +	 * vma->vm_page_prot on the unpopulated BAR mapping. Fault it read-only
> +	 * first, then write to exercise in-place write-upgrade
> +	 * (wp_huge_pmd/wp_huge_pud).
> +	 */

Don't refer to specific kernel functions or struct members (e.g.
vma->vm_page_prot, wp_huge_pmd(), vmf_insert_pfn_pmd()) in selftest
comments. They will get out of date as the kernel changes. Just describe
the behavior being exercised, e.g.:

	/*
	 * Clearing soft-dirty write-protects the BAR mapping. Read from the
	 * BAR first to fault in a read-only huge mapping, then write to it to
	 * exercise upgrading that mapping to writable.
	 */

Same for the comment below about zapping the mappings and faulting with
an initial write. Referencing the kernel functions in the commit message
is fine though.
