Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797327812;
	b=bJIIHKu8Pd9U9dPx8jaSiuWF3Svul3JxDVb71pGTIkvRTbT9YgzdBOctBBYJNaZWms4Y
	 Y+o6Mw6Q4IorM/wzXWknK2dFrVYcTT+dl3MT30I1odhWfRfFzZWY3n5exLIYKID7WGWlM
	 t4VvfwvITa4vRoRRUD0PbLUhaD1a4wzP7zd3lgxoh7SqhgnSUCeY4wnt6Ntqcu1k5LyWI
	 sBS8nqMNkW+ub7hthFNYXv4a6QwzFQuxlxxgZ6zoiHppxouxwOk0O6jNTRoWsZHpowwMr
	 Q5GJ8o6SGwQXdKjG3t0igFhwZ7VjDnDyR9masvW8roK0mQ6Bhg/qdjLIKEzyOTWcFmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327812;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=97OrRtKoOIaPGzNMiZURaGPI3pPJQjjJUAsa/lJLCng=;
	b=DsH8QiC4eLKjpXlZoiga9HCL3iTay6Lr638H0O61LpCbJF6HYiDQJoigA4v5+TH16cWZ
	 si0bx8obZr5Bc/LSFdNWRsG0cMT0EyPxmVyM3mDdmaqO6556LfIVRvmpcSwSymbpEtTwC
	 RxEui+qMqRYvqVVuBoyRuHkyoy9rBwfKKNA14+pkvczNuz7HDvuwyDfY70rz490s1CAZ+
	 ifsJr4aeGEoQ2GohpJWp4rqfqxXkRaciOR0T8QR2H7TmPUK19Q0xVV4qqLKl3rPLzmS0Z
	 YK4iFZlgOdZqiOVOWOXZIaEdIbj4K+arLJpVE6HQhUlePKBeomzYOsLDROGGy1w3T5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Rd2rgAep;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70884606A31D;
	Tue, 15 Dec 2026 09:43:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70884606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Rd2rgAep
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797327811; x=1828863811;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=97OrRtKoOIaPGzNMiZURaGPI3pPJQjjJUAsa/lJLCng=;
  b=Rd2rgAepjgZ2pyjAruMj/InvZOiTYtU/Yn3nIi39yulCX+CNOG+MLR7d
   mm5+RESoq0swYQCshiqljlpSbSE0Xt4IHRbhryF3jIg8diMG/IAVgXw2r
   QiOSTlCtUsTKedjl/4mikE4YDYwBVzf+lc5nqs0hPTfenjtLDqoFvnTWZ
   IArsKP9TM3rXDApOusHCsWZcBLlbxtRuoYg4ibi4kXC0RM5PrHCDCln++
   MH4GpCWtyyIk4t9xHO1D5Z0sIeSvQvYVYxUvdiV13MxrdbD4ls/EQzYkO
   znQct9R6q6yPzykRKa5UUTiUI55chegCwPxrJGjF0AfTjJgx6L9Vk5LBK
   g==;
X-CSE-ConnectionGUID: W87czCJUS1Wvc7JAsUz6RQ==
X-CSE-MsgGUID: /amVghfeQbGBGcDuo/s9Cg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6253386"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6253386"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 01:43:30 -0800
X-CSE-ConnectionGUID: BnX29eXOQtqxPlXY5PKDYg==
X-CSE-MsgGUID: RcPRpcsdRPCOXGNw3s0p8w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="17574157"
Received: from yilunxu-optiplex-7050.sh.intel.com (HELO localhost) ([10.239.47.46])
  by fmviesa010.fm.intel.com with ESMTP; 15 Dec 2026 01:43:26 -0800
Date: Tue, 15 Dec 2026 17:30:41 +0800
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
Message-ID: <ayEIwXWWTfjVweLx@yilunxu-OptiPlex-7050>
References: <20261204182022.324230-1-peter.fang@intel.com>
 <20261204182022.324230-3-peter.fang@intel.com>
 <a47f44487d2cb6995f92ca0c273410b7425e3c69.camel@intel.com>
 <axpJJm3BxXQGbWhD@intel.com>
 <ax+0Qh8uHvCa8aUy@yilunxu-OptiPlex-7050>
 <ayB_cbexLHjCvL23@intel.com>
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
In-Reply-To: <ayB_cbexLHjCvL23@intel.com>

On Mon, Dec 14, 2026 at 03:44:49PM -0800, Peter Fang wrote:
> On Mon, Dec 14, 2026 at 05:17:54PM +0800, Xu Yilun wrote:
> > > 
> > > I think the shape would look something like:
> > > 
> > > static __init int init_tdx_module(void)
> > > {
> > >         int ret;
> > > 
> > >         ret = get_tdx_sys_info(&tdx_sysinfo);
> > >         if (ret)
> > >                 return ret;
> > > 
> > >         ...
> > > 
> > >         ret = init_tdx_module_extensions();
> > >         if (ret)
> > >                 goto err_reset_pamts;
> > > 
> > >         get_tdx_sys_info_quote(&tdx_sysinfo.quote);
> > > 
> > >         pr_info("%lu KB allocated for PAMT\n", tdmrs_count_pamt_kb(&tdx_tdmr_list));
> > > 
> > > out_put_tdxmem:
> > >         ...
> > > }
> > > 
> > > I feel a tad uneasy about this because it leaks a bit of extension
> > > details into the main init flow.
> > 
> > If we don't do that, then we need to expose a dedicated kAPI just like
> > what tdx_quoting_enabled() is doing.
> > 
> > We need to explain why a dedicated kAPI is needed, punting the timing
> > concern to KVM is not a good one. One reason in my mind is to avoid
> > misreading the optional metadata (and get 0) when it is not supported,
> > The reason sounds weak to me, more over it requires all following new
> > features (e.g. Trusted I/O) work that way.
> > 
> > So I lean to let the TDX core cache the metadata.
> 
> Yeah I don't disagree. Just expressing my concerns. I haven't thought of
> a better pattern yet. So not burdening KVM with yet another kAPI sounds
> good to me.
> 
> > 
> > > The lack of "ret =" is intentional to
> > > cover modules that don't support quoting.
> > 
> > But it escapes the case where the module supports quoting but doesn't
> > implement the quoting metadata right, which is cared by all other
> > metadata reading.
> 
> Isn't that a TDX module bug though? Does the kernel need to handle it?

The kernel is already doing it that way for all other metadata, so I
think if you want a different way, you need justification.

> 
> > 
> > > I also tried putting it in
> > > init_tdx_module_extensions() but it looked worse to me.
> > > 
> > > But then KVM would just use tdx_sysinfo->quote.xyz. That looks much
> > > cleaner to me.
> > > 
> > > Yilun is this what you had in mind?
> > 
> > Yes.
> 
> Thanks!
