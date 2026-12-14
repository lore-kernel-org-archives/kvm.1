Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797213802;
	b=BmjSXaDS6r+KVN04py7anFmpdNeqL5QvgsHPNk/TwLZDEqXOtiX+RYPqGGoKs3/K0P5E
	 FkSSiyJrheqyZVqZDK1rOropqW9aQ28louNAF0GkWLJQ98CegvjVdETdNDWXsmD/1JrAM
	 c3IEt03bGXXJEpJS308ZzpnEUqJUhtqH013tvIqpdbWLExB2G6Kt2a06oOqabgymdjDv4
	 yU2nVcj9LoYtbkT5/0K0mXLW79+8sEE44F3H0qEQU9ZiZ3MG6fQk2Nbbkvz+G+bBtXmNm
	 0XDNVV+8s61plIdH/eHq+7u2imzw5aPoPLF1lO+kFbRXgz1AuIYX6AfYxSj0+VhhkxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797213802;
	h=DMARC-Filter:Received:Received:Subject:To:Cc:References:From:
	 Message-ID:Date:User-Agent:MIME-Version:In-Reply-To:Content-Type:
	 Content-Language:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=FbchK//tuZlY04QDi7eERm2dP1MZrnM4qOMiYHJpLjQ=;
	b=WgR4TatZ2q7NgiIvYMAWuYC0cXBTlhWHZ3KY0aWUGN/oo6JKS3KGeQzy57doDO1tTjqS
	 5jmIzLCPIYkqu8TKfVuR9aMiE2ohDXTxuuETvRbuufpF1Kcxwo4KvvcL3T0zcox2JApJh
	 JhuxPd68h+E8DDPD/6HpvdfXOfbJHp+dV/eVhHve/EtPJQTALHJ3DT73YgFqWt6eGTL1u
	 UIOSZP/a2WTX2DmWHO5MVGY+E9Dpqr2y0u4MMTfq+oG+4Qkcp2yhU/Myt6JBe3D+MnPZq
	 CTvRnIn+62WoE5UCzVLBSQ4nVjhA31FMsB4VmLU6HO71R1pFAbhtRpZQscQcTjOdaqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1A964606A327;
	Mon, 14 Dec 2026 02:03:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A964606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [10.20.42.62])
	by gateway (Coremail) with SMTP id _____8BxLNJnTh9ruEQoAA--.45664S3;
	Mon, 14 Dec 2026 10:03:19 +0800 (CST)
Received: from [127.0.0.1] (unknown [127.0.0.1])
	by front1 (Coremail) with SMTP id qMiowJAx2c1lTh9rvYo8AA--.52933S2;
	Mon, 14 Dec 2026 10:03:19 +0800 (CST)
Subject: Re: [PATCH] LoongArch: KVM: Add a vCPU check block condition
To: Xianglai Li <lixianglai@loongson.cn>, loongarch@lists.linux.dev,
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org
Cc: Tianrui Zhao <zhaotianrui@loongson.cn>,
 Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>
References: <20261210090206.3696467-1-lixianglai@loongson.cn>
 <20261210090206.3696467-2-lixianglai@loongson.cn>
From: Bibo Mao <maobibo@loongson.cn>
Message-ID: <27380d63-96a8-7500-545b-c75ec191ca3f@loongson.cn>
Date: Mon, 14 Dec 2026 10:04:22 +0800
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
In-Reply-To: <20261210090206.3696467-2-lixianglai@loongson.cn>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:qMiowJAx2c1lTh9rvYo8AA--.52933S2
X-CM-SenderInfo: xpdruxter6z05rqj20fqof0/
X-Coremail-Antispam: 1Uk129KBj93XoW7ZrW3Gr4fJFyrCry5Aw17XFc_yoW8WFy7pF
	WkC3Wq9w48Kry7Gw12qa4j9rs8Z3ykGr1xuFZ2y34FkF1qqr1Fqr48K39FyFy5G34rta1I
	vF4Yk3WY9a1UA3cCm3ZEXasCq-sJn29KB7ZKAUJUUUU5529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUv0b4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_
	Gr0_Gr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx1l5I
	8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r126r1DMcIj6I8E87Iv67AK
	xVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7I2V7IY0VAS07AlzV
	AYIcxG8wCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E
	14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_JF0_Jw1lIx
	kGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAF
	wI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r
	4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Jr0_GrUvcSsGvfC2KfnxnUUI43ZEXa7IU82g43UU
	UUU==



On 2026/12/10 下午5:02, Xianglai Li wrote:
> When a vCPU still has unhandled interrupts, it should not enter the block
> state. The following describes an abnormal case fixed by this patch:
> 
> When an IPI interrupt is asserted, the vCPU should not enter the idle state
> otherwise, the secondary core will fail to start.
> 
> Signed-off-by: Xianglai Li <lixianglai@loongson.cn>
> ---
> Cc: Tianrui Zhao <zhaotianrui@loongson.cn>
> Cc: Bibo Mao <maobibo@loongson.cn>
> Cc: Huacai Chen <chenhuacai@kernel.org>
> Cc: WANG Xuerui <kernel@xen0n.name>
> 
>   arch/loongarch/kvm/vcpu.c | 12 ++++++++++--
>   1 file changed, 10 insertions(+), 2 deletions(-)
> 
> diff --git a/arch/loongarch/kvm/vcpu.c b/arch/loongarch/kvm/vcpu.c
> index 76afd386abd2..ab48ec22b3af 100644
> --- a/arch/loongarch/kvm/vcpu.c
> +++ b/arch/loongarch/kvm/vcpu.c
> @@ -373,10 +373,18 @@ static int kvm_handle_exit(struct kvm_run *run, struct kvm_vcpu *vcpu)
>   	return RESUME_GUEST;
>   }
>   
> +static inline bool kvm_vcpu_has_pending_interrupts(struct kvm_vcpu *vcpu)
> +{
> +	unsigned long estat = kvm_read_hw_gcsr(LOONGARCH_CSR_ESTAT);
> +
> +	estat &= CSR_ESTAT_IS;
> +	return !!vcpu->arch.irq_pending || !!estat;
> +}
> +
>   int kvm_arch_vcpu_runnable(struct kvm_vcpu *vcpu)
>   {
> -	return !!(vcpu->arch.irq_pending) &&
> -		vcpu->arch.mp_state.mp_state == KVM_MP_STATE_RUNNABLE;
> +	return kvm_vcpu_has_pending_interrupts(vcpu) &&
> +		(vcpu->arch.mp_state.mp_state == KVM_MP_STATE_RUNNABLE);
>   }
>   
>   bool kvm_arch_vcpu_in_kernel(struct kvm_vcpu *vcpu)
> 
Reviewed-by: Bibo Mao <maobibo@loongson.cn>

