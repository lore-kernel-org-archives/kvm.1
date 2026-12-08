Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731773;
	b=yT6K97FgRyTTGnRfujBNqElGr026oiAMPGNFV+NWbEz5aU7/b3fHXUTvE0bH5o5rHiB4
	 nD/oKKmOPEpJN/aU5vOwa9+1CE43gQzqizokrIiaxdgc+61AGJyaqH8HMWowuYhassqof
	 7DQ3TFIl7GVswa0UHsQSO8YzB908u9RBzy2ynmwA47Dzc7DfCXmsUYTIXvxqf9MoE/FfQ
	 61HBYdkAPVe24lIip9GXSkTABm59IhuEey3GoPp620vMI1dlJWUo0t01vzlWM68wxU+C1
	 ltohWoGqyvwXLssHH1rA0Q1Jy8PgvGQ98KhK/xPLWcwJ+p/M5XqvdofIYOkdDSatomQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731773;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=csEnZGou48W2n1lQduooz8KUj68uG2wX4+piiREzhOY=;
	b=NSeM4qIHHJkVvkLSwQw7SI+w+OPrxUC6Wu2wqurI4WQ4MeNNZQpgDKi46nVK5emhg68V
	 jATWZ0sZrsjs6x1iFUIiGXpXhNINTZZ1nAeBhXW9/v3SOGxh0mKxV+vF8+TH87nikaLcB
	 nH9MZp8T/PR52zmjDTks2rroNGOtNau3NyVUTyIHfDfkJa8Eap0LQJUDClyH2Vw1gl9TC
	 1yaKjJ3KE4bLKnCd9kIsugrTFGBeOOaPQi9p75YrXxt/u35n6E9/qIeaZwZ7CrJpi2Tzt
	 SNnQMAl+ZDj62qT5PP+y6tMwPnl74mr9j0ZxNC6R+ZhgDbDOPBipfEJ8Dora28XH02Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YcztWJIj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C19B606A31D;
	Tue,  8 Dec 2026 12:09:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YcztWJIj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA2481F00936;
	Tue,  8 Dec 2026 12:09:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796731772;
	bh=csEnZGou48W2n1lQduooz8KUj68uG2wX4+piiREzhOY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YcztWJIjHoa+NeSXap0nwX8Ol7bbuS07ghUcEehZC4/0T46mwtxDWhKiXOtx9l/cN
	 67WVB6fyrBecW2w7iUDHTlqJrtoXlH7FWL+H0/sKDi1t8JIgJaqU3zC9g9ZH6jKAQr
	 +T7isb2y1zFN6HWQ/3KRCJOROEIrzSxCC2rWJlWHPJMZe15aVUdnKVkPm+AvO0arqE
	 nOamRw410I/B9TeBcvnc9yyAZDOfc3qJUECNLdWHoxA8LCKM5vkt71xcLpKlGAy2YS
	 9ePug0+3grVYie8UlQkVh3pzDoPPu88oNTIl7zJkwZ0GTVsA2ppKBLEIbVk54fskjJ
	 tYDyopQNrCfzQ==
Date: Tue, 8 Dec 2026 12:09:27 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Ritesh Harjani <ritesh.list@gmail.com>
Cc: linuxppc-dev@lists.ozlabs.org, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Venkat Rao Bagalkote <venkat88@linux.ibm.com>, 
	linux-kernel@vger.kernel.org, chleroy@kernel.org, Michael Ellerman <mpe@ellerman.id.au>, 
	Nicholas Piggin <npiggin@gmail.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, 
	David Hildenbrand <david@kernel.org>, linux-mm@kvack.org, kvm@vger.kernel.org
Subject: Re: [PATCH 2/2] KVM: PPC: BOOK3S HV: Use ksm_disable() for secure
 guests
Message-ID: <axfylkW0wUOBPu0C@gremlin>
References: <7510ddb55a34e8a669eb7c2624d652264701bfba.1794537345.git.ritesh.list@gmail.com>
 <0500fbfbb98776091c89584155368610095b4dd5.1794537345.git.ritesh.list@gmail.com>
 <aw7bdETexi6sYIdb@gremlin>
 <ld60uv4f.ritesh.list@gmail.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ld60uv4f.ritesh.list@gmail.com>

On Tue, Dec 08, 2026 at 12:17:12PM +0530, Ritesh Harjani wrote:
>
> Hi Lorenzo,
>
> "Lorenzo Stoakes (ARM)" <ljs@kernel.org> writes:
>
> > On Fri, Nov 13, 2026 at 08:21:14AM +0530, Ritesh Harjani (IBM) wrote:
> >> Pages of a secure guest are moved to device private memory with
> >> migrate_vma_*(), which can't be done for a KSM page. So, when a guest
> >> wants to switch to secure mode, kvmppc_memslot_page_merge(), walks the
> >> VMAs backing each memslot and calls for ksm_madvise(MADV_UNMERGEABLE) on
> >> them. It does the reverse if the H_SVM_INIT_START fails or when the
> >> memslot is getting deleted.
> >>
> >> Instead of using ksm_madvise(), one can use ksm_disable() on the mm.
> >> IIUC, ksm_disable() was introduced for this purpose itself in commit
> >>   2c281f54f556e ("mm/ksm: move disabling KSM from s390/gmap code to KSM code").
> >>
> >> Also, it seems there are other existing issues in current code.
> >> For e.g. The current code can turn KSM on for the memory the VMM never
> >> marked mergeable. This can happen say for a guest whose H_SVM_INIT_START
> >> fails and therefore the cleanup routine ends up setting VM_MERGEABLE on
> >> it's memory.
> >>
> >> Note: This was spotted and reported in one of the series which was
> >> converting legacy vm_flags_t to vma_flags_t, showing concern around why
> >> powerpc has to call into an mm internal functions. Besides, this is the
> >> only remaining user of ksm_madvise(), outside of mm.
> >>
> >> Let's fix the existing issues and also address the reported concern.
> >>
> >> Reported-by: David Hildenbrand (Arm) <david@kernel.org>
> >> Closes: https://lore.kernel.org/linuxppc-dev/1c0b1368-a381-4b25-bba9-7a4f8e92b764@kernel.org/
> >> Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
> >
> > Thanks, PPC guys should take a look
>
> I also work on Linux on PowerPC (other than filesystems/ext4 area) :)
> But yes, will get an Ack from Maddy on this.

Apologies, not meaning to say you weren't a PPC guy yourself :) sorry rushing through these things.

I meant moreso the PPC maintainers in case there was any objection there.

>
> I was thinking that these two patches should go via PPC tree, however, I
> guess your patch vm_flags_t -> vma_flags_t conversion is not merged in
> upstream yet, which can cause a merge conflict with this patch.

You mean the fix? The conversion itself as a whole is ongoing long-term work
which will take some time :))

Is this change predicated on the fix?

>
> I can wait till -rc1 release and then rebase this to be queued in
> for -rc2.
>
>
> > but I love us un-exporting ksm_madvise() lovely :) So:
> >
> > Acked-by: Lorenzo Stoakes (ARM) <ljs@kernel.org> # mm bit
> >
>
> Thanks for the review!
>
> Sorry about the delay in responding - was on travel last week due to
> other work priorities. Cleaning up the backlog of patch reviews this
> week.

No worries! We're all snowed under ATM I think.

>
> -ritesh
>
>
> >> ---
> >>  arch/powerpc/include/asm/kvm_book3s_uvmem.h |  1 +
> >>  arch/powerpc/kvm/book3s_hv_builtin.c        | 26 ++++++++
> >>  arch/powerpc/kvm/book3s_hv_uvmem.c          | 69 ++++-----------------
> >>  mm/ksm.c                                    |  1 -
> >>  4 files changed, 40 insertions(+), 57 deletions(-)
> >>

--
Cheers, Lorenzo
