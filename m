Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796267299;
	b=wuRd5q0qQedETDBBtG+Vd97rzD1KWRRDb9xT8qYW6phZzMwyDechLKAlH0XqQPbDIeTs
	 KaQIiU5T9WP2x8dOUgeKEkb76tb4KZTz65+iFmMria4TISMclD7EZGE2hDt+se2+u9o+f
	 IdiHMc+fDNBvMfZHZOyvdQmy7gYVTjwkxqc0aI/oonC188w5a1bsBq11551DJ7uuZtmFj
	 gZgm6ZHSX6bgobgJJipwKEnCTY4FtWs/Kr9US0dGZEn/iGbRCJ5slcVmHUX2ioFQWgG5x
	 grJ1qWQnG6SCRQ4z8qntPjuFCja6o/todSTUINWR6djIJzmERZz+65Gh5anvmy/JKEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267299;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=LaEDHbErgQyO5xt/ghM6rod0t4aSz0wtjLnweXf9Nfs=;
	b=1x1DP87y1XJJdqEG5bnHXhLerFm2aYjeDJ3WV9BbkejqCLsaFax/8nszp4VfNIaGQBQj
	 FRnUe/D5G8UX5t7pAflxPmkMi9M5k3ZXjGn5xJS86WjFsX26gK9HCnEYlHrmPhKywj4Eo
	 bG9QoZWjiKgPtOe6ot8i74rC+QE7hvyr7vWiR3FfVILSGWRfGpldqpTcKuy7mlYgBDg3Q
	 qbsXwjixko5ufOkJSelNSR/XZ40rbgGtL45krKcQpHLtujeiVaBCJzVJsesqGaeeuf6Y3
	 fjKL8r8DfMAz3N6+XuRyipX3mWIe//UzailQsF8Dhs9juGHeYi0zb5XhTqHg++vOGWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=onS1O7XP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56BC1606A32C
	for <kvm@vger.kernel.org>; Thu,  3 Dec 2026 03:08:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=onS1O7XP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E28541F00896
	for <kvm@vger.kernel.org>; Thu,  3 Dec 2026 03:08:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796267298;
	bh=LaEDHbErgQyO5xt/ghM6rod0t4aSz0wtjLnweXf9Nfs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=onS1O7XPpFDBAJiH3Q11/COCWQ0fmi9SCMl2cgPtOT8kxO7lbh8x5pDUgAuJSmGWt
	 9+FQTAZb4bQHRgmnLpLYKzCJ2gHJR3YCnD/+yFRpqEcYHmehSDF89w5G7qskeSwqPV
	 0HPoTjWUgew7e41wXQk1TYbrwf01YYsY9je6MPL36sjTBHRLOe2DY7pzqz03nm70by
	 gOJjFGw4i/BnTk8mAQEOYmcQ8AV/5xICHK5tZcyPW7CwXeskjBaI/w4FYdzEmnLTva
	 KDKjvEE43dX3h0DRLDV5/nPulMEdylbimzOSPfoIP9DhyMbfhW6s5okANG3XQRsMLr
	 sbD9CHDQ4WZ1w==
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c5118deebcfso2083486566b.1
        for <kvm@vger.kernel.org>; Wed, 02 Dec 2026 19:08:18 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFimGHQrEfH37pFwPmTkf2Qh/Ungn7iIgZP7mgl8o5pBXcZlzI87VNzIb1pj9cUcmy5/Y0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8nGOUcs6MkJLyNjjED8gLezoydIUfD9xh9DZstRBKr9uISx8r5
	V4QDLf0ipNx1/ajwtAn0EHspqx8TCweBOzVLd+PUVJB3GWoet97bSeXAdFQr3XGMjReM2OiYRd2
	92bEb/EL/iUbz1/HKKs6/c0Ruv6AuFs0=
X-Received: by 2002:a17:906:4194:20b0:c4d:31ad:f641 with SMTP id
 a640c23a62f3a-c513a47d3e3mr2664422566b.3.1796267297599; Wed, 02 Dec 2026
 19:08:17 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261115151204.82817-1-zenghui.yu@linux.dev> <d08f20ee-f34a-3b7d-7ad3-0b3879de4278@loongson.cn>
In-Reply-To: <d08f20ee-f34a-3b7d-7ad3-0b3879de4278@loongson.cn>
From: Huacai Chen <chenhuacai@kernel.org>
Date: Thu, 3 Dec 2026 11:08:06 +0800
X-Gmail-Original-Message-ID: <CAAhV-H492HO=bAyhTuMhKuXwObZ9uRTyEU7QLf1orOQYZw1mqA@mail.gmail.com>
X-Gm-Features: Aa3M54rBJPSQzlHQay1Yeu65QV8H5T7CMcC6Bo_77Rln9rndeCvPEMOHKcVSkLU
Message-ID: <CAAhV-H492HO=bAyhTuMhKuXwObZ9uRTyEU7QLf1orOQYZw1mqA@mail.gmail.com>
Subject: Re: [PATCH] LoongArch: KVM: Remove unused macros and declaration
To: Bibo Mao <maobibo@loongson.cn>
Cc: Zenghui Yu <zenghui.yu@linux.dev>, kvm@vger.kernel.org, loongarch@lists.linux.dev, 
	zhaotianrui@loongson.cn
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Applied, thanks.

Huacai

On Mon, Nov 23, 2026 at 9:25=E2=80=AFAM Bibo Mao <maobibo@loongson.cn> wrot=
e:
>
> Hi Zenghui,
>
> Thanks for the fix.
>
> Reviewed-by: Bibo Mao <maobibo@loongson.cn>
>
> On 2026/11/15 =E4=B8=8B=E5=8D=8811:12, Zenghui Yu wrote:
> > The KVM_LOONGSON_IRQ_* macros and kvm_restore_fcsr() declaration are ne=
ver
> > used anywhere, drop them.
> >
> > Signed-off-by: Zenghui Yu <zenghui.yu@linux.dev>
> > ---
> >   arch/loongarch/include/asm/kvm_vcpu.h | 9 ---------
> >   1 file changed, 9 deletions(-)
> >
> > diff --git a/arch/loongarch/include/asm/kvm_vcpu.h b/arch/loongarch/inc=
lude/asm/kvm_vcpu.h
> > index a70a32103523..439731f715aa 100644
> > --- a/arch/loongarch/include/asm/kvm_vcpu.h
> > +++ b/arch/loongarch/include/asm/kvm_vcpu.h
> > @@ -44,14 +44,6 @@
> >
> >   #define MNSEC_PER_SEC                       (NSEC_PER_SEC >> 20)
> >
> > -/* KVM_IRQ_LINE irq field index values */
> > -#define KVM_LOONGSON_IRQ_TYPE_SHIFT  24
> > -#define KVM_LOONGSON_IRQ_TYPE_MASK   0xff
> > -#define KVM_LOONGSON_IRQ_VCPU_SHIFT  16
> > -#define KVM_LOONGSON_IRQ_VCPU_MASK   0xff
> > -#define KVM_LOONGSON_IRQ_NUM_SHIFT   0
> > -#define KVM_LOONGSON_IRQ_NUM_MASK    0xffff
> > -
> >   typedef union loongarch_instruction  larch_inst;
> >   typedef int (*exit_handle_fn)(struct kvm_vcpu *, int);
> >
> > @@ -70,7 +62,6 @@ void kvm_own_fpu(struct kvm_vcpu *vcpu);
> >   void kvm_lose_fpu(struct kvm_vcpu *vcpu);
> >   void kvm_save_fpu(struct loongarch_fpu *fpu);
> >   void kvm_restore_fpu(struct loongarch_fpu *fpu);
> > -void kvm_restore_fcsr(struct loongarch_fpu *fpu);
> >
> >   #ifdef CONFIG_CPU_HAS_LSX
> >   int kvm_own_lsx(struct kvm_vcpu *vcpu);
> >
>
>
