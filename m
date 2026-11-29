Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795940984;
	b=LEio3eCu52xCizhICzUtPl6qowjsuXlR6HmqJ3l/QX9wRgrCfxUQllp44bhOh2oVKKn7
	 3emJqgmxTb9sI9YkRsrCzrZloy/PSOw1PU6ByXB5uKrBEA5DUuYKtzC+rX7Pbejqmsghc
	 T8UwXggxejdjBxDt7QxsUxKw3ricMky1XQmCmx5/0XIQJhGq2+UzDCi5tT5K99akDmEyr
	 lAnQ9u57SW+Ct+LXcge7a2g8QUq+cUE9M+ErL23VCNaNO/4prgXkjD35cL80JJaubPRyR
	 +jXKB929AgzF2Ia/BgkrLAFDghsomePDNIk7Ld8tqvDqL+CBmaZ/tN+53dlNsLA0G9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795940984;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=aM63tNlbIAvjgzpHEPrUZ+XpUSHdmCS6v16bV4tCuEo=;
	b=zbOapMsvCjlK1wumOXAQ8TqZQgXjGCXFrdYQeuzji+gmjuh2/8IJ745Ewz92byufFkTb
	 NSoQ3eItuT+IeTmR1EcixUgtShuK2W6PXxxDxljkdAtTVCXtrZMR6F6PLoUjpY+PXodSy
	 ba77LGdAQUWmEPV71kGyV4lWfWvCoHe8agqq9TOErXuZ+Fpt5ZTClVTWNgPOxH32Jn9kp
	 LX+331l0NxsSwqB7Ev5WSiR2LxLxcPZ/gRJhGp88Qk2VZxW//YSOiLIk4aMDUCqr9sS6j
	 V7JuLsgb55i2HHmkHDeJF/PIHLYyTwj7mEOgyi1tH5X51AeN7aWynUWNyz4HZH4xIdA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=L5qOuyW8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25FFD606A31C
	for <kvm@vger.kernel.org>; Sun, 29 Nov 2026 08:29:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25FFD606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=L5qOuyW8
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a358881793so4935826f8f.0
        for <kvm@vger.kernel.org>; Sun, 29 Nov 2026 00:29:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795940982; cv=none;
        d=google.com; s=arc-20260327;
        b=h5Qa4PZTr2v3uiB5FIROD0P1qXPqm6myR39k9pQl24pw/4drnajRBh1G5RPnY59a9Q
         7ti2hF3Tjus6vmxu97sThuJdgJjk/LNM3+viF5PMJfhtrcSoT+JC3VNrxm9jI4QfManl
         fvOIGfwLGIXaGo3vnjt6XnxcYCLaaw4HKW6ggSsZCn2JpQuBcVSxb6sa4bmTiB94dMpB
         QfLpLLups0e+N+E/Xoy5rAIyYkqtCXyRJB9ZbwbvglleV92fxLrptOMFLQHmPnHFMBZc
         K+zaih9Mhw6kaDm3NHdzShqMFFjfsXtxRGAhAzjVGuMYBj0SYjo1pkMp5v7co6LX8c9p
         IZzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=aM63tNlbIAvjgzpHEPrUZ+XpUSHdmCS6v16bV4tCuEo=;
        fh=WXGLhJSSzv0nY9obDTIRcS5NmHhoJciTxLt+oDUM/M8=;
        b=BogksuNkV0XhvMT2YdxNVa564CxlM2s4i2B5Tg8ZqQUIdNLrYnPdSoS3ZolSTmXd2J
         K+duwrNchaU2wpBrrrq9NqQkbltDLlyltX4EmLDV41J95wt6K9hHOujbMbcEXMMDazIW
         SzcgBfDKOOHPaCilFTA4aqQ2DzoZZFLsmOCuasNwv9RGluFi87R9k9RvFRuzFu5HqFTr
         UX9fr0VX1E0DEbAMGml2sfTpqwn2qX6wGQ6PJbRbC1/5suGBpdFRJ5bMm2l745/eBadn
         02uGoacNqICnwwDCVyPBVj1Itrd/0xiS/K4xS/uGvMYg3t22JBlR2PgpuFkXH9ezHHH3
         GR/A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1795940982; x=1796545782; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aM63tNlbIAvjgzpHEPrUZ+XpUSHdmCS6v16bV4tCuEo=;
        b=L5qOuyW8NS68UJTKgUN7vk5R9sqG+92/Tqh1LFy15EWhcmzfxPiqKEcxoMxZUurbS9
         c6icER2FYTJYc+SpiaQyUeZ4USc074KqFRVzN3/+VYFx68lVWq/YkajijXglCAxkLCn3
         o4xJzN6FmD4Ycx9ty6WmwFdfCpGQ98o5ULK2zjMNgLk3aBc4M4wpjKXmWe4PEmuus9y7
         7CoNzrtMasiy1I4IIidrj5XY17EL0a3UhvT6uANmrpbH4b4wdIrh3KeLcicemuOBNEOI
         /OvaGZ7GYPZiyu9NxyK57OXFIivhcw+jA0GMOGEhJv5ik/Iqn+zqaGPQZBOseH1cVDVX
         88+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795940982; x=1796545782;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aM63tNlbIAvjgzpHEPrUZ+XpUSHdmCS6v16bV4tCuEo=;
        b=uFEOJ5cRxH1IKli4rU0+OAfXBjg9enTYNiAt+yEKdTqLB2bg6HaCTXsyL9KSodIL5d
         7CndYykrdrWPR0u3P0/Qc+s0GqXrgAaQMfEp42YtayUDixvOPDz53HA7C5HpZOzmjctO
         3PialETw4VYWIiMS3lJOOpEGNVzOt2Sle7QuQZQZSj/AXy3yDQEGvKV6nsnq3FylM4gD
         qGbdkHvrz9OVQlanJiNGGMqWaswCS4WjIyGNHVu5vbjiz4oBV04YjpXnkcyfkku5AwVy
         a831SQjHvEi4P8Wiyi4kFiYmA2kWNS2YfMiFhys+bdudV5W7lBDwCEF9vlTCgrOk/pT2
         9tTg==
X-Forwarded-Encrypted: i=1; AL+hErEMaER077oK0s7wi7fbbdUCGJKWdi4gYgbBP8/lEqlmNwLBNY2ojAQKlt5fCY7MX2WFCkY=@vger.kernel.org
X-Gm-Message-State: APuU4Z90lt+0GZxh0qQgHcZU87Qmq7oF6GwR0T7FPAG1KlyYtedfAXR0
	IOrdFieL3C2aAUDNFlYCwL11vsHt40GTiunyYqq2ClKj7YqVGfBDlXm/aNo0gRD90ysOrNDI3M3
	JJFIizkgUy7c7cSsQxAXhOSIAk9wAbi5bcxPvvdyhFw==
X-Gm-Gg: AZFdTZdfZKm33fJIP8I3MhgTBjnv/ubMacFFiVWUnT84AWMjzs/wJjFZZS08Stm/QnJ
	tJ9zk5lr+24YTE4+/ChYccdGlLo1MfQJZHtum09nUDOA9IPMnIa2axTF1DViwkzp7quPe9gJB8Y
	tQYDKaakUGKavp6bdQFWqqc+LkvsBIN8Wp4hax7roijWYqbUX4u9fL+QXAKafUlDDJ+uQIaNAnS
	DBKIUPED/nIO/qJVRhdDJV+bw2vbm/h3wU04TVfbfghiPDqlWJShBDFSQ0fwbimQCIJvORYx2lH
	csTqJpJ/oOCuf90dyndx71ksshyaKZq8GnJJtohXZpy4TAWLLq7arno7175ORxzExcp8KnXJdXr
	oXGMbbx+V13VRdJqV2nK7AvTqdK07t89GowGDyxhOypTGPCZm6to/wRoOgbGtr0sPjYFyCJm86P
	WtLjHqaRb38nfMxTmYy0GFuZO0sHCIowCXRjG7T9k7VeWMywA940s0
X-Received: by 2002:a5d:5888:0:b0:48b:1a0:5630 with SMTP id
 ffacd0b85a97d-4abb627ee7fmr53301090f8f.41.1795940982244; Sun, 29 Nov 2026
 00:29:42 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261029120307.721902-1-xiangwencheng@lanxincomputing.com>
In-Reply-To: <20261029120307.721902-1-xiangwencheng@lanxincomputing.com>
From: Anup Patel <anup@brainfault.org>
Date: Sun, 29 Nov 2026 13:59:29 +0530
X-Gm-Features: Aa3M54obdVvnXCUC1ZBnuqoAX-F8mXCWkeCzfqWmQVAX0aiRd7ljN79yKFjlaSY
Message-ID: <CAAhSdy0zFwLZPxKM8M8PObkSMa8CJJco1Qa8oHT2wRt_k9TSuw@mail.gmail.com>
Subject: Re: [PATCH v3] riscv: KVM: Add hart-to-vCPU mapping for faster MSI injection
To: BillXiang <xiangwencheng@lanxincomputing.com>
Cc: atish.patra@linux.dev, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, kvm@vger.kernel.org, 
	kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linux-kernel@vger.kernel.org, nutty.liu@hotmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Oct 29, 2026 at 5:33=E2=80=AFPM BillXiang
<xiangwencheng@lanxincomputing.com> wrote:
>
> Replace linear searches over all vCPUs in MSI injection paths with a
> hart_index -> vCPU xarray lookup table. This avoids O(n) scans on
> every injected interrupt and improves performance when the number of
> vCPUs is large.
>
> Both kvm_riscv_aia_inject_msi_by_id() and kvm_riscv_aia_inject_msi()
> now use the table instead of iterating over the vCPU list.
>
> Signed-off-by: BillXiang <xiangwencheng@lanxincomputing.com>
> ---
> Changes in v3:
> - Fix format.
>
> Changes in v2:
> - Use xarray instead of normal array to handle incontiguous hart_index.
> - Link to v1:
>   https://lore.kernel.org/kvm-riscv/20260730093614.983508-1-xiangwencheng=
@lanxincomputing.com/
> ---
>  arch/riscv/include/asm/kvm_aia.h |  3 ++
>  arch/riscv/kvm/aia_device.c      | 48 +++++++++++++++++---------------
>  2 files changed, 29 insertions(+), 22 deletions(-)
>
> diff --git a/arch/riscv/include/asm/kvm_aia.h b/arch/riscv/include/asm/kv=
m_aia.h
> index ab03f853e507..3b075f18e1d6 100644
> --- a/arch/riscv/include/asm/kvm_aia.h
> +++ b/arch/riscv/include/asm/kvm_aia.h
> @@ -12,6 +12,7 @@
>
>  #include <linux/jump_label.h>
>  #include <linux/kvm_types.h>
> +#include <linux/xarray.h>
>  #include <asm/csr.h>
>
>  struct kvm_aia {
> @@ -47,6 +48,8 @@ struct kvm_aia {
>
>         /* Internal state of APLIC */
>         void            *aplic_state;
> +
> +       struct xarray hart_to_vcpu;

Using hart_index_to_vcpu as xarray name would have been better.
I will update at the time of merging and also add single line comments
at appropriate places.

>  };
>
>  struct kvm_vcpu_aia_csr {
> diff --git a/arch/riscv/kvm/aia_device.c b/arch/riscv/kvm/aia_device.c
> index efc7c0bcfba9..b76ce0b4669a 100644
> --- a/arch/riscv/kvm/aia_device.c
> +++ b/arch/riscv/kvm/aia_device.c
> @@ -259,6 +259,8 @@ static int aia_init(struct kvm *kvm)
>         if (ret)
>                 return ret;
>
> +       xa_init(&aia->hart_to_vcpu);
> +
>         /* Iterate over each VCPU */
>         kvm_for_each_vcpu(idx, vcpu, kvm) {
>                 vaia =3D &vcpu->arch.aia_context;
> @@ -281,6 +283,11 @@ static int aia_init(struct kvm *kvm)
>                 vaia->hart_index =3D aia_imsic_hart_index(aia,
>                                                         vaia->imsic_addr)=
;
>
> +               ret =3D xa_insert(&aia->hart_to_vcpu, vaia->hart_index,
> +                               vcpu, GFP_KERNEL);
> +               if (ret)
> +                       goto fail_cleanup_imsics;
> +
>                 /* Initialize IMSIC for this VCPU */
>                 ret =3D kvm_riscv_vcpu_aia_imsic_init(vcpu);
>                 if (ret)
> @@ -299,6 +306,7 @@ static int aia_init(struct kvm *kvm)
>                         continue;
>                 kvm_riscv_vcpu_aia_imsic_cleanup(vcpu);
>         }
> +       xa_destroy(&aia->hart_to_vcpu);
>         kvm_riscv_aia_aplic_cleanup(kvm);
>         return ret;
>  }
> @@ -557,30 +565,25 @@ void kvm_riscv_vcpu_aia_deinit(struct kvm_vcpu *vcp=
u)
>  int kvm_riscv_aia_inject_msi_by_id(struct kvm *kvm, u32 hart_index,
>                                    u32 guest_index, u32 iid)
>  {
> -       unsigned long idx;
>         struct kvm_vcpu *vcpu;
> +       struct kvm_aia *aia =3D &kvm->arch.aia;
>
>         /* Proceed only if AIA was initialized successfully */
>         if (!kvm_riscv_aia_initialized(kvm))
>                 return -EBUSY;
>
> -       /* Inject MSI to matching VCPU */
> -       kvm_for_each_vcpu(idx, vcpu, kvm) {
> -               if (vcpu->arch.aia_context.hart_index =3D=3D hart_index)
> -                       return kvm_riscv_vcpu_aia_imsic_inject(vcpu,
> -                                                              guest_inde=
x,
> -                                                              0, iid);
> -       }
> +       vcpu =3D xa_load(&aia->hart_to_vcpu, hart_index);
> +       if (!vcpu)
> +               return 0;
>
> -       return 0;
> +       return kvm_riscv_vcpu_aia_imsic_inject(vcpu, guest_index, 0, iid)=
;
>  }
>
>  int kvm_riscv_aia_inject_msi(struct kvm *kvm, struct kvm_msi *msi)
>  {
>         gpa_t tppn, ippn;
> -       unsigned long idx;
>         struct kvm_vcpu *vcpu;
> -       u32 g, toff, iid =3D msi->data;
> +       u32 g, toff, iid =3D msi->data, hart_index;
>         struct kvm_aia *aia =3D &kvm->arch.aia;
>         gpa_t target =3D (((gpa_t)msi->address_hi) << 32) | msi->address_=
lo;
>
> @@ -595,18 +598,16 @@ int kvm_riscv_aia_inject_msi(struct kvm *kvm, struc=
t kvm_msi *msi)
>         g =3D tppn & (BIT(aia->nr_guest_bits) - 1);
>         tppn &=3D ~((gpa_t)(BIT(aia->nr_guest_bits) - 1));
>
> -       /* Inject MSI to matching VCPU */
> -       kvm_for_each_vcpu(idx, vcpu, kvm) {
> -               ippn =3D vcpu->arch.aia_context.imsic_addr >>
> -                                       IMSIC_MMIO_PAGE_SHIFT;
> -               if (ippn =3D=3D tppn) {
> -                       toff =3D target & (IMSIC_MMIO_PAGE_SZ - 1);
> -                       return kvm_riscv_vcpu_aia_imsic_inject(vcpu, g,
> -                                                              toff, iid)=
;
> -               }
> -       }
> +       hart_index =3D aia_imsic_hart_index(aia, target);
> +       vcpu =3D xa_load(&aia->hart_to_vcpu, hart_index);
> +       if (!vcpu)
> +               return 0;
>
> -       return 0;
> +       ippn =3D vcpu->arch.aia_context.imsic_addr >> IMSIC_MMIO_PAGE_SHI=
FT;
> +       if (ippn !=3D tppn)
> +               return 0;
> +       toff =3D target & (IMSIC_MMIO_PAGE_SZ - 1);
> +       return kvm_riscv_vcpu_aia_imsic_inject(vcpu, g, toff, iid);
>  }
>
>  int kvm_riscv_aia_inject_irq(struct kvm *kvm, unsigned int irq, bool lev=
el)
> @@ -647,10 +648,13 @@ void kvm_riscv_aia_init_vm(struct kvm *kvm)
>
>  void kvm_riscv_aia_destroy_vm(struct kvm *kvm)
>  {
> +       struct kvm_aia *aia =3D &kvm->arch.aia;
>         /* Proceed only if AIA was initialized successfully */
>         if (!kvm_riscv_aia_initialized(kvm))
>                 return;
>
> +       xa_destroy(&aia->hart_to_vcpu);
> +
>         /* Cleanup APLIC context */
>         kvm_riscv_aia_aplic_cleanup(kvm);
>  }
> --
> 2.53.0

Otherwise, LGTM.

Reviewed-by: Anup Patel <anup@brainfault.org>

Queued this patch for Linux-7.5

Thanks,
Anup
