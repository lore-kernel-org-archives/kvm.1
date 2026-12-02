Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796223758;
	b=osiDIT/TU+O1oC0d+8T2dKZVqxJ69Yx9bF8YKkPCdsSkUJzBZnAFiXCE0chAsASqvCSQ
	 EbjPBNz7GYQENe/0ByAWo5dSlPXzIXFXgwtrsHGM5KR4mE4imguzWQnkKMU5ChAmhZw7K
	 nVQ4QdxRDAQuXgqVYTLxGvlRgPST9i4cOL7UxW8KsUXNpLuD1vwHld0wv0i3xqj6RCT7G
	 7+QNQlPPsQZdklRHX4abFqjCWr2L16pYfnEotU5Pu1BxPLT5pTJ3OydkyzGf0QG//5+W0
	 aa/W8bDMC6UKsoAgjmsFNb0mOu9w2MyuSgqfjEAIwLsQAUMdccc2E/PvRfSnvkXDm1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NxJN9Gcpo0ClbrtcaIJ5jJzWASj4BbTKDJZFm99t9js=;
	b=C7vvLrgUCyPVoNqFZCWYv6TOHesdIiaXxpP6ThA8Y/Bbf+u5gs0Y2uozb1gFUhWMVX/U
	 fmx2zcygVrJzDU/vC72VH2OA6hBRJ0PsAeoxtsLH046mHKIhqAROa4OIJmQtr7r417+py
	 o7cixQdTfYMHyOXd39/UaSRfClG0W2Ip55jsuGBbEKMTM2TLmO+lFZq3A2pV4PAwGZxm6
	 oOU9podq7r8Rqgir2guSqvVXLUx0X3oNzEW7pktzn7f5BkJkPF2nqwuseSq80jv+W6Q3T
	 ccZkPa8+W5qjF+H+pL0PI0+VyqfTP933LUU780CCKcOjk9+J1z/iFO87lLhCfBkpW9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=lc0jT5qE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CB2E606A32C
	for <kvm@vger.kernel.org>; Wed,  2 Dec 2026 15:02:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CB2E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=lc0jT5qE
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so122879955e9.2
        for <kvm@vger.kernel.org>; Wed, 02 Dec 2026 07:02:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796223755; cv=none;
        d=google.com; s=arc-20260327;
        b=QJAPjyR8KVObDNNahjoY65hxdeCiT1FiVEEUqFwAmOTV6MQ0lrxFpFnBTG6pxCAtXb
         uLmqXQkVeRx13iyvHALgr+IyIAdx4Ld1o8bj3NCJWthSYi7+r/j0lQCvT2UeB7vQBGv5
         IgFhC8ZERKLucVBr+gwzLp7Cx7GE49yav92ulIxnhL45xKO7Eu6GDMccAAdOR59RuQyz
         Py8a5M2FG1B0GLcr4+la5uo24f7az6xUOAEW5N1hm36P3yzXw4fS2rkpAiZjdmDrZTCd
         xAa/bo0qthjD4HyrywIX2h/ugIgphE9vsK0z0JpaFruzaAFyUjJq5zwVhzXDcsQvq3v6
         pXqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NxJN9Gcpo0ClbrtcaIJ5jJzWASj4BbTKDJZFm99t9js=;
        fh=BFhuCNTWT4F2y5Qh+j/yL3Q2pb2+eVoCxe3BZjA8qV0=;
        b=gXLxsa2/K5b2znjbIQqYEN4xd480/FzJ3DQUgeULRgMEs8IEYCRPDNIHM9Zwav35lO
         IhJzvI14YbOXQCW0K4CaD5uXRrC3EavMbiy6xo57ZfHtfv9aOnKLpmuNGk84KkUi9P9S
         QjZCvgHKXIyTjS0Ovedm92Lgz7L7klQKcycDnrOqmwJ8aokwD5M3dVv96rgrlml4RwQL
         /xHqoBrecgXaSPcPg9nX75HaKXhxDHqJNiLcmmYPypyeLBGvE1ztqkqnrOUaa1yZSWwo
         6FBvpkMsIpv2njPMXJyk3sXFaq+IPlll+Nc4pEjBOv+tcupP6v8Y9eWDuKKfm8jcZNy+
         /b8w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796223755; x=1796828555; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NxJN9Gcpo0ClbrtcaIJ5jJzWASj4BbTKDJZFm99t9js=;
        b=lc0jT5qECYv0Dmt7em93KZ9mXXXpdXZndHUM0hnUvAJSx/BPAk/jL/MJLXXEMTTslR
         BQuTmCjrERhGOdh2iB2uEPk+4Pk8IujkbMGEoT5dnR1W7MFQEsCtXkBEYGRuf00ATlYP
         +uDgP1SXSKAPBPR71bk/DDRq0qIVEq8fIwij11cDk7tWFXgH177yjeM694uo1+POfg7t
         80yNYwYkdgfSbBXylME5630YW+0cVoI+SHkNk0KI+BRUKzzRxNCpxUPn2I+GOFNvsa2f
         ylfIRK4SNowSWyVInrquwg3f+AcQelz3GqnpH1/VVarsWU5J+gXGfPTKW1dB7+4nPvtd
         vtAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796223755; x=1796828555;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NxJN9Gcpo0ClbrtcaIJ5jJzWASj4BbTKDJZFm99t9js=;
        b=aSV72BBySyvvS6Ira9mu1Xv1uSJLA9ZmODMhcVLXrLcCX8CAo6PdxXvEzuZsCKSVB7
         kuvybcrcTjUB5BAPgTyjfI8eMvIKdgahd8xHYyr6WU59mD3GZuASchUqdpK/obEROao3
         I9/0BDzh/5eLOeIRcqtUQJjcNXOl0JHVyjzY7xnA+UY2TZpC9vbmaDZjzqYM45gnwNoq
         ySbqbeZMqHmNaZcyvCuCTMGpgn9io0+pXg5+oOuVC8fssXdzCPDeKC9qHy5P2XWT89PH
         6LnS1453PnPLrGY8LT0e0U+Q+XTBaNFDIpjvwm+/UwLjwCmasV7rgplfY/+LaQOE/9KQ
         1K+Q==
X-Forwarded-Encrypted: i=1; AL+hErGf18iRuRzxEKyTxkk8N+p4vIB4j37PUFYLIwMTlS3UffKjB3AzRIF0ZsclYGI3n4jqNWE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+EMFnbp1LbKw6MOn72fNl/sqixFQNTBlvz2apYP5o3oXq+EyHx
	G6tVsNU2Oo979OlV7iBEFc4TnzPGbsvK/3mgazkxy7oTdNvdTJdhFB3xMM79WRl0DIwFCcD31ec
	IuTlosMa3GgYrs+0f0+54sPl3Bakc8I+BDccjbkbuL87bXKLX9iOPB98=
X-Gm-Gg: AZFdTZeTL5QmuWvJdZncj6Fs7td1jZkieB425xmlchia44ntstadpRWm162mldfJfZJ
	bKxsSW7azoQlgfSXpKCJtefBAfdSmWyj07/kWajk0MLbOmzfz4lxis3ALrOnGhdvWiU7NPY5UBl
	lOQ3CRO0xbBwlKt3RTj402aWz96DctmvsxcFRJV3CGCat8Jy6rlZvKvPeOwwDuEsqBFDdaOgpdc
	LaQyag8tLbKes7qYjUhvbaqfM9I0vJ8OKxhgKOyLah7Oupvuxsvy2ED2b1C+rCL3PbXfQOFD7MV
	6R1plLPgiytOCsVtDRtuYAfQNjHZf+niK29+U8jgkyWe30ysOABOco6IyT7Iva5EC2MDRCQzLfF
	Ji+mD+ImGolSZ67fuXuJQWbRMTA4iQW7CWWghGJZjojfPHyfsVtGrCmS6H6zNMQpJRqPQZf1e6u
	CW8pAzyRgds9/ReQakeokdPrp5CSv2YiBLZazUWm4GtSPIEeozD0nm
X-Received: by 2002:a05:600c:8906:b0:4bb:a60e:a316 with SMTP id
 5b1f17b1804b1-4bba60ea355mr400135305e9.12.1796223755158; Wed, 02 Dec 2026
 07:02:35 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130082259.2524917-1-anup.patel@oss.qualcomm.com>
In-Reply-To: <20261130082259.2524917-1-anup.patel@oss.qualcomm.com>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 2 Dec 2026 20:32:23 +0530
X-Gm-Features: Aa3M54ohKKMbiLYjtcBM-4WKM6wEW-f9LV2taddxhhc6t-FmvqV5pK4-tAw3JtE
Message-ID: <CAAhSdy2HJwvuGQ61juYE1ni=vgXVXApTuHJNwTi0DAqtqNEGuw@mail.gmail.com>
Subject: Re: [PATCH] RISC-V: KVM: Sanitize TLB on both previous and next host CPU
To: Anup Patel <anup.patel@oss.qualcomm.com>
Cc: Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>, 
	Atish Patra <atish.patra@linux.dev>, Andrew Jones <andrew.jones@linux.dev>, 
	Paolo Bonzini <pbonzini@redhat.com>, kvm@vger.kernel.org, kvm-riscv@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Yaxing Guo <guoyaxing@bosc.ac.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 1:53=E2=80=AFPM Anup Patel <anup.patel@oss.qualcomm=
.com> wrote:
>
> Currently, KVM RISC-V only sanitize TLB on the next host CPU after
> VCPU migration but the VCPU might have left stale TLBs on the previous
> host CPU which may affect other VCPUs of the same Guest.
>
> To address the above issue, sanitize TLB on previous host CPU before
> the VCPU runs on the next host CPU. This can be achieved by introducing
> per-VCPU sanitize TLB mask where each VCPU sanitizes TLB before running
> if current host CPU is set in it's sanitize TLB mask. The VCPU must also
> kick other VCPU of same Guest after setting previous host CPU in their
> sanitize TLB mask.
>
> Co-developed-by: Yaxing Guo <guoyaxing@bosc.ac.cn>
> Signed-off-by: Yaxing Guo <guoyaxing@bosc.ac.cn>
> Signed-off-by: Anup Patel <anup.patel@oss.qualcomm.com>

Queued this patch for Linux-7.5

Thanks,
Anup

> ---
>  arch/riscv/include/asm/kvm_host.h |  4 ++++
>  arch/riscv/kvm/tlb.c              | 29 +++++++++++++++++++++++++----
>  arch/riscv/kvm/vcpu.c             |  2 ++
>  3 files changed, 31 insertions(+), 4 deletions(-)
>
> diff --git a/arch/riscv/include/asm/kvm_host.h b/arch/riscv/include/asm/k=
vm_host.h
> index d705b538875d..bdce08ca4b10 100644
> --- a/arch/riscv/include/asm/kvm_host.h
> +++ b/arch/riscv/include/asm/kvm_host.h
> @@ -9,6 +9,7 @@
>  #ifndef __RISCV_KVM_HOST_H__
>  #define __RISCV_KVM_HOST_H__
>
> +#include <linux/cpumask.h>
>  #include <linux/types.h>
>  #include <linux/kvm.h>
>  #include <linux/kvm_types.h>
> @@ -186,6 +187,9 @@ struct kvm_vcpu_arch {
>         /* ISA feature bits (similar to MISA) */
>         DECLARE_BITMAP(isa, RISCV_ISA_EXT_MAX);
>
> +       /* Sanitize TLB host CPU mask */
> +       cpumask_t tlb_sanitize_mask;
> +
>         /* Vendor, Arch, and Implementation details */
>         unsigned long mvendorid;
>         unsigned long marchid;
> diff --git a/arch/riscv/kvm/tlb.c b/arch/riscv/kvm/tlb.c
> index 2ae34632cdcb..cfff35d0173e 100644
> --- a/arch/riscv/kvm/tlb.c
> +++ b/arch/riscv/kvm/tlb.c
> @@ -207,11 +207,32 @@ void kvm_riscv_local_hfence_vvma_all(unsigned long =
vmid)
>
>  void kvm_riscv_local_tlb_sanitize(struct kvm_vcpu *vcpu)
>  {
> -       unsigned long vmid;
> +       struct kvm_vcpu *tvcpu;
> +       unsigned long i, vmid;
>
> -       if (!kvm_riscv_gstage_vmid_bits() ||
> -           vcpu->arch.last_exit_cpu =3D=3D vcpu->cpu)
> -               return;
> +       if (!cpumask_test_cpu(vcpu->cpu, &vcpu->arch.tlb_sanitize_mask)) =
{
> +               if (!kvm_riscv_gstage_vmid_bits() ||
> +                   vcpu->arch.last_exit_cpu =3D=3D vcpu->cpu)
> +                       return;
> +       }
> +
> +       /*
> +        * The VCPU might have left stale TLBs on the previous host CPU s=
o
> +        * mark previous host CPU in the tlb_sanitize_mask of other VCPUs
> +        * and force VM-exit for other VCPUs using kvm_vcpu_kick().
> +        */
> +       if (vcpu->arch.last_exit_cpu > -1 && vcpu->arch.last_exit_cpu !=
=3D vcpu->cpu) {
> +               kvm_for_each_vcpu(i, tvcpu, vcpu->kvm) {
> +                       if (tvcpu =3D=3D vcpu)
> +                               continue;
> +                       cpumask_set_cpu(vcpu->arch.last_exit_cpu,
> +                                       &tvcpu->arch.tlb_sanitize_mask);
> +                       kvm_vcpu_kick(tvcpu);
> +               }
> +       }
> +
> +       /* Clear current host CPU from the tlb_sanitize_mask */
> +       cpumask_clear_cpu(vcpu->cpu, &vcpu->arch.tlb_sanitize_mask);
>
>         /*
>          * On RISC-V platforms with hardware VMID support, we share same
> diff --git a/arch/riscv/kvm/vcpu.c b/arch/riscv/kvm/vcpu.c
> index 570b6864e94c..1fe48918f524 100644
> --- a/arch/riscv/kvm/vcpu.c
> +++ b/arch/riscv/kvm/vcpu.c
> @@ -107,6 +107,8 @@ static void kvm_riscv_reset_vcpu(struct kvm_vcpu *vcp=
u, bool kvm_sbi_reset)
>
>         vcpu->arch.last_exit_cpu =3D -1;
>
> +       cpumask_clear(&vcpu->arch.tlb_sanitize_mask);
> +
>         kvm_riscv_vcpu_context_reset(vcpu, kvm_sbi_reset);
>
>         kvm_riscv_vcpu_fp_reset(vcpu);
> --
> 2.43.0
>
