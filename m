Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796969946;
	b=N9CCd3PvaNv4Zvdunx/y0uxoqL7kjhGNurC2bJBqtuAW3SjrJu5dVCwdi/BC8+39oRGu
	 /PVJRptVNS9OBiw75LcEIcUQ7xzIL8PgM+zj+AXT6dGPwaB4v1xjCxqOyMGDPmmq71PYX
	 F1kN02if29lR9ZTq5qDqaANRdlKXEazBcaQoBWjM2Gkm1AeerSNnjk+iG7Fi0sR1d6fsm
	 o44WY4CqSiKOK76B2MOwewwhOmhpIxArfoiWmgk8VzofdY4nzZ8tUUQUEiTmL6VZs+Bvi
	 oukrbaQQ+O9sjk14ET9fNg313YcJ93sSC2OwPGpMDmsiGdkx4rlEAm+bEPKYy2baHyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969946;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=HhZszRPimR3U0YwMTYLKgJWNHYOFoQ+Uv7KuL0drK1o=;
	b=F3lWX7tsmt6KjIT8Vegz5pPOmxamFrOSkukiCr7SSO0RK1iW1bZ3gglXolB5xKQLFJuh
	 QsuIwsS+UeD3YQ0LR4j1ymjE1SnU/3x1J3uzWKcLVy7KvEeLTEjwxDy4DM2PxnTYJ5pkv
	 te4IXqmjbzbkgT4/VtpNC736Zqf6nwPYedQa6azQZigd2VB+FnYnvJoZAegGl2Yyellso
	 hoFa3cqRn2p22QlJ0YHh6J2Au660QueTF5BnUXfTJhHVj23zudBVqEGms7/Zb2e/Sws0O
	 3pUGf0UTFQ7A2AzxXgst3R7afrFsZtL2LafhUTCQdKwvVEUvr4RA10IKK0Hz+oNOEvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EfWnTrsG;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B032E606A690;
	Fri, 11 Dec 2026 06:19:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B032E606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EfWnTrsG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796969945; x=1828505945;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=HhZszRPimR3U0YwMTYLKgJWNHYOFoQ+Uv7KuL0drK1o=;
  b=EfWnTrsG2pf8qkQYOtgrATNZSEA1BkcsoD3Ty5U+IWo34h3oTjKRpH4s
   2MxVdKiU2lQ+7rtrKUyNAl3IklG4AZCpSj73LQgeduvYcv0e4CSyPxtmm
   AHFfae69ddloLUiMTVCqyPFVscMVnXUIKIe4EOrjpAQVGNSYDC8YVEqN2
   orqAn2GZrA1Um3emIgT0N497hChwkjn3vngJ9nhen53I/UhX6rYrzamEd
   u+0zljzQ8zbrYgi6YNOK3rlxu7jhVcIclFIZq2Q7v37RX0/jYQ6WhfPzy
   hplAiHfrtLctqAf+S9wg8wdxi9UBjkhESsZ1u3hfbnzsAUcTfVFDc+7I+
   Q==;
X-CSE-ConnectionGUID: RGZ2i6xnT+aHxKgOdeKQmQ==
X-CSE-MsgGUID: DGORkrq6SaG8IpfBl3ng3w==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="6005594"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="6005594"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 22:19:05 -0800
X-CSE-ConnectionGUID: E7z9r6jVQCGON9jUHhEDfQ==
X-CSE-MsgGUID: wljxBEpIS2Gfv9ta+1h6Vg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15827693"
Received: from yilunxu-optiplex-7050.sh.intel.com (HELO localhost) ([10.239.47.46])
  by fmviesa005.fm.intel.com with ESMTP; 10 Dec 2026 22:18:59 -0800
Date: Fri, 11 Dec 2026 14:06:50 +0800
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
Subject: Re: [PATCH v6 3/6] x86/virt/tdx: Add extra memory to TDX module for
 the extensions
Message-ID: <axuS+oaQwb/gaoXY@yilunxu-OptiPlex-7050>
References: <20261202-tdx-module-ext-v6-0-f6d8510fe498@linux.intel.com>
 <20261202-tdx-module-ext-v6-3-f6d8510fe498@linux.intel.com>
 <f907a639-904b-4d72-b603-2925f5ac8bd9@intel.com>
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
In-Reply-To: <f907a639-904b-4d72-b603-2925f5ac8bd9@intel.com>

On Thu, Dec 10, 2026 at 06:50:02PM +0800, Xiaoyao Li wrote:
> On 12/2/2026 12:43 PM, Xu Yilun wrote:
> > The TDX module needs memory to build the extensions. The TDX
> > architecture implements the extensions in such a way that they use the
> > memory outside of SEAM range, so the kernel should add the memory
> > upfront at initialization time.
> > 
> > Introduce a new memory adding process backed by a new SEAMCALL leaf
> > TDH.EXT.MEM.ADD. The kernel queries TDX module how much memory needed,
> > allocates it, adds it to the module, and never gets it back. Note that
> > the initial implementation can't work with DPAMT. A subsequent patch
> > ensures these 2 features can't be enabled simultaneously. This doesn't
> > break bisectability because the extensions remain inactive until some
> > subsequent kernel change enables an feature that uses them.
> > 
> > The TDX module accepts the memory in the form of an HPA array. This
> > array is passed via a single 64-bit SEAMCALL leaf parameter, which
> > encodes two values: the PFN of the container page holding the array, and
> > the number of entries in the array. Create a helper to encode this
> > format and name it after the TDX module term: HPA_LIST_INFO.
> > 
> > TDX module extensions consume tens of megabytes memory that will never
> > be returned to the host. Use contiguous page allocation to isolate these
> > large blocks entirely. This is a simple way to avoid permanent memory
> > fragmentation: requiring the full size to be contiguous is more
> > expensive than needed but should be good during the boot time. Print the
> > allocation amount on TDX module extensions initialization for
> > visibility.
> > 
> > The TDX module provides a metadata field "required_pages" to indicate
> > the required memory size. This metadata is meaningful only after the
> > add-on feature configuration. Don't read and cache the metadata in
> > tdx_sysinfo. Instead read it right before allocating memory for the
> > extensions, when it is guaranteed to be valid.
> 
> It doesn't explain why the extensions needs to be enabled. It's for add-on

I added a opening line to for the connection of add-on features & the
extensions:

  Start the extension initialization process to support add-on features
  that depend on the extensions.

  ...

> features right? If so, ...
> 
> > +static __init int init_tdx_module_extensions(void)
> > +{
> > +	if (!(tdx_sysinfo.features.tdx_features0 & TDX_FEATURES0_EXT))
> > +		return 0;
> 
> ... seems we can add a check like below?
> 
> if (!get_tdx_usable_addon_features0())
> 	return 0

No, we don't have to. The following steps handle the case well. We even
asked for a TDX module change to ensure TDH.EXT.INIT play well with no
add-ons. Let's keep code minimum.

> 
> > +	return tdx_ext_mem_setup();
> > +}
> > +
