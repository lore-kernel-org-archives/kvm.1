Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826933;
	b=2edIbXIBmTah2vmeAhj/zmu4tol0cMsg9bYEGrgKC/Gfv5Bm9vGsqDp20snrtDsNO83E
	 KCSA5bcMZb1fqTWOTuvgCB3gJ1RgF0bf7u7JMAMsoa6Yccn8dK1OlEaLIcAy+SyRC3ncn
	 0SGpddVhDV+5hliyM4y9OUSj+oQe8NKikM3GaGLL9/sf7i9Luzcr1OtVtk1rI7f3n0HM6
	 weZPL2tU8x+7Gjy4vyudCgaoRapX2//Nv3QuSc2TBOV+t3rzAckGeJqEdgLkNNrulJiqc
	 uGh9qNBgzeeitjfrpyGNyNkX55G/0rHUZpNdt02JzeOB31fCRl586rSNzyZ380tPxIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826933;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=UFmObGychn1l0AFZjhOmgPQ/Aw46m8MUotzL2m7fSjI=;
	b=t+vKuXmq6Uvw+e04oHnkusrlLY6IcTmKrpynV8xW8xAey5soNLOLG5vODI8hlmRfxNWs
	 rt2zB/LfGUjjRJvKylCMvTHYzfL6ulj64JWBhQKf2mejwytz0jIClM8KHo9kGt8FfjKEA
	 A4Be6KFJ/vCttYNnPGmiTz96DtWFpn+vdz4oe8BwIHpSPEXFu15h3hKPQxgqsjXjGeItm
	 Ao1gkXtkSvQqsXphFbKM6EiwPrglGW3JoKhiuc67OKBQWsF2kwwsFIloHB/dkv1Y1Byaz
	 0T8oppeK+6Fex2Q85ibW1NYXm8csjRcknfmsYBZCJP7eHyCEtJKsSfaMFfvtJLO4MPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Edouyhp1;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BD55606A32D
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 14:35:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BD55606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Edouyhp1
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-491971ac844so861635f8f.2
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 06:35:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796826931; x=1797431731; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:from:references:cc:to:subject:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=UFmObGychn1l0AFZjhOmgPQ/Aw46m8MUotzL2m7fSjI=;
        b=Edouyhp1egBhUufWQyXlar4gaNDa0gci3PyMh36E1NAgYA/r7GCsziF+0cvO+Ebq46
         hXGCEW3iOQAOljpoplyV3gqAnmunYjukaVfsCI0Lhx79s4hNjK4Vk9ZVPmewIS/BZRyp
         e6SonSwZ4hXHC+FeJU7xEmU9IwUPyJD0p43OGbfnnpg4UJWjgLKrzZ/YClt2kyEOjFjy
         yvgfHRRKa73LViwpJ1AL6zgEFMmwVGfhbaMbmtw2c2DvknJjuGZB73Upu5UxoPCA5qGA
         tymMHmq4VUR/Ra9zjOEV2DoX+XhSaXbNlvFLgrNiAEfyXzfuwoS8/wHiQHU0eKIrQg24
         0qPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826931; x=1797431731;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:from:references:cc:to:subject:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UFmObGychn1l0AFZjhOmgPQ/Aw46m8MUotzL2m7fSjI=;
        b=H3A45SzjJzGSr4jx1O5FoaU+OrFQDX3rd+aDrF7sZRn1ZJIZUygI5VTu/wgggDQFwu
         ezKwdyOFQM/PyCkXqqpobVgU8f7mKjHpIqU9+3MCcXOuLhuFIdn5TOHxoKvUa3Z28E5t
         WZOfBXu0ruchtp3CkpAGR20s8lN466zwrKWkBRq+x5Jt6CQCYHIAjEfM6ImjrkcNO/II
         i1X97HyOqimReBEa4E82v1Vztky0wPPptDaFt9cYIEw14sm9ImcmoArmKtbaElej7HM4
         CHaQ+nfKFer6Kqim6soG1uOf14bxryx0/yh+LK3C+pGojAQUVwaLNsoQqHPrAKrnYT10
         UYPw==
X-Forwarded-Encrypted: i=1; AL+hErHgAiMH5JPclHpeDu0E6S7H8Ck2kxeZKe/nYTAhtB5QBya9uv9nNzuDYbP7UO1kd8rv5GQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkO3tx/lQ6Uvp7TCKR+ldIm6r1gJJHWh7bq9nAJ1WgV/IwGyR7
	Ufm4RrmYHZcaC8OqBUgViwmy3MapMmn5EUJH3Hp1xAqkQx0nXxwgdajBH7+mSkGJeyg=
X-Gm-Gg: AZFdTZcDI9wMdyh/C+mR/jIvIC5D28Ixo7SVUB/Lv9AmPZR9MQo4zJM6Nwd1ml/qxHl
	4TRAd6Ow3XtZf5omZrRTd2LWdwn1ccSjNygNuKI2+LfdQMHl2nSS5O7CBtT9d0ROFcKehe84Ewn
	OeRHfUuGCPNTdtuPwybDueYsqPx3oMKFEX15RIoCz+yXxY+E/BFXo6A6F2Dbhun5noeCJ6+q5if
	QsTFkZsQMKZB7ovfh/gkT1ChI+ZJmEi6+xDILdv7StRKiwshqwsSbtLN4NmWJDWot8ZQBcixsYL
	SfHFfcRINR+2kKJJu4gpmHgByL0P90yv3mAWuL/URaCbJ8+CgJOtn3/m0VEfHOLutIv0DhQ6fLN
	M6qcpbtPcK0d+0a+lRFnIjCi7abdpSEguddLu4rY2Xc36pknB3T6nymXhtt/tVs6KDh0DZpJIxX
	w+ltJ6gXOSKcqkuJl5qdUjP7uM4sa8+XvVyPzjTgmw5qOSWg2BqKn3qppXigt58l6HK7vNQ0TL4
	cO8Fbd7823FjOxN6+4ogxjqNCsHg2GSYv68hGBNvIrD6Md8BDSAE8s+L8Z1qjQ7Wiaufj5Grppq
	uYvbY5ptKiQWUkfoW0LXzB/AGSr+brV24tuG9J6eUmEmxI5GOpDn
X-Received: by 2002:a5d:584d:0:b0:4b6:28a0:2b2c with SMTP id ffacd0b85a97d-4e047fecdb6mr5405768f8f.21.1796826930883;
        Wed, 09 Dec 2026 06:35:30 -0800 (PST)
Received: from [192.168.0.20] (nborisov.ddns.nbis.net. [85.187.216.251])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e028671555sm6329526f8f.25.2026.12.09.06.35.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:35:30 -0800 (PST)
Message-ID: <4278bd1e-53b5-4acb-8c49-b6788f7696ea@suse.com>
Date: Wed, 9 Dec 2026 16:35:28 +0200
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
To: Peter Fang <peter.fang@intel.com>,
 Dave Hansen <dave.hansen@linux.intel.com>, Kiryl Shutsemau <kas@kernel.org>,
 Rick Edgecombe <rick.p.edgecombe@intel.com>,
 Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, x86@kernel.org,
 "H. Peter Anvin" <hpa@zytor.com>, linux-kernel@vger.kernel.org,
 linux-coco@lists.linux.dev, kvm@vger.kernel.org,
 Xu Yilun <yilun.xu@linux.intel.com>, Jason Gunthorpe <jgg@nvidia.com>,
 Tony Lindgren <tony.lindgren@linux.intel.com>, Chao Gao
 <chao.gao@intel.com>, Xiaoyao Li <xiaoyao.li@intel.com>,
 Binbin Wu <binbin.wu@linux.intel.com>, Sohil Mehta <sohil.mehta@intel.com>,
 Adrian Hunter <adrian.hunter@intel.com>,
 Kishen Maloor <kishen.maloor@intel.com>,
 Elena Reshetova <elena.reshetova@intel.com>
References: <20261204182022.324230-1-peter.fang@intel.com>
 <20261204182022.324230-2-peter.fang@intel.com>
From: Nikolay Borisov <nik.borisov@suse.com>
Content-Language: en-US
Autocrypt: addr=nik.borisov@suse.com; keydata=
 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
In-Reply-To: <20261204182022.324230-2-peter.fang@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 4.12.26 г. 20:18 ч., Peter Fang wrote:
> During TDX attestation, the TDX guest asks the host for a signed,
> verifiable report (a "Quote"). With the quoting extension, the TDX
> module generates the Quote and returns it in host pages.
> 
> Provide an interface for it. The SEAMCALL (TDH.QUOTE.GET) takes the host
> pages in a custom linked list format. Each node is a page-sized array
> holding the physical addresses of these pages. The last entry in a node
> is the 'next' pointer. See [1] for details.
> 
> Each Quote request needs its own session in the TDX module. Only a
> limited number of sessions are available. Let KVM manage the sessions by
> assigning a session ID and a Quote buffer to each request. This avoids
> resource sharing between these requests.
> 
> [1] Intel TDX Module ABI specification, Section "Physical Memory
>      Management Types"
> 
> Signed-off-by: Peter Fang <peter.fang@intel.com>
> ---
> v3:
>   - Redesign the interface. Drop the global Quote buffer and its mutex,
>     and let KVM pass in the Quote buffer pages. [Sean, Dave, Rick, Tony]
>   - Use kmalloc() for the linked list nodes, plus cleanups. [Nikolay]
>   - Take a session ID so KVM can generate Quotes concurrently.
>   - Drop DEFAULT_QUOTE_ID and use [63:32] = 0 for the default quote type.
> ---
>   arch/x86/include/asm/tdx.h  |  4 ++
>   arch/x86/virt/vmx/tdx/tdx.c | 96 +++++++++++++++++++++++++++++++++++++
>   arch/x86/virt/vmx/tdx/tdx.h |  1 +
>   3 files changed, 101 insertions(+)
> 
> diff --git a/arch/x86/include/asm/tdx.h b/arch/x86/include/asm/tdx.h
> index 89e7628796b00..22946d910a6f2 100644
> --- a/arch/x86/include/asm/tdx.h
> +++ b/arch/x86/include/asm/tdx.h
> @@ -202,6 +202,10 @@ u64 tdh_mem_page_remove(struct tdx_td *td, u64 gpa, enum pg_level level, u64 *ex
>   u64 tdh_phymem_cache_wb(bool resume);
>   u64 tdh_phymem_page_wbinvd_tdr(struct tdx_td *td);
>   u64 tdh_phymem_page_wbinvd_hkid(u64 hkid, kvm_pfn_t pfn);
> +int tdx_quote_generate(struct tdx_td *td, u16 session_id,
> +		       struct page *report_page, u64 report_size,
> +		       struct page **quote_pages, u64 quote_buf_size,
> +		       u64 *quote_size, u64 *seamcall_err);
>   #else
>   static inline void tdx_init(void) { }
>   static inline u32 tdx_get_nr_guest_keyids(void) { return 0; }
> diff --git a/arch/x86/virt/vmx/tdx/tdx.c b/arch/x86/virt/vmx/tdx/tdx.c
> index dbe17a136dced..39f280190b73d 100644
> --- a/arch/x86/virt/vmx/tdx/tdx.c
> +++ b/arch/x86/virt/vmx/tdx/tdx.c
> @@ -2529,6 +2529,102 @@ void tdx_free_control_page(struct page *page)
>   }
>   EXPORT_SYMBOL_FOR_KVM(tdx_free_control_page);
>   
> +static u64 tdx_quote_get(struct tdx_td *td, u16 session_id,
> +			 struct page *report_page, u64 report_size,
> +			 u64 *quote_hpa_list, u64 quote_buf_size,
> +			 u64 *quote_size)
> +{
> +	struct tdx_module_args args = {
> +		.rcx = tdx_tdr_pa(td),
> +		/* RDX[63:32] == 0 means the TDX module picks the quote type. */
> +		.rdx = session_id,
> +		.r8 = page_to_phys(report_page),
> +		.r9 = report_size,
> +		.r10 = __pa(quote_hpa_list),
> +		.r11 = quote_buf_size,
> +	};
> +	u64 r;
> +
> +	do {
> +		r = seamcall_ret(TDH_QUOTE_GET, &args);
> +	} while (r == TDX_INTERRUPTED_RESUMABLE);
> +
> +	*quote_size = args.rcx;
> +
> +	return r;
> +}
> +
> +#define HPAS_PER_NODE			(PAGE_SIZE / sizeof(u64))
> +
> +/*
> + * Convert a local report to a remotely verifiable quote. The caller
> + * allocates a free session ID.
> + *
> + * Returns 0 on success, -ENOMEM on allocation failure, or -EIO if the
> + * SEAMCALL fails, with the TDX module's error code in seamcall_err.
> + */
> +int tdx_quote_generate(struct tdx_td *td, u16 session_id,
> +		       struct page *report_page, u64 report_size,
> +		       struct page **quote_pages, u64 quote_buf_size,
> +		       u64 *quote_size, u64 *seamcall_err)
> +{
> +	int num_quote_pages, num_nodes, ret = 0;
> +	u64 *node_head, *node_entry;
> +	u64 r;
> +
> +	/*
> +	 * Pass the quote buffer to the TDX module as an HPA linked list. Each
> +	 * node holds 4KB page HPAs and the last entry points to the next node.
> +	 */
> +	node_head = kmalloc(PAGE_SIZE, GFP_KERNEL);
> +	if (!node_head)
> +		return -ENOMEM;
> +
> +	node_entry = node_head;
> +	num_quote_pages = PFN_UP(quote_buf_size);
> +	num_nodes = 1;
> +
> +	/* Populate the linked list. Allocate new nodes as needed. */
> +	for (int i = 0, pages = 0; pages < num_quote_pages;
> +	     i = (i + 1) % HPAS_PER_NODE) {
> +		if (i == HPAS_PER_NODE - 1) {
> +			u64 *new_node = kmalloc(PAGE_SIZE, GFP_KERNEL);
> +
> +			if (!new_node) {
> +				ret = -ENOMEM;
> +				goto out_free_nodes;
> +			}
> +
> +			/* Write the 'next' pointer. */
> +			node_entry[i] = __pa(new_node);
> +			node_entry = new_node;
> +			num_nodes++;
> +			continue;
> +		}
> +
> +		node_entry[i] = page_to_phys(quote_pages[pages]);
> +		pages++;
> +	}

How about this:

     14         for (int i = 0, slot = 0; i < num_quote_pages; i++, slot++) {
     13                 if (slot == HPAS_PER_NODE - 1) {
     12                         // current node is finished, init a new one
     11                         u64 *new_node = kmalloc(size: PAGE_SIZE, flags: GFP_KERNEL);
     10
      9                         if (!new_node) {
      8                                 ret = -ENOMEM;
      7                                 goto out_free_nodes;
      6                         }
      5
      4                         /* Write the 'next' pointer. */
      3                         node_entry[slot] = __pa(new_node);
      2                         node_entry = new_node;
      1                         num_nodes++;
   2627                         slot = 0;
      1                 }
      2
      3                 node_entry[slot] = page_to_phys(quote_pages[i]);
      4         }


<snip>
