Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827244;
	b=xv2j6nyUXS2ksapO3bWQpHakXSdQRt1xdhXsVFxqMVWfHQd3x24i9SgjbbebdOQW2FIl
	 6QEEKeh1MiJT628Gi/gx9RBs7eiAGmY+CKXXF3SyO/Uk+SA3NA31Df5i9LRBhPNzFARK8
	 t3SkQ+ZB3NoPbyJ/nwM1hkSoS6NWNPP8Nj5qjQ69X+sf25W8onzzinU295E9fviviiP8S
	 Qwyy9T9yEZ9tA5nxZbUV9zc11IokzTMNmZJsk7FPkq+Pj39CZoauMJ/6aEoLuKlUyzLJT
	 zUI1Jvnex90ohTGe6f6pQfweeh2G2ozQAKaRsZ/AxHSa/I1IC8zwBGQziXAKroGq+OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827244;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=1lJh0du39dVNZjihMNJQndXmfPFSPhY7HE976/7Ie6E=;
	b=G7b1jdpnwzK/MfK2/wYgtod4w+hhkkrQW99k32V6mAScZFuccrHbuLZDMPamDt3c4HBN
	 BMLOi3uahYVOqFRTuy+UhPL8ZNg3IWm2ZOOaMR+PtUoAK9NKlyhCH/Eq6U39LH2sbNZoF
	 26AC+RFMW5I+f5Tp+bmwLk+rkWksRw7sd76rdGpFQyFx4MxZxZxrHmitkUBAdIfzpOutO
	 Xr6RgMCj0z4BhO+/iZH3q2h4nVYq057AKk7OzWn8ucloeiJ4K/tOyyWi3Z2SNymDfwFCN
	 9+RUAczbtEBMun/wy7Phzv5SUsLpv3rIZHMWRVEumxrMC66onip36cUkmPhL0XoE+lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Hyul1jaB;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FFCC606A684
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 14:40:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FFCC606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Hyul1jaB
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a358881793so693788f8f.0
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 06:40:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796827242; x=1797432042; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:from:references:cc:to:subject:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1lJh0du39dVNZjihMNJQndXmfPFSPhY7HE976/7Ie6E=;
        b=Hyul1jaB05EoAr+kgkOFhTy6GXC8VAdNIzITPw9KR2ZID/WL2KhkNQQ9HOTqFEX7g7
         ENH/8u9Tf2pNDFkqTY3iJkYtrnFn45F5DPhJjx/XegKE3uot1k4dr37VWKLCbzpdfpVV
         YTqjdcrsZRtKCnU2oYZu2gjzT2vKrTiBFxD4IaeCdTMImn/uOvrIq6IfoneOAfhQGc9/
         he6HOqYZ4WsF4y9xMlV2yTEHbDLpQpu3duUd6/jUSXVwg/rCf+Gj/uIZtSv/m4y+F7b0
         6O1EXOz+LhzuBZDn0qnXaFyyaJM1NLMeGC/z7b9TQoXSnCwjiYyK7LRrX7oKWE4sIN+u
         sMQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827242; x=1797432042;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:from:references:cc:to:subject:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1lJh0du39dVNZjihMNJQndXmfPFSPhY7HE976/7Ie6E=;
        b=OYzI2vyb1RptK4dft8oTTnGXiBwQgZGo1GTmyaw7buq3mjTUSccDwAmMQcon5Q8mT2
         BgUzFkc7OgO3cmtSAsdb/KFACUSONbGm0BZzLclXPx7K7ErSAOCaRcD2Gk3T+5v1URG7
         G7zksKy0ac82f9YgXBWp+on1KTzKJQp/Z4RnGXo6G63yzXbZt+4yaoY5ITF0uggN5cTj
         VgFJlvL9ukHYGTE09vUWhCSctHwtr4BmXPrzBlnYrOykkKRcJ88d/d2WcXWUWZiB8oOt
         cOPNokazBsqpwM1BU9FTX3ztjItmIh36zcUQOzNNZ5zj/YLLgrh3rtfaxdSNkwoPOUf+
         qrPg==
X-Forwarded-Encrypted: i=1; AL+hErEWzRN70VC6aDdwWD+8VpVcZTXEFMYklHbArLPjn8J/YUGHnvoIQk2gCZdsYO/jb+xul8E=@vger.kernel.org
X-Gm-Message-State: AB4q+uFY3Ok+fBx6Rz7RjcAvs1uGvKBYYxi9p8iTeW1P6zOm6J2LV1N6
	l6mZRvGbNybZsqdwVODsvU7OJ6zmLpuh97yuPfdxegJGjCGtDAX6DZOFQuAZZFOmb8s=
X-Gm-Gg: AZFdTZfZIj7WGaYPpBcypd5xDXS/G6BUU1DAiues5zFnhJM+nIdi1oVhbg/8PH5mnq3
	155sBUyqf3cbpWkNbhpxrMYF6uBTiTNDin43MFcfRAgf3S7gXZHKdtxWlT888uCYc57c6Fztxf1
	qfcdQ0JkoNSOCIf3yl6lrqfjm5eWgdKsI43Whc95ElMFDK5xw3odOg05tZ6WO86oWcKEMutlyvb
	nx5S0nq3D4y2yYt944NFNZsclelZtex53Auc1oACAJT/2pRR+JJmuAuyitOjwmlult2+GqYsWx6
	PDBiTuOLSVqlatMkq4LCHAPTbRj/kN7mKQDfFp9sQ0L9F8n8FmJiknlpDHM/iVg9YajRukPwdxr
	FwgL2pFzU/L35Nc4zqvXvKHmF0tz351tRTEpbvfhlroMvTM5zszeIQbE7JB/ijHsrhEHYqQlYHj
	/NE0dJIwLhMlMCWZ6Ny51Qq2Pf//ABvwgTswW2XLXtSjZFYT8NG6RtvA+6hmGf61GHXYoit3dqu
	Z1nZ/oBcQWW+XhGUj1RGzqNzrnChQ3aFt1OlkFzEExjOEZZzUlsmbiks76OW5EzyCwwa76QUpVm
	iJWtEtu6cRMkv2RaJOBtpIidTQVgtdMvkcMgG25vGOvHu44K/n7H
X-Received: by 2002:a05:6000:290a:b0:4aa:8da8:4bbc with SMTP id ffacd0b85a97d-4e04c9b4a28mr5967183f8f.36.1796827241779;
        Wed, 09 Dec 2026 06:40:41 -0800 (PST)
Received: from [192.168.0.20] (nborisov.ddns.nbis.net. [85.187.216.251])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a0584cfsm7203446f8f.54.2026.12.09.06.40.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:40:41 -0800 (PST)
Message-ID: <02b242bb-088a-42b1-8760-87483a36ecff@suse.com>
Date: Wed, 9 Dec 2026 16:40:39 +0200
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


According to the spec if there are no more linked entries then the last 
entry must contain NULL_PA(-1) this is currently misssing from this 
code. So even if you make the LLM fix it or use the version I provided 
the NULL_PA handling must be added, because otherwise the TDX module 
might go off the rails.

<snip>
