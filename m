Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797878553;
	b=t4REmmN9s5lApXd+AiP+l4At6HRQApF/SqslmLl9gh3uuYh60WLV38wWQqOtbyf6PiLr
	 2mJiV2Pk+ddr3izvZY3RWQXT7jzAVRQ0LRLdKqfjlymuVNYbc4AqXpyVJzsM2gj8THdTu
	 OyPe5jWXfF9OguAV3GJYPsIqLVS93j5pFOFfWxghSoMPSVGxMhTzQfcTsqCmyPbIcRAA0
	 SAFVUSOq4M+RGlTUS0jNSOf2t+Ags2RZMNCUHcuWzkJFNQzNSCBK3tjFZ2sT+C9BPa2qP
	 APaIzylmT3mJ50uMQtcqnrwAbdV9YH/Q8EBwEzmddf7heBXBSGIn4ibGbOvB3jeLgCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797878553;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:Cc:To:
	 From:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=znbcLD3z9QASJmyrwcqZUXl3eYh4Li2zI3EpLdFa9gA=;
	b=u7YwwScNBO71iDWdkE8VqIxNGhW5GGfepSFmyNntrFJu1569IEP9Fxpo/R6hhP8I+5S6
	 OvsA6hr9CZ1Ghz/Lc1C7P3G/1FpzKGDN1YSk4zBZpxoclL/l0+kNKC1i8Xu2NE9bBHM50
	 v6kX6dp/XX/FZ/gA9inrngvdqCpvjEWX+b0BUv3CFAK/RlAR0PbZLo4MF1fXoIwn9s/rF
	 xM3wxj1e9vpb9FY7aafd+ak6q4r9547VRCksmwQdLL3QaB4FzRARCfYpEvL9B+ZrNSqDI
	 +VhWj/AfD5oDjmvy3ZtK4t4iDXE51tyhS+mqA5/Nh9oEfJlmceOLkSbCCZtn9mEhREA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=upGQCeQC;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 217AE6072A12
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 18:42:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 217AE6072A12
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=upGQCeQC
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id EC62FC10B78
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 18:42:50 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 90E9560360;
	Mon, 21 Dec 2026 18:42:31 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id DB4FB103C1A6A;
	Mon, 21 Dec 2026 19:42:29 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797878551; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=znbcLD3z9QASJmyrwcqZUXl3eYh4Li2zI3EpLdFa9gA=;
	b=upGQCeQCYVpbmiU2tEKbsbVTDa/5Ohc9u8sotpKnKON16lBw0EBGN6hMC9WHBGHcWfmXSO
	cdxPdhx2iLYLA5CkQjA6OegDzXCo7T1Fn/mnA4/9qQ9jIFoaKQvI8+RjfOZuUebKYL7YF/
	n2jpDdzqEuXhGi7Lwkm5e6iU9E7IJR4oHWYaQPpLIxpaq3QJfS8iDfFLQyRGdnxGWcTlia
	tO6gmsW3L9KYcbg354MP6ICOf/eNSXKHbFUbRL9jbT3ZYyjW8WEoN95Ml1SRRgH2c2Jukn
	uQajoHCZ8jVDNJOWLhvEuyic482lM9huMZiO492JrxX2TgQ9Tg/ymoTxf0bCFA==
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
Date: Mon, 21 Dec 2026 19:42:29 +0100
Message-Id: <DNQMR7FWHHRN.6DGXZT3ACXAC@bootlin.com>
Subject: Re: [PATCH 17/21] MIPS: KVM: free GPA page tables with free_page()
Cc: <linux-rt-devel@lists.linux.dev>, <linux-perf-users@vger.kernel.org>,
 <kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>
To: <sashiko-reviews@lists.linux.dev>
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
 <20261218-rt-mips-preempt-rt-v1-17-860f28dc63e9@bootlin.com>
 <sashiko-outbox-281683@kernel.org>
In-Reply-To: <sashiko-outbox-281683@kernel.org>
X-Last-TLS-Session-Version: TLSv1.3

Hello sashiko-bot,

On Mon Dec 21, 2026 at 2:22 PM CET,  wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] MIPS: KVM: inaccurate Fixes trailer citing db6b435d731a
> --
>
> commit f3d051a4c43def27b438cf7dfd9dc104bc50951f
> Author: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>
>
>> MIPS: KVM: free GPA page tables with free_page()
>>
>> KVM GPA page tables are allocated as plain pages with __get_free_page(s)
>> but freed with the generic pte_free_kernel(), pmd_free(), pud_free() and
>> pgd_free() helpers. Those call pagetable_dtor() and therefore decrement
>> NR_PAGETABLE and call ptlock_free().
>>
>> Free them in symmetry with how they were allocated, using the expected
>> free_page() and free_pages() functions.
>>
>> Fixes: db6b435d731a ("mm: pgtable: introduce pagetable_dtor()")
>> Fixes: 49f599666420 ("mm: call ctor/dtor for kernel PTEs")
>> Cc: <stable+noautosel@kernel.org> # no one noticed (?)
>> Signed-off-by: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>
>
> [Severity: Low]
> Should the Fixes tag for db6b435d731a ("mm: pgtable: introduce
> pagetable_dtor()") be replaced?
>
> That commit only unified the existing pagetable_*_dtor() helpers and did
> not introduce the destructor calls or the allocator mismatch.  The
> original mismatch dates back to 06c158c96ed8 ("KVM: MIPS/MMU: Convert
> guest physical map to page table").
>
> If citing the destructor commits instead, PGD/PUD/PMD destructors were
> added in d95936a2267c ("mm: introduce ctor/dtor at PGD level"),
> 55d2a0bd5ead ("mm: add statistics for PUD level pagetable"), and
> b2b29d6d0119 ("mm: account PMD tables like PTE tables").

ACK (not that it matters much).

Thanks,

--
Th=C3=A9o Lebrun, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

