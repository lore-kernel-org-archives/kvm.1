Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796012909;
	b=mEn+8URoXSnkJzddLFMsGTlESQtsk6mpCvHGCMDQ85a0UNRMiAr2ZX+QChy9gVslqAI0
	 jUNRJgxcsNISCbbOuLuUnAKeol2O4Wcd7ev6IkXq+76v7Rb+IdLtfgsE4a4DogkyvShow
	 +mAXWw78KY7nSUh+7oy2JLc01Zc4Om4pdS0YbtSjU1Ly6NS7VYcDo+P9hGvIwPKJyYald
	 mkJRZIYmS/UNMHr703m3qVG3vpaVFA6lx0fypkksA+YZ5U/6rcdhEGNyIAz2Ab8LAq5sp
	 WyZq2P82YjcFIZSyzns3uYRoH7IFpaRe51TxoEQorbS2k5M/7e+n7/k7HKK91vR2vVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796012909;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=O+373NbJTG3iu55N6zF5eE9VxgGEZ0RQsPZ7KjIzSaA=;
	b=B/gUFgEXyH6iRHHowkyB5cTY6IKY92PkvW7T3BC7pCIuDnMnvpUXnQ7Vu3Bi0zc9TkCF
	 5ZP22py9accgfZztv2Xur3nCaIOFTEi+OnhHzyulA4LY7R9PDrBlqu/zweplHnHjFJN47
	 ueZ6VFdTvD9k8Q04i6+0G3/54mOvnDKh510plhukkgQp7nkaXjZChrH6veEcbStpI3zH3
	 uD2snLIyQRYguP14lzIXtujE/z5K49XLk7ivucJ1ocuTwEiOi9hveg+rk4pPj4xRNJi9m
	 C1SuBbvHpCEkQgSvj3IT1nnfHAkXMe4QiTUU68RKLuF8McyePKsVak2gOOMAQmP9z6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=VrnemGUR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C7F9606A31C
	for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 04:28:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C7F9606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=VrnemGUR
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so40923645e9.2
        for <kvm@vger.kernel.org>; Sun, 29 Nov 2026 20:28:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796012906; cv=none;
        d=google.com; s=arc-20260327;
        b=MZxqJabpumVbAZHka9+mqsrQxbTe2NrdV9r+MswcgN5Y/aGlj79OhuXnRXhD9mVK3P
         P5lW/nnXLf0E81L7a2arrsIrJ0F7OJ4OLvXHZllhD1bRuBiTXn7Hr3a9Z4EN0NXVoEaB
         EQQ+0YODw9qMjxyz1I1ewX5uYQn6Jsy8tQ86N4dNIK1yjX50sZlj28l7qv+2s4mxjgD6
         MFFiGR0tf+a75n3KacFZqZVExHRO9IRlkRjwY1kkkusx715vledOGuDkrEoddIuNl69P
         oRTFTgMdRLLBjWhArYtae+cqzxU0Zs8T0ZETgFqfjyNhK5wGsySDlx3al5gA/DAhUo+6
         wTZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=O+373NbJTG3iu55N6zF5eE9VxgGEZ0RQsPZ7KjIzSaA=;
        fh=N4vyZCkoSx04qKljW9PnB+3P1phbcOkJCZZU44OOPcg=;
        b=Ng5olMsswMjoRTX/nqAZBCbp/3dZJ0hUlu4E+ZHFFoLz/0mCILymys9k+vYDL6TJM/
         oqK0CK+ZepIwQR8p6XsrjbTCk1GbUAR3Qe2kzH3SiyjMAoQNJNG5O2ExAQssedP4MJPn
         k4n8LmudahGYm0w9w9NV/SR6wqYnmftSE+hfjYtDECz9kKRPl6EsiCxVKXYfdf1jz7jE
         KJKygtSENOe2LJcEK90XOELgcQUQyZ/yXyEKHRsqNuzxD323hB9syHL6dvtBuHo7AznZ
         DMIMS4u0drCxfCz3K3e2qzeuBP+Q9j8NGmpkujMymj+Os+ytCkAFIqt1aDYxPDbF8FXR
         C68Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796012906; x=1796617706; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=O+373NbJTG3iu55N6zF5eE9VxgGEZ0RQsPZ7KjIzSaA=;
        b=VrnemGURj8LkksRVP6uHhXVC0EjeDecNDKEcTO4OZUIkW2IjJQn3kxlZV0cZRibGqZ
         NKvlu/6/4x24DvMrIpelg2LkLJALNWZXiBIod0B2Wijf8QX/ZPeBi47FFAUvUJuIgAkA
         AYHQhxp+jY+iKEglXsmPz11cvb65Ok8YraXtOcFoQnCRyfQacQ4r0Nwbb8YvHYOQmlui
         d/dWY9xxnlqe1ZJWhXYJi0u1p6tfnL2sqwKx3PkBDKG89OEVrqq59HfVygSYvMMOGvle
         hOJIKn5X2FbczlXY38k8B4/48jLuJeTnRsDIgHilmYiMRH8xGiMPMPLb2T/NgMD1cesH
         k8kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796012906; x=1796617706;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O+373NbJTG3iu55N6zF5eE9VxgGEZ0RQsPZ7KjIzSaA=;
        b=mxAeyuYSvQXIM6vISeWGUsGrs6N7xJk7SMFhNrQNvo4ArGbVK4e8/LZCa6enpErnsE
         A6pILBFyb0pvyJcC1i4PP2liSIjWY5xtzwScEz2Zzioel18ysPI6Gj4OY40s0ybjNHzz
         Mx/ixsKoHZP7hBwNui5PknJsZhCuuF+DwGmvxo4BGbE8sviYWOQbH7+UMQxCnwH5mIFd
         DPtZlSYb5WYfFd1xc+yrmW2oYwPzGqZbiNKyid+6OO3LhNbfeXJz5lJeTgeIY6BMNigK
         BHIl0gawc9yQShRT7LhUmo56RQXYwGDv0K8D7wTOgY+T6d4U65q7HpRxSVS+jG6JFSV+
         ea2w==
X-Forwarded-Encrypted: i=1; AL+hErE8tlLmIPfxtXuavtgODFU0Si4WLwD+sZliy0I8P8WoTWNngkKhIzKrrBaC+vtWGph6dQA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8nzpL2LU8EW5JTWwEwKIZxAcaO8/77W5hyqWwLCVb3hyROhgXa
	7zIDSlnsfJGEnCEinUZsBKKWxzLzjTB+zIlzzmM6J+9PP5ZNDw8FaggTGXeBzrA0QORz/d4LDRB
	vPRZBfpxm6djhcCsJaQFEWpXy7icisZJ23JcXUhxyz0e5SLL1AefG
X-Gm-Gg: AZFdTZfcy50W8kkvpnNmjYlcRnzsCKiET+Tpa/K+kmR9/durvhZDFYqFC3zV2EQdlUi
	HiAXcZKcHPqXQC925R31OauTbActY36B3wydeEkMg53nxjtCTXFO9ZJtpLGRUNuwvplRC6ZD4au
	KmNPMxcvoRN41QnBHL/KKP554UD6NMfJvwh9+mKP7C6bIvb+s6gseMAw6BvW042hDak6LhOX49U
	tGP6UKGgf9WwPiE8A+f9AAEYO1mNcmreqyfjWgEBcu7l0FxNWRFF/ZzltRCUJU9aResUk/qNZLz
	EQjYNMk2F2KlQuI2npRuvv1CwR5wPysgWT0uKGo5/VmKUG8fi/mxpYen1VHDQlM0pwRxO1qY+MG
	SMf6zfque8CGaT4rTxuci6jDodAmL+JslPC0aCgou4OMSQ/MukJQdmNxFFBqEBvXj7NUrcjk3V8
	rH3OY2qv67LRJsATMtI2iOkSvFLtsu6EBZEJenVjFNqg7od9RDy3BtTNYu
X-Received: by 2002:a05:600c:530f:b0:4bb:680f:9a3 with SMTP id
 5b1f17b1804b1-4bb887e220emr640715255e9.2.1796012906566; Sun, 29 Nov 2026
 20:28:26 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261118062104.2912910-1-den@valinux.co.jp>
In-Reply-To: <20261118062104.2912910-1-den@valinux.co.jp>
From: Anup Patel <anup@brainfault.org>
Date: Mon, 30 Nov 2026 09:58:15 +0530
X-Gm-Features: Aa3M54qqFvFmFNjmocDsPDAQ3XqFDdKuyQLTXkZzJ2f9pyxQ5TyaI17e1QF_Kfw
Message-ID: <CAAhSdy1RgEj1MwuiCz1e+-i5-ssT4hJQuWWgiOkvU9W33a4Zcg@mail.gmail.com>
Subject: Re: [PATCH] RISC-V: KVM: Run vCPU timer callbacks in hardirq context
 on RT
To: Koichiro Den <den@valinux.co.jp>
Cc: Atish Patra <atish.patra@linux.dev>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, kvm@vger.kernel.org, 
	kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-rt-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 18, 2026 at 11:51=E2=80=AFAM Koichiro Den <den@valinux.co.jp> w=
rote:
>
> On hosts with Sstc, kvm_arch_vcpu_load() cancels the vCPU wakeup hrtimer
> with preemption disabled, including when called from sched-in preemption
> notifier. The vCPU reset path also cancels the timer under get_cpu(),
> with or without Sstc.
>
> On PREEMPT_RT, these callbacks run in softirq thread context, so
> hrtimer_cancel() may sleep waiting for a running callback, which is
> invalid with preemption disabled.
>
> Let the callbacks run in hardirq context on -RT. They only rearm the
> timer, update interrupt state under a raw spinlock, and kick the vCPU.
> Similar to commit 9090825fa997 ("KVM: arm/arm64: Let the timer expire in
> hardirq context on RT").
>
> Cc: stable@vger.kernel.org
> Fixes: 3e1d86569c21 ("RISC-V: KVM: Add SBI HSM extension in KVM")
> Fixes: 8f5cb44b1bae ("RISC-V: KVM: Support sstc extension")
> Signed-off-by: Koichiro Den <den@valinux.co.jp>

LGTM.

Reviewed-by: Anup Patel <anup@brainfault.org>

Queued this patch for Linux-7.5

Thanks,
Anup

> ---
> Tested on SpacemiT K3 (which has Sstc) with an -RT host kernel.
> - Without this patch, with the vCPU thread running at say SCHED_FIFO/50,
>   just booting a Linux guest triggered "scheduling while atomic" splats.
> - With this patch, the issue disappeared.
> ---
>  arch/riscv/kvm/vcpu_timer.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
>
> diff --git a/arch/riscv/kvm/vcpu_timer.c b/arch/riscv/kvm/vcpu_timer.c
> index adbd1617b78a..79500aa61130 100644
> --- a/arch/riscv/kvm/vcpu_timer.c
> +++ b/arch/riscv/kvm/vcpu_timer.c
> @@ -98,7 +98,7 @@ static int kvm_riscv_vcpu_update_hrtimer(struct kvm_vcp=
u *vcpu, u64 ncycles)
>
>         delta_ns =3D kvm_riscv_delta_cycles2ns(ncycles, gt, t);
>         t->next_cycles =3D ncycles;
> -       hrtimer_start(&t->hrt, ktime_set(0, delta_ns), HRTIMER_MODE_REL);
> +       hrtimer_start(&t->hrt, ktime_set(0, delta_ns), HRTIMER_MODE_REL_H=
ARD);
>         t->next_set =3D true;
>
>         return 0;
> @@ -148,7 +148,7 @@ static void kvm_riscv_vcpu_timer_blocking(struct kvm_=
vcpu *vcpu)
>                 return;
>
>         delta_ns =3D kvm_riscv_delta_cycles2ns(t->next_cycles, gt, t);
> -       hrtimer_start(&t->hrt, ktime_set(0, delta_ns), HRTIMER_MODE_REL);
> +       hrtimer_start(&t->hrt, ktime_set(0, delta_ns), HRTIMER_MODE_REL_H=
ARD);
>         t->next_set =3D true;
>  }
>
> @@ -256,12 +256,12 @@ int kvm_riscv_vcpu_timer_init(struct kvm_vcpu *vcpu=
)
>         if (!kvm_riscv_isa_check_host(SSTC)) {
>                 t->sstc_enabled =3D true;
>                 hrtimer_setup(&t->hrt, kvm_riscv_vcpu_vstimer_expired, CL=
OCK_MONOTONIC,
> -                             HRTIMER_MODE_REL);
> +                             HRTIMER_MODE_REL_HARD);
>                 t->timer_next_event =3D kvm_riscv_vcpu_update_vstimecmp;
>         } else {
>                 t->sstc_enabled =3D false;
>                 hrtimer_setup(&t->hrt, kvm_riscv_vcpu_hrtimer_expired, CL=
OCK_MONOTONIC,
> -                             HRTIMER_MODE_REL);
> +                             HRTIMER_MODE_REL_HARD);
>                 t->timer_next_event =3D kvm_riscv_vcpu_update_hrtimer;
>         }
>
>
> base-commit: e9bf49bbc4227048685c78f97e1446845760df4f
> --
> 2.54.0
>
