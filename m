Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843570;
	b=k+YlE7ykFhnsykrJbDMipQyFgoxMEn3peLVNyYc786p2uxRCg3mnSCpeJ3xM8M9kJxxx
	 x8ENd2xqPOoyP+3AFIEt4iSxwULmp9lyHzBuwMlnHcEWbCLSx4zq853rnAAVDH1gkm6z1
	 R0t2w4qWvxkFcle0/RluSr/Gede8WsORUbSusitTyw3KIFWhQB2be9Z28LT1AvYj9iInr
	 /o69nDO/s3h0VOMQ08yNtp0MVwMj7tnxeHuodcKpeAxzOqTj+e6aB1U765iSqZMG31QWB
	 yWh8llvgst3j5vvVl0l2fi4uDwSHThnfji9lEWVgMukDcCFP2tK6H3Fn4Brq3Dpqy7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843570;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+kI4pM9UzxLIaMBpbURWwoKFdzDmw7o2zMA3N9hHEqQ=;
	b=LGi6uAOIGA+kz9QVQ0J5IDPoM/R/BIqcRR+UrlhGYTJoBdI9vZUudZkf/kHOc+EZk5Cr
	 kWcXWnWOeXwExDFaTSG25JRX8SYvkOCkr2iuYx8wqHfipokXImsHACbiOqDznFxp7MSZ8
	 hSzaZ65Ppvmqs53Ot4GYhg4GYvnB0cQ0/2QSZfTrJ9jQ67Q/0/buGaGaV3wLDevozRfER
	 UKCOZm7bjmAs2kBAubuPHdPuK3Fj6ONLNwFg52qStqTuQpezE4N//w2jB+Kq8q1grYKt3
	 FnW5WRs9X2D4a6bP6fVUauJ6Y6hjwa1+3KVv2L/66iKEkzR7skzyldbnmGVNP83zLRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kcj+lB7q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EE65606A335
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 08:59:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kcj+lB7q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16A901F000DA
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 08:59:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797843570;
	bh=+kI4pM9UzxLIaMBpbURWwoKFdzDmw7o2zMA3N9hHEqQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Kcj+lB7qQvH6OW62Z1e2ZEP8CuSPP482Ts6prrZ66o4gRUH0Hs4Mr+kUv8qAX0OER
	 YCRk9W+FICXB2qNihvDehyuGXeQPnHa7X8ywLcNXbb4cM6F4jkXw8creCEnC502OJY
	 /MlxpywNa8G8jp8T+Sm8crumXYDivnoncMV1HH4FAD9wrIsYqebZ7xoNnh0NrJaWbw
	 dUla323jxN4Y1JS3iid5vXKUXcUth3YAtyscTwR2DPhShTTcDRgobAluVm+VPzwuXG
	 4DwHcFCr5F07YA1UzqnLDukZZOqSHP/JSkg97qG2KpRx3Dw8uix7sZrrOzaWKtB0mP
	 BwuCvLDvu/T6Q==
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c599178442fso365915566b.2
        for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 00:59:30 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH2iI33sT20psm/mP9t/d77YmesODgyd7zYL3eXH76/tO3D0lcl16Nult3cJUZ+pV/PjyM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbXz3HT3fACRzogfPUpTPWURrCakDT31ZBComLweb7Gg5TaJzJ
	+GMOGRgyBVaB7HS0RcsV0I/2eHfzhxw8rHvfzEGY9lFLam6D7Q4KiTeZOEo0UQ1P7ppgPIoWhmk
	md1Dj3+LFCeU3yYhzQiXebal9M1I4Hus=
X-Received: by 2002:a17:907:2d07:b0:c56:b13f:3d83 with SMTP id
 a640c23a62f3a-c599c700c3cmr328339966b.38.1797843568683; Mon, 21 Dec 2026
 00:59:28 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <tencent_AB5D379B053955DCEF6A55923421DD276B05@qq.com>
 <b4a86616-7778-dc79-06fe-a1acdc15f832@loongson.cn> <CAAhV-H6Cw=JqRp6mnW5D3MX55MhV0LPB5dCx-GcRk0dxsxhdxQ@mail.gmail.com>
 <d27c3f77-f81e-28f7-7075-e7f7a029626b@loongson.cn>
In-Reply-To: <d27c3f77-f81e-28f7-7075-e7f7a029626b@loongson.cn>
From: Huacai Chen <chenhuacai@kernel.org>
Date: Mon, 21 Dec 2026 16:59:15 +0800
X-Gmail-Original-Message-ID: <CAAhV-H58eBH1xra_84RBfNdNxHdexve0T6KeKVQzKqpnF69bLw@mail.gmail.com>
X-Gm-Features: Aa3M54pYYjvssN1zN-7XZ33H4pT_sfZRbKDUTVFvooakB_OdPyx7gopcfyhdgsM
Message-ID: <CAAhV-H58eBH1xra_84RBfNdNxHdexve0T6KeKVQzKqpnF69bLw@mail.gmail.com>
Subject: Re: [PATCH] LoongArch: KVM: Don't write emulation results to $r0
To: Bibo Mao <maobibo@loongson.cn>
Cc: Haichen Wu <970308389@qq.com>, Tianrui Zhao <zhaotianrui@loongson.cn>, 
	WANG Xuerui <kernel@xen0n.name>, kvm@vger.kernel.org, loongarch@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 4:09=E2=80=AFPM Bibo Mao <maobibo@loongson.cn> wrot=
e:
>
>
>
> On 2026/12/21 =E4=B8=8B=E5=8D=883:44, Huacai Chen wrote:
> > On Mon, Dec 21, 2026 at 2:56=E2=80=AFPM Bibo Mao <maobibo@loongson.cn> =
wrote:
> >>
> >>
> >>
> >> On 2026/12/18 =E4=B8=8B=E5=8D=888:16, Haichen Wu wrote:
> >>> The LoongArch register $r0 always reads as zero and writes to it are
> >>> discarded. KVM does not follow this when it emulates an instruction: =
the
> >>> results of CPUCFG, CSR, IOCSR and MMIO read emulation are stored in
> >>> vcpu->arch.gprs[rd] even if rd is 0.
> >>>
> >>> The guest entry code does not load $r0 from gprs[0], so the guest sti=
ll
> >>> reads zero from the real register. But gprs[0] keeps the stale value,
> >>> because nothing clears it except KVM_SET_REGS, and KVM uses it as the
> >>> operand of the instructions it emulates later. For example, after
> >>> "ld.w $zero" from an emulated device, "st.w $zero" to a device writes
> >>> the old load result instead of 0.
> >>>
> >>> This was seen with a clang-built Android guest kernel on QEMU. Tracin=
g on
> >>> the host showed the virtio-pci driver executing "st.w $zero" to selec=
t
> >>> feature word 0, while KVM passed non-zero values such as 0x21 to QEMU=
.
> >>> The driver then read the wrong feature bits, and virtio-gpu came up
> >>> without 3D support. A load into $zero is what a compiler may generate
> >>> for a readl() whose result is not used.
> >>>
> >>> Discard writes to $r0 in kvm_write_reg(), and use it for all register=
s
> >>> written by instruction emulation.
> >>>
> >>> RISC-V had the same problem with MMIO loads, see commit d8538f942fd1
> >>> ("RISC-V: KVM: Don't write MMIO load result to x0").
> >>>
> >>> Tested on a Loongson-3A6000 host running mainline after v7.4-rc7, wit=
h a
> >>> small test that uses the KVM API directly: all four paths fail withou=
t
> >>> this patch and pass with it. An Android guest still boots and works.
> >>>
> >>> The problem was analysed, and this patch and the test were written, w=
ith
> >>> the help of an AI assistant (Claude Opus 5.5).
> >>>
> >>> Fixes: da50f5a693ff ("LoongArch: KVM: Implement handle csr exception"=
)
> >>> Fixes: 81efe043a351 ("LoongArch: KVM: Implement handle iocsr exceptio=
n")
> >>> Fixes: 13c82f5e6e50 ("LoongArch: KVM: Implement handle gspr exception=
")
> >>> Fixes: d5b65882d57c ("LoongArch: KVM: Implement handle mmio exception=
")
> >> Hi Haichen,
> >>
> >> That is actually a problem, I do not know serious about this issue.
> >> In theory it is easy to reproduce with such code, however there is no
> >> such bug report, maybe sw emulated CSR is seldomly used.
> >>         csrwr $zero, sw_csr       // clear CSR sw emulated
> >>         st.w  $zero, mmio_addr    // clear MMIO register
> >>
> >> I have a similar patch, however both modification are OK for me.
> >>
> >> @Huacai what is your point?
> > I like simple solutions, but I don't know why kvm_save_guest_gprs
> > should be changed.
>
> For example with "csrwr $zero, sw_csr", the CSR register will be set
> with zero, old value is written to vcpu->arch.gprs[0]; with next
> instruction "st.w $zero, mmio_addr", it will trap to host and write
> vcpu->arch.gprs[0] to mmio_addr
>
> With kvm_save_guest_gprs modified, in every trap to host,
> vcpu->arch.gprs[0] will be overwritten with $zero.
Then I think Haichen's patch is better because it is easy to understand. :)

But should we do it like this to enforce gprs[0] is 0 always?

 static inline void kvm_write_reg(struct kvm_vcpu *vcpu, int num,
unsigned long val)
 {
  if (num =3D=3D 0)
        vcpu->arch.gprs[num] =3D 0;
  else
        vcpu->arch.gprs[num] =3D val;
 }

Huacai

>
> Regards
> Bibo Mao
> >
> > Huacai
> >
> >>
> >> --- a/arch/loongarch/kvm/switch.S
> >> +++ b/arch/loongarch/kvm/switch.S
> >> @@ -32,7 +32,7 @@
> >>     * and default value of base register is a2.
> >>     */
> >>    .macro kvm_save_guest_gprs base
> >> -       .irp
> >> n,1,2,3,4,5,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,2=
7,28,29,30,31
> >> +       .irp
> >> n,0,1,2,3,4,5,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26=
,27,28,29,30,31
> >>           st.d    $r\n, \base, GGPR_OFFSET(\n)
> >>           .endr
> >>    .endm
> >> diff --git a/arch/loongarch/kvm/vcpu.c b/arch/loongarch/kvm/vcpu.c
> >> index 76afd386abd2..ae899430500a 100644
> >> --- a/arch/loongarch/kvm/vcpu.c
> >> +++ b/arch/loongarch/kvm/vcpu.c
> >> @@ -1008,9 +1008,10 @@ int kvm_arch_vcpu_ioctl_get_regs(struct kvm_vcp=
u
> >> *vcpu, struct kvm_regs *regs)
> >>    {
> >>           int i;
> >>
> >> -       for (i =3D 0; i < ARRAY_SIZE(vcpu->arch.gprs); i++)
> >> +       for (i =3D 1; i < ARRAY_SIZE(vcpu->arch.gprs); i++)
> >>                   regs->gpr[i] =3D vcpu->arch.gprs[i];
> >>
> >> +       regs->gpr[0] =3D 0;
> >>           regs->pc =3D vcpu->arch.pc;
> >>
> >> Regards
> >> Bibo Mao
> >>> Cc: stable@vger.kernel.org
> >>> Signed-off-by: Haichen Wu <970308389@qq.com>
> >>> ---
> >>>    arch/loongarch/include/asm/kvm_vcpu.h |  4 ++-
> >>>    arch/loongarch/kvm/exit.c             | 40 +++++++++++++----------=
----
> >>>    2 files changed, 23 insertions(+), 21 deletions(-)
> >>>
> >>> diff --git a/arch/loongarch/include/asm/kvm_vcpu.h b/arch/loongarch/i=
nclude/asm/kvm_vcpu.h
> >>> index a70a32103..b69d48471 100644
> >>> --- a/arch/loongarch/include/asm/kvm_vcpu.h
> >>> +++ b/arch/loongarch/include/asm/kvm_vcpu.h
> >>> @@ -139,7 +139,9 @@ static inline unsigned long kvm_read_reg(struct k=
vm_vcpu *vcpu, int num)
> >>>
> >>>    static inline void kvm_write_reg(struct kvm_vcpu *vcpu, int num, u=
nsigned long val)
> >>>    {
> >>> -     vcpu->arch.gprs[num] =3D val;
> >>> +     /* $r0 always reads as zero, writes to it are discarded */
> >>> +     if (num)
> >>> +             vcpu->arch.gprs[num] =3D val;
> >>>    }
> >>>
> >>>    static inline bool kvm_pvtime_supported(void)
> >>> diff --git a/arch/loongarch/kvm/exit.c b/arch/loongarch/kvm/exit.c
> >>> index 3b6daa946..e8f6849d6 100644
> >>> --- a/arch/loongarch/kvm/exit.c
> >>> +++ b/arch/loongarch/kvm/exit.c
> >>> @@ -43,18 +43,18 @@ static int kvm_emu_cpucfg(struct kvm_vcpu *vcpu, =
larch_inst inst)
> >>>        preempt_disable();
> >>>        switch (index) {
> >>>        case 0 ... (KVM_MAX_CPUCFG_REGS - 1):
> >>> -             vcpu->arch.gprs[rd] =3D vcpu->arch.cpucfg[index];
> >>> +             kvm_write_reg(vcpu, rd, vcpu->arch.cpucfg[index]);
> >>>                break;
> >>>        case CPUCFG_KVM_SIG:
> >>>                /* CPUCFG emulation between 0x40000000 -- 0x400000ff *=
/
> >>> -             vcpu->arch.gprs[rd] =3D *(unsigned int *)KVM_SIGNATURE;
> >>> +             kvm_write_reg(vcpu, rd, *(unsigned int *)KVM_SIGNATURE)=
;
> >>>                break;
> >>>        case CPUCFG_KVM_FEATURE:
> >>>                ret =3D vcpu->kvm->arch.pv_features & LOONGARCH_PV_FEA=
T_MASK;
> >>> -             vcpu->arch.gprs[rd] =3D ret;
> >>> +             kvm_write_reg(vcpu, rd, ret);
> >>>                break;
> >>>        default:
> >>> -             vcpu->arch.gprs[rd] =3D 0;
> >>> +             kvm_write_reg(vcpu, rd, 0);
> >>>                break;
> >>>        }
> >>>        preempt_enable();
> >>> @@ -136,18 +136,18 @@ static int kvm_handle_csr(struct kvm_vcpu *vcpu=
, larch_inst inst)
> >>>        switch (rj) {
> >>>        case 0: /* process csrrd */
> >>>                val =3D kvm_emu_read_csr(vcpu, csrid);
> >>> -             vcpu->arch.gprs[rd] =3D val;
> >>> +             kvm_write_reg(vcpu, rd, val);
> >>>                break;
> >>>        case 1: /* process csrwr */
> >>>                val =3D vcpu->arch.gprs[rd];
> >>>                val =3D kvm_emu_write_csr(vcpu, csrid, val);
> >>> -             vcpu->arch.gprs[rd] =3D val;
> >>> +             kvm_write_reg(vcpu, rd, val);
> >>>                break;
> >>>        default: /* process csrxchg */
> >>>                val =3D vcpu->arch.gprs[rd];
> >>>                csr_mask =3D vcpu->arch.gprs[rj];
> >>>                val =3D kvm_emu_xchg_csr(vcpu, csrid, csr_mask, val);
> >>> -             vcpu->arch.gprs[rd] =3D val;
> >>> +             kvm_write_reg(vcpu, rd, val);
> >>>        }
> >>>
> >>>        return EMULATE_DONE;
> >>> @@ -236,20 +236,20 @@ int kvm_emu_iocsr(larch_inst inst, struct kvm_r=
un *run, struct kvm_vcpu *vcpu)
> >>>    int kvm_complete_iocsr_read(struct kvm_vcpu *vcpu, struct kvm_run =
*run)
> >>>    {
> >>>        enum emulation_result er =3D EMULATE_DONE;
> >>> -     unsigned long *gpr =3D &vcpu->arch.gprs[vcpu->arch.io_gpr];
> >>> +     unsigned int rd =3D vcpu->arch.io_gpr;
> >>>
> >>>        switch (run->iocsr_io.len) {
> >>>        case 1:
> >>> -             *gpr =3D *(s8 *)run->iocsr_io.data;
> >>> +             kvm_write_reg(vcpu, rd, *(s8 *)run->iocsr_io.data);
> >>>                break;
> >>>        case 2:
> >>> -             *gpr =3D *(s16 *)run->iocsr_io.data;
> >>> +             kvm_write_reg(vcpu, rd, *(s16 *)run->iocsr_io.data);
> >>>                break;
> >>>        case 4:
> >>> -             *gpr =3D *(s32 *)run->iocsr_io.data;
> >>> +             kvm_write_reg(vcpu, rd, *(s32 *)run->iocsr_io.data);
> >>>                break;
> >>>        case 8:
> >>> -             *gpr =3D *(s64 *)run->iocsr_io.data;
> >>> +             kvm_write_reg(vcpu, rd, *(s64 *)run->iocsr_io.data);
> >>>                break;
> >>>        default:
> >>>                kvm_pr_unimpl("Bad IOCSR length: %d, addr is 0x%lx\n",
> >>> @@ -501,31 +501,31 @@ int kvm_emu_mmio_read(struct kvm_vcpu *vcpu, la=
rch_inst inst)
> >>>    int kvm_complete_mmio_read(struct kvm_vcpu *vcpu, struct kvm_run *=
run)
> >>>    {
> >>>        enum emulation_result er =3D EMULATE_DONE;
> >>> -     unsigned long *gpr =3D &vcpu->arch.gprs[vcpu->arch.io_gpr];
> >>> +     unsigned int rd =3D vcpu->arch.io_gpr;
> >>>
> >>>        /* Update with new PC */
> >>>        update_pc(&vcpu->arch);
> >>>        switch (run->mmio.len) {
> >>>        case 1:
> >>>                if (vcpu->mmio_needed =3D=3D 2)
> >>> -                     *gpr =3D *(s8 *)run->mmio.data;
> >>> +                     kvm_write_reg(vcpu, rd, *(s8 *)run->mmio.data);
> >>>                else
> >>> -                     *gpr =3D *(u8 *)run->mmio.data;
> >>> +                     kvm_write_reg(vcpu, rd, *(u8 *)run->mmio.data);
> >>>                break;
> >>>        case 2:
> >>>                if (vcpu->mmio_needed =3D=3D 2)
> >>> -                     *gpr =3D *(s16 *)run->mmio.data;
> >>> +                     kvm_write_reg(vcpu, rd, *(s16 *)run->mmio.data)=
;
> >>>                else
> >>> -                     *gpr =3D *(u16 *)run->mmio.data;
> >>> +                     kvm_write_reg(vcpu, rd, *(u16 *)run->mmio.data)=
;
> >>>                break;
> >>>        case 4:
> >>>                if (vcpu->mmio_needed =3D=3D 2)
> >>> -                     *gpr =3D *(s32 *)run->mmio.data;
> >>> +                     kvm_write_reg(vcpu, rd, *(s32 *)run->mmio.data)=
;
> >>>                else
> >>> -                     *gpr =3D *(u32 *)run->mmio.data;
> >>> +                     kvm_write_reg(vcpu, rd, *(u32 *)run->mmio.data)=
;
> >>>                break;
> >>>        case 8:
> >>> -             *gpr =3D *(s64 *)run->mmio.data;
> >>> +             kvm_write_reg(vcpu, rd, *(s64 *)run->mmio.data);
> >>>                break;
> >>>        default:
> >>>                kvm_pr_unimpl("Bad MMIO length: %d, addr is 0x%lx\n",
> >>>
> >>> base-commit: 93204efc930bd7e1d6c4ac323e77b7d1bd856023
> >>>
> >>
>
