Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984258;
	b=Eeh4msHlN/uLxYZU5FBbuoarG1OTwBy6yiv+hDFKtijnlK9JLgHEn+8jUE3MpOH1SHgL
	 wA0dFNxRIP3zlwa5g71+1rjN+Xb0HA5+aK3a/WOcqQeBtO7IkWznIRoBsAEdjQmkZbzX3
	 oVt611NUd2TO5xNfnxp0m+ZAwcgcHcq5VI26XXyEa60kP3dtWehKKMUnwu3jSuecZ6hNT
	 TkXYzbciZgJA3yjB8Pv388+tdPtDhrVyoxuS6ZIoehVG898T1uUf2FFWi5o1H1g8WzLR8
	 VQzNCK6LZs6EsywH8V5OcR2ItgotsuQq/0t7kDZUFqM8CwkaC2wtkv+9EMvU39LsCiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984258;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=URweuwLVOXIqN/SNZSSyL+AcBN3nh/kxfDNg1NJB9rM=;
	b=xxQgpl9Fcufl1gbq862Islxs77QSO4Wjrzbi8KDWpnXOIsf66oxAfmEafTa+TmT5xaX3
	 vuxwrduiNWcIl2JguVGvTLD87BkKyeOcxxzO1YvXeawtgsHoCpyzGMdqmENfPyNTe62Jy
	 4XyFSxOArWHvFLPsCHKDoutPrzrYdCZDmiVuV93PI7eIW7+eAKnIDeycZRk8vIZ2IvBOM
	 +DSUxTC2XQHFKkCtijJWwQ6Nx2qvN/H1Kz3TxRYkgOtlf9+SF5FGp9Whg35Wk0GhSCxmI
	 fi6+1OptJuj4+i9pOqToWQjUZk6FQWmmR19AJ/28fSgTG09hRKjLof9LaDx5w1lOuxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cweCZwmg;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF8BD606A327;
	Fri, 11 Dec 2026 10:17:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF8BD606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cweCZwmg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796984258; x=1828520258;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=URweuwLVOXIqN/SNZSSyL+AcBN3nh/kxfDNg1NJB9rM=;
  b=cweCZwmgr+vKjjUrQ/p6MfnxhkEWta8IDSbGsguh3CNpoUS0YfQvrFMF
   4ytEHfaRi71btBP4KFwBgcnIGjCcMYAinDXuS25l7RGCfaojIlB/7sd2p
   4hQL6dMnqziZi32vBXgVXZn8LD46jPkGtizgQ+n5Ccic2ZUGPIeDevzDX
   TnCHU7LvNM78DRohcvFpdI8atcSYynM3EWiguigzzFZSkc11fWHbEjrav
   sHAkhc/zyTMR8AptsI8mgGxngANunCAksYVykORoFcsPMXc0JJ70bVVOU
   vsC+i3dDXxbWaono62zqEooWQCjo32fN8B4L0ZPF5Gi2UDWDGimfhSxCE
   w==;
X-CSE-ConnectionGUID: 8mW2x0z6RJGRrtHDSbKixg==
X-CSE-MsgGUID: NZosMh+iSrKPXeSO0YnxYA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5891867"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5891867"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 02:17:38 -0800
X-CSE-ConnectionGUID: Ge+2golXTZKhODaEMYNZwQ==
X-CSE-MsgGUID: aS7nLSRaSdOgZNmNb1ehYw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15630227"
Received: from yilunxu-optiplex-7050.sh.intel.com (HELO localhost) ([10.239.47.46])
  by orviesa004.jf.intel.com with ESMTP; 11 Dec 2026 02:17:33 -0800
Date: Fri, 11 Dec 2026 18:05:22 +0800
From: Xu Yilun <yilun.xu@linux.intel.com>
To: Binbin Wu <binbin.wu@linux.intel.com>
Cc: x86@kernel.org, linux-coco@lists.linux.dev,
	linux-kernel@vger.kernel.org, Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Dave Hansen <dave.hansen@linux.intel.com>, dave.hansen@intel.com,
	kvm@vger.kernel.org, yilun.xu@intel.com, xiaoyao.li@intel.com,
	sohil.mehta@intel.com, adrian.hunter@intel.com,
	kishen.maloor@intel.com, tony.lindgren@linux.intel.com,
	peter.fang@intel.com, baolu.lu@linux.intel.com,
	zhenzhong.duan@intel.com, chao.gao@intel.com,
	artem.bityutskiy@linux.intel.com, nik.borisov@suse.com
Subject: Re: [PATCH v6 3/6] x86/virt/tdx: Add extra memory to TDX module for
 the extensions
Message-ID: <axvK4pE/9PK1os48@yilunxu-OptiPlex-7050>
References: <20261202-tdx-module-ext-v6-0-f6d8510fe498@linux.intel.com>
 <20261202-tdx-module-ext-v6-3-f6d8510fe498@linux.intel.com>
 <8ba6d7c1-6ff7-4f00-b320-988afe8f35a1@linux.intel.com>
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
In-Reply-To: <8ba6d7c1-6ff7-4f00-b320-988afe8f35a1@linux.intel.com>

> > +#define HPA_LIST_INFO_FIRST_ENTRY	GENMASK_U64(11, 3)
> > +#define HPA_LIST_INFO_PFN		GENMASK_U64(51, 12)
> > +#define HPA_LIST_INFO_LAST_ENTRY	GENMASK_U64(63, 55)
> > +
> > +static __init u64 to_hpa_list_info(struct tdx_hpa_list *hpa_list,
> > +				   unsigned int nr_pages)
> > +{
> > +	return FIELD_PREP(HPA_LIST_INFO_FIRST_ENTRY, 0) |
> > +	       FIELD_PREP(HPA_LIST_INFO_PFN, PFN_DOWN(__pa(hpa_list))) |
> 
> Nit:
> To me, PFN_DOWN() read as "round down" to a PFN.
> Since hpa_list is guaranteed to be page-aligned by the static assert on the
> size and kzalloc_obj(), is it slightly better to use PHYS_PFN() instead of
> PFN_DOWN()?

Good point, I'll change it.

> 
> > +	       FIELD_PREP(HPA_LIST_INFO_LAST_ENTRY, nr_pages - 1);
> > +}
> > +
> 
> [...]
> 
> > +
> > +	/*
> > +	 * Allocate the container page for the HPA_LIST. tdx_hpa_list is
> > +	 * guaranteed to be page-sized by static_assert(), so kzalloc()
> > +	 * guarantees the page alignment.
> > +	 */
> > +	hpa_list = kzalloc_obj(*hpa_list);
> > +	if (!hpa_list)
> > +		return -ENOMEM;
> > +
