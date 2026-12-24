Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798094379;
	b=dDGVrKmt6lHwumJZ911h3Ch2yWPfLjqRHFwnGVBY3nxo2haFsCdC4Zv21djP/KTy6OA9
	 ViCTIng7XI/z77s0eFrQR58WDQa5GRzAzcaWmUUUwyLXaGcDwxZFI7iiVw4wYtrETapZ4
	 M2WQhTaSKPI0jhFPYpjrBAo97QLh1ZPb9y9pd4tU0VdmAgwbb/YYR3uM24g6qU4CdwFhJ
	 27PMmgQ57fZc6ga8FShJtPMNz2W7jZrWeg2VdR+QssKehxNRgHgkVQk4PVAqzCFsW9UMk
	 PZqiFyAjpXxuJ0C8OGLiEfnRUwT4Ro64nnEne/WzkUvBrVdldszZRJ7y4yx7ZE560+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798094379;
	h=DMARC-Filter:Received:Received:Subject:To:Cc:References:From:
	 Message-ID:Date:User-Agent:MIME-Version:In-Reply-To:Content-Type:
	 Content-Language:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=0VBldsbn31vxpQEQFZPiBUDREqb/6diTv1bWYYxLNNo=;
	b=c7vhkZcqRYpw/tBapoF6DOjgGjGHwOCDUergY+WdPkC7Sq5JAb6c9AMZHnjggtTwmd2I
	 yQJ/4LSXTJOKMy0Hia2iLH4jUzAG8OcRvkAbbg1xJfwXKLRL8c/3pgyLzOR8sofsHablJ
	 RhgUi7UxWiswWd+LO5MnAsQrXbTBtFC1IfGM8zDzP1GCMrb9dLot694pSvP99UZXfcqQM
	 VufWInXMAGe4LNaW6nDhytjOaZbr9RTy+i5CeEBSTaNdxW9RSHx4TuLj6mb5w4hGRGVAb
	 IFpeRhfPmRxAW71bXBDPnd0SA7VTw++v5Z9FrNND+Yamk1St0+TH67cAJ5+L5aXBjKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E0D28606A31F;
	Thu, 24 Dec 2026 06:39:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0D28606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [10.20.42.62])
	by gateway (Coremail) with SMTP id _____8BxrtAovixrYcYrAA--.25680S3;
	Thu, 24 Dec 2026 14:39:36 +0800 (CST)
Received: from [127.0.0.1] (unknown [127.0.0.1])
	by front1 (Coremail) with SMTP id qMiowJDxg8wlvixrtQ9BAA--.35064S2;
	Thu, 24 Dec 2026 14:39:35 +0800 (CST)
Subject: Re: [PATCH v2 4/4] LoongArch: KVM: Move page table walker out of lock
 in kvm_arch_flush_shadow_all()
To: Tao Cui <cui.tao@linux.dev>, Huacai Chen <chenhuacai@kernel.org>
Cc: WANG Xuerui <kernel@xen0n.name>, kvm@vger.kernel.org,
 loongarch@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261224011801.2691478-1-maobibo@loongson.cn>
 <20261224011801.2691478-5-maobibo@loongson.cn>
 <dd9f1ec8-f221-4094-8852-fe1ffc15aa0c@linux.dev>
From: Bibo Mao <maobibo@loongson.cn>
Message-ID: <1be0c174-1d66-55ce-3d0f-1d110c2e7b4a@loongson.cn>
Date: Thu, 24 Dec 2026 14:40:42 +0800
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
In-Reply-To: <dd9f1ec8-f221-4094-8852-fe1ffc15aa0c@linux.dev>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:qMiowJDxg8wlvixrtQ9BAA--.35064S2
X-CM-SenderInfo: xpdruxter6z05rqj20fqof0/
X-Coremail-Antispam: 1Uk129KBj9xXoWrKr47Cw4fCFy8uw13AFW8AFc_yoWDXrX_Z3
	9YvrWkWw4Utw4IyF4aywn7AFW7Kw4UuF9rXFWxZr1IvFy3Ja9rJF4IgrZ5C3WxGFWfCrn3
	Cry5W34jkwnFvosvyTuYvTs0mTUanT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUj1kv1TuYvT
	s0mT0YCTnIWjqI5I8CrVACY4xI64kE6c02F40Ex7xfYxn0WfASr-VFAUDa7-sFnT9fnUUI
	cSsGvfJTRUUUbaAYFVCjjxCrM7AC8VAFwI0_Jr0_Gr1l1xkIjI8I6I8E6xAIw20EY4v20x
	vaj40_Wr0E3s1l1IIY67AEw4v_Jrv_JF1l8cAvFVAK0II2c7xJM28CjxkF64kEwVA0rcxS
	w2x7M28EF7xvwVC0I7IYx2IY67AKxVWUCVW8JwA2z4x0Y4vE2Ix0cI8IcVCY1x0267AKxV
	WUJVW8JwA2z4x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjcxK6I8E87Iv6xkF7I0E14v2
	6r4UJVWxJr1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0cIa020Ex4CE44I27w
	Aqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jrv_JF1lYx0Ex4A2jsIE
	14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCYjI0SjxkI62AI1c
	AE67vIY487MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMxCIbckI1I0E
	14v26r126r1DMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4
	CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1x
	MIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF
	4lIxAIcVC2z280aVAFwI0_Gr0_Cr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsG
	vfC2KfnxnUUI43ZEXa7IU8zwZ7UUUUU==



On 2026/12/24 下午1:48, Tao Cui wrote:
> Hi, Bibo,
> 
> 在 2026/12/24 09:18, Bibo Mao 写道:
>> +	if (pgd) {
>> +		ctx.ops = kvm_flush_pte;
>> +		ctx.flag = _KVM_FLUSH_PGTABLE;
>> +		kvm_ptw_prepare(kvm, &ctx);
>> +		INIT_LIST_HEAD(&ctx.list);
>> +		kvm_ptw_top(pgd, 0, kvm->arch.gpa_size, &ctx);
>> +
>> +		free_page((unsigned long)pgd);
>> +	}
> 
> Since the PGD has already been detached, could we free the page
> table pages directly instead of collecting them on ctx.list?
> 
> If we handle the mapping statistics separately, perhaps we could
> also skip walking the individual leaf PTEs.
yes, that is a good idea.
Will add a new flag bit with ctx.flag to free the page immediately.
> 
> For large VMs, we could also consider calling cond_resched()
> periodically, as arm64 does in stage2_destroy_range().
will try to do this in next version, only that I am not sure whether 
there is lock protection before calling kvm_arch_flush_shadow_all().

Regards
Bibo Mao
> 
> Thanks,
> Tao
> 

