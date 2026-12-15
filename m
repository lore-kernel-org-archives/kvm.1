Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346133;
	b=GYIL/lapH4Tj6G0VWnY38TJMHiyajkHHgheSBUIySXBrRih41ScEdOcvJSl+QNDDT0xu
	 V6tvRsgVrii/RefJLcMNGrEppAraaX1vw0Vi59/8lAbrKR0N/5fV1IhJVuYX/k1edFN5c
	 0RyrhCjM2lU0VGOdSt0CcjldZIICe64PSpPw2c140uAPYqeXmAApFrmZVOmpEeLghpZFM
	 AK9k/QhQIkxcIteryvX1sFBPRX8iOVGflqQd7s+3FOMLxr7KQd1VfPYbs8pwvvn6LcwFe
	 bhs5tkXWGww1gCfOz3LjxQSaqFlC471BECgvtSnCI/hQtmytDxQNSoGMjFws/qmNLBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346133;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=TKbYsFSS8PDYQK7mGti+th6jyRYx8u1fdOazAOfxMD0=;
	b=VthVqribqI6IY/ivU9kG4PLsh5GML87PXVTtdnyIS/UqN20ViaJPU/P6S8H4fYwIUV0y
	 3gUhqMES0/J8EdVvLfWx9fSng3sfDpBjTbl9j+UdiG6pkLg7BHL1sV0ebKN+XGmNinNMZ
	 0VoIOuLwNirLV8NEFTzhWxYyfh38sbF/wRT9nf/r7rEoUubVZ/EJT48g4Q0KcDOE/WHKT
	 WD74yyMaVeFdjzu2QqrRMzkmU/JZFj4WQfKab1NGzQfY1kQiGbOfxEZ2+hb48gvK1Jbsa
	 8/aWuwstraY9ubnV21lUe19JeG0Y9ZT+DTFztwCf8J8snCt0KRouA5zWxHloEyeHw4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NlwFeO75;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43D61606A31F;
	Tue, 15 Dec 2026 14:48:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43D61606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NlwFeO75
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797346133; x=1828882133;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=TKbYsFSS8PDYQK7mGti+th6jyRYx8u1fdOazAOfxMD0=;
  b=NlwFeO75+w3Yugr8s1I9OBZ0tp5pMSe++yMtkHggjFWaRooNPJqr1XBi
   e+kzWY3FzDQANxlYq6cOuYh8qDojzLUv2/gOvGSYpOAG+G2Co0wEppWfw
   K/aD7EeeuzoJpt5n3821aa1nkkczQ+5mnYpBh0E9csw897nosPJolOEqv
   woAn1zWvGecycBknRUDWWK1h9argSY6swCgUTB2jOwFcFs0uKdC/YyvVC
   9FFMExAPcP83UasZyvhMIamACi141jOfqcb0opIKdN/Y1q9ZS5zvBSkDb
   Sr09QZL+mCaW99rJ/Tvk9/dQvHj65WJzn6wiFPHuHAtV/ocFJs6feImdF
   g==;
X-CSE-ConnectionGUID: UXO8W8S8QnK9kb1zFgUlHQ==
X-CSE-MsgGUID: /mZ/8C7JQPy6ypUmn+H1yg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6307480"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6307480"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 06:46:56 -0800
X-CSE-ConnectionGUID: CP39ZnvTR/6B8ZRrcwPH0g==
X-CSE-MsgGUID: Q7ssU6QmR5W3OgCSCaf4og==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="17521462"
Received: from yilunxu-optiplex-7050.sh.intel.com (HELO localhost) ([10.239.47.46])
  by fmviesa006.fm.intel.com with ESMTP; 15 Dec 2026 06:46:51 -0800
Date: Tue, 15 Dec 2026 22:34:05 +0800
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
Message-ID: <ayFP3SZ2LHQlWmIY@yilunxu-OptiPlex-7050>
References: <20261204182022.324230-1-peter.fang@intel.com>
 <20261204182022.324230-3-peter.fang@intel.com>
 <a47f44487d2cb6995f92ca0c273410b7425e3c69.camel@intel.com>
 <axpJJm3BxXQGbWhD@intel.com>
 <ax+0Qh8uHvCa8aUy@yilunxu-OptiPlex-7050>
 <ayB_cbexLHjCvL23@intel.com>
 <ayEIwXWWTfjVweLx@yilunxu-OptiPlex-7050>
 <ayEY-v6AV-wcQLSi@intel.com>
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
In-Reply-To: <ayEY-v6AV-wcQLSi@intel.com>

On Tue, Dec 15, 2026 at 02:39:54AM -0800, Peter Fang wrote:
> On Tue, Dec 15, 2026 at 05:30:41PM +0800, Xu Yilun wrote:
> > On Mon, Dec 14, 2026 at 03:44:49PM -0800, Peter Fang wrote:
> > > On Mon, Dec 14, 2026 at 05:17:54PM +0800, Xu Yilun wrote:
> > > > > 
> > > > > I think the shape would look something like:
> > > > > 
> > > > > static __init int init_tdx_module(void)
> > > > > {
> > > > >         int ret;
> > > > > 
> > > > >         ret = get_tdx_sys_info(&tdx_sysinfo);
> > > > >         if (ret)
> > > > >                 return ret;
> > > > > 
> > > > >         ...
> > > > > 
> > > > >         ret = init_tdx_module_extensions();
> > > > >         if (ret)
> > > > >                 goto err_reset_pamts;
> > > > > 
> > > > >         get_tdx_sys_info_quote(&tdx_sysinfo.quote);
> > > > > 
> > > > >         pr_info("%lu KB allocated for PAMT\n", tdmrs_count_pamt_kb(&tdx_tdmr_list));
> > > > > 
> > > > > out_put_tdxmem:
> > > > >         ...
> > > > > }
> > > > > 
> > > > > I feel a tad uneasy about this because it leaks a bit of extension
> > > > > details into the main init flow.
> > > > 
> > > > If we don't do that, then we need to expose a dedicated kAPI just like
> > > > what tdx_quoting_enabled() is doing.
> > > > 
> > > > We need to explain why a dedicated kAPI is needed, punting the timing
> > > > concern to KVM is not a good one. One reason in my mind is to avoid
> > > > misreading the optional metadata (and get 0) when it is not supported,
> > > > The reason sounds weak to me, more over it requires all following new
> > > > features (e.g. Trusted I/O) work that way.
> > > > 
> > > > So I lean to let the TDX core cache the metadata.
> > > 
> > > Yeah I don't disagree. Just expressing my concerns. I haven't thought of
> > > a better pattern yet. So not burdening KVM with yet another kAPI sounds
> > > good to me.
> > > 
> > > > 
> > > > > The lack of "ret =" is intentional to
> > > > > cover modules that don't support quoting.
> > > > 
> > > > But it escapes the case where the module supports quoting but doesn't
> > > > implement the quoting metadata right, which is cared by all other
> > > > metadata reading.
> > > 
> > > Isn't that a TDX module bug though? Does the kernel need to handle it?
> > 
> > The kernel is already doing it that way for all other metadata, so I
> > think if you want a different way, you need justification.
> 
> Oh did you mean in init_tdx_module():
> 
>         if (tdx_supports_quoting()) {
>             ret = get_tdx_sys_info_quote(&tdx_sysinfo.quote);
>             if (ret)
>                 goto err_reset_pamts;
>         }
> 
> And this follows existing patterns?

I'm good to it.
