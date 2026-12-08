Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796732875;
	b=vYWOepLI6dgD3Ngi43h04q8RnK4nUjh6cCdIMd6ak3Iqaqe16mAoxYWt+7WOzDPsE2Be
	 1huso5DV/up8HYMUYqoRlLbFlGg5F3X2Ux2TVxJ+OTU/wmcIwBh65lVDV67SeG1TaSnl9
	 bzIEY7h/5TMsOQfbAbOgMFGzODE9heK/Ga6/h+KkIgrtWkR1mmeBSwA5aKB2tMJ77BIhO
	 CXcxo8eVPuI5G3/CIL8NR1ZtQrechkchY2NJ27gOhOFOxHZcCkanI2gkRk4yGgIJmFHuK
	 vr/X2a9B6lbQntXy1s0nbCY0o6GH+OIGIrPn5gMaFiHkoxYYdQY4hLAJEuqr7ghpDpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732875;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:Date:Message-ID:References;
	bh=jhNtBJPqBKt51yMTuSKMyrTXMdU+VtE1EzXUnt0eVsA=;
	b=zJLUorUqtfqMlLU+LEenLIHAOTOz78nPDig3U6WGkloXcYcGSoeReFj9qmEgzS6UMUq4
	 ZfOFKm+1QuYTDo4COlqbx0MyvIlMJX4E6erDOljPGygMSLzrMIJ74+kCoNu0MroXK7bse
	 PwOpWmyCq3m0vbsM7Un+WWwsGHxftZlTmb2iw8bQJlicYtkHOUXTFJjLeGfeUUIVtH+Tb
	 cau4b5ESMcf4HLT9sU7i/l6z51atzprizze+bdPNoWCnjZBDptZe7DbLyy5NBH7MnSp5I
	 jWo8L867Gv3bw7J8RWrZ0qPAAbvo9lhln6ubi0RxllbVkjWSTvtQY8farQsYwwhU0CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=stT0ThkA;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE7C5606A334
	for <kvm@vger.kernel.org>; Tue,  8 Dec 2026 12:27:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE7C5606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=stT0ThkA
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5d5df1f13so5196005c88.0
        for <kvm@vger.kernel.org>; Tue, 08 Dec 2026 04:27:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796732874; x=1797337674; darn=vger.kernel.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=jhNtBJPqBKt51yMTuSKMyrTXMdU+VtE1EzXUnt0eVsA=;
        b=stT0ThkAqRkbmS4+Q1oub3RZAVrQy4WyN4R6gbJZQtX4h+x9rDAcafJBMK9GvXl4Q7
         gBYVrROjfTYMOha2N1i6FRn2dUtHydNUV5FwWR4afuzDiB1oUlE8dpgggm54lG80apVO
         GnRoJtsZCvirwTl8LpR2I9FPHnd4s+A6CbCx83HeYwH/aM2fo4ejBZbvqFSNgXMeT09K
         C/nllqeBlranw1ZWFRufRLMmretH6Bo7ed+iVwa9B04qjPMmePU8b/dmb9Khx5PQgjKo
         scMsaI+b/cIv8Cta967pauOiDT1R8MwsT/mrFJIyHc04NRpDzyGeVvUW0Aj5kgBcbRVo
         UxUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796732874; x=1797337674;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jhNtBJPqBKt51yMTuSKMyrTXMdU+VtE1EzXUnt0eVsA=;
        b=JD+Hr5/yPIQx6HIgcknfJwCpmwt08uow4NRtl4vqZfPe0XAZQbng157UVZ9Bj96jxD
         KKoC3/vNOIZfdNl4LVqs96PGJpCI8o98AirpOX6txHGd6x2nBWOgWjwWudAajjx1MDzj
         rn+/MCA3y4f2+gWXxgzXQSXtQZkvFaqYaqNkaGgyPrRXIIYeWQ/FMMzvllTBqoCJ6kcC
         bO7PnQzo+Nz950XQ6uysYGdttqM1Ts7wPi+3Q3yDKCM0sKFhPSz0b+EU/6S4oN8WPkxW
         8JRMM9esD9wy6YICekAccJnoVTDailJO+jKCdZG8vZwvqA31n9iOhjzUuT2wGFWSC4Af
         M8ew==
X-Forwarded-Encrypted: i=1; AL+hErGOimUjzpJ6R70Msr9kdzGvS6rB6f+xY8H3w/vxw1E9+4j2ZSGBJmvhol/keWXE798TiEE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/2KZ6MWRGUO8djcl7x+SNcrsszu2y/C1q/BSrPI0xJmZVR6aKs
	/1BMAvZXzi9wYNYZG+KqLlEVz85y1+1zFSkjvtVu+45TpaFnlBub0zMS8MF6Xw==
X-Gm-Gg: AZFdTZeNjr5JmDc5u5kBX7qYEtptssI/8PFbtJYlr1GcpjNjRhHRCU+8/OT5pG6e5Lf
	Z8zQIFm9JFrru1CKNySj7C8onEshMgnPa/E2XP0LEp6EXBXkahnMkmelc3mS8p6vqUCJhvyeaP/
	ppGK6ZHRHErz7NNE2zVgIQpjPqE5RqC9KzihfYnk31eTmBt30e+zLGyPqS3ChpEOhwp8jJV6bpj
	j56ES2QQ/EMm1lWSqTSFTeJd3jOJJT0YJWV7b31RcLa+SiA3wTfK31H3y9ArPQJ8ghSoL/EvqEg
	192nZkNBIkTxSXgcMZot9Y4Z/pExLWNUCTPBuKTt5M5mLI6c5njlEXJFJuBFDOSS4UB68WuR/jC
	jw2NakTS8YfdUM8Y0DhGz3eS8IGydpUAjL7bMk0Sds/X64VdpvgXhG6Dbmd3Upf7WKsy/dYEO9w
	TRusepCwI0aLJOXcysq133LDHFKI4qhqk4gZ6QgfLq0YdIsjYutQVXHZ1YHtuaO33aTsC+3Q4bZ
	i0Cnf44gipHZNWgnfwmGxveOqMyt7t3oMXuGAE4aaRJcP7ICMstLkwg6vB23LgnZr/lDHwFPFeI
	LA3DNp7SlIJlPfIYbQkNaQQqfQA=
X-Received: by 2002:a05:7023:e4b:10b0:1b5:d515:d2e with SMTP id a92af1059eb24-1b5d705ecedmr13107550c88.5.1796732873612;
        Tue, 08 Dec 2026 04:27:53 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5f1e40452sm9222734c88.5.2026.12.08.04.27.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:27:52 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: linuxppc-dev@lists.ozlabs.org, Madhavan Srinivasan <maddy@linux.ibm.com>, Venkat Rao Bagalkote <venkat88@linux.ibm.com>, linux-kernel@vger.kernel.org, chleroy@kernel.org, Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, David Hildenbrand <david@kernel.org>, linux-mm@kvack.org, kvm@vger.kernel.org
Subject: Re: [PATCH 2/2] KVM: PPC: BOOK3S HV: Use ksm_disable() for secure guests
In-Reply-To: <axfylkW0wUOBPu0C@gremlin>
Date: Tue, 08 Dec 2026 17:51:18 +0530
Message-ID: <jylkufnl.ritesh.list@gmail.com>
References: <7510ddb55a34e8a669eb7c2624d652264701bfba.1794537345.git.ritesh.list@gmail.com> <0500fbfbb98776091c89584155368610095b4dd5.1794537345.git.ritesh.list@gmail.com> <aw7bdETexi6sYIdb@gremlin> <ld60uv4f.ritesh.list@gmail.com> <axfylkW0wUOBPu0C@gremlin>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list

"Lorenzo Stoakes (ARM)" <ljs@kernel.org> writes:

> On Tue, Dec 08, 2026 at 12:17:12PM +0530, Ritesh Harjani wrote:
>>
>> Hi Lorenzo,
>>
>> "Lorenzo Stoakes (ARM)" <ljs@kernel.org> writes:
>>
>> > On Fri, Nov 13, 2026 at 08:21:14AM +0530, Ritesh Harjani (IBM) wrote:
>> >> Pages of a secure guest are moved to device private memory with
>> >> migrate_vma_*(), which can't be done for a KSM page. So, when a guest
>> >> wants to switch to secure mode, kvmppc_memslot_page_merge(), walks the
>> >> VMAs backing each memslot and calls for ksm_madvise(MADV_UNMERGEABLE) on
>> >> them. It does the reverse if the H_SVM_INIT_START fails or when the
>> >> memslot is getting deleted.
>> >>
>> >> Instead of using ksm_madvise(), one can use ksm_disable() on the mm.
>> >> IIUC, ksm_disable() was introduced for this purpose itself in commit
>> >>   2c281f54f556e ("mm/ksm: move disabling KSM from s390/gmap code to KSM code").
>> >>
>> >> Also, it seems there are other existing issues in current code.
>> >> For e.g. The current code can turn KSM on for the memory the VMM never
>> >> marked mergeable. This can happen say for a guest whose H_SVM_INIT_START
>> >> fails and therefore the cleanup routine ends up setting VM_MERGEABLE on
>> >> it's memory.
>> >>
>> >> Note: This was spotted and reported in one of the series which was
>> >> converting legacy vm_flags_t to vma_flags_t, showing concern around why
>> >> powerpc has to call into an mm internal functions. Besides, this is the
>> >> only remaining user of ksm_madvise(), outside of mm.
>> >>
>> >> Let's fix the existing issues and also address the reported concern.
>> >>
>> >> Reported-by: David Hildenbrand (Arm) <david@kernel.org>
>> >> Closes: https://lore.kernel.org/linuxppc-dev/1c0b1368-a381-4b25-bba9-7a4f8e92b764@kernel.org/
>> >> Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
>> >
>> > Thanks, PPC guys should take a look
>>
>> I also work on Linux on PowerPC (other than filesystems/ext4 area) :)
>> But yes, will get an Ack from Maddy on this.
>
> Apologies, not meaning to say you weren't a PPC guy yourself :) sorry rushing through these things.
>

No worries at all.

> I meant moreso the PPC maintainers in case there was any objection there.
>
>>
>> I was thinking that these two patches should go via PPC tree, however, I
>> guess your patch vm_flags_t -> vma_flags_t conversion is not merged in
>> upstream yet, which can cause a merge conflict with this patch.
>
> You mean the fix? The conversion itself as a whole is ongoing long-term work
> which will take some time :))
>
> Is this change predicated on the fix?
>

I think this Patch-2/2 will cause merge conflicts with this change of yours [1].
Since both are making changes in the same file to the same function.

Since your patch will go via MM tree and this via PPC tree, so I thought
maybe I can wait for your patch to land in Linus's tree first.

[1]: https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git/commit/arch/powerpc?id=73ddf791f24945b66114d520a33935548524d111



>>
>> I can wait till -rc1 release and then rebase this to be queued in
>> for -rc2.
>>
>>
>> > but I love us un-exporting ksm_madvise() lovely :) So:
>> >
>> > Acked-by: Lorenzo Stoakes (ARM) <ljs@kernel.org> # mm bit
>> >
>>
>> Thanks for the review!
>>
>> Sorry about the delay in responding - was on travel last week due to
>> other work priorities. Cleaning up the backlog of patch reviews this
>> week.
>
> No worries! We're all snowed under ATM I think.
>
>>
>> -ritesh
>>
>>
>> >> ---
>> >>  arch/powerpc/include/asm/kvm_book3s_uvmem.h |  1 +
>> >>  arch/powerpc/kvm/book3s_hv_builtin.c        | 26 ++++++++
>> >>  arch/powerpc/kvm/book3s_hv_uvmem.c          | 69 ++++-----------------
>> >>  mm/ksm.c                                    |  1 -
>> >>  4 files changed, 40 insertions(+), 57 deletions(-)
>> >>
>
> --
> Cheers, Lorenzo
