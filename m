Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797566693;
	b=I+oQWFRM4Dt0/+TA3IEt+Lny/9wOVUld1xq2VzMYUEXMyTbPP67ZiQN4I92nWd7vCWn9
	 IEt5piqVVxD6BTEadS56o2i/Rp3rVAiwLtS4FNnpSzrOOBoI98FO+SnxgFEuu+3O4bZsg
	 YWdEkNH6IPU0RFuVwldmkgUKmzr6NMTB6rcRMDAR71DGBk8T0vs03PDAkPuUz8NkSPNc3
	 JuBqqZBH3INj1wTLHvHE6JOYYczO3lt6YV4EA1Msc9IVDzgo9qTeoXRAiMcaBMMTv62yX
	 PGrizUKJ4PT0K8wkwT3fGiFKZQmr9CSERJ0B8/mdH+nDewiAE/OVelspsF6zaMVaZrQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797566693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wk3KW6/GhpfhY9VWo+j3qZwJL6Qd7MO/Ju/qKFcUtsY=;
	b=kIaq+obJgb6XZJbh2M29xEoJL5co0RPAwVBTWuEjTqjzBot32D9AAuAXCoACQ84fYTd7
	 IZeaxEIkzTp8pboKNZ7kdyDjCZGNoQ2N7FMTXM0hUSv49mzSIln6HO1bElszoCjIJURx4
	 H7IpaxeIx0ENMmL0mWK3AVnbHgyV4JefywZru0S6+jh5XHRcykQSfciHHP+nsj964x7r/
	 ZaMoKK80HTNc7eCuuuEy5evNlvpjmu/OealYYHMyBCQphampA7hAmRL8Tl7i1JwadWAl+
	 IqADNghTgAVcjOcfBR7leSTTRrtAOB+6dMt92jOad5gc00fdRdxRZGZOXUc571Y0U3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=DM1ISvpt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F571606A31D
	for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 04:04:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F571606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=DM1ISvpt
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so10852305e9.1
        for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 20:04:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797566691; cv=none;
        d=google.com; s=arc-20260327;
        b=K5/2CrXfUy463lYnzN4M8lsvwdDCajad5Y59PK1YxPPGzJv0cv2FqBC/rufyj1KtTP
         WWdNmVBrEGcpExQX0R5/HJ+XHsSFat8nDUaxw3hsKXHtzyfuzOUSEaqwzMRw3gDXgsH6
         H9EXfV1Ou8pp/zVjs2yVj3scDbRkuVCvJnISaDr5JtVs5y2Kcux+nHueNd379dJ0jhHI
         ESYxIgufvyRcO/s1tUWVOjHK99140a1iY+dbTT3M02u1x/tBKcWv91ArAHsUw0k/PX40
         +ZCOHd43orubyNqkQdIqRfhvUGyWmCIMQuY+xd7JyMJ4FlE+y2ju7H8yQc66z/CRy9Kr
         x/Gg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wk3KW6/GhpfhY9VWo+j3qZwJL6Qd7MO/Ju/qKFcUtsY=;
        fh=cWgwhJNiFBs9WCdtDVDzYvPN16cRgoHKcYVFf63img4=;
        b=cnDIUNMxZH7mmWU4BCrDJlcJcIMOb0g2rj4uWaBIwqMu2r98wkTzaVo/+1cvAAGAOq
         yS2iCCIlHVts/XSGK+SyNb+dsq9+sLOnKXb9OKpjsSk+AbLE+3HBhDgC9mdTdkhOKmXy
         cLgcxyo36gD/j5Gw92Vg0aSwFTsY5gGUaLSfUE/Ta1j6LVmxv3OjtyMjnYVMmEfLcQJp
         lWIKA8BtKXGd1EPd7Id56IJLv0aRDSy2sOiZwEYM7hrPgS65qLp/I/kRsnAeVqdIWbo4
         W7hNxaAgStcE1POPu1z2nRp9Rk+6XsvTTglR4HHw6TMEGZUYLIb/lO9bjP3eLaO6+SeP
         5wQA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1797566691; x=1798171491; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wk3KW6/GhpfhY9VWo+j3qZwJL6Qd7MO/Ju/qKFcUtsY=;
        b=DM1ISvptFGKajKeCyz+mIEth+MbX2IL+h3BV8NhRB5h3ZanorgM5CXqcwobi+qODTN
         jqb7t81kqnN6KFuhvK4NfgFOisWMzVPM+iHnd/YbkKW90dwUUZK4Z2iOBpqlC+pfYulz
         6yboxzX8SjA5dK9RxygRZ00IFEtcqM9N5Yy0JEaG8UfUpyDE5QzatpHiXNf/iK4fmOUk
         L64O058y7wflFaqUhr7UkjNYSZJ5sC+tWOfCI+41SjLmLV3UQPqf8T4QbthRtiMbtZfR
         en1nOnkHsE8Nrm9AdGWDMFahtf1QvFNHVML4F/VZXAFhv9xRG2O236ViBkL23MbOUb44
         2C0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797566691; x=1798171491;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wk3KW6/GhpfhY9VWo+j3qZwJL6Qd7MO/Ju/qKFcUtsY=;
        b=l9ZII6foFF9aylqN/gMjazgeFYD+hjLfczZm4FYnmiF4KLkCCgqqXd3Qk1SXewYxLP
         ARPmdnlLviAWUOfzmFcZ5FkldAN0pMXnuH+f3qQRN32llbTkdvQdu+ABonxneF5b+x+F
         HaLEEXELrgmL54gPWDu0uj0NnjDrBgYHJ9GPzS6SThuNhGz5ljyV4v2D/ajqScoI32nM
         HzkL65LPiKYSVb1A1lu4l9lMMC2N4Cs3Ysy+fLxYYOY4WJ9ojHUIFwcoiQhVXDX6faPG
         xDnXNVol2vdbYw8ULcy9jtMFbUI5Sz3+HzWt7TVRXeY+JAoAJsr4hdudynp3H+Hb9f/M
         /Qag==
X-Forwarded-Encrypted: i=1; AL+hErGpJz1+e6iuGZsjb28DpMzLjm/1+KtYubzTE93HhnGzBYH8rxq27wv6FPI10t7w1rEiFxU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNOiHVSN/7w1aPxoWeqW3N81W1IjktdP7WNOfSUe0pnieJ4WGp
	YnY1FR5wXZfAOF3ffP+tRYzmf4x3eOESR20y/YVoXToUsGszNNUcTLOPepMxs0v/9yOKsGb6H8H
	wVzNwSw10imoIqHpUq2C80qJMX8kRPYfF+2pxujC/Og==
X-Gm-Gg: AZFdTZdkd+mu280TWaz/uAINlfN0xkzxAUWvO+fuRVcJlQZI4+R2hS/WDMoFPIpPCjK
	keYazsFqMA8WdIkOiHA4xHdsV1NMzwWfE2xt3YCez7IWvu7dTzgCqmOLD/1Iy4EMU5agz1WCn+d
	nttif7/Wb1BTJyAQBXjxla9LWvuClYHj4orYk8SycMmr7eUEp9LD5Tl86UQQ9bUhA5kl1qIwkyt
	Cw+NIz1TyErPPw/y/pQgfwi8daOfzRaiVooXmDuJrtUhhIfby1GF0Hr43KRM2LzO4pvXRAhp7jQ
	gyoVLNEik0EIhiN/v5OaPWFzbcvZqq7axQHbEQcv6A2HOH3TFoD99Hb5SaDuyQmeOj64qL1TRqt
	HiYRfRJTEjiC40BZqWcbHDrtzRhG4elAYzA9WzKxhjNIrzw3U8uvXwrsOKQcc/bbmThqOltbH/q
	jIXcYoA1B1i6yhRAX21MBs0kSHMwnETQQoSY2e3dQ84zjN8Fa0opyxnFlfCk2WVxjKo3oMOVYRa
	h4P
X-Received: by 2002:a05:600c:1394:b0:4bd:9564:39bd with SMTP id
 5b1f17b1804b1-4bd9e0dbd56mr68378385e9.29.1797566691092; Thu, 17 Dec 2026
 20:04:51 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207121017.2781650-1-anup.patel@oss.qualcomm.com>
 <CAAhSdy20uA7f6RB1sNfNZrWRw+OGLo7p=7hapJN=81mmzR=mkA@mail.gmail.com> <20261217183907.GA599975@ax162>
In-Reply-To: <20261217183907.GA599975@ax162>
From: Anup Patel <anup@brainfault.org>
Date: Fri, 18 Dec 2026 09:34:39 +0530
X-Gm-Features: Aa3M54oWLLGpDIr8d1zaKhtUIaPwA8LqLVHzjIk1BoqwqEDS8rjInjGTZqSjL9k
Message-ID: <CAAhSdy0aMdhv2E6acD-EN6R=nxmmdDLXdBLyhGXBbjVGvP2GSg@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] RISC-V: KVM: Flush TLBs before dropping mmu_lock
 when yielding
To: Nathan Chancellor <nathan@kernel.org>
Cc: Anup Patel <anup.patel@oss.qualcomm.com>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Paul Walmsley <pjw@kernel.org>, Atish Patra <atish.patra@linux.dev>, 
	Andrew Jones <andrew.jones@linux.dev>, Paolo Bonzini <pbonzini@redhat.com>, kvm@vger.kernel.org, 
	kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Kyle Zeng <kylebot@openai.com>, stable@vger.kernel.org, 
	Clement Leger <clement.leger@linux.dev>, Sean Christopherson <seanjc@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 12:09=E2=80=AFAM Nathan Chancellor <nathan@kernel.o=
rg> wrote:
>
> Hi Anup,
>
> On Tue, Dec 08, 2026 at 08:34:05PM +0530, Anup Patel wrote:
> > On Mon, Dec 7, 2026 at 5:43=E2=80=AFPM Anup Patel <anup.patel@oss.qualc=
omm.com> wrote:
> > >
> > > From: Kyle Zeng <kylebot@openai.com>
> > >
> > > When unmapping a GPA range, flush TLBs for the processed GPA range *b=
efore*
> > > dropping mmu_lock. The ENTIRE point of holding mmu_lock is to ensure =
other
> > > MMU operations will either see the present stage-2 PTEs, or can rely =
on any
> > > references to the old PTEs being fully zapped.
> ...
> > Queued this patch for Linux-7.5
> ...
> > > diff --git a/arch/riscv/kvm/mmu.c b/arch/riscv/kvm/mmu.c
> > > index e92d564f9c77..1f86f80dac9b 100644
> > > --- a/arch/riscv/kvm/mmu.c
> > > +++ b/arch/riscv/kvm/mmu.c
> > > @@ -205,16 +207,14 @@ void kvm_arch_flush_shadow_memslot(struct kvm *=
kvm,
> > >         gpa_t gpa =3D slot->base_gfn << PAGE_SHIFT;
> > >         phys_addr_t size =3D slot->npages << PAGE_SHIFT;
> > >         struct kvm_gstage gstage;
> > > -       bool flush;
> > >
> > >         kvm_riscv_gstage_init(&gstage, kvm);
> > > +       gstage.flush_tlbs_range =3D kvm_flush_remote_tlbs_range;
> > > +       gstage.yield =3D riscv_mmu_resched_rwlock_write;
> > >
> > >         write_lock(&kvm->mmu_lock);
> > > -       flush =3D kvm_riscv_gstage_unmap_range(&gstage, gpa, size, fa=
lse);
> > > +       kvm_riscv_gstage_unmap_range(&gstage, gpa, size, false);
> > >         write_unlock(&kvm->mmu_lock);
> > > -       if (flush)
> > > -               kvm_flush_remote_tlbs_range(kvm, gpa >> PAGE_SHIFT,
> > > -                                           size >> PAGE_SHIFT);
> > >  }
> > >
> > >  static void mmu_split_memory_region(struct kvm *kvm, int slot)
>
> The version of this patch applied to your KVM tree that is now flowing
> into -next (664c6a508d930cafd9d3c7d7d63d693eed30a180) is missing the
> first deletion line of this hunk, resulting in the following build
> warning in next-20261217:
>
>   arch/riscv/kvm/mmu.c: In function 'kvm_arch_flush_shadow_memslot':
>   arch/riscv/kvm/mmu.c:210:14: warning: unused variable 'flush' [-Wunused=
-variable]
>     210 |         bool flush;
>         |              ^~~~~

Thanks for reporting. There was a last minute rebase of riscv_kvm_next
upon 7.4-rc6 to avoid a conflict. Unfortunately, I missed dropping the
"bool flush" line in rebase. I will inform Paolo about this.

Regards,
Anup
