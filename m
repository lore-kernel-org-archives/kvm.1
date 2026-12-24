Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798074851;
	b=xD+d8bu7JnCqAN2wVYoulEy7I48djUbyDHR/qZNnr6s1Vn5+zaMY/vYYheKMYqplCM6p
	 /gW5hd9oluYEHRnoD3EpKZjIegMcuqpmTQmaCvV8JTS3wXiEhc+HpTpEqheWAfSemVXDX
	 1QP4VwLbkoMoNR3NoI3EVCMwkiaSAqDBBFMeuCN32slPoAXHSWHCH+xwiT/Y7NaElny/0
	 SBXsMmdMqyuv7lEoR4vl9A0KdCr4cb5VVioNP0tDY9ulhZ+X0EHdgS6uVz7dgjWrg5tEJ
	 pyarwGKatd1zKavfy6MBvF9XCRp0WVJQq+X8rhSvU1w5j1p7/cFxG2E3qyb0qyT0WGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798074851;
	h=DMARC-Filter:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=LSy/YMgI0c5XRHl0h6bIH2C495N3p65dh3pZf+ZNt7M=;
	b=aCm1bJthA0FrIIwZMSZ1v3/UH8pkau8Rf/6ASdT4Tv6yTr81cS+cf4ptWgGwTwzYizy0
	 fNwY2tfTAhdf65BhIDi6tKMDxwKn644mXz/ivp8yy7+NSkLFOZzoscgdVUrJTOZ9/EIUC
	 YX3/rkWPjG2DdaXyoy/HlGt42pZzQDxQuX3+sTHpBByg+q5CCzMnZsnpgbybIQh7wcTkJ
	 iiJWenwaAezB7r67h4Kf8f8n2Kj0ZHp9lu18ECgnsv2yRTEwLY8K1UvB/P4EwYiKJcnhD
	 58Kc8I8nB8NG+PAg+YP/bSajP5Vt612KBZJ6kGUMZ98U/T2rIp5KOc9y6fxg8m6b4mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E2017606A31F;
	Thu, 24 Dec 2026 01:14:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2017606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [10.40.46.54])
	by gateway (Coremail) with SMTP id _____8CxPNDacSxrMLYrAA--.12493S3;
	Thu, 24 Dec 2026 09:14:02 +0800 (CST)
Received: from [127.0.0.1] (unknown [127.0.0.1])
	by front1 (Coremail) with SMTP id qMiowJCxf8_XcSxrwvJAAA--.64860S2;
	Thu, 24 Dec 2026 09:14:00 +0800 (CST)
Message-ID: <ceacfb3d-c456-430a-a9c0-c952cea1717a@loongson.cn>
Date: Thu, 24 Dec 2026 09:15:41 +0800
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] LoongArch: KVM: Remove lock parameter from
 kvm_flush_range()
To: Tao Cui <cui.tao@linux.dev>, Huacai Chen <chenhuacai@kernel.org>
Cc: WANG Xuerui <kernel@xen0n.name>, kvm@vger.kernel.org,
 loongarch@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261222114329.2019762-1-maobibo@loongson.cn>
 <78ed457a-ae2c-4e07-b409-3294d5b8e748@linux.dev>
Content-Language: en-US
From: Bibo Mao <maobibo@loongson.cn>
In-Reply-To: <78ed457a-ae2c-4e07-b409-3294d5b8e748@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:qMiowJCxf8_XcSxrwvJAAA--.64860S2
X-CM-SenderInfo: xpdruxter6z05rqj20fqof0/
X-Coremail-Antispam: 1Uk129KBj93XoW7KF48Zw43XryDJry3XFy7Jwc_yoW8GF4kpF
	Z8XFn8Ar4kC3s29w1jkw4xJFyxWw4DWF18A3WrGa97ArW5XF1kWFW7Gr4SkrnFqrn3Wa12
	va43tr95urWFvFXCm3ZEXasCq-sJn29KB7ZKAUJUUUU5529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUyCb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_
	Gr0_Gr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx1l5I
	8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1Y6r17McIj6I8E87Iv67AK
	xVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41l42xK82IYc2Ij64vIr4
	1l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK
	67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI
	8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAv
	wI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14
	v26r1j6r4UYxBIdaVFxhVjvjDU0xZFpf9x07j1WlkUUUUU=



在 2026/12/23 17:32, Tao Cui 写道:
> Hello, Bibo,
> 
> 在 2026/12/22 19:43, Bibo Mao 写道:
>> kvm_flush_range() currently takes a parameter indicating whether it
>> should acquire mmu_lock. This was needed because some callers already
>> hold mmu_lock. However, with the kvm_arch_flush_shadow_all() API,
>> the shadow-flush path is invoked when the VM is destroyed, so any
>> savings from skipping mmu_lock are negligible.
>>
>> Drop the lock parameter and always take mmu_lock inside
>> kvm_flush_range() for simplicity.
> 
> As documented in struct mmu_notifier_ops, ->release() can run
> concurrently with other MMU notifier callbacks.
> 
> kvm_unmap_gfn_range() walks the GPA page tables under mmu_lock,
> while kvm_arch_flush_shadow_all() currently walks and frees
> the same page tables without holding mmu_lock.
> 
> If I understand correctly, this change also fixes a potential
> race, which would be worth mentioning in the commit message.
There is similar review comments from Sashiko, and it is replied at 
https://lore.kernel.org/kvm/78ed457a-ae2c-4e07-b409-3294d5b8e748@linux.dev/T/#m392e9dda6b0b16758ee7f5bc37fa021dd906188c.

By my understanding, the race condition comes from VM fd release and MM 
release from different tasks, such as duplicated fd by forked process or 
mm release by work queue.

Regards
Bibo Mao
> 
> Thanks,
> Tao

