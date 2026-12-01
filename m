Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796115523;
	b=ryH6FH21bMGGfz7cy9UGu3hqAN8GhxWLMBlnsf270voNbFdhosb/6/ymsNZdtjDoSGm8
	 g5OSW7wWX3CS2ErxB8cZdq/68e+bKWqfWM2SimpvW31rIiIRWpnLo8+q2qahcs9Q2h8qM
	 89G4T4Q1QNJ3TytjNvSsN2xJuPjL8kmkXrV/EbtIvudEtpxTDVVYs1MrQfVrtrk0dJDBN
	 9ANMM5mttWzIGh/2xa54wzk4yLvpUrxgX513PC5PY+f3oigUBNQVmEFq+meeW9IlcCfND
	 0fldlYhh1PmqyWa+etUSc7UGs/Knu0WxUsY+Hj/TNjDfWuEsAr+SGME+HglpSCU+pfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115523;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=zxR/l+kxrg95tSSTEStxtsBS7qGbqHCqxL6mQWzFPQc=;
	b=MTd9TnFaPIawAFuEQfDS1iaj849WGBT3w4vsOwT6FZ+upiQWe81aooJMuOlnCidNhXCR
	 4kZ6ixUWbGYnfWUtQ5o4Ao7F8Q/+kQd1Y7XbePIaPNZIRQvantd9gVh5cszbGv9DHlAQT
	 TKRj5SNXhiPwuzbzpSWDsjsB9MoVJpQA3QVZK8SB70oZBIr/rHx3e9FHnjltZgCqbURu5
	 yOjxF6ynnY7o8LonJpjGylQjb1+gg10zfJdkPC280xMnpSUHHvriEv0Cg6nEkoBr5XcQ0
	 K0s3JqRaEFWT+hn442Z2vHPyMX/w4n0OYupc+gYmmDIul0OPTx7hFvyJ4kldDtG8mdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mails.ucas.ac.cn;
	spf=pass smtp.mailfrom=mails.ucas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 088FF606A31A
	for <kvm@vger.kernel.org>; Tue,  1 Dec 2026 08:58:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 088FF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mails.ucas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.ucas.ac.cn
Received: from LAPTOP-EELS64T6.localdomain (unknown [159.226.43.7])
	by APP-03 (Coremail) with SMTP id rQCowAAHFZYgjA5ruxYpAg--.40862S2;
	Tue, 01 Dec 2026 16:58:19 +0800 (CST)
Date: Tue, 1 Dec 2026 16:58:10 +0800
From: Tan Chi <tanchi25@mails.ucas.ac.cn>
To: "Nutty.Liu" <nutty.liu@hotmail.com>
Cc: anup@brainfault.org, atish.patra@linux.dev, pjw@kernel.org,
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr,
	kvm@vger.kernel.org, kvm-riscv@lists.infradead.org,
	linux-riscv@lists.infradead.org
Subject: Re: [PATCH] RISC-V: KVM: Add missing write barrier when linking
 G-stage page tables
Message-ID: <aw6MImHCAminbPca@LAPTOP-EELS64T6.localdomain>
References: <20261125141840.2047392-1-tanchi25@mails.ucas.ac.cn>
 <TYZPR04MB74914A5C190F090E2645A323F34E2@TYZPR04MB7491.apcprd04.prod.outlook.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <TYZPR04MB74914A5C190F090E2645A323F34E2@TYZPR04MB7491.apcprd04.prod.outlook.com>
X-CM-TRANSID:rQCowAAHFZYgjA5ruxYpAg--.40862S2
X-Coremail-Antispam: 1UD129KBjvJXoW7ZrW5KFWUZr1DXw1xGryxGrg_yoW8ury5pF
	Z7G3Za9rs5tr9akFnFqas2vryxKws5Gr18JryfKF1Uur13urn8tFnYg3yqg3W5ZrZ5A340
	vayjg3Wv9rs8Aa7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBlb7Iv0xC_Cr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r106r15M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Ar0_tr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwV
	C2z280aVCY1x0267AKxVW0oVCq3wAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x0
	82IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVW8Xw0E3s
	1lYx0Ex4A2jsIE14v26ryjoVW7JcWlOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48J
	M4IIrI8v6xkF7I0E8cxan2IY04v7MxkF7I0En4kS14v26r1q6r43MxkIecxEwVAFwVW8Zw
	CF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j
	6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64
	vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_
	Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0x
	vEx4A2jsIEc7CjxVAFwI0_Jr0_GrUvcSsGvfC2KfnxnUUI43ZEXa7IUn_wIDUUUUU==
X-CM-SenderInfo: pwdquxrlsvqzpdlo2hpxfd2hldfou0/

Hi Nutty,

Thanks for the review!

On Mon, Nov 30, 2026 at 04:06:01PM +0800, Nutty.Liu wrote:
> 
> On 11/25/2026 10:18 PM, Tan Chi wrote:
> > kvm_riscv_gstage_set_pte() links a newly allocated page table
> > to its parent PTE without a write memory barrier.
> > 
> > A concurrent hardware page table walker may observe the parent
> > PTE before the child page table is fully initialized, potentially
> > interpreting stale contents as valid PTEs.
> > 
> > Add an smp_wmb() before linking the child page table, as is
> > already done in kvm_riscv_gstage_split_huge().
> > 
> > Sashiko reported this pre-existing issue while reviewing my
> > G-stage page table accounting patch. LLM assistance was used
> > to analyze the issue and prepare the changelog.
> > 
> > Fixes: 9d05c1fee837 ("RISC-V: KVM: Implement stage2 page table programming")
> > Link: https://sashiko.dev/#/bug/linux-9339e577-5f31-42a2-a5ea-9844d30b43f8
> > 
> > Signed-off-by: Tan Chi <tanchi25@mails.ucas.ac.cn>
> > ---
> >   arch/riscv/kvm/gstage.c | 7 +++++++
> >   1 file changed, 7 insertions(+)
> > 
> > diff --git a/arch/riscv/kvm/gstage.c b/arch/riscv/kvm/gstage.c
> > index 0aace3215d3e..61ab60adb616 100644
> > --- a/arch/riscv/kvm/gstage.c
> > +++ b/arch/riscv/kvm/gstage.c
> > @@ -160,6 +160,13 @@ int kvm_riscv_gstage_set_pte(struct kvm_gstage *gstage,
> >   			next_ptep = kvm_mmu_memory_cache_alloc(pcache);
> >   			if (!next_ptep)
> >   				return -ENOMEM;
> > +
> > +			/*
> > +			 * Ensure the initialization of the new page table is visible
> > +			 * before linking it to the parent PTE.
> > +			 */
> Would it be better to add an explicit clear_page() before smp_wmb() ?
> +            clear_page(next_ptep);
The page caches in RISC-V KVM are initialized with
.gfp_zero = __GFP_ZERO, so newly allocated page tables are already
zeroed. An explicit clear_page() therefore seems redundant.

Thanks,
Tan Chi
> 
> Otherwise,
> Reviewed-by: Nutty Liu <nutty.liu@hotmail.com>
> 
> Thanks,
> Nutty
> > +			smp_wmb();
> > +
> >   			set_pte(ptep, pfn_pte(PFN_DOWN(__pa(next_ptep)),
> >   					      __pgprot(_PAGE_TABLE)));
> >   		} else {

