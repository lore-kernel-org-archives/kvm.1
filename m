Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797928973;
	b=4lC6EO+kvJmH4qyUwwnYXf+96heDO3OCe8cMj1zBeNVxmbI9IpCEGOLpPlu/o18v86fs
	 gRrUetAPWpsWcywf63SdDlKzB6TCeak2ckTkeAf0vqSxwdj8kBIh8VPTcv6odAn+J6u/3
	 QxZ+qpbIbObP4OY3n3FfX43UrNxtlVA4uoEUjhR+AdoLs/YRhunshfDCK0/QoZ/Ev+jRU
	 +vhlKu0d5uqM74R+LxjE5Oeh6A/pf2yRFPOpeUn4xYed7vHmmyg7bmG4fm+ITnSFUfadw
	 t59D+w938DH9mbr37G8fi3vvcrXmoAFWMbzOvZibtJnfWmes/rODbrNEIhVND/rX60A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928973;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=QXfwTzDGXz7mmM5//vO3/ujG1dKS72ZOK7nvJLnld1I=;
	b=IjOLQ0YNi8MhD+tIP/v6JvL/K/c/fxQ0+Yen8zpEmhwFzFNtmC5kHuzb/QIHY0mDaE9y
	 T8zhtM8zOvEFdbe5WxRTzx88oa3A13mdPMQtG86Puf7ggTCkstZKGuuAfbce+qU9DiTvM
	 TLq5eJFnmzPiAY8E+xNhTIFXZP4PsVifS2uTnRVV8rEzcRrx1MWxL2TGDsXZTCxHB1FSP
	 kLA1yhAneED7zmTKDf4q/1igAOEQ2yi4uckCzAtxfmLSQXYEb0dzGVGZVVzdBotx6WxtE
	 nCMJnimXK0BIsA/sL++5ZGzOPyOaDI8t8HMfmwdLSNQAg552mx1tT63db+AzbyfUizw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=b4R1ciCX;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0E06606A333;
	Tue, 22 Dec 2026 08:42:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0E06606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=b4R1ciCX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797928973; x=1829464973;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=QXfwTzDGXz7mmM5//vO3/ujG1dKS72ZOK7nvJLnld1I=;
  b=b4R1ciCXcfx5lg/9qQEeKfj4WWG2DkDJAxXp+vPZbtp7wzkxSpHtFtMH
   G2lGF3QxrGpw7ZeEkktyMm75xGOP6efuFTJbM/kx5rDZVi+ENEqS8R9pF
   VLr+CiLBOLfxFX814GrGXa/6HXqxqReEon+z7CiKDqjuIZMgMFgugOwJ7
   /pbyBDFVRWW2tDjSiveCAGY6zNmbuEMvgHL3Fp+FxiH9NAhyod//DVIE5
   8K6MpC/mjDoCh+yUIc4qR0cawMdXCakIR8C/FmtCX869YhwU/3DjJYvLL
   8D9gNGqhhVeoqsXf0UIuKLj4kZf95XciJWbB7TXRp5T0pgUb6qyyAZOEB
   Q==;
X-CSE-ConnectionGUID: mBB+Uf7wQEOGIhwaltI08g==
X-CSE-MsgGUID: MuFC/8fES6GfPkFTuCOrGg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7054536"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7054536"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 00:42:53 -0800
X-CSE-ConnectionGUID: VBF0ub30TX+1txzPt8kbYA==
X-CSE-MsgGUID: 0j9IM54dSVuNWQbF1fDvyQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="19157481"
Received: from yilunxu-optiplex-7050.sh.intel.com (HELO localhost) ([10.239.47.46])
  by orviesa007.jf.intel.com with ESMTP; 22 Dec 2026 00:42:48 -0800
Date: Tue, 22 Dec 2026 16:29:05 +0800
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
Subject: Re: [PATCH v7 5/7] x86/virt/tdx: Make TDX module initialize the
 extensions
Message-ID: <ayo00SqfBYtGFQDI@yilunxu-OptiPlex-7050>
References: <20261222-tdx-module-ext-v7-0-712075981c3c@linux.intel.com>
 <20261222-tdx-module-ext-v7-5-712075981c3c@linux.intel.com>
 <820c0efc-e2b4-43ed-bba7-4b4140670c9b@linux.intel.com>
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
In-Reply-To: <820c0efc-e2b4-43ed-bba7-4b4140670c9b@linux.intel.com>

On Tue, Dec 22, 2026 at 01:21:30PM +0800, Binbin Wu wrote:
> On 12/22/2026 12:26 AM, Xu Yilun wrote:
> > Continue fleshing out the extension initialization process. At this
> > point the kernel has provided all memory and the TDX module is ready to
> > initialize the extensions on the memory.
> > 
> > Initialize TDX module extensions via TDH.EXT.INIT. This process takes on
> > the order of 100's of milliseconds, during which the TDX module loads
> > its internal extension image into this memory and builds the execution
> > environment. Once initialized, those add-on features can use their
> > SEAMCALL leafs normally.
> > 
> > Note that TDH.EXT.INIT builds all configured extensions. The SEAMCALL
> > leaf fails if any extension fails to initialize. The kernel does simple
> > error handling: just fails the whole TDX initialization on any error.
> > This aligns with the kernel's expectation that all configured extensions
> > are essential to TDX runtime. If a nice-to-have extension appears in the
> > future, this can be revisited. A potential solution is to have a new
> > metadata field indicating which extensions get enabled/failed, then the
> > kernel decides whether to continue or abort.
> 
> Nit:
> The last sentence, is it a speculative future design?

Yes.

> If so, I don't think it's necessary to have it in the changelog.

Agree. I thought it's nice to mention it so that people can discuss on
the future plan. Let me put it under '---'

> 
> > 
> > Signed-off-by: Xu Yilun <yilun.xu@linux.intel.com>
> > Reviewed-by: Xiaoyao Li <xiaoyao.li@intel.com>
> > Reviewed-by: Tony Lindgren <tony.lindgren@linux.intel.com>
> > Reviewed-by: Adrian Hunter <adrian.hunter@intel.com>
> > Reviewed-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
> > Reviewed-by: Rick Edgecombe <rick.p.edgecombe@intel.com>
> > Reviewed-by: Nikolay Borisov <nik.borisov@suse.com>
> 
> Reviewed-by: Binbin Wu <binbin.wu@linux.intel.com>
