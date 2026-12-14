Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797218523;
	b=qKr0DxBPXmEt3Wzmhog7K+ZBlg2i1pXmUTHB9VqTFQKeAikw4iQDHakhMyattlpfaIF5
	 r3fxUmZuI9fKdpFdw11maXQ/NM3QJOdemFTeadpTdn9ys4gmYiwOMtqhdNys2Pd6Qii4N
	 ByH8BpB/O93k2pZO+dV4LnGDfLKl3eQfqfSw1Hp1S56uPbShhR/cC70JWJIHulBbwk8Xp
	 FnXKLoZKBjWOdXuFxjU5Xo4bEA4DCCgC2XLM6iUPU8MM0Z8MZR/zErnmOLFCu0xKcAnT3
	 O89ra/8H31sbFP1qlehtrv/GV0qkruQ9odjPWJr41XYtWsIdnbBtvLkwqCKvcoKZFyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797218523;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qUic7H537SlFnQNW5UsR+4pnpa7TR6chMA8rH6FTt2E=;
	b=cONnAYLLDP1kggKDq0P0BblqIYVZH9iTVpqt1Y1Nys/ZHDLYYf/zSGk3t/XtcKqe7kiI
	 eEhtaMFrIh8kUWnhfgLR8i7mkymw38jDImVcfD/g7uZZpF4TLBCJ/oEjvLQroIj7Jjabf
	 e5Zv3RxhHyI9yPVD5vnTa0hkiKHpK6r8+GYks/UOiRPxZxd6GCmoDDQHDn4uEayy0xwJ1
	 aKPv9qfows3eQcD21YDaAnXmc37xDpVfupI1xV2XsqsEKQWab1QiJvHlQq2aDZ/2nKUng
	 6edcTp0HJ+UiV0drYKGuObeUSV8l4EcE0ivxClP93nmY/gjvRMRK5euPlGBgSPKGBAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UyOCb0Yj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73C4E606A329
	for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 03:22:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UyOCb0Yj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5069F1F01566
	for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 03:22:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797218523;
	bh=qUic7H537SlFnQNW5UsR+4pnpa7TR6chMA8rH6FTt2E=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=UyOCb0YjNsOQxvPIBrji1HQx57Y9tS25cOfPZ00cwC/oI6DjGPPuB40wyXNvXBqm0
	 c/jVECaQagIhCI//92DOlCABMQNpFlQb7ySFhc/jIHEwnXb9+Ea5OljcuIMIMo/0xC
	 4ytgWRRd2lkhGoURD+dmgWkG5vOFQF0k/JWZPbFI0H6APUnse0HK6eGDv6DnJvOQQU
	 q/FSjU+GXC4XEaNoQdTVFHxYIHXlYZhaI0aFHqSSIv9y31FteGldonGYmnvuJLoFXy
	 2WElz9ae4BpIkkGxa+ERKi1AsBO/kjj9GHpFFxd72lB00j7iXI8HJs0Io/6KfJARWZ
	 scbRJNqS/suCQ==
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5336a723adso354923666b.2
        for <kvm@vger.kernel.org>; Sun, 13 Dec 2026 19:22:03 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGH1FQHaJAbgXvXoWWXhtAv1Aj4njv0smAY/gQQfWuf06aguoHz36+ZC+avhqMM08De05c=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLLZA7r6Bhx6TZXYiE3kLZTpY7fVIqkghg9KBfInt/zqlIYlp7
	+silHVNRUueJ0NpuBaUq9Ow2W3APmgJeOmdKZb4FWJWBI7t2EtZQVjNkUrZ6xB0a2axk+GzziAD
	5kC6WSnt7wX3u7CquKHgOb6eZe34jWjo=
X-Received: by 2002:a17:906:d555:b0:c52:7180:8abf with SMTP id
 a640c23a62f3a-c55ede23f29mr307808766b.49.1797218521938; Sun, 13 Dec 2026
 19:22:01 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210090206.3696467-1-lixianglai@loongson.cn>
 <20261210090206.3696467-2-lixianglai@loongson.cn> <1cb55503-3837-1291-f62a-1028b6d8ed7f@loongson.cn>
In-Reply-To: <1cb55503-3837-1291-f62a-1028b6d8ed7f@loongson.cn>
From: Huacai Chen <chenhuacai@kernel.org>
Date: Mon, 14 Dec 2026 11:21:49 +0800
X-Gmail-Original-Message-ID: <CAAhV-H5mGF+i8gtCMmVqJzsncxe08VOuKpq9-qdPXBRzT9ZixQ@mail.gmail.com>
X-Gm-Features: Aa3M54qcJ56OkODhqJqNq9hSWr6S1l-Qd5C84olL7LJFsfW86meLOACr6YTWQgk
Message-ID: <CAAhV-H5mGF+i8gtCMmVqJzsncxe08VOuKpq9-qdPXBRzT9ZixQ@mail.gmail.com>
Subject: Re: [PATCH] LoongArch: KVM: Add a vCPU check block condition
To: Bibo Mao <maobibo@loongson.cn>
Cc: Xianglai Li <lixianglai@loongson.cn>, loongarch@lists.linux.dev, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
	Tianrui Zhao <zhaotianrui@loongson.cn>, WANG Xuerui <kernel@xen0n.name>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 10:59=E2=80=AFAM Bibo Mao <maobibo@loongson.cn> wro=
te:
>
> Does this patch need to be backport to stable version?
> If it need, maybe Cc: stable@vger.kernel.org need be added.
I have applied and Cc: stable@vger.kernel.org is added.


Huacai

>
> Regards
> Bibo Mao
>
> On 2026/12/10 =E4=B8=8B=E5=8D=885:02, Xianglai Li wrote:
> > When a vCPU still has unhandled interrupts, it should not enter the blo=
ck
> > state. The following describes an abnormal case fixed by this patch:
> >
> > When an IPI interrupt is asserted, the vCPU should not enter the idle s=
tate
> > otherwise, the secondary core will fail to start.
> >
> > Signed-off-by: Xianglai Li <lixianglai@loongson.cn>
> > ---
> > Cc: Tianrui Zhao <zhaotianrui@loongson.cn>
> > Cc: Bibo Mao <maobibo@loongson.cn>
> > Cc: Huacai Chen <chenhuacai@kernel.org>
> > Cc: WANG Xuerui <kernel@xen0n.name>
> >
> >   arch/loongarch/kvm/vcpu.c | 12 ++++++++++--
> >   1 file changed, 10 insertions(+), 2 deletions(-)
> >
> > diff --git a/arch/loongarch/kvm/vcpu.c b/arch/loongarch/kvm/vcpu.c
> > index 76afd386abd2..ab48ec22b3af 100644
> > --- a/arch/loongarch/kvm/vcpu.c
> > +++ b/arch/loongarch/kvm/vcpu.c
> > @@ -373,10 +373,18 @@ static int kvm_handle_exit(struct kvm_run *run, s=
truct kvm_vcpu *vcpu)
> >       return RESUME_GUEST;
> >   }
> >
> > +static inline bool kvm_vcpu_has_pending_interrupts(struct kvm_vcpu *vc=
pu)
> > +{
> > +     unsigned long estat =3D kvm_read_hw_gcsr(LOONGARCH_CSR_ESTAT);
> > +
> > +     estat &=3D CSR_ESTAT_IS;
> > +     return !!vcpu->arch.irq_pending || !!estat;
> > +}
> > +
> >   int kvm_arch_vcpu_runnable(struct kvm_vcpu *vcpu)
> >   {
> > -     return !!(vcpu->arch.irq_pending) &&
> > -             vcpu->arch.mp_state.mp_state =3D=3D KVM_MP_STATE_RUNNABLE=
;
> > +     return kvm_vcpu_has_pending_interrupts(vcpu) &&
> > +             (vcpu->arch.mp_state.mp_state =3D=3D KVM_MP_STATE_RUNNABL=
E);
> >   }
> >
> >   bool kvm_arch_vcpu_in_kernel(struct kvm_vcpu *vcpu)
> >
>
