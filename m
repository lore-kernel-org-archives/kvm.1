Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901787;
	b=ZkVcH3wBvdkjB0jXOoUWHIguDn6CKfZNMsSeGb0onB5mQ6F9wMdPohvSo4S182JkWkXh
	 UgrIEC7cs5q3EmAQ9Sji/4rMj5DvQl6EI1ViwJ2m/rDVcUMWm7ASJErDQmSNF/tvydUIH
	 2fzMT3cwsRJNLfrdeQmk8k4Sg9oGnYKjXrhW/7GeFZZg5pea5WTh5ow4XLRulya939BY4
	 7x62sp+C2PLNgHf8mq5QpQsTt1/eHodFOpRMHBiPjuRQD1gYEnFnfkxrwL9DZtDnuxoj5
	 gx+gojKy74Q30MuZYgS1pYuY/PwTXa0WqIVdIu3HJCfv5+K/aFsglQBQsZlFrUFTigw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901787;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=4ckX6rqRDwxlU4p9HZYKrPkRxUDzBPdvBAEsVrJvezU=;
	b=NRTyaY28BW/2KpGK7DTDnFJl8CISIQFOUec/uhu03UKSzKa95h1uiBNnrG0ADsaKwmLV
	 v60o6Yc2Sv++GQzkdlvGPfhYWvMqbeERtWZiyumNNvua1O44ct5Go8hfiKxbdHySONv2O
	 73S55bVdkfpBqrTtgfrOpuxAgqv44oCDT5HiIfrmXkowXJiVlE8ui56m6jzfiyyKovpZ0
	 o1xYMadbAi2GkgvpdyfbhqzJR4kVqmsI6IdHcI5RlMLHGjEapuJd9y7tJH4eD+TUXawVE
	 N7i4RtJ1z2XQ/9DgevFkEYkg6aJQ7lNL+f0NjjPHkxKfX4y2sTvXGZqhvc1fgY/6I2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MYcrU+uv;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 442AF606A31D;
	Thu, 10 Dec 2026 11:23:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 442AF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MYcrU+uv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796901787; x=1828437787;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=4ckX6rqRDwxlU4p9HZYKrPkRxUDzBPdvBAEsVrJvezU=;
  b=MYcrU+uvqDKOuQgdDWA2pyg9/POQm5SioRCJVMSdjId/Cvf6WAYSF6cn
   zh6fhNbc6Buf9ywzGx6z/m0gn2h5atzc/aEtILLmXRg2iJHq7oPm4bF5y
   u4dbgp/nu1SgvS44KiIHbNaCZV9ZvJdty5tSwSNjiXSht/yQU55xXcujj
   hG+8yOGF/YGrRIbdaPNU1+PymHRjt8/y01bjAVh4mX5rW641wGBpVKVNM
   8z2EX8AsTxTtd1TZT5gKDM6qj8+n0zmM3DtaTlYT79RH+1R4/RKHjbbVl
   4nCawaldc09p9rQcu22c2BHlCh/mPjZYPFnfbdRB70JUcZ9a9y7HoMoQ6
   A==;
X-CSE-ConnectionGUID: xd+aID9yTJmlU2YiFZN3CA==
X-CSE-MsgGUID: wuGo36BZRM+Af33VKzVwWg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5814632"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5814632"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 03:23:06 -0800
X-CSE-ConnectionGUID: AVAiGjKUQ36swk5uwdtgqw==
X-CSE-MsgGUID: N0UeaoeETKqFqGqDv9M58g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15455232"
Received: from unknown (HELO [10.238.0.101]) ([10.238.0.101])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 03:14:05 -0800
Message-ID: <d872ca71-b73c-4b4d-b925-386de162cbdb@intel.com>
Date: Thu, 10 Dec 2026 19:14:01 +0800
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
Subject: Re: [PATCH v6 4/6] x86/virt/tdx: Don't enable any add-on feature when
 DPAMT is on
To: Xu Yilun <yilun.xu@linux.intel.com>, x86@kernel.org,
 linux-coco@lists.linux.dev, linux-kernel@vger.kernel.org
Cc: Kiryl Shutsemau <kas@kernel.org>,
 Rick Edgecombe <rick.p.edgecombe@intel.com>,
 Dave Hansen <dave.hansen@linux.intel.com>, dave.hansen@intel.com,
 kvm@vger.kernel.org, yilun.xu@intel.com, sohil.mehta@intel.com,
 adrian.hunter@intel.com, kishen.maloor@intel.com,
 tony.lindgren@linux.intel.com, peter.fang@intel.com,
 baolu.lu@linux.intel.com, zhenzhong.duan@intel.com, chao.gao@intel.com,
 artem.bityutskiy@linux.intel.com, nik.borisov@suse.com
References: <20261202-tdx-module-ext-v6-0-f6d8510fe498@linux.intel.com>
 <20261202-tdx-module-ext-v6-4-f6d8510fe498@linux.intel.com>
Content-Language: en-US
From: Xiaoyao Li <xiaoyao.li@intel.com>
In-Reply-To: <20261202-tdx-module-ext-v6-4-f6d8510fe498@linux.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/2/2026 12:43 PM, Xu Yilun wrote:
> The TDX module uses PAMT to track some state for private pages. The
> memory for the extensions needs PAMT backing because the TDX module
> transitions it to private pages when accepting it.
> 
> The Dynamic PAMT (DPAMT) feature allows saving memory by allocating
> 4KB-level PAMT dynamically. The kernel must install DPAMT before adding
> any 4KB pages to the TDX module when DPAMT is enabled. Although the
> memory for the extensions is tens of megabytes and the kernel allocates
> it in a large chunk, the TDX module accepts it in the form of an HPA
> array, which specifies each page at 4KB granularity. Thus, the memory
> is subject to this requirement.
> 
> However, TDX continues to struggle with large patchsets to enable new
> features. Doing DPAMT maintenance for this new type of memory further
> complicates the initial patchset. A parallel kernel change [1] gives
> users the option to switch DPAMT on/off, which simplifies the initial
> support for TDX module extensions (and other upcoming TDX features) by
> starting without DPAMT.
> 
> Don't enable any add-on features when DPAMT is on. In this case, the
> extensions are inactive and the memory-adding process remains
> unreachable, which avoids DPAMT-missing errors.

From the code, no add-on feature doesn't mean ext.required_pages is 0.
That is, it is still possible tdx_ext_mem_setup() can call tdx_ext_mem_add() to
add memory to TDX module and cause DPAMT-missing error.

This begs the same question that I made on patch 3, do you need to gate
init_tdx_module_extensions() by get_tdx_usable_addon_features0()?

> That said, don't worry about bisectability because the extensions can't
> be enabled yet until some subsequent kernel change enables a feature
> that uses them.
> 
> Signed-off-by: Xu Yilun <yilun.xu@linux.intel.com>
> Link: https://lore.kernel.org/all/20261126005417.976523-1-rick.p.edgecombe@intel.com/ # [1]
> ---
> v6:
>  - A new patch that replaces the DPAMT support one (Rick)
> ---
>  arch/x86/virt/vmx/tdx/tdx.c | 8 ++++++++
>  1 file changed, 8 insertions(+)
> 
> diff --git a/arch/x86/virt/vmx/tdx/tdx.c b/arch/x86/virt/vmx/tdx/tdx.c
> index ffb4af3147b3..ac88948966c7 100644
> --- a/arch/x86/virt/vmx/tdx/tdx.c
> +++ b/arch/x86/virt/vmx/tdx/tdx.c
> @@ -1038,6 +1038,14 @@ static __init int construct_tdmrs(struct list_head *tmb_list,
>  
>  static __init u64 get_tdx_usable_addon_features0(void)
>  {
> +	/*
> +	 * The kernel doesn't yet support TDX module extensions with DPAMT.
> +	 * Since most add-on features depend on the extensions, for
> +	 * simplicity, don't enable any of them when DPAMT is on.
> +	 */
> +	if (tdx_supports_dynamic_pamt(&tdx_sysinfo))
> +		return 0;
> +
>  	return tdx_sysinfo.features.tdx_features0 &
>  		TDX_KERNEL_SUPPORTED_ADDON_FEATURES0;
>  }
> 

