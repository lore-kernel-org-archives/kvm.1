Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797992312;
	b=iTqogHgtHqOIjH1V9gpWWj9IMCx8KAsYjQwHJe2LJ5LcsbmWqPmsM/3UTR5QISydAmyY
	 rHaZlQYFr4s75PBC1x610wzBbxcFk/TILu1zTGSPKR0rctJTQZCpsPeT5YFhYBT5T/I82
	 DFlIKVPZf2YWHXrryDjCcWOMaIW7NQXyiSO/rFzBEjDx7w0m+Brvl4+XW4oC1Oe+BBgok
	 fgKnPXiLvtkfiMFSHGxJtw9L9CeHLufXf+87fxkjyZbsLPJzFX0Gh1HXYzzz0zKVgID+7
	 pRtAElm9XdDYr3k8ts/yep235jAX2Cs6noBhNc7LPcwZHBbXvCBRKbB8KwVWNO17yZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797992312;
	h=DMARC-Filter:Received:Received:Subject:To:Cc:References:From:
	 Message-ID:Date:User-Agent:MIME-Version:In-Reply-To:Content-Type:
	 Content-Language:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=6iu39mtTVb3I5YypIycvJJBBjZgPmGeEotSBItaRRfI=;
	b=jOgd2B50uflhb//aswbjwD+3ORmlJ+4oV6+zK6xZJtjcJ2QDdAhnRwTl/uSfak/SAwD6
	 8xPzTlJiUIEDKIeAV/Wqn01xXO1IaZVXUD5xu1TgieSlk/9pwZfCJr88zlWeWWyRjpEcz
	 nAFP5IUzFy7Rb5iMGV33BE9CQiCaqaHzOiIk7RtHOr34xEZyC/ba4gBedRDRpIliFjJ4o
	 O7ktNe/H3NbiYMy2GEJeCkB4josXZ/+sfGyxYMH4DBcpPi8BNMtQrXm0PsWxsECTZDhBn
	 L3SkIiNe6d9Q1fJHQwEo9Lh4Miu6/0iDRya7r3L5EiBt7OPZwucie5OGm20/fg5Babg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8C264606A681
	for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 02:18:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C264606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [10.20.42.62])
	by gateway (Coremail) with SMTP id _____8CxyLV0Lytr+G0rAA--.11922S3;
	Wed, 23 Dec 2026 10:18:29 +0800 (CST)
Received: from [127.0.0.1] (unknown [127.0.0.1])
	by front1 (Coremail) with SMTP id qMiowJCxNs1yLytrw5BAAA--.47799S2;
	Wed, 23 Dec 2026 10:18:28 +0800 (CST)
Subject: Re: [PATCH] LoongArch: KVM: Remove lock parameter from
 kvm_flush_range()
To: sashiko-reviews@lists.linux.dev
Cc: kvm@vger.kernel.org
References: <20261222114329.2019762-1-maobibo@loongson.cn>
 <sashiko-outbox-284226@kernel.org>
From: Bibo Mao <maobibo@loongson.cn>
Message-ID: <7e264935-e179-fcf0-e96e-ba15779d8b19@loongson.cn>
Date: Wed, 23 Dec 2026 10:19:35 +0800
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
In-Reply-To: <sashiko-outbox-284226@kernel.org>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:qMiowJCxNs1yLytrw5BAAA--.47799S2
X-CM-SenderInfo: xpdruxter6z05rqj20fqof0/
X-Coremail-Antispam: 1Uk129KBj93XoWxGw18tr4rKFy8Cw4Dtr4rXrc_yoW5Jw13pF
	W3ua9xJr4kArWv9wsrK3WxuFyfWw4kWFyUJwn8KrZYyrZ8X3Z8GFW7JrySkFWkXrn3Ga1j
	vFW3Xryrua4YvFgCm3ZEXasCq-sJn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUvYb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv6xkF7I0E14v2
	6r4j6r4UJwAS0I0E0xvYzxvE52x082IY62kv0487Mc804VCY07AIYIkI8VC2zVCFFI0UMc
	02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUGVWUXwAv7VC2z280aVAF
	wI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48JMxk0xIA0c2IEe2xFo4
	CEbIxvr21l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG
	67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1Y6r17MI
	IYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E
	14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJV
	W8JwCI42IY6I8E87Iv6xkF7I0E14v26r1j6r4UYxBIdaVFxhVjvjDU0xZFpf9x07UWHqcU
	UUUU=



On 2026/12/22 下午7:54, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] LoongArch: KVM: missing Fixes tag for
>    kvm_arch_flush_shadow_all() lock fix
> - [Low] LoongArch: KVM: inaccurate commit message and missing Fixes tag
> --
> 
> commit 04a5b62b630d196ca79344901a972c5dff096c62
> Author: Bibo Mao <maobibo@loongson.cn>
> 
>> LoongArch: KVM: Remove lock parameter from kvm_flush_range()
>>
>> kvm_flush_range() currently takes a parameter indicating whether it
>> should acquire mmu_lock. This was needed because some callers already
>> hold mmu_lock. However, with the kvm_arch_flush_shadow_all() API,
>> the shadow-flush path is invoked when the VM is destroyed, so any
>> savings from skipping mmu_lock are negligible.
> 
> [Severity: Low]
> Is this description of the callers and locking accurate?
> 
> kvm_flush_range() is static and only called by kvm_arch_flush_shadow_all()
> and kvm_arch_flush_shadow_memslot(), neither of which holds kvm->mmu_lock
> (if either did, unconditionally taking kvm->mmu_lock here would
> self-deadlock).
> 
> kvm_arch_flush_shadow_all() is also not limited to an exclusive VM-destroy
> path.  It is called from kvm_mmu_notifier_release(), which runs before the
> notifier is unlinked in both mn_hlist_release() and
> mmu_notifier_unregister().
> 
> Because of that, it can race with a concurrent ->release call, other MMU
> notifier callbacks, or active vCPU page faults.  The commit message should
> describe the concurrency fix rather than framing this as a cleanup.
I am not familiar with MM subsystem. From AI prompt, there is
a race condition between mmu_notifier_unregister() and 
__mmu_notifier_release(). Assume two tasks, one calling 
mmu_notifier_unregister() as a result of a filp_close() ->flush() 
callout (task A), and the other calling mmu_notifier_release() from an 
mmput() (task B).

Will add fix tag and modify commit message.

Regards
Bibo Mao
> 
>> Drop the lock parameter and always take mmu_lock inside
>> kvm_flush_range() for simplicity.
>>
>> Signed-off-by: Bibo Mao <maobibo@loongson.cn>
> 
> [Severity: Low]
> Because acquiring kvm->mmu_lock in kvm_arch_flush_shadow_all() fixes a
> race on kvm->arch.pgd that can cause use-after-free or double free of
> page-table pages queued on ctx.list, should this include:
> 
>    Fixes: 752e2cd7b4fb ("LoongArch: KVM: Implement kvm mmu operations")
> 

