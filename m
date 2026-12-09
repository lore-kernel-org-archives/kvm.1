Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796797735;
	b=HtDQ1DfYNH5GqKEBLZHWZLXoFqmk0CmV04mSs/+reMJpM6xoStwf+en4Fhsb3zm+3m5m
	 wQVCeyPxKSweDh65+nLbl8YqF3hzoufsrlqEcEU8/ayA++Dh0mnEH07RbEDemT7NY1Xwn
	 /8BDZfEuwgxNU+8WS7VMeDPB1sggzMK9zHcS3MpI2x7dPWQB7ikNnMQOmPKd5lLEqLmlf
	 5xQEftNI2Mo7tAx4qVFGom7U4LAsQ6ihkVzSOaGRh3JCK2Lc5GBi4CmAAOZVSlk7wlT9g
	 DE9nFa0zJPAqeOsGK3M6nVeuub0GiLVFOmCf3L+1W5gsuSGolfevHYmlwD72hYonlsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796797735;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=JfzUyE01vLX57aiW+ffqQlbq6QG2R5mvSBsiM0VptMM=;
	b=FCZydYwtX5ofSPj/kWhqw3P/cWOjr+UbrKUTLg24fFpg6pSJT2ryoffvRlh+b8Tgz1l8
	 3cod5TlNf8KvA3CNNBIB1M2mEEARJMvR01rThZYhbNBKWLameK9G/Mehsmj/Q2kF97K1Z
	 I/I+Dhv1duJtwq/n/V49wftBooQbxHI18EN57mUnFqnU5+dyAvBy4slIKZjI0gBm8dyIY
	 XlUt+prMSYyHnAEne8eGxHEekLCaCDMu8DmYPvltCBJY/n+ypXmKRHV3tmYLrTqXgntiV
	 sBRMvN8RW7DVZK4dUxgL3b5x7UfQtboDDIpNaAfOXC9wUBxALLsy1eG5ctlyARA8ONQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JZCuGgQn;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE780606A31D;
	Wed,  9 Dec 2026 06:28:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE780606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JZCuGgQn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796797732; x=1828333732;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=kshWlnDR78rJiRc3dGvH7Vn4xaR/vXE1+Fv9uFwXHIU=;
  b=JZCuGgQnXZ32xbFipWVnPE+AbaQ1K42Ty0IrgNxIKvnwvLyzMhE6Tx0B
   L/6cjtOHjFWpctGKNkuLrvOACQupwoRx2C2ZH8Gf1Ch+1cwWaXZzz6P8M
   DrI/tz/q/hLm4PgQIzVa37FDGOmu6psIUURKgx/+fMNdaw6uf0U8wwZI0
   9J5DrWsM2i61/PJ/C7NyJ/PvAdi25g3n1z7EOJrz/gT47ZxdXxFfiMu5e
   HVxiRlSbA/wG3PTpbfCI/IPYGjPaB6kiBs82vrUfwKGCT2UcZcYbEBS06
   BKOZiWWzde/8Ur8PRVG44BnZ252IxPeBLpRKV3iYeiF0iyBHzbJp7OMsl
   g==;
X-CSE-ConnectionGUID: jkqhzQF8TvuiBSDuEg8KVQ==
X-CSE-MsgGUID: sFNiWYqDTumUfHZn/KxuQw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="290847"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="290847"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 22:28:51 -0800
X-CSE-ConnectionGUID: XddnYp3jS+i81pgEg8rxCQ==
X-CSE-MsgGUID: v+vADlmvQiCd2r+lt3reHg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15200155"
Received: from yilunxu-optiplex-7050.sh.intel.com (HELO localhost) ([10.239.47.46])
  by orviesa002.jf.intel.com with ESMTP; 08 Dec 2026 22:28:44 -0800
Date: Wed, 9 Dec 2026 14:16:51 +0800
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
Message-ID: <axjyUydxAk+mGLli@yilunxu-OptiPlex-7050>
References: <20261204182022.324230-1-peter.fang@intel.com>
 <20261204182022.324230-3-peter.fang@intel.com>
 <axe0r5ICpmAG9ILA@yilunxu-OptiPlex-7050>
 <axg9wNKRALLGTS9J@intel.com>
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
In-Reply-To: <axg9wNKRALLGTS9J@intel.com>

On Tue, Dec 08, 2026 at 09:26:24AM -0800, Peter Fang wrote:
> On Tue, Dec 08, 2026 at 03:41:35PM +0800, Xu Yilun wrote:
> > > +/*
> > > + * Read the TDX module's quoting capabilities.
> > > + */
> > > +bool tdx_quoting_enabled(u32 *max_quote_size, u16 *num_sessions,
> > > +			 u16 *num_threads)
> > 
> > Is the function wierd? The name reads like a supported or not query, but
> > it does "Read the TDX module's quoting capabilities".
> 
> Good point... How about something like tdx_get_quoting_capabilities()
> (since there is already a tdx_get_capabilities() in KVM) that returns an
> int?
> 
> > 
> > And why we need this helper, can't the user just call
> > get_tdx_sys_info_quote()?
> 
> tdx_global_metadata.c is internal to core TDX, so there needs to be some
> type of wrapper around it I think.
> 
> > 
> > > +{
> > > +	struct tdx_sys_info_quote sysinfo_quote;
> > > +	int ret;
> > > +
> > > +	/* All usable add-on features are enabled at TDX init. */
> > > +	if (!(get_tdx_usable_addon_features0() & TDX_FEATURES0_QUOTE))
> > > +		return false;
> > 
> > IIUC you want to know if quote is enabled, but previously we use
> > 
> >   tdx_supports_dynamic_pamt()
> >   tdx_supports_runtime_update()
> > 
> > A difference is that quote is an add-on feature that needs to be
> > explicitly enabled. But now we enable all add-on features that kernel &
> > the module both support, then the following pattern still works:
> > 
> >   static inline bool tdx_supports_quote(const struct tdx_sys_info *sysinfo)
> >   {
> > 	return sysinfo->features.tdx_features0 & TDX_FEATURES0_QUOTE;
> >   }
> > 
> > My preference is, we don't introduce more concepts to TDX feature
> > drivers, e.g. supported and enabled, supported but disabled, ...
> > 
> > And if you want to mutual exclusion with DPAMT:
> > 
> >   static inline bool tdx_supports_quote(const struct tdx_sys_info *sysinfo)
> >   {
> > 	if (tdx_supports_dynamic_pamt())
> > 		return false;
> > 
> >         return sysinfo->features.tdx_features0 & TDX_FEATURES0_QUOTE;
> >   }
> 
> I see. So if I use tdx_get_quoting_capabilities() as the exported
> function, would you still prefer that I add tdx_supports_quoting() with
> the DPAMT check inside? So something like:

I think the tdx_supports_xxx() always helps us prevent the ongoing code
being touchable until full supports done. So I prefer we have it.

> 
> int tdx_get_quoting_capabilities()
> {
>         if (!tdx_supports_quoting())
>                 return -ENODEV;
>         ...
> 
>         return 0;
> }

How about:

 int tdx_get_sysinfo_quote(struct tdx_sys_info_quote *sysinfo_quote)
 {
	if (!tdx_supports_quoting(&tdx_sysinfo))
		return -ENODEV;

	return get_tdx_sys_info_quote(sysinfo_quote);
 }
 EXPORT_SYMBOL_FOR_KVM(tdx_get_sysinfo_quote);

I feel bad that the following patches enforce the callers to prepare &
input 3 variables but they only use 1 or 2.
