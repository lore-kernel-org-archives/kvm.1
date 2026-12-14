Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240636;
	b=4XQOxybNiACCbKqP3oUqA5iTJ4rm5Izq5MFy4fQ+TNr4B3LlOTFEydFymyQooojKGVGr
	 ZDUrATwn9U652umrqdnILLtc3E0R2Aun4iRwYyQw5yyP6SLbrVDrNF3hWMu2O0qTMePjX
	 8gkvQ2G3RIXGdmxmcs0i4tmpZojNefVulgeASiLLdBBPH7FZaKpkADqKGP08ml7XezlGD
	 dWodMrTDzonofSCbQhDFfHDbzLGDOLtSRC08j+AWg8iRveSpUKkUwEMBdZjwSq7mKCBLK
	 y2yO5TzvbteubARvSrseJhXqKfnuESrXPB4clB9SHfmjfGvZnmNt7rIEfajtCvJBaaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240636;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Hk1NGsNeLEdB4FLIy1Ea2vio0S9MVrdoW4kIpplJ70s=;
	b=ggWXfqKmvDNmfB2CllQeDJ9iYdPDfqSVF5FCnOlxb4GGkZt2DEej9OLgrKHv94bic+n0
	 odhPXWvY2tiXTV1abN6jCdKPGybg5PuIQUwnYc9IEok6xbMXYZXgDU4GozmCH64JHe/l0
	 D4wwkFEPt+tRQZhTee7W3q75lxQ9g9l7bA+7pFaUfdHqQiiPYn+wr9QozuQGXKspG9Vpu
	 ktEO6foBLRfz/NOYB5l13YLKWeVcIuiSnVUt1/PHpINC1orRAWmETacYassj1VXzaKHAW
	 6QANnubvRa508dODd0Lds8snASnp8tWqholSFwdUIlApND7tqI9vf7e5G59DjSUQfUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QGzEAXJs;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BE7E606A32D;
	Mon, 14 Dec 2026 09:30:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BE7E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QGzEAXJs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797240635; x=1828776635;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=Hk1NGsNeLEdB4FLIy1Ea2vio0S9MVrdoW4kIpplJ70s=;
  b=QGzEAXJsyCQs6FBQH07BA1+FlDoCB51brW2frpi/PLuDBmOwiE8abqav
   tlAA/Alq1KnvwJkoCu7ODoTVHJozZa86C3V4E5Oh5CoibtsFvv0aUJD+q
   4iFatOL2eDcCHB+m3vMnUnJEoYWzCHR9gVE88ZTME4hVWSSBradUiTKCz
   7Sy7pQePreQDZsZ+HuH5/CEIocW8otFRColefDsOrr/Wm9v/y9uR1HLuf
   tMlih2L7S8ygIC93HIDd/OUUT0bn3Knt9rTYH/QPt3BGI6KsK8UiCI1uN
   1rEZhtgseqLrFvIKorimBlGpkrohebGBguJ2dl36QzYCaU9Ym4BqASqYb
   A==;
X-CSE-ConnectionGUID: aMu3MnljQLGPZ1AnhdhhnQ==
X-CSE-MsgGUID: XuqS6bFeRKqWaV7G8vEA9Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6178720"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6178720"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 01:30:34 -0800
X-CSE-ConnectionGUID: ajyPuKF9ShmreCse19rDRw==
X-CSE-MsgGUID: i1vztORJRKiOZA83payR/g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16471488"
Received: from yilunxu-optiplex-7050.sh.intel.com (HELO localhost) ([10.239.47.46])
  by orviesa003.jf.intel.com with ESMTP; 14 Dec 2026 01:30:30 -0800
Date: Mon, 14 Dec 2026 17:17:54 +0800
From: Xu Yilun <yilun.xu@linux.intel.com>
To: Peter Fang <peter.fang@intel.com>
Cc: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>,
	"pbonzini@redhat.com" <pbonzini@redhat.com>,
	"kas@kernel.org" <kas@kernel.org>,
	"seanjc@google.com" <seanjc@google.com>,
	"dave.hansen@linux.intel.com" <dave.hansen@linux.intel.com>,
	"kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	"Li, Xiaoyao" <xiaoyao.li@intel.com>,
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
	"Hunter, Adrian" <adrian.hunter@intel.com>,
	"Reshetova, Elena" <elena.reshetova@intel.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"mingo@redhat.com" <mingo@redhat.com>,
	"binbin.wu@linux.intel.com" <binbin.wu@linux.intel.com>,
	"tony.lindgren@linux.intel.com" <tony.lindgren@linux.intel.com>,
	"jgg@nvidia.com" <jgg@nvidia.com>,
	"nik.borisov@suse.com" <nik.borisov@suse.com>,
	"hpa@zytor.com" <hpa@zytor.com>,
	"Mehta, Sohil" <sohil.mehta@intel.com>,
	"tglx@kernel.org" <tglx@kernel.org>,
	"Gao, Chao" <chao.gao@intel.com>, "bp@alien8.de" <bp@alien8.de>,
	"Maloor, Kishen" <kishen.maloor@intel.com>,
	"x86@kernel.org" <x86@kernel.org>
Subject: Re: [PATCH v3 2/8] x86/virt/tdx: Add interface to check quoting
 capabilities
Message-ID: <ax+0Qh8uHvCa8aUy@yilunxu-OptiPlex-7050>
References: <20261204182022.324230-1-peter.fang@intel.com>
 <20261204182022.324230-3-peter.fang@intel.com>
 <a47f44487d2cb6995f92ca0c273410b7425e3c69.camel@intel.com>
 <axpJJm3BxXQGbWhD@intel.com>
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
In-Reply-To: <axpJJm3BxXQGbWhD@intel.com>

On Wed, Dec 09, 2026 at 10:39:34PM -0800, Peter Fang wrote:
> On Wed, Dec 09, 2026 at 07:34:30AM -0800, Edgecombe, Rick P wrote:
> > On Fri, 2026-12-04 at 10:18 -0800, Peter Fang wrote:
> > > +/*
> > > + * Read the TDX module's quoting capabilities.
> > > + */
> > > +bool tdx_quoting_enabled(u32 *max_quote_size, u16 *num_sessions,
> > > +			 u16 *num_threads)
> > > +{
> > > +	struct tdx_sys_info_quote sysinfo_quote;
> > > +	int ret;
> > > +
> > > +	/* All usable add-on features are enabled at TDX init. */
> > > +	if (!(get_tdx_usable_addon_features0() & TDX_FEATURES0_QUOTE))
> > > +		return false;
> > > +
> > > +	ret = get_tdx_sys_info_quote(&sysinfo_quote);
> > > +	if (ret)
> > > +		return false;
> > > +
> > > +	*max_quote_size = sysinfo_quote.max_quote_size;
> > > +	*num_sessions = sysinfo_quote.num_sessions;
> > > +	*num_threads = sysinfo_quote.num_threads;
> > > +
> > > +	return true;
> > > +}
> > > +EXPORT_SYMBOL_FOR_KVM(tdx_quoting_enabled);
> > > +
> > 
> > Let's continue the discussion on why we have this function instead of exposing
> > this info through tdx_get_sysinfo() like all the similar data. Yilun pointed
> > that the value is not valid until after extension initialization. So the main
> > struct would need to be updated after it is normally inited. How does this look?
> 
> I think the shape would look something like:
> 
> static __init int init_tdx_module(void)
> {
>         int ret;
> 
>         ret = get_tdx_sys_info(&tdx_sysinfo);
>         if (ret)
>                 return ret;
> 
>         ...
> 
>         ret = init_tdx_module_extensions();
>         if (ret)
>                 goto err_reset_pamts;
> 
>         get_tdx_sys_info_quote(&tdx_sysinfo.quote);
> 
>         pr_info("%lu KB allocated for PAMT\n", tdmrs_count_pamt_kb(&tdx_tdmr_list));
> 
> out_put_tdxmem:
>         ...
> }
> 
> I feel a tad uneasy about this because it leaks a bit of extension
> details into the main init flow.

If we don't do that, then we need to expose a dedicated kAPI just like
what tdx_quoting_enabled() is doing.

We need to explain why a dedicated kAPI is needed, punting the timing
concern to KVM is not a good one. One reason in my mind is to avoid
misreading the optional metadata (and get 0) when it is not supported,
The reason sounds weak to me, more over it requires all following new
features (e.g. Trusted I/O) work that way.

So I lean to let the TDX core cache the metadata.

> The lack of "ret =" is intentional to
> cover modules that don't support quoting.

But it escapes the case where the module supports quoting but doesn't
implement the quoting metadata right, which is cared by all other
metadata reading.

> I also tried putting it in
> init_tdx_module_extensions() but it looked worse to me.
> 
> But then KVM would just use tdx_sysinfo->quote.xyz. That looks much
> cleaner to me.
> 
> Yilun is this what you had in mind?

Yes.
