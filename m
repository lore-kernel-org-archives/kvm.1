Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798509472;
	b=PVEcuUSN/2z0dRP+DH6vvwYmSH1rLZ51kqnCf1OXxzR02D53BFlQg0aH0Bzvaw5xN3eV
	 HBDtc9UPru9JmJeoC7ZPHEj8LTuSROkQMd/4gBRcVtTBuGHbsQsvfL3Mqg4ZOwWE6HFEn
	 /ShGCwDIMSLNZ+DItuQBpNMPnetNThU2fgtdzmEOpEPBfDA26g6VNj1O2SzR+my+x50fI
	 n6VebudugG4ZHBaQhegV/+gHGq8/4KiADYAJsnny8ms+xAXLed12y6aj/5a5na/lpyDU5
	 XE9ApCA1M+5f2FFuqEu7/DsEjzM0oqDbTeqWR1KU518Mk6xLJRNu6yJs01wLctQqP/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798509472;
	h=DMARC-Filter:Received:Received:Subject:To:Cc:References:From:
	 Message-ID:Date:User-Agent:MIME-Version:In-Reply-To:Content-Type:
	 Content-Language:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=hE3sYJwGgzaC7U+5LrYNDsUF6+xWjah/+PpvZcqD0zY=;
	b=ArBamm6bwx1kSufL2hUFDFE//ihTjhZ+9IA+YDDhsyJrz9b/ot15cL+/WJxvonLmIqWX
	 4mFIeOANC7s94shekXbSbxAJhsaSUfRfb7X8RsZT94J85BUbz+OuA4aEqfuJNG/DCCmfW
	 iEQ8vvmr7TzFb5WgZDGZcPnv2UxrNojC/IFR0KM0oT5JhcqApvdjn1FhMMHEsedBqJcty
	 pgSGxnwsaPphol8Y5avpyxTcOnAdGRqy/b1Kb0k59glDeHbosshvW9KN6A32TRZBdDLIa
	 1hOTUd9LPQb9Y/e56lb+r8HievO8a50/gn2ppD89zskqURhcA44jbX5r6tc9zJhTCqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 76423606A6B2
	for <kvm@vger.kernel.org>; Tue, 29 Dec 2026 01:57:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76423606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [10.20.42.62])
	by gateway (Coremail) with SMTP id _____8DxjdKaEzNrFgstAA--.14784S3;
	Tue, 29 Dec 2026 09:57:46 +0800 (CST)
Received: from [127.0.0.1] (unknown [127.0.0.1])
	by front1 (Coremail) with SMTP id qMiowJAxQuGZEzNrQwIAAA--.82S2;
	Tue, 29 Dec 2026 09:57:45 +0800 (CST)
Subject: Re: [PATCH] LoongArch: KVM: Don't write emulation results to $r0
To: Haichen Wu <970308389@qq.com>, Tianrui Zhao <zhaotianrui@loongson.cn>,
 Huacai Chen <chenhuacai@kernel.org>
Cc: WANG Xuerui <kernel@xen0n.name>, kvm@vger.kernel.org,
 loongarch@lists.linux.dev
References: <tencent_AB5D379B053955DCEF6A55923421DD276B05@qq.com>
From: Bibo Mao <maobibo@loongson.cn>
Message-ID: <dfa9c7c1-deb4-28f2-bfea-3b3aec60c8b8@loongson.cn>
Date: Tue, 29 Dec 2026 09:58:52 +0800
User-Agent: Mozilla/5.0 (X11; Linux loongarch64; rv:68.0) Gecko/20100101
 Thunderbird/68.7.0
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <tencent_AB5D379B053955DCEF6A55923421DD276B05@qq.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:qMiowJAxQuGZEzNrQwIAAA--.82S2
X-CM-SenderInfo: xpdruxter6z05rqj20fqof0/
X-Coremail-Antispam: 1Uk129KBj93XoWxKw1fXw4UJryruw18GFy7CFX_yoWxZw13pr
	W7C3Z7urWrK34IywnxJwsF9r4aga1DGF1xZryft3yfWF1j9F98JF4vgrZrXF4jgFyrAFWf
	ZFyF9w1xur4UCacCm3ZEXasCq-sJn29KB7ZKAUJUUUUr529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUB0b4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_
	Gr0_Gr1UM2kKe7AKxVWUXVWUAwAS0I0E0xvYzxvE52x082IY62kv0487Mc804VCY07AIYI
	kI8VC2zVCFFI0UMc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUtVWr
	XwAv7VC2z280aVAFwI0_Gr0_Cr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48JMx
	k0xIA0c2IEe2xFo4CEbIxvr21l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_
	Gr1l4IxYO2xFxVAFwI0_Jrv_JF1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67
	AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8I
	cVAFwI0_JFI_Gr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI
	8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6xkF7I0E14v2
	6r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxU4AhLUUUUU



On 2026/12/18 下午8:16, Haichen Wu wrote:
> The LoongArch register $r0 always reads as zero and writes to it are
> discarded. KVM does not follow this when it emulates an instruction: the
> results of CPUCFG, CSR, IOCSR and MMIO read emulation are stored in
> vcpu->arch.gprs[rd] even if rd is 0.
> 
> The guest entry code does not load $r0 from gprs[0], so the guest still
> reads zero from the real register. But gprs[0] keeps the stale value,
> because nothing clears it except KVM_SET_REGS, and KVM uses it as the
> operand of the instructions it emulates later. For example, after
> "ld.w $zero" from an emulated device, "st.w $zero" to a device writes
> the old load result instead of 0.
> 
> This was seen with a clang-built Android guest kernel on QEMU. Tracing on
> the host showed the virtio-pci driver executing "st.w $zero" to select
> feature word 0, while KVM passed non-zero values such as 0x21 to QEMU.
> The driver then read the wrong feature bits, and virtio-gpu came up
> without 3D support. A load into $zero is what a compiler may generate
> for a readl() whose result is not used.
> 
> Discard writes to $r0 in kvm_write_reg(), and use it for all registers
> written by instruction emulation.
> 
> RISC-V had the same problem with MMIO loads, see commit d8538f942fd1
> ("RISC-V: KVM: Don't write MMIO load result to x0").
> 
> Tested on a Loongson-3A6000 host running mainline after v7.4-rc7, with a
> small test that uses the KVM API directly: all four paths fail without
> this patch and pass with it. An Android guest still boots and works.
> 
> The problem was analysed, and this patch and the test were written, with
> the help of an AI assistant (Claude Opus 5.5).
> 
> Fixes: da50f5a693ff ("LoongArch: KVM: Implement handle csr exception")
> Fixes: 81efe043a351 ("LoongArch: KVM: Implement handle iocsr exception")
> Fixes: 13c82f5e6e50 ("LoongArch: KVM: Implement handle gspr exception")
> Fixes: d5b65882d57c ("LoongArch: KVM: Implement handle mmio exception")
> Cc: stable@vger.kernel.org
> Signed-off-by: Haichen Wu <970308389@qq.com>
> ---
>   arch/loongarch/include/asm/kvm_vcpu.h |  4 ++-
>   arch/loongarch/kvm/exit.c             | 40 +++++++++++++--------------
>   2 files changed, 23 insertions(+), 21 deletions(-)
> 
> diff --git a/arch/loongarch/include/asm/kvm_vcpu.h b/arch/loongarch/include/asm/kvm_vcpu.h
> index a70a32103..b69d48471 100644
> --- a/arch/loongarch/include/asm/kvm_vcpu.h
> +++ b/arch/loongarch/include/asm/kvm_vcpu.h
> @@ -139,7 +139,9 @@ static inline unsigned long kvm_read_reg(struct kvm_vcpu *vcpu, int num)
>   
>   static inline void kvm_write_reg(struct kvm_vcpu *vcpu, int num, unsigned long val)
>   {
> -	vcpu->arch.gprs[num] = val;
> +	/* $r0 always reads as zero, writes to it are discarded */
> +	if (num)
> +		vcpu->arch.gprs[num] = val;
>   }
>   
>   static inline bool kvm_pvtime_supported(void)
> diff --git a/arch/loongarch/kvm/exit.c b/arch/loongarch/kvm/exit.c
> index 3b6daa946..e8f6849d6 100644
> --- a/arch/loongarch/kvm/exit.c
> +++ b/arch/loongarch/kvm/exit.c
> @@ -43,18 +43,18 @@ static int kvm_emu_cpucfg(struct kvm_vcpu *vcpu, larch_inst inst)
>   	preempt_disable();
>   	switch (index) {
>   	case 0 ... (KVM_MAX_CPUCFG_REGS - 1):
> -		vcpu->arch.gprs[rd] = vcpu->arch.cpucfg[index];
> +		kvm_write_reg(vcpu, rd, vcpu->arch.cpucfg[index]);
>   		break;
>   	case CPUCFG_KVM_SIG:
>   		/* CPUCFG emulation between 0x40000000 -- 0x400000ff */
> -		vcpu->arch.gprs[rd] = *(unsigned int *)KVM_SIGNATURE;
> +		kvm_write_reg(vcpu, rd, *(unsigned int *)KVM_SIGNATURE);
>   		break;
>   	case CPUCFG_KVM_FEATURE:
>   		ret = vcpu->kvm->arch.pv_features & LOONGARCH_PV_FEAT_MASK;
> -		vcpu->arch.gprs[rd] = ret;
> +		kvm_write_reg(vcpu, rd, ret);
>   		break;
>   	default:
> -		vcpu->arch.gprs[rd] = 0;
> +		kvm_write_reg(vcpu, rd, 0);
>   		break;
>   	}
>   	preempt_enable();
> @@ -136,18 +136,18 @@ static int kvm_handle_csr(struct kvm_vcpu *vcpu, larch_inst inst)
>   	switch (rj) {
>   	case 0: /* process csrrd */
>   		val = kvm_emu_read_csr(vcpu, csrid);
> -		vcpu->arch.gprs[rd] = val;
> +		kvm_write_reg(vcpu, rd, val);
>   		break;
>   	case 1: /* process csrwr */
>   		val = vcpu->arch.gprs[rd];
>   		val = kvm_emu_write_csr(vcpu, csrid, val);
> -		vcpu->arch.gprs[rd] = val;
> +		kvm_write_reg(vcpu, rd, val);
>   		break;
>   	default: /* process csrxchg */
>   		val = vcpu->arch.gprs[rd];
>   		csr_mask = vcpu->arch.gprs[rj];
>   		val = kvm_emu_xchg_csr(vcpu, csrid, csr_mask, val);
> -		vcpu->arch.gprs[rd] = val;
> +		kvm_write_reg(vcpu, rd, val);
>   	}
>   
>   	return EMULATE_DONE;
> @@ -236,20 +236,20 @@ int kvm_emu_iocsr(larch_inst inst, struct kvm_run *run, struct kvm_vcpu *vcpu)
>   int kvm_complete_iocsr_read(struct kvm_vcpu *vcpu, struct kvm_run *run)
>   {
>   	enum emulation_result er = EMULATE_DONE;
> -	unsigned long *gpr = &vcpu->arch.gprs[vcpu->arch.io_gpr];
> +	unsigned int rd = vcpu->arch.io_gpr;
>   
>   	switch (run->iocsr_io.len) {
>   	case 1:
> -		*gpr = *(s8 *)run->iocsr_io.data;
> +		kvm_write_reg(vcpu, rd, *(s8 *)run->iocsr_io.data);
>   		break;
>   	case 2:
> -		*gpr = *(s16 *)run->iocsr_io.data;
> +		kvm_write_reg(vcpu, rd, *(s16 *)run->iocsr_io.data);
>   		break;
>   	case 4:
> -		*gpr = *(s32 *)run->iocsr_io.data;
> +		kvm_write_reg(vcpu, rd, *(s32 *)run->iocsr_io.data);
>   		break;
>   	case 8:
> -		*gpr = *(s64 *)run->iocsr_io.data;
> +		kvm_write_reg(vcpu, rd, *(s64 *)run->iocsr_io.data);
>   		break;
>   	default:
>   		kvm_pr_unimpl("Bad IOCSR length: %d, addr is 0x%lx\n",
> @@ -501,31 +501,31 @@ int kvm_emu_mmio_read(struct kvm_vcpu *vcpu, larch_inst inst)
>   int kvm_complete_mmio_read(struct kvm_vcpu *vcpu, struct kvm_run *run)
>   {
>   	enum emulation_result er = EMULATE_DONE;
> -	unsigned long *gpr = &vcpu->arch.gprs[vcpu->arch.io_gpr];
> +	unsigned int rd = vcpu->arch.io_gpr;
>   
>   	/* Update with new PC */
>   	update_pc(&vcpu->arch);
>   	switch (run->mmio.len) {
>   	case 1:
>   		if (vcpu->mmio_needed == 2)
> -			*gpr = *(s8 *)run->mmio.data;
> +			kvm_write_reg(vcpu, rd, *(s8 *)run->mmio.data);
>   		else
> -			*gpr = *(u8 *)run->mmio.data;
> +			kvm_write_reg(vcpu, rd, *(u8 *)run->mmio.data);
>   		break;
>   	case 2:
>   		if (vcpu->mmio_needed == 2)
> -			*gpr = *(s16 *)run->mmio.data;
> +			kvm_write_reg(vcpu, rd, *(s16 *)run->mmio.data);
>   		else
> -			*gpr = *(u16 *)run->mmio.data;
> +			kvm_write_reg(vcpu, rd, *(u16 *)run->mmio.data);
>   		break;
>   	case 4:
>   		if (vcpu->mmio_needed == 2)
> -			*gpr = *(s32 *)run->mmio.data;
> +			kvm_write_reg(vcpu, rd, *(s32 *)run->mmio.data);
>   		else
> -			*gpr = *(u32 *)run->mmio.data;
> +			kvm_write_reg(vcpu, rd, *(u32 *)run->mmio.data);
>   		break;
>   	case 8:
> -		*gpr = *(s64 *)run->mmio.data;
> +		kvm_write_reg(vcpu, rd, *(s64 *)run->mmio.data);
>   		break;
>   	default:
>   		kvm_pr_unimpl("Bad MMIO length: %d, addr is 0x%lx\n",
> 
> base-commit: 93204efc930bd7e1d6c4ac323e77b7d1bd856023

Reviewed-by: Bibo Mao <maobibo@loongson.cn>

