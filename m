Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796885129;
	b=4Ic7hCrdKSQYAZ9zu3gbMCbBoUd9llYIPbj1zmJvhNgZJ9G2ITCDUapfSvgnnczhQDlz
	 jdKRNQ0Pezi9hNGXEBCz9eph6F8vjAZiaAGVTb2ETo72ww/fRWEGAA8Hya034cZc8wrN3
	 BhapRBM1SFbX+3j8fypSVZAwywX2C9V5N+FRZBwH4dwnC6z5l3Tf9PfUsOvo2BRrvJmqR
	 D8No0C2CPPFoGsPcIdAcwWrSTLbeCaN8IF85YlVK6mLvGUIwchbJbfig0qMVsQtCDRDu4
	 NYsvtRDF2BWJLeQLZwF7dkvTbdyK1L93qyXoeGOmyiFOMjVB4GHvl0wTfRdzZbPTysg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796885129;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=xjF9jcw9t43yflR/DYQ5Z/jUyFsjsk7cgw1clrMmx80=;
	b=mvg12ggp3XvpGEt1ucuZJGrPC0c0kY7kDeSuHcc3yOiI3GkETmOV7ofO4Tm1djCGM16G
	 vJ2qh4w/MIx2h2p///s2HoSzMwCC007S5XAeFPXyWgzc1RflxQRJ3CDYt3SHXShw1k1qK
	 EG9PjNYuDfk1eFq7VrozwopH5A7DtRZNzscLMrY1W7hR+/Xip1bCtcMRGGsh2BNjUXWkX
	 dS3T4lQTQrEh9y/TxkLRjcxmrpVUDoY1riYDoCGjusCYP0pOkokQb430m6F0qMbrQAuE4
	 2geMxt6cRnKRkuIU6aikjOUz8xetWTzKBkKLBmeK2+OK/JLHbN9tSrEPaKh7mWgN5FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=d5L8Xxpe;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79D9B606A32E
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 06:45:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79D9B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=d5L8Xxpe
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so12571035e9.0
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 22:45:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796885128; x=1797489928; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:from:references:cc:to:subject:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xjF9jcw9t43yflR/DYQ5Z/jUyFsjsk7cgw1clrMmx80=;
        b=d5L8Xxpevngi80ndFYBNmy0AZLr3bUmfOTRI7/jP0g6rUyEyegCp/275yZ3yLq7h7f
         ACUExn7BBa1+/5lpL0sfQD8x1bqYCMY9QuZ9tjv0g4JazhTVusTTxVtDICnM+egz781e
         lutbaqPhaaR+FAIwGMAs6VSGHPx0UfaMFDFbjrqCbId0oMCVr04aDNJLdYETDI8vOCRD
         gQuSCiS03A57OlIfsTcKuV5Ct2XiqKXmXxbVhAC/OkpUwCdwxiJEf8KV74VTIjnGqqKV
         wbiqneQqQDkAOr1SM4h7z4d2jLfzn3jl5rMGYGtPAxoIXSXAos85Vh0MfIkLCoShfqz4
         J8qA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796885128; x=1797489928;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:from:references:cc:to:subject:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xjF9jcw9t43yflR/DYQ5Z/jUyFsjsk7cgw1clrMmx80=;
        b=v6tJ7h2HthU2zmxp3crsCmKOzPta5jTEm685xod4K9EV2Rttv1qZ0/Uz93MTR74Zrk
         S9aDWkipKGd+ZPs0tNZke5Dv4Fr3y2yOcvjsBoTcUGJ+gfV9mdguCM3Tadk9vcESk2dU
         rXhOG9JYfNdxW9K6P/9jaX/SbYex3Q1sT0/F0rqLk6/jMlvukdBa8CLg/UGtPaVp50xd
         D3xXoPXLIZtmEtxXMZIdXzjQVaI38DiFbFA+Xbt0BQ95bu+tBgfA/j3a05Lnu0MB5/Y8
         l75rYFiIkuEklnj0GlAMpXdxU3KY9Nnrps3vgXzhhGNE585eEoala0tGRMGZVjLiyb4F
         cHwA==
X-Forwarded-Encrypted: i=1; AL+hErFEuuVn2QBJHQKyng+0KTQy85CfGEXUmdYzfDw0QwnTkPbpQFCWrp+7C9Pcv3s0KSRYc2s=@vger.kernel.org
X-Gm-Message-State: APuU4Z8u2ZHxX5PSYyRWQH7CVgmdzSBMjxFXSbG/k009QPQtOhK4lhJL
	IanSKesXUOmZUNhd8uv3SM6vN9ChvphH3Ct8aA3guBy611VAK5mquZagM1/HUmBSx6s=
X-Gm-Gg: AZFdTZdCoIhND8esksYUxTeRTlblLemkQPS2T0aeFveXiQOZv/LS6i9YRxCQIn/D/lX
	zrSNZ+gEeYXfJu6gG3MPIZ2+iQcwp+3pKrKmNXrPDfDA2HptFYpJEtSFSZ6NHplwX6f8G72j537
	kfzzbVz5rFDAUb2FS0HFIAQeLQQoYRbkpBIfRoc4qyKOUSjb+4nKxQ7bxj9xUz+toPXHPX2/63O
	iw8r6AdmtoNZRGRrBP4K19vZjLHt2R3E/gmgGSg3GyQLYlMeBa2fWoSY/MWyB/tiT1owzBRiAwR
	eOLtgdgiw5Kdc62PBtPDcn/wguNO2BVlsh66hfsYOV9cvdM0lGw3h3QjMW1XseyWq5sE+r0NZvx
	l0yDYfG6sixJ0ADJYo9cJwnRpBBr2h6uhxVrqi1S+nZ829BYFg/+VQwkdpDA8cBOlR7ScJ4qdRF
	r1eG7hUkO3UE5qK4TAruOeWCAIHyI2RNpyIEMNpfNtyy6ZeXiB3rUwTJO+QrYS5m7Hs0eLH8dR2
	K5pq+ckSzwTF8n/XG2F33muCorLqqTK23PQSOU5Zu67ldj8nDmImWCmDvVgYp1Ei0SmWf58TM2g
	p5wAeFdJ/262FVh1hlrG20znoaSoO3IX0LbDrRJ+71OfTN8U6kRneA==
X-Received: by 2002:a05:600c:8b63:b0:4bc:e61:2011 with SMTP id 5b1f17b1804b1-4bc0ecc7b34mr97170075e9.2.1796885127839;
        Wed, 09 Dec 2026 22:45:27 -0800 (PST)
Received: from [192.168.0.20] (nborisov.ddns.nbis.net. [85.187.216.251])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a02e30csm44053985e9.13.2026.12.09.22.45.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 22:45:27 -0800 (PST)
Message-ID: <dab133b2-ccc3-4000-addb-9c8891a9cf76@suse.com>
Date: Thu, 10 Dec 2026 08:45:25 +0200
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
Subject: Re: [PATCH v3 1/8] x86/virt/tdx: Add interface to generate a Quote
To: Peter Fang <peter.fang@intel.com>
Cc: Dave Hansen <dave.hansen@linux.intel.com>,
 Kiryl Shutsemau <kas@kernel.org>, Rick Edgecombe
 <rick.p.edgecombe@intel.com>, Sean Christopherson <seanjc@google.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
 x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>,
 linux-kernel@vger.kernel.org, linux-coco@lists.linux.dev,
 kvm@vger.kernel.org, Xu Yilun <yilun.xu@linux.intel.com>,
 Jason Gunthorpe <jgg@nvidia.com>,
 Tony Lindgren <tony.lindgren@linux.intel.com>, Chao Gao
 <chao.gao@intel.com>, Xiaoyao Li <xiaoyao.li@intel.com>,
 Binbin Wu <binbin.wu@linux.intel.com>, Sohil Mehta <sohil.mehta@intel.com>,
 Adrian Hunter <adrian.hunter@intel.com>,
 Kishen Maloor <kishen.maloor@intel.com>,
 Elena Reshetova <elena.reshetova@intel.com>
References: <20261204182022.324230-1-peter.fang@intel.com>
 <20261204182022.324230-2-peter.fang@intel.com>
 <02b242bb-088a-42b1-8760-87483a36ecff@suse.com> <axn76QgLsAWX2p8J@intel.com>
From: Nikolay Borisov <nik.borisov@suse.com>
Content-Language: en-US
Autocrypt: addr=nik.borisov@suse.com; keydata=
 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
In-Reply-To: <axn76QgLsAWX2p8J@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 10.12.26 г. 3:10 ч., Peter Fang wrote:
> On Wed, Dec 09, 2026 at 04:40:39PM +0200, Nikolay Borisov wrote:
>>> +
>>> +	/* Populate the linked list. Allocate new nodes as needed. */
>>> +	for (int i = 0, pages = 0; pages < num_quote_pages;
>>> +	     i = (i + 1) % HPAS_PER_NODE) {
>>> +		if (i == HPAS_PER_NODE - 1) {
>>> +			u64 *new_node = kmalloc(PAGE_SIZE, GFP_KERNEL);
>>> +
>>> +			if (!new_node) {
>>> +				ret = -ENOMEM;
>>> +				goto out_free_nodes;
>>> +			}
>>> +
>>> +			/* Write the 'next' pointer. */
>>> +			node_entry[i] = __pa(new_node);
>>> +			node_entry = new_node;
>>> +			num_nodes++;
>>> +			continue;
>>> +		}
>>
>>
>> According to the spec if there are no more linked entries then the last
>> entry must contain NULL_PA(-1) this is currently misssing from this code. So
>> even if you make the LLM fix it or use the version I provided the NULL_PA
>> handling must be added, because otherwise the TDX module might go off the
>> rails.
> 
> Yeah, my previous versions were more conservative about this so this
> used to write NULL_PA to all the unused entries. The ABI spec [1] also
> says the length can be supplied separately and the TDX module will know
> how to walk the list. So in this version I just let the module do the
> right thing since the length is provided in R11.
> 
> [1] Intel TDX Module ABI specification, Section "Physical Memory
>      Management Types"

So 3.5.3.3 states:

HPA_LINKED_LIST is a linked list of 4KB pages, each containing 512 
8-byte HPA_LIST_ENTRY entries.

The first 511 entries point to 4KB-aligned pages. The last entry, if 
applicable, contains a link to the next HPA_LINKED_LIST
page. This link is a shared HPA. If there is no next HPA_LINKED_LIST 
page, the link contains NULL_PA (-1).

The number of applicable entries in the list may be implied by a 
separate parameter, e.g., specifying the total size of data
contained in the set of 4KB pages pointed by the list. If such parameter 
is not provided, unused entries must be set to NULL_PA (-1).



So the 2nd paragraph states that if there are no more linked entries 
NULL_PA has to be set. And the 3rd paragraph is what you described. I 
can see why having a separate parameter is sufficient but then this 
makes the spec somewhat ambiguous. Unfortunately the spec is written in 
such a way so as to give leeway for interpretation. I guess not having 
the NULL_PA is fine, however I think this aspect must be specifically 
called out in the changelog.

> 
>>
>> <snip>

