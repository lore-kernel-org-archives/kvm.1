Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797478244;
	b=SzLe3XxuG2KFtU+rrj59Lf3SAb7KYeVX+eh0Gxw3xO9jw/xXSzBbFoPTMGOOlxOGXw1L
	 NklUMhDFpR2Jn3IihSsfWfbU9g8AUZgc3zxHxlvWz751/ZpAf/arFHaHblaZ17bgdiKtU
	 mkY/ggzY9dcT1W6uU74mVMeW4N6SE7kgx8wE0bVwPk4C4s6tpdOzl0vSGZA/79XHMyKJy
	 cocR7AwrSsQC2dRbzgqkdyIshdA885/qtyKStrGkK2PGoJu+LxLW+oojk9+DFLFnQ/xFJ
	 3yDPV3BwHai8PDMUnOcQMTI8qU+gJ+HyO+zofuKRTVgi61ARKy5Ezejy9IhCEGcqOJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797478244;
	h=DMARC-Filter:Received:Received:Subject:To:Cc:References:From:
	 Message-ID:Date:User-Agent:MIME-Version:In-Reply-To:Content-Type:
	 Content-Language:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=gHK2V6aVnRVUC73ZNJR8RBdZNQ7Y2jFjEmKf/08p7Oo=;
	b=C2aQ406CRgEwGOzD2p0NEbAAyPojQdMGZSIAWbzgQNY1L8hJqP1Ed8YSJKMQ/nnARsCl
	 hUCP0ERyAy1+SlW7ib5v8nRGo+1OWMOVNtU5f/MjWKBAwv69/X96ZkOIzccQShBBaV/dI
	 /MbzJelnQCsRl+Q8iiFGb0Gsl8WGZb3xBP8uNC6wyqM22CIRDaI2L4ijHljFQoskcFKwD
	 GmzfTZurieIuAUMCfwEnDcpwMtVoshNuRnrWPVnV4O8k7T7q8N5AWpcRYnqMvx9UMgEOr
	 Ndh8Uz58ig5iIgzKChFfzFdBuHkLDiOvvJr45OopV329skziLOiAbynFu/TDP8N46ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9EBB8606A31D;
	Thu, 17 Dec 2026 03:30:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EBB8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [10.20.42.62])
	by gateway (Coremail) with SMTP id _____8BxNrVZVyNrCWYpAA--.20184S3;
	Thu, 17 Dec 2026 11:30:33 +0800 (CST)
Received: from [127.0.0.1] (unknown [127.0.0.1])
	by front1 (Coremail) with SMTP id qMiowJAxX89VVyNrmxE+AA--.55981S2;
	Thu, 17 Dec 2026 11:30:31 +0800 (CST)
Subject: Re: [PATCH 1/3] LoongArch: KVM: Disable preemption while updating
 steal-time cache
To: Andrei Vagin <avagin@google.com>, Paolo Bonzini <pbonzini@redhat.com>,
 Sean Christopherson <seanjc@google.com>
Cc: loongarch@lists.linux.dev, linux-kernel@vger.kernel.org,
 kvm@vger.kernel.org, Jim Mattson <jmattson@google.com>,
 Yosry Ahmed <yosryahmed@google.com>, Tianrui Zhao <zhaotianrui@loongson.cn>,
 Huacai Chen <chenhuacai@kernel.org>
References: <cover.1797456751.git.avagin@google.com>
 <20261216225235.1537849-1-avagin@google.com>
From: Bibo Mao <maobibo@loongson.cn>
Message-ID: <666a8878-d9b4-748b-b552-ebc2a2e9226a@loongson.cn>
Date: Thu, 17 Dec 2026 11:31:33 +0800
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
In-Reply-To: <20261216225235.1537849-1-avagin@google.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:qMiowJAxX89VVyNrmxE+AA--.55981S2
X-CM-SenderInfo: xpdruxter6z05rqj20fqof0/
X-Coremail-Antispam: 1Uk129KBj93XoWxuF1DKFyrAF1DJrW7Xr45twc_yoW5KFWrpF
	WxC3Wvqw48tw47Ww47tryDur909rZ5Gw1Iqr9rWa4Yvws8try5tF40k3yxAFW5Gw1kXFZ2
	vF1FkanrZFZ5ZwbCm3ZEXasCq-sJn29KB7ZKAUJUUUU7529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUPYb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_
	Gr0_Gr1UM2kKe7AKxVWUXVWUAwAS0I0E0xvYzxvE52x082IY62kv0487Mc804VCY07AIYI
	kI8VC2zVCFFI0UMc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUAVWU
	twAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48JMx
	k0xIA0c2IEe2xFo4CEbIxvr21lc7CjxVAaw2AFwI0_JF0_Jw1l42xK82IYc2Ij64vIr41l
	4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1l4IxYO2xFxVAFwI0_Jrv_JF1lx2IqxVAqx4xG67AKxV
	WUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI
	7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r
	1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI
	42IY6I8E87Iv6xkF7I0E14v26r1j6r4UYxBIdaVFxhVjvjDU0xZFpf9x07jOiSdUUUUU=



On 2026/12/17 上午6:52, Andrei Vagin wrote:
> kvm_update_stolen_time() runs from kvm_enter_guest_check() with
> preemption enabled while vcpu_load() has registered kvm_sched_out().
> If the vCPU thread is preempted during kvm_update_stolen_time(),
> kvm_sched_out() -> kvm_arch_vcpu_put() invokes
> kvm_vcpu_set_pv_preempted(), which also accesses vcpu->arch.st.cache.
> 
> This creates two races on vcpu->arch.st.cache:
> 
> 1. Preemption inside kvm_gfn_to_hva_cache_init() can expose a partially
>     updated cache to kvm_vcpu_set_pv_preempted() (e.g. updated generation
>     with a stale memslot pointer on a memslot change, or updated gpa with
>     a stale memslot once kvm_gfn_to_hva_cache_init() updates *ghc via a
>     struct copy), causing a stale memslot dereference or an out-of-bounds
>     set_bit_le() in mark_page_dirty_in_slot().
> 2. Preemption after kvm_gfn_to_hva_cache_init() succeeds and before
>     mark_page_dirty_in_slot() can let kvm_vcpu_set_pv_preempted() fail a
>     re-init and set ghc->gpa = INVALID_GPA, causing
>     kvm_update_stolen_time() to pass gpa_to_gfn(INVALID_GPA) to
>     mark_page_dirty_in_slot().
> 
> Disable preemption around updating and snapshotting @ghc (hva and
> memslot), and pass the snapshotted memslot and local gpa to
> mark_page_dirty_in_slot(). The memslot remains protected for the entire
> function by the SRCU read lock held in kvm_enter_guest_check().
> 
> Cc: Tianrui Zhao <zhaotianrui@loongson.cn>
> Cc: Bibo Mao <maobibo@loongson.cn>
> Cc: Huacai Chen <chenhuacai@kernel.org>
> Fixes: 9b486cdd032a ("LoongArch: KVM: Add paravirt preempt feature in hypervisor side")
> Signed-off-by: Andrei Vagin <avagin@google.com>
> ---
>   arch/loongarch/kvm/vcpu.c | 14 ++++++++++++--
>   1 file changed, 12 insertions(+), 2 deletions(-)
> 
> diff --git a/arch/loongarch/kvm/vcpu.c b/arch/loongarch/kvm/vcpu.c
> index 76afd386abd2..32042e65fa12 100644
> --- a/arch/loongarch/kvm/vcpu.c
> +++ b/arch/loongarch/kvm/vcpu.c
> @@ -155,6 +155,7 @@ static void kvm_update_stolen_time(struct kvm_vcpu *vcpu)
>   	u64 steal;
>   	gpa_t gpa;
>   	struct kvm_memslots *slots;
> +	struct kvm_memory_slot *memslot;
>   	struct kvm_steal_time __user *st;
>   	struct gfn_to_hva_cache *ghc;
>   
> @@ -164,15 +165,24 @@ static void kvm_update_stolen_time(struct kvm_vcpu *vcpu)
>   		return;
>   
>   	gpa &= KVM_STEAL_PHYS_MASK;
> +	/*
> +	 * Disable preemption while updating and snapshotting @ghc so that
> +	 * kvm_sched_out() -> kvm_vcpu_set_pv_preempted() cannot observe a
> +	 * partially updated cache or invalidate it before we read its fields.
> +	 */
> +	preempt_disable();
>   	slots = kvm_memslots(vcpu->kvm);
>   	if (slots->generation != ghc->generation || gpa != ghc->gpa) {
>   		if (kvm_gfn_to_hva_cache_init(vcpu->kvm, ghc, gpa, sizeof(*st))) {
>   			ghc->gpa = INVALID_GPA;
> +			preempt_enable();
>   			return;
>   		}
>   	}
> -
>   	st = (struct kvm_steal_time __user *)ghc->hva;
> +	memslot = ghc->memslot;
> +	preempt_enable();
> +
>   	if (kvm_guest_has_pv_feature(vcpu, KVM_FEATURE_PREEMPT)) {
>   		unsafe_put_user(0, &st->preempted, out);
>   		vcpu->arch.st.preempted = 0;
> @@ -195,7 +205,7 @@ static void kvm_update_stolen_time(struct kvm_vcpu *vcpu)
>   	version += 1;
>   	unsafe_put_user(version, &st->version, out);
>   out:
> -	mark_page_dirty_in_slot(vcpu->kvm, ghc->memslot, gpa_to_gfn(ghc->gpa));
> +	mark_page_dirty_in_slot(vcpu->kvm, memslot, gpa_to_gfn(gpa));
Good catch. This looks good to me.

Reviewed-by: Bibo Mao <maobibo@loongson.cn>



>   }
>   
>   /*
> 

