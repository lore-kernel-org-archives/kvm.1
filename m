Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054949;
	b=wksPwshwpQ8e/ulnBodSKxPu6D0kPWcF8g/IcE8wRSdruX/RgaWpzJislzIf7WUTiiRe
	 uAM+Ei8ujS1wavNqV6Jq1gRDKrS88wnBgo0j9Ms3Aocdq8sSfPFeGfXrng99eB26FzNl6
	 5n3bchaHczoZQCACyIC6O5zYxjt++0hvyyQZxhaJ2vKnABOKYjZvRDG5VOg0By7gwRpwK
	 46XtKkXsDv4pGsFsxAtMg9+HjUlWwsufv1V2TstUDIqMQ4ilgJagiNF4RESTgM9Q3BK/m
	 QNZOPh/WwAqYTGj7pMdP+VNHVgXpmNQERD8DPL5898MZK15+DcuEX30B/lvi9pezn+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=ng7JKT+d7LhusyfuKZG7g7vIxpAUFYCcvWTENnG9jvA=;
	b=nzCtQ1TOupseQVIkpYyhA3NTA2EqZpC76ApC/4OwRzdXBRLeio+Qhqw4M/Fp7IJIaZSU
	 /fbq9IEwy+S92+AkssEU7JuVlNBCKe9THryP0zo9kx45aXkK5UXmBNaqtQ/FaIb5RQIDw
	 nvfHvFu4yvVom8fmkz3Q/65vH7R+Y3m11HFCxXujdb9M1xK3zJNt6SkMUnYINrZgc1xEs
	 MrJlKO+JWgIMwHedYPhj3Da0Xh0S4gBH25lV7ZHqtmb2M0Q3asLCrCs1zBTZ1TbZikzbi
	 JD5729jmuAkq0iZQX53eNn5QghhHtL9mNFvH9ANwKHjW06PrDbEUBCQESqjb/DG3Ezw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tarunsahu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HF9qHeCX;
	arc=none smtp.remote-ip=209.85.218.70
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com [209.85.218.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EC4D606A325
	for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 16:09:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EC4D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tarunsahu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HF9qHeCX
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c505ee61160so996061866b.0
        for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 08:09:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796054948; x=1796659748; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ng7JKT+d7LhusyfuKZG7g7vIxpAUFYCcvWTENnG9jvA=;
        b=HF9qHeCXL2GiLm7IFKri7p47HSsWAeYafBpueK5THu9Yps3nMTL3YisMg7qj2wCkcU
         kExyfsW+bfZbvjDC/49nOVkINHy9KQuqwCQlAxugqakbCl847DthpZmlxSC50wW2j+4r
         bKb7+iOthXcHRLq37omP6ZQ0h2C04MIqQyzSyodOzowGV3WCQTKu8fqDleBDcjDN3QgE
         tcOKWHSKm+bECEIToQrweb9z2gd52UpLrL6qDjpB3erMjHdrCjsMkEX1sPGPZ4jSw4Bs
         FImXiy8/74364juKRc7uEB8sHuoKlMiLrsezo4rBLCBGHFysX+vUGV51PqxBR3TiZlnD
         U1pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054948; x=1796659748;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ng7JKT+d7LhusyfuKZG7g7vIxpAUFYCcvWTENnG9jvA=;
        b=t0zTyff6A28P4fq238+aYdOwWyRc0KFgJiA+RmUy7jbv8zj806byO2jesdEdCFE4pr
         F+fjgg3L1B2w7anBKgGkqMcny5tsXGdEa2EZhZHYMPFcw2A6evf0kPGJqCwYdyg3XPOW
         ikG/DpTEOdYVvIV3zn8rZ8414nqia1xOEzYCcKHq+ivDf/NG7Hbl01TmCisepiKbW636
         ZFKb0ViP/jHsdUZ7teEFnwXG8RjEr1RzXtJEIB+666PDMdmxKgkCHm+8FkzkEgpRkr04
         0xD1MAjK9TJxpP0E/FYwzOfdtsEpGjldVlfpNYRqBYJDVIURuOcUpJxJFD84ntkuIXD3
         3Ezg==
X-Forwarded-Encrypted: i=1; AL+hErHyyNFSWAMGYL7sId/A2AJQSWomHjc+PfdYJuTSdS/f0x/wR+K+JQMhPdnkjC6wqKFgTOg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Ed0puq/enuYvQqJQhXFQBCs23BS6pDcWJmPpdRZVGA3w193PQ
	/ALIeqsN8Pj+GiVT7VJyCHXEKuvfEwOsbBO+GYmHHiqQrCdRX9Sky+GTKleyue9Gi64coUlbjV/
	TizVjhunCI1aevDqJDA==
X-Received: from ejzr19.prod.google.com ([2002:a17:906:c293:b0:c3f:8199:7182])
 (user=tarunsahu job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:906:17c9:b0:c46:7ec3:fde7 with SMTP id a640c23a62f3a-c513a8920damr2165728166b.31.1796054947137;
 Mon, 30 Nov 2026 08:09:07 -0800 (PST)
Date: Mon, 30 Nov 2026 16:09:06 +0000
In-Reply-To: <2vxzh5h3wjv8.fsf@kernel.org>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261110050202.529473-1-tarunsahu@google.com> <20261110050202.529473-8-tarunsahu@google.com>
 <2vxzh5h3wjv8.fsf@kernel.org>
Message-ID: <9huzpkvmmhct.fsf@tarunix.c.googlers.com>
Subject: Re: [PATCH v4 07/19] kho: vmalloc: Add the feature header
From: tarunsahu@google.com
To: Pratyush Yadav <pratyush@kernel.org>
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>, robin.murphy@arm.com, 
	maz@kernel.org, will@kernel.org, David Matlack <dmatlack@google.com>, 
	Alexander Graf <graf@amazon.com>, seanjc@google.com, jgg@nvidia.com, loganodell@google.com, 
	arnd@arndb.de, dwmw2@infradead.org, baolu.lu@linux.intel.com, 
	Bjorn Helgaas <bhelgaas@google.com>, oupton@kernel.org, alex@shazbot.org, 
	gle.com@google.com, pbonzini@redhat.com, 
	Andrew Morton <akpm@linux-foundation.org>, kevin.tian@intel.com, joro@8bytes.org, 
	kvmarm@lists.linux.dev, linux-pci@vger.kernel.org, 
	Pratyush Yadav <pratyush@kernel.org>, kexec@lists.infradead.org, kvm@vger.kernel.org, 
	iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	skhawaja@google.com, sagis@google.com, linux-arch@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Pratyush Yadav <pratyush@kernel.org> writes:

> On Tue, Nov 10 2026, Tarun Sahu wrote:
>
>> Register struct kho_vmalloc with the KHO serialization feature header
>> mechanism to allow future additive fields or feature extensions without
>> breaking live update ABI compatibility.
>>
>> Add DECLARE_KHO_SER(kho_vmalloc, 16, 0, 0) to register the 16-byte
>> structure with 0 required and 0 optional features. Update function
>> prototypes in include/linux/kexec_handover.h to take
>> DECLARE_KHO_SER_HDR(kho_vmalloc, *fhdr) parameters, documenting which
>> registered structure the feature header belongs to while enforcing
>> compile-time type verification.
>>
>> In kho_preserve_vmalloc(), initialize the feature header with
>> kho_ser_init() and access the payload fields via kho_ser_payload().
>> In kho_restore_vmalloc(), validate incoming required features with
>> kho_ser_validate() and access payload fields via kho_ser_payload().
>> In kho_unpreserve_vmalloc(), access payload fields via kho_ser_payload().
>> The chunk page format and traversal remain unchanged.
>>
>> Update memfd_luo and test_kho to pass typed feature header pointers
>> and use kho_ser_size() for allocation sizing.
>>
>> Signed-off-by: Tarun Sahu <tarunsahu@google.com>
> [...]
>> diff --git a/include/linux/kho/abi/memfd.h b/include/linux/kho/abi/memfd.h
>> index 7b49dd6d7e2a..b0597c438973 100644
>> --- a/include/linux/kho/abi/memfd.h
>> +++ b/include/linux/kho/abi/memfd.h
>> @@ -80,9 +80,9 @@ static_assert(!IS_ENABLED(CONFIG_64BIT) ||
>>   * @seals:     The seals present on the memfd. The seals are uABI so it is safe
>>   *             to directly use them in the ABI.
>>   * @flags:     Flags for the file. Unused flag bits must be set to 0.
>> - * @nr_folios: Number of folios in the folios array.
>> - * @folios:    Pointer to KHO vmalloc descriptor for the array of
>> - *             struct memfd_luo_folio_ser.
>> + * @nr_folios:   Number of folios in the folios array.
>> + * @folios_fhdr: Pointer to KHO vmalloc descriptor for the array of
>> + *               struct memfd_luo_folio_ser.
>>   */
>>  struct memfd_luo_ser {
>>  	u64 pos;
>> @@ -90,7 +90,7 @@ struct memfd_luo_ser {
>>  	u32 seals;
>>  	u32 flags;
>>  	u64 nr_folios;
>> -	DECLARE_KHOSER_PTR(folios, struct kho_vmalloc *);
>> +	DECLARE_KHOSER_PTR(folios_fhdr, DECLARE_KHO_SER_HDR(kho_vmalloc, *));
>
> This doesn't _only_ point to the feature header. It points to the
> vmalloc buffer of of folios, conceptually. So it should be called
> "folios". Reading folios_fhdr everywhere is super confusing and hard to
> read. Users of KHO vmalloc should be pointing to the KHO malloc
> serialization structure, not to its headers or so on.
>
> The feature header is an implementation detail of kho_vmalloc (same for
> others). It should not be visible to its callers.


Sounds good to me.
>
>>  };
>>  
>>  static_assert(sizeof(struct memfd_luo_ser) == 40);
>> diff --git a/kernel/liveupdate/kexec_handover.c b/kernel/liveupdate/kexec_handover.c
>> index 641a3b4c88fb..6e428df717cc 100644
>> --- a/kernel/liveupdate/kexec_handover.c
>> +++ b/kernel/liveupdate/kexec_handover.c
>> @@ -1378,20 +1378,20 @@ static void kho_vmalloc_unpreserve_chunk(struct kho_vmalloc_chunk *chunk,
>>  /**
>>   * kho_preserve_vmalloc - preserve memory allocated with vmalloc() across kexec
>>   * @ptr: pointer to the area in vmalloc address space
>> - * @preservation: placeholder for preservation metadata
>> + * @fhdr:         placeholder for preservation metadata
>>   *
>>   * Instructs KHO to preserve the area in vmalloc address space at @ptr. The
>>   * physical pages mapped at @ptr will be preserved and on successful return
>> - * @preservation will hold the physical address of a structure that describes
>> - * the preservation.
>> + * @fhdr will hold the preservation metadata.
>>   *
>>   * NOTE: The memory allocated with vmalloc_node() variants cannot be reliably
>>   * restored on the same node
>>   *
>>   * Return: 0 on success, error code on failure
>>   */
>> -int kho_preserve_vmalloc(void *ptr, struct kho_vmalloc *preservation)
>> +int kho_preserve_vmalloc(void *ptr, DECLARE_KHO_SER_HDR(kho_vmalloc, *fhdr))
>>  {
>> +	struct kho_vmalloc *vmalloc_ser;
>>  	struct kho_vmalloc_chunk *chunk;
>>  	struct vm_struct *vm = find_vm_area(ptr);
>>  	unsigned int order, flags, nr_contig_pages;
>> @@ -1404,13 +1404,18 @@ int kho_preserve_vmalloc(void *ptr, struct kho_vmalloc *preservation)
>>  	if (vm->flags & ~KHO_VMALLOC_SUPPORTED_FLAGS)
>>  		return -EOPNOTSUPP;
>>  
>> +	kho_ser_init(fhdr, kho_vmalloc);
>> +
>> +	vmalloc_ser = kho_ser_payload(fhdr, kho_vmalloc);
>> +
>>  	flags = vmalloc_flags_to_kho(vm->flags);
>>  	order = get_vm_area_page_order(vm);
>> +	vmalloc_ser->order = order;
>
> Nit: Why is this moving around? Seems like a stray change.
>
> Also, renaming preservation to vmalloc_ser adds a lot of noise to your
> diff. Perhaps keep it as-is for now?

I tried to make it clear that each structure is serialized individually.
like every *_ser comes with a hdr.

>>  
>>  	chunk = new_vmalloc_chunk(NULL);
>>  	if (!chunk)
>>  		return -ENOMEM;
>> -	KHOSER_STORE_PTR(preservation->first, chunk);
>> +	KHOSER_STORE_PTR(vmalloc_ser->first, chunk);
>>  
>>  	nr_contig_pages = (1 << order);
>>  	for (int i = 0; i < vm->nr_pages; i += nr_contig_pages) {
> [...]
>
> -- 
> Regards,
> Pratyush Yadav
