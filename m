Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798450395;
	b=0KnqHaVgUJWZ6g10Hme/IGm1oKcscQldZJ9kLook0obuWQWz8IR1O8WjkKJVpSRA9n9y
	 FPkEi/mWO0XEXuzghh8j8uNKAkspUj8eXLPraNIKohtYXV9Qb5A/6yLgmz4uzs+zO0xvK
	 MBDyErxPyGgKf+5WwqoKDJY/et0pgZi9IS0+WdOLL/rrkqqh7r7aUAqdw61YaH2ptzFIk
	 NPbvRk9XtbcsrlwTPeGR1qARZKMbVEkRpj3INRMycsFVKS6DpcFCsCQXUtvLF71oCXWoV
	 aKwwj9BTNnhdJmntCTuDrc0x0jW/Por2qnyrEte6w0W0em2CEIVbchQkUWLmUazwZEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798450395;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5mEEDd6lp+Emo23QKFVMO+hTYtKbjvNfdTGanBA1Y3c=;
	b=ka7bmjg83yR7JfExi//eTM7de2KwxGkPsD/OQtTFgwXn1SxEScYqlw6zgEMfzLCSJ3cQ
	 gA1mUWZUhE3D7roepDfSz3t566mHiEi3mVkeA7Ok9HDXgYu/RIDWwE65e4DfSdOFVFbdh
	 84osfInhiwrHonQ4m5qcHGbuoZiDWt63YHQjqlMr/vBlZF7dlDKD0krwEOp5knQfJf7Yu
	 dyReYXMILt4tCZ34JF46pMDnEbv75siATHIVJ8dMuBN7/WCWXWpvA6HOHZJ9WYZT+LTHl
	 AFz+2v2kT/wlgHlDuCVuIrvia5ILN+FAp+aG8fvB9OcP0LBhd5w+owxKmPiN7XHBsEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fjO4U7xk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1193A606A682
	for <kvm@vger.kernel.org>; Mon, 28 Dec 2026 09:33:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1193A606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fjO4U7xk
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-681e3bfaee2so4444249d50.0
        for <kvm@vger.kernel.org>; Mon, 28 Dec 2026 01:33:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798450393; cv=none;
        d=google.com; s=arc-20260327;
        b=R8YBRtt2jXdQ1Ir/mY4vSy4pWHqjZMqiPV5GgxPsrCkk2NKJj0rz9lLiPvDlmKg4Sy
         HXdyflphPzjN+zGgdUDOcyPKwz8O5pJCrax4ZVSmaWXe5/PLkBkDsQR8AI4+7Pf5tsoe
         8zmGhrYSQ2BYZlWcChNnRxx+Fcc28zbwME1Km3Z6UFWHvv7tiRG5B7ClQbbfncTL16tn
         9znrrJ661DtW7H3eqiQycatgjRtI055/6dG3IpzOWGBsm2nSnqBCnwTekSEJ3OqxBECq
         n/YTTZJOiqkncWMjGH5PFea5thPQpf6BEkFJafWVZsyDqI51IZ/9dFUQevKhBn31pNQg
         iRpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5mEEDd6lp+Emo23QKFVMO+hTYtKbjvNfdTGanBA1Y3c=;
        fh=Vnvu9ZtUhpEp4sPsrGez3IvcmWL5qby5153T7R0lsqc=;
        b=LRJktCPSVasknDsGnO/oaAqycP+o4IKzP0QMDAMy0XvtaApvqcILvO0fPCTCoKlkEd
         3b6aVaGbYxbYXDDaVb6oJ1Jo+Mvifcv5jaDBHtfomzgdyydoMyDdArTUOCtLfMP3vzJA
         CyfjErlD6n9XGUZcWgAI5FXiuAVBbG9LgiLKgMWLl0FF4HykJtpi5HR30CaLo+TtRndQ
         X/pU5N19YhUJC3hyXXhw6S/Gon35DEuQrc73sqpZtA15l5pNEuBl2CNGhcWLJuRgZY1D
         ohIryggcYOnofDYgISxRnIyC3NLy0EggaIl68DuezdB4w7Hvrl/7TuqC64M/gT+0k1Tz
         jOwg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798450393; x=1799055193; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5mEEDd6lp+Emo23QKFVMO+hTYtKbjvNfdTGanBA1Y3c=;
        b=fjO4U7xkC2x29GFfdQCq/vsIwG+tNzEidXrp45Cr0lsZR39QhJXzbhxgVboxo0coPd
         gUtP3vLh+UXQ57IsUVNzoSz4vJU5dyeWLPyhuCAf8YLTjZ9HrGwE+ihdSxRxU15NzFnw
         /IqfC7uW4hPDE2r4EHJNR3nU+MOU+QOBDKmmvujsbeGlROoPzd56+E+tRdKPWDzeBw/s
         yUoEpOzFFpgZaR/vre+K36mXrSADp2z4SP8ohK/fIP47q836og0Su3GVSfBNBisu3fe3
         cyr2aJ0QmtX6u7nQm3tsp6hLkOCq32je7dzlQJyJPtEZixcUaLfzXJlWRMrWGQhf7gRG
         Efrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798450393; x=1799055193;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5mEEDd6lp+Emo23QKFVMO+hTYtKbjvNfdTGanBA1Y3c=;
        b=VyLEwbDXeV+XR1ftWkG9imetwOFG3gZcU+9a2tfnEXWTg7mbkEGmo7oc0wP1dLLFMC
         AZxJN9bnerFACqKWxr038nfngYufVj5wpqAtsahcEPF93mcOEa1iP/F9Db1oJSxVtnsf
         HAm2VNcMbLgqUaf/5V4KIHHDfeQtaJ1U6Hk8Jc58gdrIcI4Kk0z26jW//UeUfcfBBH3x
         BUv8Py7Mf+BqJIcYakyTqC8f5SqORJhLBzvyS8i3pP8hQtrrLEz8ePyRMnslnxOmWdGc
         +EXh7xMAXwyhoh7gdDModAY2HJvXsmeYVlT8EKQt5sq+bnNtNChLqeFlBOq5tpNvQkUs
         JnoA==
X-Forwarded-Encrypted: i=1; AL+hErEVbmJeDUvwW2qYD0wAG0VBpMrdbhX8npQevXMl7IHDwXr8ZnwHIFAPMCL5R8qNSsFWkog=@vger.kernel.org
X-Gm-Message-State: AB4q+uFumKooKU3H9K03ujwqI8LQRrr9V59wKfGgEaKthhXKhcPfikio
	go9dJZD4QdwhUj7HuKTZrQPaYUxe7A6LEvhuIN/+KI/gqWvjxMxhEPyrpxDxlct0XSh+3Bs3GHl
	zL5t59mL+eoau4Cj5j5PHx29LrU8ILwk=
X-Gm-Gg: AZFdTZfX53yqReVmJLROSpU7eOuxf9yqCJSONFa0bH5gAhNkdU9zmM4OnKORleJuw1j
	F7W03NaAWGbx40e317KsIQ26drel3QaJxl9sTdfPnrU2MBEHy52q/tR/PcVh8SHYCeffPI/cKSE
	dYHPfWX4RIRX0CAQAAN2P9O2gfL98YKMiVyRzCI0aYZBt/jPUvPF8X/3Ob/PAETQ9ZlecTp/m7a
	0084IvzKIpF+2K8ycpP3nEafYvNKx7mgyE1kUmRuopr/F4BaW5dhMBMAGecu9c0caJnbuRq5hUl
	vecdf7oAajspsuAHeD00J2JV6/qMZZ1Bs86kjTKEcpbcByCCIszwlTPo07oF27ffsEi8x1BtOLl
	eZWH135ItP2BEpT1y+WxwXGZZS8W9tVg43/bugPbkVu6oBDmF+jFlhnz1gaWeMB+KY1a//TG2dV
	LP8u3YiVfMLmA0T/I/qxfTrkV9+X9rR3c2I2vjrP9jAFwAInFAuUlnHJKPSjvO458yMSDX3zES1
	LDTysb2iOuTJzHJWSDPtSkoGZgyBoi3zg5J9fopJAd8B4L/uwAa3kSXsTtZFQ==
X-Received: by 2002:a05:690e:1906:b0:682:53ab:c511 with SMTP id
 956f58d0204a3-68253abdd77mr1629361d50.33.1798450392891; Mon, 28 Dec 2026
 01:33:12 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224-rt-mips-preempt-rt-v2-0-be8ce9341ef3@bootlin.com> <20261224-rt-mips-preempt-rt-v2-18-be8ce9341ef3@bootlin.com>
In-Reply-To: <20261224-rt-mips-preempt-rt-v2-18-be8ce9341ef3@bootlin.com>
From: Jonas Gorski <jonas.gorski@gmail.com>
Date: Mon, 28 Dec 2026 10:33:02 +0100
X-Gm-Features: Aa3M54oTfxzAs3nNN7W5yIycZ53ro6lhn64g-uGL-Ize_h5aD8EAlqxs53WE_bo
Message-ID: <CAOiHx=kHuo8Ls1RL0tYXYhYYY=j=EXR8iP9Mw7qfvWcFvDrhUQ@mail.gmail.com>
Subject: Re: [PATCH v2 18/33] MIPS: mm: Read the CPU number with interrupts
 off in R4K TLB flushes
To: =?UTF-8?B?VGjDqW8gTGVicnVu?= <theo.lebrun@bootlin.com>
Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Florian Fainelli <florian.fainelli@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, John Crispin <john@phrozen.org>, 
	Jiaxun Yang <jiaxun.yang@flygoat.com>, Huacai Chen <chenhuacai@kernel.org>, 
	Paolo Bonzini <pbonzini@redhat.com>, Paul Cercueil <paul@crapouillou.net>, 
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, Linus Walleij <linusw@kernel.org>, 
	linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev, linux-perf-users@vger.kernel.org, 
	linux-gpio@vger.kernel.org, kvm@vger.kernel.org, 
	Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
	Gregory CLEMENT <gregory.clement@bootlin.com>, =?UTF-8?Q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>, 
	Tawfik Bayouk <tawfik.bayouk@mobileye.com>, 
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>, Florian Fainelli <f.fainelli@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 7:50=E2=80=AFPM Th=C3=A9o Lebrun <theo.lebrun@bootl=
in.com> wrote:
>
> From: Florian Fainelli <f.fainelli@gmail.com>
>
> On UP the flush_tlb_range() and flush_tlb_page() macros call the
> local helpers directly. Unlike the SMP wrappers, they do not disable
> preemption first. With DEBUG_PREEMPT, local_flush_tlb_range() calls
> smp_processor_id() in preemptible context on the MTX-1 during exec
> and mprotect. local_flush_tlb_page() has the same ordering.
>
> Move the CPU lookup and the context check into the existing IRQ-off
> section. Use an irqsave guard so that interrupts are restored on the
> empty-context path too.
>
> OpenAI Codex traced the warnings on the MTX-1, prepared the change
> and tested it with DEBUG_PREEMPT.
>
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
> Signed-off-by: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>
> ---
>  arch/mips/mm/tlb-r4k.c | 17 ++++++++---------
>  1 file changed, 8 insertions(+), 9 deletions(-)
>
> diff --git a/arch/mips/mm/tlb-r4k.c b/arch/mips/mm/tlb-r4k.c
> index dd8d002aed78..608c72c17fc3 100644
> --- a/arch/mips/mm/tlb-r4k.c
> +++ b/arch/mips/mm/tlb-r4k.c
> @@ -111,12 +111,13 @@ void local_flush_tlb_range(struct vm_area_struct *v=
ma, unsigned long start,
>         unsigned long end)
>  {
>         struct mm_struct *mm =3D vma->vm_mm;
> -       int cpu =3D smp_processor_id();
> +       int cpu;

I admit I'm not very versed in preempt, but couldn't you just use
raw_smp_processor_id()? Now you are always taking the lock even if
cpu_context() returns 0.

>
> +       guard(irqsave)();
> +       cpu =3D smp_processor_id();
>         if (cpu_context(cpu, mm) !=3D 0) {
> -               unsigned long size, flags;
> +               unsigned long size;
>
> -               local_irq_save(flags);
>                 start =3D round_down(start, PAGE_SIZE << 1);
>                 end =3D round_up(end, PAGE_SIZE << 1);
>                 size =3D (end - start) >> (PAGE_SHIFT + 1);
> @@ -163,7 +164,6 @@ void local_flush_tlb_range(struct vm_area_struct *vma=
, unsigned long start,
>                         drop_mmu_context(mm);
>                 }
>                 flush_micro_tlb();
> -               local_irq_restore(flags);
>         }
>  }
>
> @@ -214,15 +214,15 @@ void local_flush_tlb_kernel_range(unsigned long sta=
rt, unsigned long end)
>
>  void local_flush_tlb_page(struct vm_area_struct *vma, unsigned long page=
)
>  {
> -       int cpu =3D smp_processor_id();
> +       int cpu;

Likewise.

Best regards,
Jonas
