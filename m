Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795955456;
	b=oUO+B0e3MJzP68ziVFYoWOgEHJVSWEb1OMTTtbXL1DHyx3BQ9U/vECGFHww39LZJojJ5
	 IfQ8/X+Lzt3FAyTWZXE/Yu7TbrH2dJFdpm/SXrvIlCKIpUH8q0MpOehUbDrTYhbcLbm8X
	 xbcYVePaiwvPGWnuZgs0s1/nFVTiyqvk+Hv92e/IdT9ys9IhlJfq2Vje/8mkcCOVrr9Je
	 9VOLPbbxRByx0KOQHH/bQnSd79G4vz/DSt4igDdfGeDMAhC7TrdWFVkDmElEcB4neLZ3S
	 Ld4Kg1TQspC9+SvM4u/FM1oRO/bUfvjMcZcY+wc5igieCzaUgRFhA2TuHZdJBw8yfOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795955456;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=XBdW3/PRNJ79Z5MtY9JXekhT/hV8wcJjrYBoLagyy24=;
	b=YIOn7nppJ3soMVXzKttzFkqXmDSxNO0YEVFhtDOlrMNXP6OxZ53eKJIYH8AjI1ARaQky
	 znH+2bgj4Uh9OINAkoeuD2XDKc4Gp0JjxcF5EhOi/+QxL6MErYwzh3vTFfgIbjU4Zmi/6
	 K2joXLjrUoVp3dw/PTDspKJ2eEIIwG0K1PZ1Q4/3MrsG5bCI1/2APaH88cALsGjvC4eCn
	 GKzn7Vlwx8B0DwZvy78IP/dbch5CHLaT0/rF8nDCK/pZ3d+r6LW6cx6+AhtND3amD7VFz
	 tZhY6/YPvDqg/9xzsPAKCx2r9x7M74EcdM221yX1JW2QsqPO1XPmgOdcuhVkEaFt/QA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=s2wRH6gH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A67F606A31C
	for <kvm@vger.kernel.org>; Sun, 29 Nov 2026 12:30:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A67F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=s2wRH6gH
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-492690dd5daso7351115f8f.1
        for <kvm@vger.kernel.org>; Sun, 29 Nov 2026 04:30:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795955455; cv=none;
        d=google.com; s=arc-20260327;
        b=jStUEyFHotnyb55XhBmoJ99izVpMgNDQaOJ/vbkWsTo+o9OBtvjlJv6Q/Exoohy3JK
         slRQWtGu/MWT4o56KtP5XHoD4FstCSm75HIb6LK4Z+Yb3hsCDKHgQ0Q1M+nyg+o5oAIC
         I9iAViMdnRUlM9LslayLuFn51EaaUopa6ahqOmHbvlA7Bqtb2s8OHaY+o7rz9cE3Yr0D
         89FvxHEiw9qecaAoXFe5eXO1yPSatZ50iO/XRgvwyzgsUS47BFPmK0Jg0y1/2gDuTf5b
         qv3c0ucc+yxSpFBZF6nxBXKmF6TfNGc/eEXmicbkqsoJ/MRVkwNk/wDzy/pddBlh56O7
         Vh1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=XBdW3/PRNJ79Z5MtY9JXekhT/hV8wcJjrYBoLagyy24=;
        fh=F/Sm74g7wCZqKepMc03AOr/Zhp5GayHW953QvZvlOFE=;
        b=B/Jm4CkPsJ/GBpx5kLi5z2OCvS10rEnc8h9UHAfsXOeU8x3q2vexIr2wwJ3gQ1HyKm
         y9EN8cUyVYHQKjDQbbu4CEg3UxaB/5FX58BRDdkxENS7Mlcy9klRQBi7+zt1uXag3rAI
         rMH1dKZn4XG3Lkn7iDIT/cga38ghkuV1S0IY6U8JDcabSWDDc21QJbQjQUkwU6pJVvDC
         o50X7S+sB4xgslxGaoJBxvxlxJfSY8nA6EwHQW7RkqtNiV7fKPCAq281FXyuawmjQqdp
         rKMl011tDoHxu3ZCOr43goAjcp1ETbg/o6n24u0pBXtvv0D4fLgzCfD4ElVUZsJ2imZ9
         NIDw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1795955455; x=1796560255; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XBdW3/PRNJ79Z5MtY9JXekhT/hV8wcJjrYBoLagyy24=;
        b=s2wRH6gHZHMI66XJzzMndgsrfWs5KJ4zA7xc94Aqxda6f1XNnGfBvVzOxxqRDDeWuS
         +uxxi4BkknQOOMh3PmX+d3gHK9Vp5B0e/2SBkNimm6lC+liqf9T2MUywp2hlurLNCiAm
         bxFxXO4HO6CYT0GIKq5JRMgfJeFS46HUps3rr+sNJAVr70q6ZurXia+Xt8xEoYCjxPUL
         OOXyLEUxOuX/RAh/KGsrtcf7AHobHrP2WnGzS0VGEq9DOAWcUUxwAYlk6C47f6f374OA
         jVL0b4yRU1KVCX5yTbtPHnL8LjWRpXBaj96e5yJrZJFJca661Z2rH/8f905v8GoIte/Q
         ZVvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795955455; x=1796560255;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XBdW3/PRNJ79Z5MtY9JXekhT/hV8wcJjrYBoLagyy24=;
        b=xdBefrF4jWauAi9hyu1zzPEa2vCJwUwogNosxKNFTPSHhy4y7B5iM7TmYhIbjacQaD
         +zmQsQQVA67igq+dO3P6D6WX9icMKk+2MILP6KpKk3mZarDmJchp6Xb4wf+J3cUs3BPu
         B2GX/NtxN/FMAaJloXSr45G3cksMmfpu4tFLv/QPoDexIW98ev+kH5oi4fsvKCIll+qy
         1yHjrMlTxDph/Z+Z0V1T0CSpzNBo4tByymC5xOD7FkZqPoJ9Z5+o3ZwCHxXPMAookM4A
         DeApmA4wFGIegrK+zxSz8gp1MFeutOL9p4jXF+Gh/C/u38S5aNSGInZhjrsb8h1LwpK9
         /lfA==
X-Forwarded-Encrypted: i=1; AL+hErGYZxnt9nTBTs8z7E3/B0aQ7INMD0Q4E3BZXVdMThv9RiQuuLkFnxCLu7NzjpFrx/VRqxI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9SJO0rDBzIUP0e0rKgiXLHfRPu8MRmecsLuSw9luuPStSeyo3F
	iA78wAjhQNh991sJqemKIGmzgzTTmkhQP3syA+f/gEemtO/cbELtXAhQS/yAmntx3XEXHrAHGx/
	auZPCNNRmbxcXRB3mpuahVm7kEwI3vtu5zsiSQ/ouhQ==
X-Gm-Gg: AZFdTZfi5YW1FZ8Ixuefp1Yn3vE5f4+PWb1mcF1+9W6P1/Sr+5Z/SmPFN01t5Tch4uL
	FQK1BNyVsIJulbElhMNXAnRrt6VGptL7cHx8e2ShQPC3dHguJ/H1Gg1etIp/UUfT6Crsg4n5k9C
	j2ilJ3j9dEBrCooeWn1tu0ek4/yWYKg0PYBU5Gtx8Ci01QkpBPLSRQeuqBp8tIQcsWhkCyKZ5Y9
	VO/c1j0vfRQTZzMo4PSPnG+ThH6KkS1nM9gOkyyQ7ozPbcZclaDnE36xRbWntC2anTolRZ1enX3
	lx6Dda0EopCgEke6gbptKzz076eKzfQhKM82Fj4yarnuQIB5XwddCJY0aYlV1RQ1wR69Ac9sGiB
	LCJUFOUOTwNUhxRXvOteDOeN40QuEOmB1iz+vEUUP0UEe8k2tBSjNLos30htSQR5CuVNquzqjNu
	Hrtow7/kM2Q2yUgCxzCMGbsqF1sc5i/n7o17wUY8R4cGScHnP9QuvCnA==
X-Received: by 2002:a05:6000:1847:b0:4ad:d65:ab13 with SMTP id
 ffacd0b85a97d-4ad0d65aed2mr56907660f8f.51.1795955454750; Sun, 29 Nov 2026
 04:30:54 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261121173526.892344-1-den@valinux.co.jp>
In-Reply-To: <20261121173526.892344-1-den@valinux.co.jp>
From: Anup Patel <anup@brainfault.org>
Date: Sun, 29 Nov 2026 18:00:43 +0530
X-Gm-Features: Aa3M54pJgJKRDM9QPYfjpCs-TbMMafWoGr_zMDxDfkslpjtv-ui2bnVyZOVpMlo
Message-ID: <CAAhSdy3kp3x7qcXkF48DXT7s8EKrEybEEcSpGqvqDjoTrbMuxg@mail.gmail.com>
Subject: Re: [PATCH v2 0/3] RISC-V: KVM: Lessen steal time update overhead
To: Koichiro Den <den@valinux.co.jp>
Cc: Atish Patra <atish.patra@linux.dev>, Andrew Jones <andrew.jones@linux.dev>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Bingyu Xian <shanbeeyoo@gmail.com>, kvm@vger.kernel.org, 
	kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Nov 21, 2026 at 11:05=E2=80=AFPM Koichiro Den <den@valinux.co.jp> w=
rote:
>
> Hi,
>
> For guests that register an SBI STA shared-memory area, this small patch
> set reduces update overhead by batching user accesses and also skipping
> updates when run_delay is unchanged.
>
> Tested on SpacemiT K3:
> The benchmark uses KVM selftest helpers. The guest registers its STA
> shared memory and calls GUEST_UCALL_NONE() in a loop. The vCPU thread is
> pinned to one host CPU and re-enters KVM_RUN after each exit.
>
> The table shows the median vCPU thread CPU time per round trip (from
> host userspace to the guest and back), measured with
> CLOCK_THREAD_CPUTIME_ID. Each case has five runs of 1,000,000
> iterations, preceded by 10,000 warm-up iterations per run.
> Below, "contended" adds a busy loop on that CPU.
>
>                 Before      After
>   ------------  ----------  -------------------
>   uncontended   2900.01 ns  2669.59 ns (-7.95%)
>   contended     2876.42 ns  2670.01 ns (-7.18%)
>
> Based off of riscv_kvm_next, commit e9bf49bbc422 ("RISC-V: KVM: Fix
> G-stage page table memory leak on VM destroy")
>
> Best regards,
> Koichiro Den
> ---
> v1->v2 changes:
>   - Address Andrew's feedback. See the individual patches for details.
>   - Rerun the benchmark on SpacemiT K3 and update the results.
>   - Add Andrew's Reviewed-by to patch 3.
>
> v1: https://lore.kernel.org/r/20261118062242.2914385-1-den@valinux.co.jp/
>
>
> Koichiro Den (3):
>   RISC-V: KVM: Order writes to the SBI STA shared structure
>   RISC-V: KVM: Batch user accesses when updating steal time
>   RISC-V: KVM: Skip steal-time updates when run_delay is unchanged
>
>  arch/riscv/kvm/vcpu_sbi_sta.c | 68 ++++++++++++++++++++---------------
>  1 file changed, 39 insertions(+), 29 deletions(-)
>
>
> base-commit: e9bf49bbc4227048685c78f97e1446845760df4f
> --
> 2.54.0
>

Queued this series for Linux-7.5

Thanks,
Anup
