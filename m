Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797532754;
	b=QFTEHi5zzQ42xC6vZAG4/LXJqzyEAsJy+D6Da62H20Y6ATqw0V9btxOTCZ6B3CUHd1rE
	 k1850FDUGMxF2wIB6ixk+TxFZ5KfhrO9VWcnLsjEOBcKzBvEJbmqAhoo+orIAbYkYe7Bs
	 DcWwjkyZ92TVH2SmaSWXmbJMVyN5giSsp5WScZnt7wAAeoMshWJtJ9e5YwoQIOnF4bTUO
	 x/t7wfrp2X5AOn0frVZMlmNoj2/vwkuSNi35tz+NLEAUqs0Wa0i0lr3BZp1oopMBUPNqH
	 aq0vSUR0JBa043NROR0Z8MQ2VHD6XZ9GGT33LUJx3fuhFSNHwFXCaA+Jjbca5BOukig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532754;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=5PJDaE3apPsdd3S+ZbVbaunI8Xe+iHUBtebaouKt4Ow=;
	b=sLu4ZAy+QFAwqdfRtARvyz76Xz1DXxDBG5SeT+D8wKeOZsHrxJhE+Wf70vhYRlHuIlAs
	 ZABA5pUwd2Rghdqm3vnWVhAidI+vGLd8yZoA6aciD8ulCv8jGTFLE9j9pHvnKzyc7f62p
	 /QSZr1AYVZ6ERhkqaHzBazkgSUtmfcH1ODumXYLwoO0koTeQ04S9vUR52+4UjU7wyy8BG
	 54RNwfgYxQALdcjHgOAwOQPJJhfyrs2RmeQC9ndq70ogj+raZBBZx4Xy2N6b7l11JnCCO
	 guL1URDMw6mpsd8h3nDisz0TZ7fv3XW7E7SHK0ACPKtB5nxYwQc0b2wxw6bfaCk03RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B4F2fWsW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55A71606A31D;
	Thu, 17 Dec 2026 18:39:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B4F2fWsW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A27EA1F000DA;
	Thu, 17 Dec 2026 18:39:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797532754;
	bh=5PJDaE3apPsdd3S+ZbVbaunI8Xe+iHUBtebaouKt4Ow=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=B4F2fWsW5wKoPdQXYbM6TBeMzgeDyhZpZe3w2WLZUzuGliGYHWhxr+Oh2ZMlAFQ3G
	 H2/18FsZagYslP8Z8Q+kGDzVLRqljEczOvBLBAqgO31xiynCYjDtgO/KOT6tViq+s8
	 eS/lcHbccwgRMqay6tpJFhbv9cbCvsa7emRkr6Uz1pzJUnDMDduf8FXbVvIKgZHukK
	 LH+7YmzKPEkGE8oq+2iIeTNmp1evSWOPKoIP2/wQ7qhBwJOT7HXVLEMFkVndzLLd9Z
	 enKjHcRA4w5GqE+uwSJxBzeUX+zcb61y675NnQMlsuNER4T3o8S3+LZDQ7vWBx+dTG
	 WdZwp9PdEolVQ==
Date: Thu, 17 Dec 2026 11:39:07 -0700
From: Nathan Chancellor <nathan@kernel.org>
To: Anup Patel <anup@brainfault.org>
Cc: Anup Patel <anup.patel@oss.qualcomm.com>,
	Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>,
	Atish Patra <atish.patra@linux.dev>,
	Andrew Jones <andrew.jones@linux.dev>,
	Paolo Bonzini <pbonzini@redhat.com>, kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org, Kyle Zeng <kylebot@openai.com>,
	stable@vger.kernel.org, Clement Leger <clement.leger@linux.dev>,
	Sean Christopherson <seanjc@google.com>
Subject: Re: [PATCH v3 1/2] RISC-V: KVM: Flush TLBs before dropping mmu_lock
 when yielding
Message-ID: <20261217183907.GA599975@ax162>
References: <20261207121017.2781650-1-anup.patel@oss.qualcomm.com>
 <CAAhSdy20uA7f6RB1sNfNZrWRw+OGLo7p=7hapJN=81mmzR=mkA@mail.gmail.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAAhSdy20uA7f6RB1sNfNZrWRw+OGLo7p=7hapJN=81mmzR=mkA@mail.gmail.com>

Hi Anup,

On Tue, Dec 08, 2026 at 08:34:05PM +0530, Anup Patel wrote:
> On Mon, Dec 7, 2026 at 5:43 PM Anup Patel <anup.patel@oss.qualcomm.com> wrote:
> >
> > From: Kyle Zeng <kylebot@openai.com>
> >
> > When unmapping a GPA range, flush TLBs for the processed GPA range *before*
> > dropping mmu_lock. The ENTIRE point of holding mmu_lock is to ensure other
> > MMU operations will either see the present stage-2 PTEs, or can rely on any
> > references to the old PTEs being fully zapped.
...
> Queued this patch for Linux-7.5
...
> > diff --git a/arch/riscv/kvm/mmu.c b/arch/riscv/kvm/mmu.c
> > index e92d564f9c77..1f86f80dac9b 100644
> > --- a/arch/riscv/kvm/mmu.c
> > +++ b/arch/riscv/kvm/mmu.c
> > @@ -205,16 +207,14 @@ void kvm_arch_flush_shadow_memslot(struct kvm *kvm,
> >         gpa_t gpa = slot->base_gfn << PAGE_SHIFT;
> >         phys_addr_t size = slot->npages << PAGE_SHIFT;
> >         struct kvm_gstage gstage;
> > -       bool flush;
> >
> >         kvm_riscv_gstage_init(&gstage, kvm);
> > +       gstage.flush_tlbs_range = kvm_flush_remote_tlbs_range;
> > +       gstage.yield = riscv_mmu_resched_rwlock_write;
> >
> >         write_lock(&kvm->mmu_lock);
> > -       flush = kvm_riscv_gstage_unmap_range(&gstage, gpa, size, false);
> > +       kvm_riscv_gstage_unmap_range(&gstage, gpa, size, false);
> >         write_unlock(&kvm->mmu_lock);
> > -       if (flush)
> > -               kvm_flush_remote_tlbs_range(kvm, gpa >> PAGE_SHIFT,
> > -                                           size >> PAGE_SHIFT);
> >  }
> >
> >  static void mmu_split_memory_region(struct kvm *kvm, int slot)

The version of this patch applied to your KVM tree that is now flowing
into -next (664c6a508d930cafd9d3c7d7d63d693eed30a180) is missing the
first deletion line of this hunk, resulting in the following build
warning in next-20261217:

  arch/riscv/kvm/mmu.c: In function 'kvm_arch_flush_shadow_memslot':
  arch/riscv/kvm/mmu.c:210:14: warning: unused variable 'flush' [-Wunused-variable]
    210 |         bool flush;
        |              ^~~~~

-- 
Cheers,
Nathan
