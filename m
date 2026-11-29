Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795954945;
	b=uDOfCU2h/y6pZ93RTcSX9KqyZnV9zKUxhiHLYTCwiz+sX0bUZP7fDzhQna5xqszSEnZI
	 urb3zC8QHqnlbiqZJf2jCQosWiNNzvURzZdUlO3WBjafVRGf8e6elvtcWXx25WND+6uFr
	 2rj/HrsUIsuT4mkQEv0H228G3/flz+AGzeQXT8wC13dJa+lA8N3zVRIB+SjTs6LGfe3hO
	 r468GWbw8vk1+kvBau5slvu/1PHpOfTCbtC0+w64R6Ld6g/I0Zv6l+pAYYao6Vb6d0jSv
	 7AOg51i6vNFlE1mz9kU3O93lYez5Qldp2zELUFmrZLCurKUOBeQ3yayw2NXCk7h6IaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795954945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9aOmpPk1LGyM/QSoQKrHwKkczY1AjEs9cIYEj2YkwLI=;
	b=VaETQKXQIu5qKexss0+EuhGnA8NSxDnphSDBP8pbeaylEjkRITZCdDSdc4hGblF6sRzR
	 E3B275cUZvMe9y5pxROWUXFJb7WKsniezfGoQ4bM2q0fEhxaIhJhwwjWZDssL2v4OBzLl
	 kzdesWlWf/PZKV1Ja1oNiD75WhZuc+K48kSlwKXQWEigSS45y5ab2T7RXOwcjG2KC37Lc
	 G1iar0hIuoxbQt3kcCtaNRqXquuJbndcp375NyZYCW2yggZrEKhPzoikb8Y6IDRNTgoEY
	 XSpMx4PZk6eSsxyWP9AqWEB3djvPR4oINnuBhsD2Bi6sKutG/szSdJZG8ScqssV1jhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=dHL8Nk+Q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D833606A323
	for <kvm@vger.kernel.org>; Sun, 29 Nov 2026 12:22:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D833606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=dHL8Nk+Q
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-49412eb1474so6287276f8f.3
        for <kvm@vger.kernel.org>; Sun, 29 Nov 2026 04:22:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795954943; cv=none;
        d=google.com; s=arc-20260327;
        b=LfChL2n9DHC8N4/BOV4Yl65ppySA12RLtPDBaprj6Nj0xEaStb37fRek+bpBVkyNwS
         nV2ST9Tefuqsy3Cwju4K8DYE+bHyd6zHLxxJLA2FAXn3FWzQtv0+zx/3PkO7rKweNHWw
         Tt4l5Dqh4nk5Qj0dloJqKgw0KaQ5jSDkGZ3IN4RBAnhUkdDEJeRhSv4MCmMkR4kb4tSk
         t0ngGS9tFH9fl4rmzn78fZBAt82ZfEjyXbGwsW7sjuhM2xah2ZL8w3drOT8OkiZm5Qdi
         geusSTukll5X4mosEkco/K8BhiOdgoMLYozUxV0scPTr5dZz+DiAoqAI6Iq6+tbeG2Ez
         6g2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9aOmpPk1LGyM/QSoQKrHwKkczY1AjEs9cIYEj2YkwLI=;
        fh=J4FtAx/mRej8py3HwiGL+T+1hBewfGNcs4/NHzLAVrE=;
        b=rNPGLf0GKxwqCmClaInvR9gfDBoewWscJjcLhhTSRMJVPGsyNd0Y/DQeq5WLZ4aKZ2
         HSDsbCVKWR0xmC98ig0iXyN+rHv8U4RiZaiRaMkaf90D8gGnxt8WfJO07xFfdb5UIRu6
         AlwJJP32nsGEyBBwD2PlHe2U7D4WO0EyVIX3R/wRllQvTG1E+QY02wJzJD7WrQOvnOoP
         iRUQNHpmhKbWnO4TRYPcAcEyn0FzSjVJWV871mH5uWTdE85PBtxkL5JfNx/KRit78Jlx
         YvMimjQ0n56KOPGOFhDOXMlvWZunSbaELy6J3XvUc+Bm42gPd+oUW0upH4a/wwbwb7ID
         liZQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1795954943; x=1796559743; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9aOmpPk1LGyM/QSoQKrHwKkczY1AjEs9cIYEj2YkwLI=;
        b=dHL8Nk+Q02+ue3BLzqMToyhjhgmXs1dms93fh3BWLv6Oq6RDNzSQ8L/DcIiT+DLtWk
         MizwGVOATu8VXM2ZfasOpibVGaE1GpD07YZFlaFCRmNv7gRRR2t5kb9U2/+iOI8CX120
         cGC28VEZQXsVCN4bi8mmPuxEmu9MsondZ03Du0xMX3uzLq24Su0jqFDoOk8c5YjbtJIv
         zkrcuB2n4TA963NQn80H75j7s2flLzVW8jJ6EbSMmeaHgUqiWORNtnBPBJZ1Umcu0NCj
         1I8EbYggMX7JFKdJZ0sxptVWmHNsYEXi6Ro8/9S3Zws9ZCY4JX7H2y45Hp8DeL9icUO+
         xU4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795954943; x=1796559743;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9aOmpPk1LGyM/QSoQKrHwKkczY1AjEs9cIYEj2YkwLI=;
        b=rJVm/Q6YsmVq2v//v/8YkdaLlYUpw2skVFvz7SaUJWfka95QyLyFeq9h6Cys26hVD+
         K8feA1nzoyl/xtQgt9rynXUPHe8yK2ZbWNXan1mw9IdFhIP7Sm28ESVb9J/xFvA1NgON
         Bgb1+3g7Yow3XTmsglhQvZ5y/ex1kbu2Cw6UGAxSf1weSBcvS6cf2s/b/FRy6ZmMxORO
         mHHb9Zj/z68A6MuMItFkDdv7yj8LOq8vQcCDkLbkfCAhJK6274TJt5B0op8pz0p9uPfn
         lbM5M/nhdfL6CNJX2Tk2Scv8yyiBmBYwoLmSuf/l26nQIug+qTfrOeJIl8MZNMJk0QLR
         iojA==
X-Forwarded-Encrypted: i=1; AL+hErE8Y/TsAppIaLrajzZQx6WIUrm5T02kpmdFgN0TFTkP9Rlo2xLQpquHpF0pS/XBwweW/YM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+65mbcn+ySfg34NAhmv3hArURT6LOMM6sGcfuGIXqo0mYD8oTD
	NQ+5LnXcLcA4D0J3yvHXPM1CFTU4MoMUhL3SBYcr6macslFEM77+AMraRSHrEWZpEANz87HLWPI
	2mtD8OJl59Qw7kTxEBIH2zIbYIBBGV95sge/M/oCoVg==
X-Gm-Gg: AZFdTZcJuTOgwBw6dMTu4lEj4ItoSOk0mg+1Qi4wsuLxF6ncqO7gdjLEAXmin8TfFHO
	vU4pA0FjbwOUMzTnuWGTosfmerA5OMyu8V9M+UiDkIFfnqtvgVMAs5iCPLpqWy4hXjgN0wk1AI+
	+U+YggjXEzvQZc+/u/6n/27iXXvj9McmjVVsLN/ozrZRqLzfnqFvG+vTMinV7IPyk9i6dAw8Q82
	IqMqNEzFVen4oY9tqp+P5a3PHUfw41YNrT7imbPPxBnr3PRHRw5z+FvxkP5maSN14f2oLBoaNdC
	/wczqzQUwLocQcFhGfw3ayvdX5bBZhtnbnMIXLzOweFm4WC/8CyCCatH1lwmNN3bhbg4bHFf47W
	2Mp1rx1XHZ7Qznjw4yzMPPEm+1DIpvCxavSLT4SXnufca5kO/a78zAXJplGV6I/1YwTw0rJ7/Rk
	XXBbKwkpaSilR/hQISfqaBBbNCyI07D4i3uUlm/QWAxBsHIwyugvlK
X-Received: by 2002:a05:6000:2585:b0:4a6:d298:8329 with SMTP id
 ffacd0b85a97d-4abb6b1b034mr58398162f8f.43.1795954942603; Sun, 29 Nov 2026
 04:22:22 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261115081149.901590-1-anup.patel@oss.qualcomm.com>
In-Reply-To: <20261115081149.901590-1-anup.patel@oss.qualcomm.com>
From: Anup Patel <anup@brainfault.org>
Date: Sun, 29 Nov 2026 17:52:11 +0530
X-Gm-Features: Aa3M54q1n-BE2_tUuhlQ84odJpPAq0owjczQODwB2wRqnUnGnLwxWfTx3qVcjmc
Message-ID: <CAAhSdy0e3FUa8S78szX1U2eCO-=VedhVBuSiCrDR6VoWaQiorw@mail.gmail.com>
Subject: Re: [PATCH v2] RISC-V: KVM: Convert IMSIC vsfile_lock to a raw spinlock
To: Anup Patel <anup.patel@oss.qualcomm.com>
Cc: Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>, 
	Atish Patra <atish.patra@linux.dev>, Andrew Jones <andrew.jones@linux.dev>, 
	Paolo Bonzini <pbonzini@redhat.com>, kvm@vger.kernel.org, kvm-riscv@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 15, 2026 at 1:41=E2=80=AFPM Anup Patel <anup.patel@oss.qualcomm=
.com> wrote:
>
> The kvm_riscv_vcpu_aia_imsic_put() runs from the scheduler preemption
> notifier with the raw runqueue lock held, so it must not take vsfile_lock=
,
> an rwlock_t, which sleeps on PREEMPT_RT. All vsfile_lock critical section=
s
> are short, so a raw spinlock is fine.
>
> In addition, converting vsfile_lock to raw spinlock allows us to drop
> the vsfile_hgei_lock and the raw_spin_unlock() will internally call
> mmiowb_spin_unlock() which in-turn drains the write-buffer at the time
> of releasing vsfile_lock.
>
> Co-developed-by: Andrew Jones <andrew.jones@linux.dev>
> Signed-off-by: Andrew Jones <andrew.jones@linux.dev>
> Signed-off-by: Anup Patel <anup.patel@oss.qualcomm.com>

Queued this patch for Linux-7.5

Thanks,
Anup


> ---
> Changes since v1:
>  - Use writel() instead of writel_relaxed() because mmiowb_spin_unlock()
>    will be only called by raw_spin_unlock() when writel() is called from
>    critical section.
>  - Use swfile_extirq_lock in imsic_swfile_read() to serialize clearing
>    IRQ_VS_EXT.
> ---
>  arch/riscv/kvm/aia_imsic.c | 82 +++++++++++++++++++++-----------------
>  1 file changed, 45 insertions(+), 37 deletions(-)
>
> diff --git a/arch/riscv/kvm/aia_imsic.c b/arch/riscv/kvm/aia_imsic.c
> index 302938972aa0..c5966019cd1f 100644
> --- a/arch/riscv/kvm/aia_imsic.c
> +++ b/arch/riscv/kvm/aia_imsic.c
> @@ -47,9 +47,7 @@ struct imsic {
>          */
>
>         /* IMSIC VS-file */
> -       rwlock_t vsfile_lock;
> -       /* Writers hold both locks; scheduler-out only takes vsfile_hgei_=
lock. */
> -       raw_spinlock_t vsfile_hgei_lock;
> +       raw_spinlock_t vsfile_lock;
>         int vsfile_cpu;
>         int vsfile_hgei;
>         void __iomem *vsfile_va;
> @@ -490,17 +488,6 @@ static void imsic_vsfile_local_update(int vsfile_hge=
i, u32 nr_eix,
>         csr_write(CSR_VSISELECT, old_vsiselect);
>  }
>
> -static void imsic_vsfile_set_hgei(struct imsic *imsic, int cpu, int hgei=
)
> -{
> -       unsigned long flags;
> -
> -       /* Serialize the CPU/HGEI pair with scheduler-out's wakeup setup.=
 */
> -       raw_spin_lock_irqsave(&imsic->vsfile_hgei_lock, flags);
> -       imsic->vsfile_cpu =3D cpu;
> -       imsic->vsfile_hgei =3D hgei;
> -       raw_spin_unlock_irqrestore(&imsic->vsfile_hgei_lock, flags);
> -}
> -
>  static void imsic_vsfile_cleanup(struct imsic *imsic)
>  {
>         int old_vsfile_hgei, old_vsfile_cpu;
> @@ -512,13 +499,14 @@ static void imsic_vsfile_cleanup(struct imsic *imsi=
c)
>          * VCPU is being destroyed.
>          */
>
> -       write_lock_irqsave(&imsic->vsfile_lock, flags);
> +       raw_spin_lock_irqsave(&imsic->vsfile_lock, flags);
>         old_vsfile_hgei =3D imsic->vsfile_hgei;
>         old_vsfile_cpu =3D imsic->vsfile_cpu;
> -       imsic_vsfile_set_hgei(imsic, -1, -1);
> +       imsic->vsfile_cpu =3D -1;
> +       imsic->vsfile_hgei =3D -1;
>         imsic->vsfile_va =3D NULL;
>         imsic->vsfile_pa =3D 0;
> -       write_unlock_irqrestore(&imsic->vsfile_lock, flags);
> +       raw_spin_unlock_irqrestore(&imsic->vsfile_lock, flags);
>
>         memset(imsic->swfile, 0, sizeof(*imsic->swfile));
>
> @@ -553,6 +541,7 @@ static void imsic_swfile_read(struct kvm_vcpu *vcpu, =
bool clear,
>                               struct imsic_mrif *mrif)
>  {
>         struct imsic *imsic =3D vcpu->arch.aia_context.imsic_state;
> +       unsigned long flags;
>
>         /*
>          * We don't use imsic_mrif_atomic_xyz() functions to read and
> @@ -561,11 +550,15 @@ static void imsic_swfile_read(struct kvm_vcpu *vcpu=
, bool clear,
>          * a temporary MRIF on stack.
>          */
>
> +       raw_spin_lock_irqsave(&imsic->swfile_extirq_lock, flags);
> +
>         memcpy(mrif, imsic->swfile, sizeof(*mrif));
>         if (clear) {
>                 memset(imsic->swfile, 0, sizeof(*imsic->swfile));
>                 kvm_riscv_vcpu_unset_interrupt(vcpu, IRQ_VS_EXT);
>         }
> +
> +       raw_spin_unlock_irqrestore(&imsic->swfile_extirq_lock, flags);
>  }
>
>  static void imsic_swfile_update(struct kvm_vcpu *vcpu,
> @@ -606,7 +599,7 @@ bool kvm_riscv_vcpu_aia_imsic_has_interrupt(struct kv=
m_vcpu *vcpu)
>          * only check for interrupt when IMSIC VS-file is being used.
>          */
>
> -       read_lock_irqsave(&imsic->vsfile_lock, flags);
> +       raw_spin_lock_irqsave(&imsic->vsfile_lock, flags);
>         if (imsic->vsfile_cpu > -1) {
>                 /*
>                  * This function is typically called from kvm_vcpu_block(=
) via
> @@ -621,7 +614,7 @@ bool kvm_riscv_vcpu_aia_imsic_has_interrupt(struct kv=
m_vcpu *vcpu)
>                 else
>                         ret =3D !!(csr_read(CSR_HGEIP) & BIT(imsic->vsfil=
e_hgei));
>         }
> -       read_unlock_irqrestore(&imsic->vsfile_lock, flags);
> +       raw_spin_unlock_irqrestore(&imsic->vsfile_lock, flags);
>
>         return ret;
>  }
> @@ -646,10 +639,10 @@ void kvm_riscv_vcpu_aia_imsic_put(struct kvm_vcpu *=
vcpu)
>         if (!kvm_vcpu_is_blocking(vcpu))
>                 return;
>
> -       raw_spin_lock_irqsave(&imsic->vsfile_hgei_lock, flags);
> +       raw_spin_lock_irqsave(&imsic->vsfile_lock, flags);
>         if (imsic->vsfile_cpu > -1)
>                 csr_set(CSR_HGEIE, BIT(imsic->vsfile_hgei));
> -       raw_spin_unlock_irqrestore(&imsic->vsfile_hgei_lock, flags);
> +       raw_spin_unlock_irqrestore(&imsic->vsfile_lock, flags);
>  }
>
>  void kvm_riscv_vcpu_aia_imsic_release(struct kvm_vcpu *vcpu)
> @@ -663,13 +656,14 @@ void kvm_riscv_vcpu_aia_imsic_release(struct kvm_vc=
pu *vcpu)
>                 return;
>
>         /* Read and clear IMSIC VS-file details */
> -       write_lock_irqsave(&imsic->vsfile_lock, flags);
> +       raw_spin_lock_irqsave(&imsic->vsfile_lock, flags);
>         old_vsfile_hgei =3D imsic->vsfile_hgei;
>         old_vsfile_cpu =3D imsic->vsfile_cpu;
> -       imsic_vsfile_set_hgei(imsic, -1, -1);
> +       imsic->vsfile_cpu =3D -1;
> +       imsic->vsfile_hgei =3D -1;
>         imsic->vsfile_va =3D NULL;
>         imsic->vsfile_pa =3D 0;
> -       write_unlock_irqrestore(&imsic->vsfile_lock, flags);
> +       raw_spin_unlock_irqrestore(&imsic->vsfile_lock, flags);
>
>         /* Do nothing, if no IMSIC VS-file to release */
>         if (old_vsfile_cpu < 0)
> @@ -726,10 +720,10 @@ int kvm_riscv_vcpu_aia_imsic_update(struct kvm_vcpu=
 *vcpu)
>                 return 1;
>
>         /* Read old IMSIC VS-file details */
> -       read_lock_irqsave(&imsic->vsfile_lock, flags);
> +       raw_spin_lock_irqsave(&imsic->vsfile_lock, flags);
>         old_vsfile_hgei =3D imsic->vsfile_hgei;
>         old_vsfile_cpu =3D imsic->vsfile_cpu;
> -       read_unlock_irqrestore(&imsic->vsfile_lock, flags);
> +       raw_spin_unlock_irqrestore(&imsic->vsfile_lock, flags);
>
>         /* Do nothing if we are continuing on same CPU */
>         if (old_vsfile_cpu =3D=3D vcpu->cpu)
> @@ -779,11 +773,12 @@ int kvm_riscv_vcpu_aia_imsic_update(struct kvm_vcpu=
 *vcpu)
>         /* TODO: Update the IOMMU mapping ??? */
>
>         /* Update new IMSIC VS-file details in IMSIC context */
> -       write_lock_irqsave(&imsic->vsfile_lock, flags);
> -       imsic_vsfile_set_hgei(imsic, vcpu->cpu, new_vsfile_hgei);
> +       raw_spin_lock_irqsave(&imsic->vsfile_lock, flags);
> +       imsic->vsfile_cpu =3D vcpu->cpu;
> +       imsic->vsfile_hgei =3D new_vsfile_hgei;
>         imsic->vsfile_va =3D new_vsfile_va;
>         imsic->vsfile_pa =3D new_vsfile_pa;
> -       write_unlock_irqrestore(&imsic->vsfile_lock, flags);
> +       raw_spin_unlock_irqrestore(&imsic->vsfile_lock, flags);
>
>         /*
>          * At this point, all interrupt producers have been moved
> @@ -874,6 +869,7 @@ int kvm_riscv_aia_imsic_rw_attr(struct kvm *kvm, unsi=
gned long type,
>         struct imsic *imsic;
>         struct kvm_vcpu *vcpu;
>         int rc, vsfile_hgei, vsfile_cpu;
> +       bool swfile_update =3D false;
>
>         if (!kvm_riscv_aia_initialized(kvm))
>                 return -ENODEV;
> @@ -893,7 +889,7 @@ int kvm_riscv_aia_imsic_rw_attr(struct kvm *kvm, unsi=
gned long type,
>         }
>         isel =3D KVM_DEV_RISCV_AIA_IMSIC_GET_ISEL(type);
>
> -       read_lock_irqsave(&imsic->vsfile_lock, flags);
> +       raw_spin_lock_irqsave(&imsic->vsfile_lock, flags);
>
>         rc =3D 0;
>         vsfile_hgei =3D imsic->vsfile_hgei;
> @@ -902,13 +898,16 @@ int kvm_riscv_aia_imsic_rw_attr(struct kvm *kvm, un=
signed long type,
>                 if (write) {
>                         rc =3D imsic_mrif_rmw(imsic->swfile, imsic->nr_ei=
x,
>                                             isel, NULL, *val, -1UL);
> -                       imsic_swfile_extirq_update(vcpu);
> +                       swfile_update =3D true;
>                 } else
>                         rc =3D imsic_mrif_rmw(imsic->swfile, imsic->nr_ei=
x,
>                                             isel, val, 0, 0);
>         }
>
> -       read_unlock_irqrestore(&imsic->vsfile_lock, flags);
> +       raw_spin_unlock_irqrestore(&imsic->vsfile_lock, flags);
> +
> +       if (swfile_update)
> +               imsic_swfile_extirq_update(vcpu);
>
>         if (!rc && vsfile_cpu >=3D 0)
>                 rc =3D imsic_vsfile_rw(vsfile_hgei, vsfile_cpu, imsic->nr=
_eix,
> @@ -959,6 +958,7 @@ int kvm_riscv_vcpu_aia_imsic_inject(struct kvm_vcpu *=
vcpu,
>         unsigned long flags;
>         struct imsic_mrif_eix *eix;
>         struct imsic *imsic =3D vcpu->arch.aia_context.imsic_state;
> +       bool swfile_update =3D false;
>
>         /* We only emulate one IMSIC MMIO page for each Guest VCPU */
>         if (!imsic || !iid || guest_index ||
> @@ -970,17 +970,26 @@ int kvm_riscv_vcpu_aia_imsic_inject(struct kvm_vcpu=
 *vcpu,
>         if (imsic->nr_msis <=3D iid)
>                 return -EINVAL;
>
> -       read_lock_irqsave(&imsic->vsfile_lock, flags);
> +       raw_spin_lock_irqsave(&imsic->vsfile_lock, flags);
>
>         if (imsic->vsfile_cpu >=3D 0) {
> +               /*
> +                * We must use writel() over here because the raw_spin_un=
lock()
> +                * below will do mmiowb_spin_unlock() which in-turn drain=
s the
> +                * write-buffer ensuring the write is visible to the CPU =
owning
> +                * the target IMSIC VS-file.
> +                */
>                 writel(iid, imsic->vsfile_va + IMSIC_MMIO_SETIPNUM_LE);
>         } else {
>                 eix =3D &imsic->swfile->eix[iid / BITS_PER_TYPE(u64)];
>                 set_bit(iid & (BITS_PER_TYPE(u64) - 1), eix->eip);
> -               imsic_swfile_extirq_update(vcpu);
> +               swfile_update =3D true;
>         }
>
> -       read_unlock_irqrestore(&imsic->vsfile_lock, flags);
> +       raw_spin_unlock_irqrestore(&imsic->vsfile_lock, flags);
> +
> +       if (swfile_update)
> +               imsic_swfile_extirq_update(vcpu);
>
>         return 0;
>  }
> @@ -1036,8 +1045,7 @@ int kvm_riscv_vcpu_aia_imsic_init(struct kvm_vcpu *=
vcpu)
>
>         /* Setup IMSIC context  */
>         imsic->nr_msis =3D kvm->arch.aia.nr_ids + 1;
> -       rwlock_init(&imsic->vsfile_lock);
> -       raw_spin_lock_init(&imsic->vsfile_hgei_lock);
> +       raw_spin_lock_init(&imsic->vsfile_lock);
>         imsic->nr_eix =3D BITS_TO_U64(imsic->nr_msis);
>         imsic->nr_hw_eix =3D BITS_TO_U64(kvm_riscv_aia_max_ids);
>         imsic->vsfile_hgei =3D imsic->vsfile_cpu =3D -1;
> --
> 2.43.0
>
