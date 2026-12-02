Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796223490;
	b=B9h/oybRNq2rdrAtOqeU5zd6drK27QE77NYc788mRWKMP/4YYOeJ8i+4ZHtQbyeKCVKs
	 OmQbdt25kPd0E2lCKvPtjG0KtjjR0hdCqVApYwVm8AIPHlbFqISts3fPClekViiKca5AC
	 RQcHM7JBK+bIJI/2JmtGG7F7FqaUsefXeIjh6YMvASvaQ3/dJillsu41sCHYpt9lrAnsG
	 tww6UTveh9ZZCLtmiU5mpvkgqo8zWyoDCAVezuzsAAWSlEZOa+t5BSXlXtUUi2pdnmIDz
	 NuaTSQG7OdLVzkl9iJm3XPiJqNzSk28JiqztMaVns5gIwdrtna6xB1h15L4HbTEjAzg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223490;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wbC837+AzjL5PHbIiEN7QGiehZokGbGPzbCuRAvCpVQ=;
	b=fxgA8FEvha6Xy2wj3nj9KFJ7lgqaE13La10EZ1kgvHVauI6d5oUqw0KFWtExhPoug9Uk
	 R77S07q636ulwlLNEWZ3bru/SKTyxYcbFbR8z2O3+Ii8GCxXAiffXyPUqmOARR/lTOd0X
	 6MbbSLWVvRPY0WA8qs8b1iUqm0l6v1Hy9IV8dF+Eq6XTIn3W+/E/l0V+fYi7F+rUZhe4i
	 AJWG911En289kSKJ2W/JoxxVfpGURPVArAIO0j91qB9AUkYJoISrMxgW794osnltS36J2
	 RWFTHyS0sLsTZa5Fv7ukkuHSYo2yQKY1I+wZeIovTl6KiIYYUpDSKCutnF6oWqg/mQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=BJWh+bPz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFEA7606A322
	for <kvm@vger.kernel.org>; Wed,  2 Dec 2026 14:58:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFEA7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=BJWh+bPz
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-491971ac844so11478136f8f.2
        for <kvm@vger.kernel.org>; Wed, 02 Dec 2026 06:58:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796223488; cv=none;
        d=google.com; s=arc-20260327;
        b=nV9UcgmoleBbe+sdfpx8LKiIdVMUPxL7srESE0HwIiGsN2Hseo/MtuE5A2tacdhNu2
         3AHDsWolUoHkL2cfG7y1XKyXZj0qMw3aODRPKRt9aR4Sb1MQiipxy+FFqYkbWyO6lQCz
         fD6bJB9U5GWmpSgJwCWZSlEl4goQ42mnDYkYL4ygyivujcmJsCOjSdCRV3dQQWuNWFjI
         Y78DY56V8/v0VwkJRuUx1zgb/bWEgRXnPl8gb+CRIic95cjsFmsLg8U9BiO8uVTX0N0G
         uhh9pDuzZ1Ozgu4BByu9pYCHruDUPn/TKJn8qXWCME15GCNUVlR3dlvr6hLwZTdxQlex
         aqMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wbC837+AzjL5PHbIiEN7QGiehZokGbGPzbCuRAvCpVQ=;
        fh=qbE9Lz/Yyd2RTqui2hIECfjYHoAHH0eSfbAPwA7+bIk=;
        b=rWVBIUpoL6apBgmNeG6RWK7MqZJkVUtkOZmNOJV9DDWOPqcS8j0YWNfuD8Li55zFjZ
         CM3UfilcuJFivjMjltGJl7OftXNl8kPddHPc9ifDkXWFCnq87AQn43mK5HBamwGarIH1
         nv5f0v/bP+KTa50C5u+YenrjRfzjkEdSxA5o6ez8QbEJQNmHvpARTrdMFhhcloojVvMW
         KP5TOWOklX9P1BL2B58btZTF9g7lTyyDjtJGtD72/Px3ZA54W24VLJosnTLWTOfct2p7
         2tiz3P9aJSq8CompZ6+XEtSIDMcikYTJHq2mN0kCCplbzZmC8X+2kpfoi9MRiYZdhFvj
         SaPA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796223488; x=1796828288; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wbC837+AzjL5PHbIiEN7QGiehZokGbGPzbCuRAvCpVQ=;
        b=BJWh+bPzI9F5lZo6LoRhZJ2cv5qw04GedE8uRIZ5g5UYut0FNDdBzA4X4P18djmixP
         zsGV4aX0DcgFw3zEOCj0N5lnyz1HK++LdBdjDpVYfAMgxZBZVJzvLyWv88AZf/QuFWpm
         3fZ5A3ULftvbqfxJ2pmB3ZSui6JbOnFYTUPIHbbMt7egS7zCZKDNtlvMXjnszhwmkwWH
         POG2t0xN9Ymx/EBAhnwQRiLdSEuvcXm/J4+bdisGVnpA+YDpB7WeEUJTH8M7D7TDu4mU
         2we1MK6sN16uxY/ONYFcBL8X5gNmG4+G+G+/gBKIml+ajt+EQmVJ4aoCKGbB/kYwQsyU
         veKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796223488; x=1796828288;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wbC837+AzjL5PHbIiEN7QGiehZokGbGPzbCuRAvCpVQ=;
        b=E5jKbELjZRlcKClCYj6lWqUnuYy0cOoSlUj/v1fGVQF4jMEgyN7tc2DMm6xi7nIrdf
         AmqfWgrPvMXksk8/HXqgnttu8Kr+NKcqVYwYAJoDq9tntnqDoioBTZnLuUH/Xv3OgKbp
         c5KyZI38qSZDS/bleaXztGIfKkFq2sp2ZItDJrLdUnB6Rh6dh2SoFEO5YDxiPh0H90NQ
         lqzB3TVzvpWcf3SXYT0h/QLeh6go8Uc9MawDKlBXzhCw2Jf7oipIJ+S7sODIaDk3VGrm
         bdzRjXCBFkaoDsSMHRHB+qeFICGFzeKb8DDz4mH4RATZnOtTPLhFOKincnrHNA0W+jsX
         u8IA==
X-Forwarded-Encrypted: i=1; AL+hErFE6kBwYNw/mFjkvLt+RDyTHUFNdE5BVi5PTcUgLxo6wjnwNoP04AWiZvuYF2BofjnQe3k=@vger.kernel.org
X-Gm-Message-State: APuU4Z9udRW1ZAFjpgAE9xct/6BCSU2Pmyjxx9KdiiXKAKKoRgLaVCAW
	C77O61LqGMUpzG21JXjSNvlk4JjcIBb8Xj3OWSf4YQ3SGKwtvKf3bKG/GzZFxQLvmDd6JIowkLv
	BAnxBh4YAOmshrfrEZdJFRrbNrrwbw3Kfd0LrajotHA==
X-Gm-Gg: AZFdTZeEok1ys9CWMSrq5B82/PRJFMFImhsY+89KnIZqL71UTIOOewSN1zmwWQ0rGyL
	FJF7gTYNEKFrTRZFpu3HIvYGdTa4CoumIyR3j+tYDro/MxzM8oPUY6aUTqP6OJ1jqAh5ZiYEYk9
	zmqLcwbG6/we2k3RlqmKHFRwqfjvgYdxyXkEoWmf/1RYmiwN6knqISnMt5Snuw2u9KnSByw42rM
	OZZHRA2QYLT4etLpJOXy6ZpQRNNnxPOxKkzvBqfNCh6mVmQ78I+mAlUpceIqXio4j0rZbakXr/O
	FPheV0f5gpC/7govJyJF5+fDCBXbALMTffOwUT9EVUK7RUGpLLmyTVhMoWhuAyI6tQI6E/oWlf9
	Idev8Xva6zSUFJS7U+dbSkCtw5JIGF/LuM59q011hv1edA5aUuzAERs0g5Tw1QDZtVCPoMEtR5C
	G1Z4Y2qW7XrGvaTZkYjspmDCHZac6HUmJZ7BMKza9GwARcYfnLDKbGeMOLt9T6a58cbJmjc5k2y
	w==
X-Received: by 2002:adf:e006:0:10b0:4a6:8012:19a with SMTP id
 ffacd0b85a97d-4abb18cb896mr55130703f8f.22.1796223488072; Wed, 02 Dec 2026
 06:58:08 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130082259.2524917-1-anup.patel@oss.qualcomm.com> <sashiko-outbox-240698@kernel.org>
In-Reply-To: <sashiko-outbox-240698@kernel.org>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 2 Dec 2026 20:27:56 +0530
X-Gm-Features: Aa3M54o280zMu3b2JzZDvY4s3YMpm-0b6l8NLNg_b74BhhIRPdb9W-5Y9wGnGJg
Message-ID: <CAAhSdy1RPjBXRsTPPb8Bv4T1kN7_n1bbnOeQqmB8kmM9oH3nRQ@mail.gmail.com>
Subject: Re: [PATCH] RISC-V: KVM: Sanitize TLB on both previous and next host CPU
To: sashiko-reviews@lists.linux.dev
Cc: Anup Patel <anup.patel@oss.qualcomm.com>, kvm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 2:15=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [High] RISC-V: KVM: unconditional kvm_vcpu_kick() in
>   kvm_riscv_local_tlb_sanitize()
> - [High] RISC-V: KVM: deferred and async tlb_sanitize_mask update in
>   kvm_riscv_local_tlb_sanitize()
> - [Medium] RISC-V: KVM: kvm_riscv_reset_vcpu() clears last_exit_cpu
>   before TLB sanitize
> - [Medium] RISC-V: KVM: HFENCE requests consumed before
>   kvm_riscv_local_tlb_sanitize()
> --
>
> commit fb6737229a46ed1835b0561db70c3203e3250bc6
> Author: Anup Patel <anup.patel@oss.qualcomm.com>
>
> RISC-V: KVM: Sanitize TLB on both previous and next host CPU
>
> This commit adds a per-vCPU cpumask to track host CPUs that need TLB
> sanitization after a vCPU migrates, kicking sibling vCPUs when setting
> their masks.
>
> > diff --git a/arch/riscv/kvm/tlb.c b/arch/riscv/kvm/tlb.c
> > index 2ae34632cdcb1..cfff35d0173ee 100644
> > --- a/arch/riscv/kvm/tlb.c
> > +++ b/arch/riscv/kvm/tlb.c
> > @@ -207,11 +207,32 @@ void kvm_riscv_local_hfence_vvma_all(unsigned lon=
g vmid)
> >
> >  void kvm_riscv_local_tlb_sanitize(struct kvm_vcpu *vcpu)
> >  {
> > -     unsigned long vmid;
> > +     struct kvm_vcpu *tvcpu;
> > +     unsigned long i, vmid;
> >
> > -     if (!kvm_riscv_gstage_vmid_bits() ||
> > -         vcpu->arch.last_exit_cpu =3D=3D vcpu->cpu)
> > -             return;
> > +     if (!cpumask_test_cpu(vcpu->cpu, &vcpu->arch.tlb_sanitize_mask)) =
{
> > +             if (!kvm_riscv_gstage_vmid_bits() ||
> > +                 vcpu->arch.last_exit_cpu =3D=3D vcpu->cpu)
> > +                     return;
> > +     }
>
> [Severity: High]
> Can a vCPU still run with stale TLB entries left by a sibling vCPU on the
> same host CPU when the sibling has not yet entered guest mode on another
> CPU?
>
> tlb_sanitize_mask is only updated when the migrating vCPU reaches
> kvm_riscv_local_tlb_sanitize() on a new host CPU:
>
> CPU0                                  CPU1
> vcpu1 runs in guest mode
> vcpu1 exits (last_exit_cpu =3D 0)
> vcpu1 schedules out
>
> vcpu0 runs in guest mode
>   (populates CPU0 TLB)
> vcpu0 exits (last_exit_cpu =3D 0)
> vcpu0 blocks in WFI or schedules out
>
> vcpu1 schedules back on CPU0
> kvm_riscv_local_tlb_sanitize(vcpu1)
>   tlb_sanitize_mask has bit 0 clear
>   last_exit_cpu =3D=3D vcpu1->cpu (0 =3D=3D 0)
>   returns without flushing            (vcpu0 has not entered guest mode)
> vcpu1 enters guest mode               <-- uses vcpu0's stale TLB entries

This is a false positive because VCPUs running on same host CPU
can share TLB entries because same VMID is used for the VCPUs
and ASID allocation inside the Guest uses same ASID for process
across VCPUs.

>
> If vcpu0 and vcpu1 time-share CPU0 without migrating to another CPU,
> last_exit_cpu =3D=3D vcpu->cpu holds for both and CPU0's TLB is never
> sanitized across switches between them.
>
> Also, when vcpu0 does migrate to CPU1 while vcpu1 is running in guest mod=
e
> on CPU0, kvm_vcpu_kick() calls __kvm_vcpu_kick(tvcpu, false), which sends
> an asynchronous reschedule IPI and returns immediately.  vcpu0 then enter=
s
> guest mode on CPU1 before vcpu1 has exited guest mode and flushed CPU0's
> TLB.
>
> [Severity: Medium]
> Can a pending HFENCE or TLB flush request for a vCPU's previous host CPU
> be lost if the vCPU migrates to another CPU and then migrates back before
> reaching kvm_riscv_local_tlb_sanitize()?
>
> In kvm_arch_vcpu_ioctl_run(), kvm_riscv_check_vcpu_requests() runs with
> preemption enabled before kvm_riscv_local_tlb_sanitize():
>
> CPU0                                  CPU1
> vcpu0 exits (last_exit_cpu =3D 0)
> (KVM_REQ_HFENCE queued on vcpu0)
>                                       vcpu0 schedules on CPU1
>                                       kvm_riscv_check_vcpu_requests(vcpu0=
)
>                                         clears KVM_REQ_HFENCE
>                                         flushes TLB on CPU1
>                                       (preempted or guest entry aborts)
> vcpu0 schedules back on CPU0
> kvm_riscv_local_tlb_sanitize(vcpu0)
>   tlb_sanitize_mask has bit 0 clear
>   last_exit_cpu =3D=3D vcpu0->cpu (0 =3D=3D 0)
>   returns without flushing            <-- HFENCE on CPU0 lost
>
> > +
> > +     /*
> > +      * The VCPU might have left stale TLBs on the previous host CPU s=
o
> > +      * mark previous host CPU in the tlb_sanitize_mask of other VCPUs
> > +      * and force VM-exit for other VCPUs using kvm_vcpu_kick().
> > +      */
> > +     if (vcpu->arch.last_exit_cpu > -1 && vcpu->arch.last_exit_cpu !=
=3D vcpu->cpu) {
> > +             kvm_for_each_vcpu(i, tvcpu, vcpu->kvm) {
> > +                     if (tvcpu =3D=3D vcpu)
> > +                             continue;
> > +                     cpumask_set_cpu(vcpu->arch.last_exit_cpu,
> > +                                     &tvcpu->arch.tlb_sanitize_mask);
> > +                     kvm_vcpu_kick(tvcpu);
> > +             }
> > +     }
>
> [Severity: High]
> Does calling kvm_vcpu_kick(tvcpu) unconditionally for every other vCPU in
> the VM force unnecessary VM-exits and spurious WFI wakeups on every vCPU
> migration?

The kvm_vcpu_kick() to every other VCPU is a bit conservative but required
because a vCPU sleeping on host CPU A can resume on host CPU B after
wake-up.

>
> Only a sibling vCPU currently executing on vcpu->arch.last_exit_cpu can
> observe stale TLB entries on that physical CPU.  Kicking every tvcpu send=
s
> reschedule IPIs and forces VM-exits on sibling vCPUs running on unrelated
> host CPUs (which exit and re-enter without flushing because their CPU is
> not set in tlb_sanitize_mask).  For sibling vCPUs sleeping in guest WFI,
> kvm_vcpu_kick() calls kvm_vcpu_wake_up(), which wakes them from
> kvm_vcpu_block() even though they are already outside guest mode,
> inflating halt_wakeup stats and shrinking tvcpu->halt_poll_ns.
>
> In addition, because vcpu->arch.last_exit_cpu is set in every sibling
> vCPU's tlb_sanitize_mask and cpumask_clear_cpu() only clears it on the
> single vCPU that sanitizes that CPU, the remaining N - 2 vCPUs retain the
> bit and perform redundant HFENCE flushes whenever they later run on that
> host CPU.
>
> > diff --git a/arch/riscv/kvm/vcpu.c b/arch/riscv/kvm/vcpu.c
> > index 8b4f70c77b8f9..84ae8ae194092 100644
> > --- a/arch/riscv/kvm/vcpu.c
> > +++ b/arch/riscv/kvm/vcpu.c
> > @@ -107,6 +107,8 @@ static void kvm_riscv_reset_vcpu(struct kvm_vcpu *v=
cpu, bool kvm_sbi_reset)
> >
> >       vcpu->arch.last_exit_cpu =3D -1;
> >
> > +     cpumask_clear(&vcpu->arch.tlb_sanitize_mask);
> > +
> >       kvm_riscv_vcpu_context_reset(vcpu, kvm_sbi_reset);
>
> [Severity: Medium]
> Does resetting vcpu->arch.last_exit_cpu to -1 in kvm_riscv_reset_vcpu()
> drop the pre-reset host CPU before kvm_riscv_local_tlb_sanitize() can
> propagate it to sibling vCPUs?
>
> When a vCPU is reset at runtime via KVM_REQ_VCPU_RESET (from SBI HSM
> hart_start) or KVM_MP_STATE_INIT_RECEIVED, kvm_riscv_reset_vcpu() runs
> before kvm_riscv_local_tlb_sanitize().  Because last_exit_cpu is already
> -1 when the restarted vCPU reaches kvm_riscv_local_tlb_sanitize(), the
> previous host CPU is never set in sibling vCPUs' tlb_sanitize_mask, and
> clearing vcpu->arch.tlb_sanitize_mask also drops any pending sanitization
> requests already queued for this vCPU.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130082259.25=
24917-1-anup.patel@oss.qualcomm.com?part=3D1
>

Regards,
Anup
