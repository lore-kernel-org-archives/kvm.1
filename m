Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796880637;
	b=gIoE6a9I+1OsnckdHHi561l57QHWa9X/wL1wkEcPHzlUgd8HfH9psJv4htdWJjnfAolr
	 oF6cb1BJBsoEs3EY2zl/CJwAyLN6mqpFPLzcCG6hyJ7i/1NjTtRNfhabfjxkQ7osKyYP2
	 u5qe5X3kK2+IcqHZ5WixtL5llrqlTLia7gyB3izDPCdTEVmsz7XC2TCIAvbN7QAGojHgy
	 UqN8e9PEfS87TngMA50CJQOo4c82mOzDjpuSAZAj388D46MGlU50so+dXL/T/dFfeO2m6
	 D7qN+bmHAukUBFx4J7qc3oZPka6SglQ+vqK3Ei9gZPKq5WRBupq4qS2GCrJezfYVkIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880637;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=yQwxJhnAWVITFAWQjBpm9frHBJi1uOIMy4Xx01a8quM=;
	b=hR7fPzUdsgGI9iHiti9zXOdX+XjRSI9+MvWAOYVOYUa/H3hPLhnrUtXVPmtPVXeypkOe
	 S4kkMnZIY4Pp4NH1lfiG2eb/O7JT9TdJmqJ5qCCie8lQXGqHqY9fmo9BSxdiMGx542tS2
	 4lw3cYHNhecXk1mQvkeuG+ZCPhDAsxdh7TLkNd7M1xaxydKOVXnOAbBOQWwwyPDnMzqiq
	 peY0XZsUnYdlvOz9v/JCgTjpbV9QsJj64ggiml27SvS90BMlkVnEnPhlI77AZg4mLaiWT
	 eaxJbsoOoMI9lJKoF/H3S23XjuhUf4PnDsYbOi6a47o90m+5ipPhF9tSgo+VaE+DBOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FL5xIdzl;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4F53606A31D;
	Thu, 10 Dec 2026 05:30:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4F53606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FL5xIdzl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796880636; x=1828416636;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=yQwxJhnAWVITFAWQjBpm9frHBJi1uOIMy4Xx01a8quM=;
  b=FL5xIdzl0C5MPcIt7e/kW4yiXSZaUllU2wW4h0aW4J1TKmd/fEpLMFU4
   p+MzIIhxrDqBfZj7DUFOfkTiTGiRU9Kjtzi5DAQffEy9PW6x1M1eRki+P
   OnDe92GpPOr7QOyjxZArsuYTeRuxjljyy2518bfFNttRZAYW8OPpxCZct
   oESkajLzHAOU3hCG/RZfQG6knDj31ruVD0je5tAKBuk7m2op/FeIejvyu
   iz41WGl4qoq8O19b+G8YSuWnMNBKBObAm4Binv6YnbhyKdF2cQbkQ2Ijq
   1uUerwlxL5mQDBj9Akxw6uQbwuJaM+Kxga1Yq98SlhWuJF9CL69ZGKA5K
   g==;
X-CSE-ConnectionGUID: TrpXpW6XQjWtlCH0zbvAvQ==
X-CSE-MsgGUID: tif8brqYRC2WwCp9sZBOxg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5886270"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5886270"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 21:30:20 -0800
X-CSE-ConnectionGUID: gODkhLJFQdORYpl0Dx3vkw==
X-CSE-MsgGUID: NUtF2dYQTau+yK38Eo6ZHg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="6984047"
Received: from soc-5cg2134p5m.clients.intel.com (HELO [10.238.3.131]) ([10.238.3.131])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 21:30:15 -0800
Message-ID: <8ba6d7c1-6ff7-4f00-b320-988afe8f35a1@linux.intel.com>
Date: Thu, 10 Dec 2026 13:30:12 +0800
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
Subject: Re: [PATCH v6 3/6] x86/virt/tdx: Add extra memory to TDX module for
 the extensions
To: Xu Yilun <yilun.xu@linux.intel.com>
Cc: x86@kernel.org, linux-coco@lists.linux.dev, linux-kernel@vger.kernel.org,
 Kiryl Shutsemau <kas@kernel.org>, Rick Edgecombe
 <rick.p.edgecombe@intel.com>, Dave Hansen <dave.hansen@linux.intel.com>,
 dave.hansen@intel.com, kvm@vger.kernel.org, yilun.xu@intel.com,
 xiaoyao.li@intel.com, sohil.mehta@intel.com, adrian.hunter@intel.com,
 kishen.maloor@intel.com, tony.lindgren@linux.intel.com,
 peter.fang@intel.com, baolu.lu@linux.intel.com, zhenzhong.duan@intel.com,
 chao.gao@intel.com, artem.bityutskiy@linux.intel.com, nik.borisov@suse.com
References: <20261202-tdx-module-ext-v6-0-f6d8510fe498@linux.intel.com>
 <20261202-tdx-module-ext-v6-3-f6d8510fe498@linux.intel.com>
Content-Language: en-US
From: Binbin Wu <binbin.wu@linux.intel.com>
In-Reply-To: <20261202-tdx-module-ext-v6-3-f6d8510fe498@linux.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/2/2026 12:43 PM, Xu Yilun wrote:
> The TDX module needs memory to build the extensions. The TDX
> architecture implements the extensions in such a way that they use the
> memory outside of SEAM range, so the kernel should add the memory
> upfront at initialization time.
> 
> Introduce a new memory adding process backed by a new SEAMCALL leaf
> TDH.EXT.MEM.ADD. The kernel queries TDX module how much memory needed,
> allocates it, adds it to the module, and never gets it back. Note that
> the initial implementation can't work with DPAMT. A subsequent patch
> ensures these 2 features can't be enabled simultaneously. This doesn't
> break bisectability because the extensions remain inactive until some
> subsequent kernel change enables an feature that uses them.

                                    ^
                                    a

> 
> The TDX module accepts the memory in the form of an HPA array. This
> array is passed via a single 64-bit SEAMCALL leaf parameter, which
> encodes two values: the PFN of the container page holding the array, and
> the number of entries in the array. Create a helper to encode this
> format and name it after the TDX module term: HPA_LIST_INFO.
> 
> TDX module extensions consume tens of megabytes memory that will never
> be returned to the host. Use contiguous page allocation to isolate these
> large blocks entirely. This is a simple way to avoid permanent memory
> fragmentation: requiring the full size to be contiguous is more
> expensive than needed but should be good during the boot time. Print the
> allocation amount on TDX module extensions initialization for
> visibility.
> 
> The TDX module provides a metadata field "required_pages" to indicate
> the required memory size. This metadata is meaningful only after the
> add-on feature configuration. Don't read and cache the metadata in
> tdx_sysinfo. Instead read it right before allocating memory for the
> extensions, when it is guaranteed to be valid.
> 
> Signed-off-by: Xu Yilun <yilun.xu@linux.intel.com>
> Reviewed-by: Tony Lindgren <tony.lindgren@linux.intel.com>
> Reviewed-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
> Reviewed-by: Rick Edgecombe <rick.p.edgecombe@intel.com>

Reviewed-by: Binbin Wu <binbin.wu@linux.intel.com>

One nit below.

[...]

>   
> +#define TDX_HPA_LIST_MAX_NR_PAGES	(PAGE_SIZE / sizeof(u64))
> +
> +/*
> + * TDX module in-memory ABI to specify the memory being added to the TDX
> + * module. An array of HPAs, each element points to a 4K page.
> + */
> +struct tdx_hpa_list {
> +	u64 phys[TDX_HPA_LIST_MAX_NR_PAGES];
> +};
> +
> +static_assert(sizeof(struct tdx_hpa_list) == PAGE_SIZE);
> +
> +#define HPA_LIST_INFO_FIRST_ENTRY	GENMASK_U64(11, 3)
> +#define HPA_LIST_INFO_PFN		GENMASK_U64(51, 12)
> +#define HPA_LIST_INFO_LAST_ENTRY	GENMASK_U64(63, 55)
> +
> +static __init u64 to_hpa_list_info(struct tdx_hpa_list *hpa_list,
> +				   unsigned int nr_pages)
> +{
> +	return FIELD_PREP(HPA_LIST_INFO_FIRST_ENTRY, 0) |
> +	       FIELD_PREP(HPA_LIST_INFO_PFN, PFN_DOWN(__pa(hpa_list))) |

Nit:
To me, PFN_DOWN() read as "round down" to a PFN.
Since hpa_list is guaranteed to be page-aligned by the static assert on 
the size and kzalloc_obj(), is it slightly better to use PHYS_PFN() 
instead of PFN_DOWN()?

> +	       FIELD_PREP(HPA_LIST_INFO_LAST_ENTRY, nr_pages - 1);
> +}
> +

[...]

> +
> +	/*
> +	 * Allocate the container page for the HPA_LIST. tdx_hpa_list is
> +	 * guaranteed to be page-sized by static_assert(), so kzalloc()
> +	 * guarantees the page alignment.
> +	 */
> +	hpa_list = kzalloc_obj(*hpa_list);
> +	if (!hpa_list)
> +		return -ENOMEM;
> +
