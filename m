Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797221539;
	b=hJcxog0VSRh2D4GOuRGv8zGnoLMXbXedcI22nZeg7s4ky9Pa1QaWhJd+G5AS0KU0HTua
	 S9Sn0+Aegh7iwXkGWDmOw3N/ib+jmY0fKt0R9T0XOjVj2GFa0Ds11my+vI3RPlJrAydAm
	 7JLOrWZ/P3V8QknT9okbbgNLKh2qqO1kX7ZGbDT9vjD3Wt8UVXvEKD+Dsp/RWBaVOvwfJ
	 5zBw4yMERpKU2cvIr3A34gjeDMcXjO4odq4MPoAVuXTKpeKgnmj0kvjv/nCPnZv4XmdWK
	 E0hlIHlx3peoGi/q/z9j0LKFLzmBfWVx62SNF6y7H8wEYaBNE4Ij+3VDXGjXSB4aBOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797221539;
	h=DMARC-Filter:Received:Received:Subject:To:Cc:References:From:
	 Message-ID:Date:User-Agent:MIME-Version:In-Reply-To:Content-Type:
	 Content-Language:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=bZeBAfC9orqPVoDXF2Y5j//cbt+X8HPH/bA6H7tgaFA=;
	b=vey7iOeVZ8hsd8VWO3bNXKEr/nODcy9DsR5kuAvjHLQx90l3RMeSJVE9j/YdZPtr++g2
	 whhLOuMwcURjXnwq19dsVQQA32vvKvn0rHriXmC9jfzyVyUfZZ+68LLDnvuU29IPCXQdL
	 Pi4l2qq6dhSkaEFQMYL2NFnw4SMrc76TvooIDbALxF0RjdXUEoA9ddOcXiF8RDQJCRMw9
	 k4orH4gped+SDFOTJiaLZmUxiCHmc7XC4MzSILkSfyilJDOc7os7SHM3spYSYQLAdk5aH
	 8loHjWXdT7ZPhc/oaVsR5lCEwObD67ENvwagTIPaydfotOpZgWOimU8JQw1aBanfhNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AD2A0606A31D;
	Mon, 14 Dec 2026 04:12:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD2A0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [10.20.42.62])
	by gateway (Coremail) with SMTP id _____8Axj9GcbB9rh0ooAA--.5593S3;
	Mon, 14 Dec 2026 12:12:12 +0800 (CST)
Received: from [127.0.0.1] (unknown [127.0.0.1])
	by front1 (Coremail) with SMTP id qMiowJBxJs2bbB9r1Zg8AA--.10700S2;
	Mon, 14 Dec 2026 12:12:12 +0800 (CST)
Subject: Re: [PATCH] LoongArch: KVM: Add a vCPU check block condition
To: Huacai Chen <chenhuacai@kernel.org>
Cc: Xianglai Li <lixianglai@loongson.cn>, loongarch@lists.linux.dev,
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org,
 Tianrui Zhao <zhaotianrui@loongson.cn>, WANG Xuerui <kernel@xen0n.name>
References: <20261210090206.3696467-1-lixianglai@loongson.cn>
 <20261210090206.3696467-2-lixianglai@loongson.cn>
 <1cb55503-3837-1291-f62a-1028b6d8ed7f@loongson.cn>
 <CAAhV-H5mGF+i8gtCMmVqJzsncxe08VOuKpq9-qdPXBRzT9ZixQ@mail.gmail.com>
From: Bibo Mao <maobibo@loongson.cn>
Message-ID: <846e26af-dee3-376f-55f7-03ad77f025c0@loongson.cn>
Date: Mon, 14 Dec 2026 12:13:17 +0800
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
In-Reply-To: <CAAhV-H5mGF+i8gtCMmVqJzsncxe08VOuKpq9-qdPXBRzT9ZixQ@mail.gmail.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:qMiowJBxJs2bbB9r1Zg8AA--.10700S2
X-CM-SenderInfo: xpdruxter6z05rqj20fqof0/
X-Coremail-Antispam: 1Uk129KBj93XoW7CrWxJFWUAw17ZFy3Zw18WFX_yoW8ur1DpF
	ykCFs09w4rGry7Gw12qw1qgrn0qw4kGr1xuF97t34Fkrn0qr15tr40grW29F98J34rKF4I
	vr4Ut3Wa9a15A3cCm3ZEXasCq-sJn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUU92b4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r106r15M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_
	Gr0_Gr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx1l5I
	8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AK
	xVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7I2V7IY0VAS07AlzV
	AYIcxG8wCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwCFI7km07C267AK
	xVWUtVW8ZwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67
	AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI
	42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMI
	IF0xvEx4A2jsIE14v26r4j6F4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVF
	xhVjvjDU0xZFpf9x07jOF4_UUUUU=



On 2026/12/14 上午11:21, Huacai Chen wrote:
> On Mon, Dec 14, 2026 at 10:59 AM Bibo Mao <maobibo@loongson.cn> wrote:
>>
>> Does this patch need to be backport to stable version?
>> If it need, maybe Cc: stable@vger.kernel.org need be added.
> I have applied and Cc: stable@vger.kernel.org is added.
ok, thanks.

> 
> 
> Huacai
> 
>>
>> Regards
>> Bibo Mao
>>
>> On 2026/12/10 下午5:02, Xianglai Li wrote:
>>> When a vCPU still has unhandled interrupts, it should not enter the block
>>> state. The following describes an abnormal case fixed by this patch:
>>>
>>> When an IPI interrupt is asserted, the vCPU should not enter the idle state
>>> otherwise, the secondary core will fail to start.
>>>
>>> Signed-off-by: Xianglai Li <lixianglai@loongson.cn>
>>> ---
>>> Cc: Tianrui Zhao <zhaotianrui@loongson.cn>
>>> Cc: Bibo Mao <maobibo@loongson.cn>
>>> Cc: Huacai Chen <chenhuacai@kernel.org>
>>> Cc: WANG Xuerui <kernel@xen0n.name>
>>>
>>>    arch/loongarch/kvm/vcpu.c | 12 ++++++++++--
>>>    1 file changed, 10 insertions(+), 2 deletions(-)
>>>
>>> diff --git a/arch/loongarch/kvm/vcpu.c b/arch/loongarch/kvm/vcpu.c
>>> index 76afd386abd2..ab48ec22b3af 100644
>>> --- a/arch/loongarch/kvm/vcpu.c
>>> +++ b/arch/loongarch/kvm/vcpu.c
>>> @@ -373,10 +373,18 @@ static int kvm_handle_exit(struct kvm_run *run, struct kvm_vcpu *vcpu)
>>>        return RESUME_GUEST;
>>>    }
>>>
>>> +static inline bool kvm_vcpu_has_pending_interrupts(struct kvm_vcpu *vcpu)
>>> +{
>>> +     unsigned long estat = kvm_read_hw_gcsr(LOONGARCH_CSR_ESTAT);
>>> +
>>> +     estat &= CSR_ESTAT_IS;
>>> +     return !!vcpu->arch.irq_pending || !!estat;
>>> +}
>>> +
>>>    int kvm_arch_vcpu_runnable(struct kvm_vcpu *vcpu)
>>>    {
>>> -     return !!(vcpu->arch.irq_pending) &&
>>> -             vcpu->arch.mp_state.mp_state == KVM_MP_STATE_RUNNABLE;
>>> +     return kvm_vcpu_has_pending_interrupts(vcpu) &&
>>> +             (vcpu->arch.mp_state.mp_state == KVM_MP_STATE_RUNNABLE);
>>>    }
>>>
>>>    bool kvm_arch_vcpu_in_kernel(struct kvm_vcpu *vcpu)
>>>
>>

