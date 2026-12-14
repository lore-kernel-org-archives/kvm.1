Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797217177;
	b=Jm2/Jwjhlm97J8xYttL+j4OkIfWOJEPpclfumV/7uNZ+a5NJdGh3aKlyBDt6pxzx2IAH
	 vpg8tnhv/l7MKjBoTU5acsJlcMDvNpAtzQ5KOgxL8Za/xOD9U1BNTuZyqMCPpTwUmpkrn
	 G9Sq1aJ/AgB/fM+t6CmU7FCDXdzeAgpznZ7skWcUyZmjgvqeb7k0j5G07jah4Y8XlfC/F
	 tBhBNGokHRjGXJN4XCFBw9yD9qKa4qHmb1VyumaCcHyJB26EoRVnxoCFgBAidtGUMZ7dK
	 v0Ey9pRsTaOLsVkv+JOi4bU1MnMcv/TckygldblbN60VZmGhQPNBbiiSMoRoV+kCjhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797217177;
	h=DMARC-Filter:Received:Received:Subject:To:Cc:References:From:
	 Message-ID:Date:User-Agent:MIME-Version:In-Reply-To:Content-Type:
	 Content-Language:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=Qh8NsKBXJzxWpXaJUYoB2ihcjmr+XGddx6yfIwEDR9M=;
	b=Bg78jhSX6d6dgGuAtg0xpMgNKJ6BI8EaKt4O5yxfWxqtsVAJTHdbdWgPyKWaeG0jfkBr
	 1NXvmlmlM++RM7MNpnt5i0+AlQ4vbIphq2nqnvPZ4R+ZRbMonTjb1Vb18bc1vf2/1JwA9
	 F4kpWPo7Hs01QyXCZbtbHPJ2IVCAqSTFDSPY+6peeFPH0gi0p4rLEWahde1GvafonDnAg
	 mwt/2dJhVs5JQAEIY0HkR0kIOIMstTATawvtiNEQJ5y2MtXM1EiOSd74Ha9mzMkQfM8UJ
	 w5AfMwBReYEgZCRMlE5HXEzmOvo399Q6lr0v/QSZvD8mjEiNqKD+1NAaHgOfIPXOqOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A195B606A327;
	Mon, 14 Dec 2026 02:59:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A195B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [10.20.42.62])
	by gateway (Coremail) with SMTP id _____8AxX9OUWx9rskcoAA--.45569S3;
	Mon, 14 Dec 2026 10:59:33 +0800 (CST)
Received: from [127.0.0.1] (unknown [127.0.0.1])
	by front1 (Coremail) with SMTP id qMiowJCxf8+RWx9r0pE8AA--.54827S2;
	Mon, 14 Dec 2026 10:59:31 +0800 (CST)
Subject: Re: [PATCH] LoongArch: KVM: Add a vCPU check block condition
To: Xianglai Li <lixianglai@loongson.cn>, loongarch@lists.linux.dev,
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org
Cc: Tianrui Zhao <zhaotianrui@loongson.cn>,
 Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>
References: <20261210090206.3696467-1-lixianglai@loongson.cn>
 <20261210090206.3696467-2-lixianglai@loongson.cn>
From: Bibo Mao <maobibo@loongson.cn>
Message-ID: <1cb55503-3837-1291-f62a-1028b6d8ed7f@loongson.cn>
Date: Mon, 14 Dec 2026 11:00:35 +0800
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
X-CM-TRANSID:qMiowJCxf8+RWx9r0pE8AA--.54827S2
X-CM-SenderInfo: xpdruxter6z05rqj20fqof0/
X-Coremail-Antispam: 1Uk129KBj93XoW7AF47uF17ur4fur4rGrW5CFX_yoW8ArW7pF
	WkC3Z09r4rKry7GwnFqw1q9Fs0v3ykGF1fuFZ2y34Fkr1qqr1Fqr40grZFqFy5G34rta1I
	vFs5K3WY9a1UA3cCm3ZEXasCq-sJn29KB7ZKAUJUUUUr529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUB0b4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_
	Gr0_Gr1UM2kKe7AKxVWUXVWUAwAS0I0E0xvYzxvE52x082IY62kv0487Mc804VCY07AIYI
	kI8VC2zVCFFI0UMc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUXVWU
	AwAv7VC2z280aVAFwI0_Gr0_Cr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48JMx
	k0xIA0c2IEe2xFo4CEbIxvr21l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_
	Gr1l4IxYO2xFxVAFwI0_Jw0_GFylx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67
	AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8I
	cVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI
	8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6xkF7I0E14v2
	6r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxU2L05UUUUU

Does this patch need to be backport to stable version?
If it need, maybe Cc: stable@vger.kernel.org need be added.

Regards
Bibo Mao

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

