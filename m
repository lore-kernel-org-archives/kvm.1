Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898876;
	b=K+PLIQtpCkthbFYbaAmex92zcBYgF2rW1VMVhNmBYhw3Jtd2Ww+BH3i0lYdobaCoQBq+
	 gTwSiGTlts4UCH3IrabW98BxNSmy0HRuKFlYbiTFvvREN685uWi22dS18NLHHcgTAv8dH
	 Jno/0TUB3LWIGYQSJfZeY9QmAlC4I/4Hslv4thmWF3idN7Bim3lbgyhB+F4g1Ah0PWQjn
	 er+HU8qT7LYPU4sLs8YLDjdToBUDSVrXsy4rz5mG4KOS+I2/KQwhPD7A9Jn6ZklacXGyO
	 xnTX4BqSERO4ADGuZJTc1H42zEIzH/hY7yKCPBVUpR7SdC/EEET5kbSsJwxcc8zjc5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898876;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=1onersfoOksdXiYbNx40YRRwVHt6k4qS59uXiE2ki0w=;
	b=i8w6YZXTiqW1c61EPaYjChsVUM7aaICQHO4+wClYTkQ4AWvD3RNo7556BIOT51jCDxa1
	 L9JmBNw0rqudL4rOWVaTcKoNGUu/0dS1oSDgOE77bfP6/9ubxLkG7YuoOUFtWDN+hyfvN
	 HowmYnkjQRZKUOOlCAaRO1qnsJy696qtaTgw3WY+n7VE1fKsKmSmcN1uAa4QznVTQe6rC
	 tI55QD23EXkDcKcrcqyrvLiX3PqhW+aK1euIShh5NS9CETtJpWb0oo2P57pcD4yCzr6H9
	 RChooT7RRbYqF3mAp6CG1yQPFg8KW/7OCN0XkRnuVFbLvSzXM9K8BlkubYI4iW/smeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GH0z7UK+;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B241606A6AE;
	Thu, 10 Dec 2026 10:34:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B241606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GH0z7UK+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796898874; x=1828434874;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=1onersfoOksdXiYbNx40YRRwVHt6k4qS59uXiE2ki0w=;
  b=GH0z7UK+Fv9Q/tfM3OtfXfiEvf//VIUA3uN59ddfo8cvtkCx1Vp2h6Cq
   IGY+tt5omKFGyE3FGFfQ/st8dMdnO69ih3GwndeImQXtM5K2TIBbonxq7
   z0LyBHCthLZQKyJesl6P8MuMBmlLV5ujR8ZjWMB17qY0pLVvHzRL1Wr+E
   DFW0f5W6GvSn/DupbnzC40G2LaViuIKDR7SQbwE1ZpORl+zOEAGw2CwDn
   X6+I0KmwpHZQ63aZVxbZI0J3++euv10FwThcHB7KBNfmRcghYZlxgWyxY
   tnTIV+l2gUPon1yDTrTQf34kKSpZ45PYmLlKPSVUgfimCTGlj/5GxWG3O
   w==;
X-CSE-ConnectionGUID: AdiYbW4YQpGdita2Blxkyw==
X-CSE-MsgGUID: qm2uFtHGR/2mtE6bJLdmqQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5815999"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5815999"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 02:34:33 -0800
X-CSE-ConnectionGUID: VZ9sq1bnTBCgg/7HiHjEng==
X-CSE-MsgGUID: +rn+LEezSRu7mHpmTsSFhw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15973108"
Received: from unknown (HELO [10.238.0.101]) ([10.238.0.101])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 02:34:29 -0800
Message-ID: <25e8579e-f2cf-43b6-99eb-b1e505160580@intel.com>
Date: Thu, 10 Dec 2026 18:34:26 +0800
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
Subject: Re: [PATCH v6 2/6] x86/virt/tdx: Configure add-on features on TDX
 module init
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
 <20261202-tdx-module-ext-v6-2-f6d8510fe498@linux.intel.com>
Content-Language: en-US
From: Xiaoyao Li <xiaoyao.li@intel.com>
In-Reply-To: <20261202-tdx-module-ext-v6-2-f6d8510fe498@linux.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/2/2026 12:43 PM, Xu Yilun wrote:
> The TDX architecture identifies some features that are off by default.
> They are classified as add-on features because enabling them affects
> existing TDX systems: they may change existing feature behavior, or
> reserve more memory.
> 
> The TDX module extends TDH.SYS.CONFIG with a new register argument to
> specify which add-on features to enable. This new argument is a bitmap
> that uses the same feature bits as TDX_FEATURES0. Note that Dynamic PAMT
> is an exception: although it is an add-on feature, it is controlled via
> a legacy, dedicated register argument [1].
> 
> Although add-on features can introduce overhead to TDX runtime, the
> impact of the first features will be low enough to pursue a simple
> approach - just enable them when kernel support lands. Pass the bitmap
> of features that are supported by both kernel & TDX module to
> TDH.SYS.CONFIG. Initially, the bitmap is 0; it will be updated to
> contain specific feature bits as subsequent kernel changes support them.
> If a feature with high overhead appears in the future, this can be
> revisited.
> 
> The TDX module requires leaf version 1 for TDH.SYS.CONFIG when passing
> the new bitmap argument. Set the version field to 1 if the argument is
> used to enable any add-on feature, otherwise keep the version as 0. This
> retains backward compatibility with older modules that don't recognize
> version 1.
> 
> Signed-off-by: Xu Yilun <yilun.xu@linux.intel.com>
> Reviewed-by: Tony Lindgren <tony.lindgren@linux.intel.com>
> Reviewed-by: Nikolay Borisov <nik.borisov@suse.com>
> Reviewed-by: Rick Edgecombe <rick.p.edgecombe@intel.com>
> Reviewed-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
> Link: https://lore.kernel.org/all/20260904215841.303070-10-rick.p.edgecombe@intel.com/ # [1]
> ---
> v6:
>  - Rolled back the changelog structure to v4 (Artem)
>  - Clarify that we enable add-ons when kernel support lands (Artem)
>  - Refactor code comments (Artem)
>  - Remove the AI usage in the log (Rick)
> 
> v5:
>  - Simplify the changelog, saved 5 lines
>  - Better clarify the AI usage
> 
> v4:
>  - Add explanation why kernel enables add-on features solely on
>    available support in the 3rd paragraph of the changelog. (Rick)
>  - Collect Reviewed-by tags
> 
> v3:
>  - Update the stale changlog for bitmap arg of the wrapper (Chao)
>  - s/get_tdx_addon_features0()/get_tdx_usable_addon_features0() (Tony)
>  - Collect Reviewed-by tags
> 
> v2:
>  - Don't pass addon_features0 parameter around, get it in the wrappers
>   (Dave)
>  - Remove TDH.SYS.UPDATE wrapper (Dave & Rick)
>  - Drop the changelog section explaining why add-on feature enabling is
>    needed in this series, as it is a generally understood pattern (Rick)
>  - Add a note in the changelog that Dynamic PAMT is not enabled via the
>    new bitmap argument (Rick)
>  - Add __init tag for get_tdx_addon_features0() (AI nitpicker)
> 
> v1:
>  - Use tdx_module_args.version to assign SEAMCALL leaf versions (Dave)
>  - Remove DICE specific descriptions (Rick)
>  - Remove the global var tdx_addon_features0 (Chao)
>  - Add a Macro to collect kernel supported add-on feature bits (Rick)
>  - Changelog & code comments change
> ---
>  arch/x86/virt/vmx/tdx/tdx.c | 19 +++++++++++++++++++
>  1 file changed, 19 insertions(+)
> 
> diff --git a/arch/x86/virt/vmx/tdx/tdx.c b/arch/x86/virt/vmx/tdx/tdx.c
> index c7bd0b01786d..1edcb85a91e8 100644
> --- a/arch/x86/virt/vmx/tdx/tdx.c
> +++ b/arch/x86/virt/vmx/tdx/tdx.c
> @@ -1033,9 +1033,19 @@ static __init int construct_tdmrs(struct list_head *tmb_list,
>  
>  #define TDX_SYS_CONFIG_DYNAMIC_PAMT	BIT(16)
>  
> +/* List kernel-supported add-on features0 bits here */

This comment helps nothing. I think we can drop it.

Other than it,

Reviewed-by: Xiaoyao Li <xiaoyao.li@intel.com>

> +#define TDX_KERNEL_SUPPORTED_ADDON_FEATURES0	(0)
> +
> +static __init u64 get_tdx_usable_addon_features0(void)
> +{
> +	return tdx_sysinfo.features.tdx_features0 &
> +		TDX_KERNEL_SUPPORTED_ADDON_FEATURES0;
> +}
> +
>  static __init int tdx_sys_config(u64 *tdmr_pa_array, unsigned int nr_tdmr_pa,
>  				 u64 global_keyid)
>  {
> +	u64 addon_features0 = get_tdx_usable_addon_features0();
>  	struct tdx_module_args args = {
>  		.rcx = __pa(tdmr_pa_array),
>  		.rdx = nr_tdmr_pa,
> @@ -1047,6 +1057,15 @@ static __init int tdx_sys_config(u64 *tdmr_pa_array, unsigned int nr_tdmr_pa,
>  		args.r8 |= TDX_SYS_CONFIG_DYNAMIC_PAMT;
>  	}
>  
> +	/*
> +	 * Avoid unnecessarily using version 1 when no add-ons to request. This
> +	 * retains compatibility with older modules that don't recognize v1.
> +	 */
> +	if (addon_features0) {
> +		args.r9 = addon_features0;
> +		args.version = 1;
> +	}
> +
>  	return seamcall_prerr(TDH_SYS_CONFIG, &args);
>  }
>  
> 

