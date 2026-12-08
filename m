Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796716406;
	b=zoKvK43DiRMWVMqkj1W7n6lHW2pLYePyofSiUIjT/M8jNqJAzYMnP7ryxQljjyO0jSye
	 wqpTNnniFmJV6hwmHPrrD3JcWJLF+zBJD0rMqw1D+iSjrE8TYu0vJhos/gGA7KFEooNfa
	 CRfN77CsFYTXagPfzNSOXm0TpA3xlxUf338LBCz79fY8d6eHYFb9C4i+vHyoD62OIUdJ+
	 jewnbEozz4B1+OO0eE4Zs2AjzmumboVWRy8MPeRC849jy4f6wbqxYtf6eMG/ZtjUWa/UY
	 UjM/tf0M1ktO8mEVf2cCSwDDT5mxLBiU4GhUox3Y1CTnWiRFSYEhGfKUrOahneDCB5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796716406;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Eoy3GlGqaRiyT86H5+LEGtJxyZhloiEamwWgZawPBdk=;
	b=03gFGZ+c7DDS1D193UzntgY08W3m8lYFqpKlGsuwWn7WY1c+/p+PCA/PeI6TravNWfNE
	 GzkdVHA00mm+FojaynOgJ6M3zq++01iwsluigSGaBmbludHBP00ur8PJ+79FyLyXWz9/z
	 92UhYVkgsnzO0+8x6AlDhZgmUJQpCu8U6KYfEZVFrAoK/Q5YnvyOe265MQoI8dhrLDVpf
	 FIaYkgzeorLX1mcZENI1ujROVekC2Ly0ae68l1bzzkCbUgr1yq9HQoteqzlU7BkqKbHSd
	 2qkgr2ghZRS0E5c5jnofqErMXX0YzZjuc78xiEXskntJaYs9cDm4vZG7CgbKxFzBCAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JLWcle5h;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C41E0606A32D;
	Tue,  8 Dec 2026 07:53:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C41E0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JLWcle5h
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796716406; x=1828252406;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=Eoy3GlGqaRiyT86H5+LEGtJxyZhloiEamwWgZawPBdk=;
  b=JLWcle5hdy22YN+K8cmpspQ1La1W/XzA0AeJpOTbtdkmTtSPJhpkHwdg
   E5Nr7mDrwmuIgBK+s4HrxdDMAiJ4eitcQGVEyxWGJ7s3qrHm9HD6gAV9v
   j4yt/qtixot3gpxAyvkbIYh7ckmdaJOSMHYFGSCGShQ6AR8g2fGovGmLK
   SIAG1RRgWIaHS0UAqr43GHQCHCtBvQtu1AH6ipMQlM3p2EqxZ3L/5V1SP
   tuyW5IE/sQjWnPomRMFrhpb4U9dhKwlNdfG52GcKe+LSQ7kgu+a8aDigS
   8LwF40Fdlx2a4huiHtmSq8rZqS8RO1ts+uKYdzpqVZYlJSqj4pzDXUJco
   g==;
X-CSE-ConnectionGUID: bb4/nPczT/adZDLxmVoJUQ==
X-CSE-MsgGUID: r9nOFkw8Tn6l5athwY6eww==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5561617"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5561617"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 23:53:26 -0800
X-CSE-ConnectionGUID: PWOCz25XRFecQoabtThzBg==
X-CSE-MsgGUID: bFE3oAaqQQayVPtQFtRvhw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15301508"
Received: from yilunxu-optiplex-7050.sh.intel.com (HELO localhost) ([10.239.47.46])
  by fmviesa006.fm.intel.com with ESMTP; 07 Dec 2026 23:53:21 -0800
Date: Tue, 8 Dec 2026 15:41:35 +0800
From: Xu Yilun <yilun.xu@linux.intel.com>
To: Peter Fang <peter.fang@intel.com>
Cc: Dave Hansen <dave.hansen@linux.intel.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>, linux-kernel@vger.kernel.org,
	linux-coco@lists.linux.dev, kvm@vger.kernel.org,
	Jason Gunthorpe <jgg@nvidia.com>,
	Tony Lindgren <tony.lindgren@linux.intel.com>,
	Chao Gao <chao.gao@intel.com>, Xiaoyao Li <xiaoyao.li@intel.com>,
	Binbin Wu <binbin.wu@linux.intel.com>,
	Sohil Mehta <sohil.mehta@intel.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Kishen Maloor <kishen.maloor@intel.com>,
	Nikolay Borisov <nik.borisov@suse.com>,
	Elena Reshetova <elena.reshetova@intel.com>
Subject: Re: [PATCH v3 2/8] x86/virt/tdx: Add interface to check quoting
 capabilities
Message-ID: <axe0r5ICpmAG9ILA@yilunxu-OptiPlex-7050>
References: <20261204182022.324230-1-peter.fang@intel.com>
 <20261204182022.324230-3-peter.fang@intel.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204182022.324230-3-peter.fang@intel.com>

> +/*
> + * Read the TDX module's quoting capabilities.
> + */
> +bool tdx_quoting_enabled(u32 *max_quote_size, u16 *num_sessions,
> +			 u16 *num_threads)

Is the function wierd? The name reads like a supported or not query, but
it does "Read the TDX module's quoting capabilities".

And why we need this helper, can't the user just call
get_tdx_sys_info_quote()?

> +{
> +	struct tdx_sys_info_quote sysinfo_quote;
> +	int ret;
> +
> +	/* All usable add-on features are enabled at TDX init. */
> +	if (!(get_tdx_usable_addon_features0() & TDX_FEATURES0_QUOTE))
> +		return false;

IIUC you want to know if quote is enabled, but previously we use

  tdx_supports_dynamic_pamt()
  tdx_supports_runtime_update()

A difference is that quote is an add-on feature that needs to be
explicitly enabled. But now we enable all add-on features that kernel &
the module both support, then the following pattern still works:

  static inline bool tdx_supports_quote(const struct tdx_sys_info *sysinfo)
  {
	return sysinfo->features.tdx_features0 & TDX_FEATURES0_QUOTE;
  }

My preference is, we don't introduce more concepts to TDX feature
drivers, e.g. supported and enabled, supported but disabled, ...

And if you want to mutual exclusion with DPAMT:

  static inline bool tdx_supports_quote(const struct tdx_sys_info *sysinfo)
  {
	if (tdx_supports_dynamic_pamt())
		return false;

        return sysinfo->features.tdx_features0 & TDX_FEATURES0_QUOTE;
  }

Thanks.

> +
> +	ret = get_tdx_sys_info_quote(&sysinfo_quote);
> +	if (ret)
> +		return false;
> +
> +	*max_quote_size = sysinfo_quote.max_quote_size;
> +	*num_sessions = sysinfo_quote.num_sessions;
> +	*num_threads = sysinfo_quote.num_threads;
> +
> +	return true;
> +}
> +EXPORT_SYMBOL_FOR_KVM(tdx_quoting_enabled);
> +
>  static u64 tdx_quote_get(struct tdx_td *td, u16 session_id,
>  			 struct page *report_page, u64 report_size,
>  			 u64 *quote_hpa_list, u64 quote_buf_size,
> diff --git a/arch/x86/virt/vmx/tdx/tdx_global_metadata.c b/arch/x86/virt/vmx/tdx/tdx_global_metadata.c
> index 9ab4d021017f9..1acac59a50345 100644
> --- a/arch/x86/virt/vmx/tdx/tdx_global_metadata.c
> +++ b/arch/x86/virt/vmx/tdx/tdx_global_metadata.c
> @@ -139,6 +139,32 @@ static __init int get_tdx_sys_info_ext(struct tdx_sys_info_ext *sysinfo_ext)
>  	return 0;
>  }
>  
> +static int get_tdx_sys_info_quote(struct tdx_sys_info_quote *sysinfo_quote)
> +{
> +	int ret;
> +	u64 val;
> +
> +	ret = read_sys_metadata_field(0x2300000200000002, &val);
> +	if (ret)
> +		return ret;
> +
> +	sysinfo_quote->max_quote_size = val;
> +
> +	ret = read_sys_metadata_field(0x2300000100000005, &val);
> +	if (ret)
> +		return ret;
> +
> +	sysinfo_quote->num_sessions = val;
> +
> +	ret = read_sys_metadata_field(0x2300000100000006, &val);
> +	if (ret)
> +		return ret;
> +
> +	sysinfo_quote->num_threads = val;
> +
> +	return 0;
> +}
> +
>  static __init int get_tdx_sys_info(struct tdx_sys_info *sysinfo)
>  {
>  	int ret = 0;
> -- 
> 2.53.0
> 
