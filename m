Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611364;
	b=ABT/1aYkndXSW9+VNHvBW5j6yzKSkqHxxxH2OanKDMj0ONoisUEHKSMO9ZOhTEwbiwj4
	 973FwMioBYU0/il/+79wnHSRy7zpAG9X9tW73L6ftd4ZNL8zDA+THWjdpmqpSHV7ouSGn
	 9Fpf3rtnLor21vHWPr+jt8Hby4Nh3BGH3YhbPc9WaBSysRlDwjvCe/vSgpFWL/hkyXDpm
	 xurA9hf4uAJerzyE5XcqvUet3aCgts3sEMnagHsVJNL+uFECGW/EJSVL4vPylc6byGAt1
	 y/q5VI0J85F6jQTs6CQN/vVIcBHcg2o03LxeDA60SFnHcvSlQVtXAUaad0Oj+YU9VRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611364;
	h=DMARC-Filter:Received:Received:Subject:To:Cc:References:From:
	 Message-ID:Date:User-Agent:MIME-Version:In-Reply-To:Content-Type:
	 Content-Language:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=/z7iJQgO0c2resId5rEx8DB7sHo2Nm0Yg+Gbd8ynBBs=;
	b=ey2EHVy0S80Mk/MwfPSz7t9OGFhDf9MNmCHynZ1r7X7CjmTGbxgkAeNLgGAS+NJLcIOY
	 uz5LUY065P53b/ssY1yTv5RStsZ3BFSLg8gSbcydt5t2XSQzNnMv2hSpJl+urW1/dU/SC
	 00IicLLG3C4Kwp19VtcuwJ0AHbyV7V40VHG8JJX10eOxIyBVx2zlRadzEbkhdxlTWWvoW
	 di4JWyFz8NZlzKGx4hM2h54h2HuHK83dUNj7hourR33121tvtWP8ozSIYoxfHaVkUt2vC
	 BQXrwKdIeQT5G/dY3KkY44R9NgPqoNrFAgDALT+fbxPSO6IhY8rpKLhJsHjfbKRQmKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1FC1D606A684
	for <kvm@vger.kernel.org>; Wed, 30 Dec 2026 06:16:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FC1D606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [10.20.42.62])
	by gateway (Coremail) with SMTP id _____8CxQNGfoTRrnnQtAA--.16268S3;
	Wed, 30 Dec 2026 14:16:00 +0800 (CST)
Received: from [127.0.0.1] (unknown [127.0.0.1])
	by front1 (Coremail) with SMTP id qMiowJBx77KfoTRrm6kAAA--.38S2;
	Wed, 30 Dec 2026 14:15:59 +0800 (CST)
Subject: Re: [PATCH v3 5/5] LoongArch: KVM: Free page table immediately in
 kvm_arch_flush_shadow_all()
To: sashiko-reviews@lists.linux.dev
Cc: kvm@vger.kernel.org
References: <20261229081811.3406003-1-maobibo@loongson.cn>
 <20261229081811.3406003-6-maobibo@loongson.cn>
 <sashiko-outbox-291279@kernel.org>
From: Bibo Mao <maobibo@loongson.cn>
Message-ID: <edac3a73-60e5-ff63-52d6-2009379c5e86@loongson.cn>
Date: Wed, 30 Dec 2026 14:17:06 +0800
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
In-Reply-To: <sashiko-outbox-291279@kernel.org>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:qMiowJBx77KfoTRrm6kAAA--.38S2
X-CM-SenderInfo: xpdruxter6z05rqj20fqof0/
X-Coremail-Antispam: 1Uk129KBj93XoWxuryDZw4fXr4xAF47GFyDJwc_yoW5Zw4fpF
	W3AFnxtFWrJrs5KFnFvFn8WanIqr47JFWxuF1YkFyjyFnxZa12vFyfWFyfXF1rXr1rWF4I
	qF45K3s5uF4ktacCm3ZEXasCq-sJn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUv0b4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_
	Gr0_Gr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx1l5I
	8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r15McIj6I8E87Iv67AK
	xVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7I2V7IY0VAS07AlzV
	AYIcxG8wCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E
	14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jrv_JF1lIx
	kGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAF
	wI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r
	4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Jr0_GrUvcSsGvfC2KfnxnUUI43ZEXa7IU1wL05UU
	UUU==



On 2026/12/29 下午4:31, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] KVM: LoongArch: undisclosed smp_wmb() in kvm_ptw_leaf() and
>    kvm_ptw_dir()
> --
> 
> commit d1cd377ec71d0bd0f420212c31d679be06ca44a9
> Author: Bibo Mao <maobibo@loongson.cn>
> 
> LoongArch: KVM: Free page table immediately in kvm_arch_flush_shadow_all()
> 
> This commit adds the _KVM_FLUSH_LOCKLESS flag so that
> kvm_arch_flush_shadow_all() frees page table pages directly in
> kvm_ptw_leaf() and kvm_ptw_dir() instead of deferring them through
> ctx.list.
> 
>> diff --git a/arch/loongarch/kvm/mmu.c b/arch/loongarch/kvm/mmu.c
>> index 144c5757d95d7..57a31486bf8d8 100644
>> --- a/arch/loongarch/kvm/mmu.c
>> +++ b/arch/loongarch/kvm/mmu.c
>> @@ -203,9 +203,15 @@ static int kvm_ptw_leaf(kvm_pte_t *dir, phys_addr_t addr, phys_addr_t end, kvm_p
>>   	if (kvm_need_flush(ctx)) {
>>   		size = 0x1UL << (ctx->pgtable_shift + PAGE_SHIFT - 3);
>>   		if (start + size == end) {
>> -			list = (struct list_head *)child;
>> -			list_add_tail(list, &ctx->list);
>> +			/* Clear page pte entries before dir entry */
>> +			smp_wmb();
>>   			*dir = ctx->invalid_ptes[ctx->level + 1];
>> +
>> +			if (!kvm_flush_lockless(ctx)) {
>> +				list = (struct list_head *)child;
>> +				list_add_tail(list, &ctx->list);
>> +			} else
>> +				free_page((unsigned long)child);
>>   		}
>>   	}
>>   
>> @@ -247,9 +253,15 @@ static int kvm_ptw_dir(kvm_pte_t *dir, phys_addr_t addr, phys_addr_t end, kvm_pt
>>   	if (kvm_need_flush(ctx)) {
>>   		size = 0x1UL << (ctx->pgtable_shift + PAGE_SHIFT - 3);
>>   		if (start + size == end) {
>> -			list = (struct list_head *)child;
>> -			list_add_tail(list, &ctx->list);
>> +			/* Clear page sub-dir entries before dir entry */
>> +			smp_wmb();
>>   			*dir = ctx->invalid_ptes[ctx->level + 1];
>> +
>> +			if (!kvm_flush_lockless(ctx)) {
>> +				list = (struct list_head *)child;
>> +				list_add_tail(list, &ctx->list);
>> +			} else
>> +				free_page((unsigned long)child);
>>   		}
>>   	}
> 
> [Severity: Low]
> Should the smp_wmb() and reordered *dir write be part of this commit?
After thoughts of one day, smp_wmb() is not necessary here. 
kvm_ptw_dir() is clear PTE entry of old dir, and then set old dir entry 
with new invalid dir entry. The sub-dir entries of new dir page is set 
at boot state already, so  smp_wmb() is not necessary.

Will keep the minimal modification and remove smp_wmb() in next patch.

Regards
Bibo Mao
> 
> The commit message only mentions freeing page tables directly in
> kvm_arch_flush_shadow_all(), yet both kvm_ptw_leaf() and kvm_ptw_dir()
> add smp_wmb() and move *dir invalidation before list_add_tail() for all
> _KVM_FLUSH_PGTABLE callers.
> 
> Because kvm_flush_range() also uses _KVM_FLUSH_PGTABLE, this silently
> changes store ordering and adds a write barrier per freed table page on
> the live kvm_arch_flush_shadow_memslot() path.
> 
> On the detached _KVM_FLUSH_LOCKLESS path in kvm_arch_flush_shadow_all(),
> kvm->arch.pgd is already cleared under mmu_lock, so neither smp_wmb() nor
> clearing *dir is needed before free_page().  If the ordering change is
> needed for kvm_flush_range(), it should be split into its own commit.
> 

