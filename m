Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796968009;
	b=O0AZP58ajaOqYkkeOJFM7XYnY1/G/2+zkZxUer/wtbuK8e7CnJrqe335ZY4d4aWAaOIu
	 u9rClwkuhwTJ0XjBedK8H3VL4lbjicrdYLIUSTi1sA5OOIjDyiVzGeQDX5tOX+GlyNbg5
	 2InxLub7aXxO9y7o4/RYhpaYrr4t8ALAXuavYh1wr6xDq2ojF1/KRjXpttPlnUyluGkt7
	 p4Q9Mw/RrOxmw2OYr7Uc3CmJWfKiBh9r7NWeYAl46fkkia/OMM/Te8atWODpNiS3iM4Ys
	 xDvLJO1mNH2k5OmZmoM3oB1fwORTv93L9BTsfJWyPqp8msRYg+jLYeEPtG8CcSsIdGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796968009;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=lk9f0IjJbte4hjuyKbprDS256YkdjVHwv4Cd20BQqHE=;
	b=fvGM1bDGWD464crS0QsXHcQcAfzUpXdX0O6idal7qWZxlm7qiGmd6P0yw8J/sDoRFeb6
	 DfDxZwhCVzPf2rSy2q2PyeW0uOZ5yua2FuzgmkoNSU2npKcSFhystB+zhBVLyJcVJFcpw
	 yRKzgFKAwzQDf62axfrFo0cmX2/9kcd1JiIAPhGVbIsVnGrcwVc9DdWjbD97wRuD+ysFW
	 dJIJCHDdU7+iNg1YJM2mgH4RqHV2Qfrh5VITx6w0pyO1Yg9PwZHF5yR4cmR3hzCvjv9q4
	 ZURuqbflTV8tYmzZYDn/jcPrausyrsVuEesUF3klUTHjoyqO4/Tgifj8xRRofkB4bkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eYvhf09u;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11BCC606A31D;
	Fri, 11 Dec 2026 05:46:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11BCC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eYvhf09u
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796968008; x=1828504008;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=lk9f0IjJbte4hjuyKbprDS256YkdjVHwv4Cd20BQqHE=;
  b=eYvhf09uhdSwZTdTQ+s76B7zb+7NW6XYrCg7P2ijNLiM4nHxda55JF3g
   2Vk0YJs9m1gII2k7vyCH4Hp+XYHRrvS+p8HWVGqEd3Ai3yt8QawSHyPBg
   vE+5T38F6Dke6UojfRdDd27jWufBFByWn3DZAl+2wOQhafrN1cd+wkNNR
   k0wKVuzriSJ/DCTp5EKTViTXkAMZopD3rv+4XMrYxJJMr1WU+Xcx/pm/T
   Co4tCbah+N7b7lPHp5HH49Ic3eluPlJCdQK/CCJuubOVCFIOC2ZpvJMSI
   xhdb6hmAdjkhVRMsHoy7Qm772DwL4rqWRFezcNSp6gUy8uU2HOCa5CAyS
   w==;
X-CSE-ConnectionGUID: E2ogSd67Ssq1wOo2HtGw8A==
X-CSE-MsgGUID: 80ldJmk3S2uJWw0Rszt89Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5832558"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5832558"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 21:46:47 -0800
X-CSE-ConnectionGUID: Z3v7yJNjRESkBmxXq53r4Q==
X-CSE-MsgGUID: 4gGDgVzXTOSEY2Ydah0oqw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15820794"
Received: from yilunxu-optiplex-7050.sh.intel.com (HELO localhost) ([10.239.47.46])
  by fmviesa005.fm.intel.com with ESMTP; 10 Dec 2026 21:46:44 -0800
Date: Fri, 11 Dec 2026 13:34:34 +0800
From: Xu Yilun <yilun.xu@linux.intel.com>
To: Xiaoyao Li <xiaoyao.li@intel.com>
Cc: x86@kernel.org, linux-coco@lists.linux.dev,
	linux-kernel@vger.kernel.org, Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Dave Hansen <dave.hansen@linux.intel.com>, dave.hansen@intel.com,
	kvm@vger.kernel.org, yilun.xu@intel.com, sohil.mehta@intel.com,
	adrian.hunter@intel.com, kishen.maloor@intel.com,
	tony.lindgren@linux.intel.com, peter.fang@intel.com,
	baolu.lu@linux.intel.com, zhenzhong.duan@intel.com,
	chao.gao@intel.com, artem.bityutskiy@linux.intel.com,
	nik.borisov@suse.com
Subject: Re: [PATCH v6 2/6] x86/virt/tdx: Configure add-on features on TDX
 module init
Message-ID: <axuLaoHHqyCEM0bl@yilunxu-OptiPlex-7050>
References: <20261202-tdx-module-ext-v6-0-f6d8510fe498@linux.intel.com>
 <20261202-tdx-module-ext-v6-2-f6d8510fe498@linux.intel.com>
 <25e8579e-f2cf-43b6-99eb-b1e505160580@intel.com>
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
In-Reply-To: <25e8579e-f2cf-43b6-99eb-b1e505160580@intel.com>

> >  #define TDX_SYS_CONFIG_DYNAMIC_PAMT	BIT(16)
> >  
> > +/* List kernel-supported add-on features0 bits here */
> 
> This comment helps nothing. I think we can drop it.

I tend to keep it. Defining the bitmap macro as 0 is a bit wierd to me
without a note. Also give a hint to following feature developers to
notice the touchpoint.

> 
> Other than it,
> 
> Reviewed-by: Xiaoyao Li <xiaoyao.li@intel.com>
> 
> > +#define TDX_KERNEL_SUPPORTED_ADDON_FEATURES0	(0)
> > +
> > +static __init u64 get_tdx_usable_addon_features0(void)
> > +{
> > +	return tdx_sysinfo.features.tdx_features0 &
> > +		TDX_KERNEL_SUPPORTED_ADDON_FEATURES0;
> > +}
> > +
> >  static __init int tdx_sys_config(u64 *tdmr_pa_array, unsigned int nr_tdmr_pa,
> >  				 u64 global_keyid)
> >  {
> > +	u64 addon_features0 = get_tdx_usable_addon_features0();
> >  	struct tdx_module_args args = {
> >  		.rcx = __pa(tdmr_pa_array),
> >  		.rdx = nr_tdmr_pa,
> > @@ -1047,6 +1057,15 @@ static __init int tdx_sys_config(u64 *tdmr_pa_array, unsigned int nr_tdmr_pa,
> >  		args.r8 |= TDX_SYS_CONFIG_DYNAMIC_PAMT;
> >  	}
> >  
> > +	/*
> > +	 * Avoid unnecessarily using version 1 when no add-ons to request. This
> > +	 * retains compatibility with older modules that don't recognize v1.
> > +	 */
> > +	if (addon_features0) {
> > +		args.r9 = addon_features0;
> > +		args.version = 1;
> > +	}
> > +
> >  	return seamcall_prerr(TDH_SYS_CONFIG, &args);
> >  }
