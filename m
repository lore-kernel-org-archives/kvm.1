Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797394191;
	b=WoyJ7XSu48Zc4qlv48tPKk/bUJyI2DGU6luXVLq0pkqU/EOrhIJ1HJP8yieCyE+z6qca
	 QQ+xaqeC/am7T5WtvaAIjeFGRMjhVTk+LsXDnc4GwqPJI/5SxP6ZLFDK17KH8TWEF+9Av
	 L/57juJAaJfGVcOUqCF96K4uODu+wiygYlELSYvonS6I0e124OABGwlE+FDm6ZxbRP+fO
	 j+KyB1wg9XVROXJJXxWdijxuSUwIR3b4oRl4wFSQJeQQpXNgge7QCg2cYYWTDhl2dnz+j
	 XgYbej5CxZM+s3sISz1p7GVZuXJMEXKveRLlcD6ds9SN79i5kY3S2MqbUOeTL1MggRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797394191;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=6kGKc4reMEawJzZKNddresUZtvYFI4VUFgtRhR1L2Q0=;
	b=DxrlNOkkpOr3zqwoQn5JeNFlmxd9e6N9awNwPoz/1rp7YEsG7MXZGe2KyiSsbrmGHMz6
	 509JhDPkC9G9aT7IklOT/henQX7Px00DRc/06fRBfy6shGkQNrOx/WuP7xtDfqM785fNR
	 CN7WliRxT9AG4RyAxgqWLE82M3GDIdnMLVz36ORv9E0II9+eivYBsZfxjar824fPYD4X5
	 suWZz3taGMQzyNRXgl0n33O8/Qb82rcG1v8mVIcuoTG2PBuJHDRoIOW4UoaSVx/TdMX3Q
	 FzJolbewH2Vumrbgab1uck1voeJ14oLaWQLZ78MbIVSlYACTRCilqvBZ/QUVkfgQ4oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aJUs980A;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 359EE606A31D;
	Wed, 16 Dec 2026 04:09:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 359EE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aJUs980A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797394191; x=1828930191;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=9CVojNm7kp7PlVZ6hOlKtRrPbDpXy35lhk0cwo+zkBE=;
  b=aJUs980AhWUFlHTxYdUYV+QcRBiuloAzhf1jo4/jNqm+C481X/xhG/a1
   6jjNqOjHvgpSq9OyQV+XggB4zK67PibUGcIW8CbHgZFVDcuiCOpp9re4Z
   dyZFSPCLYlxKJZQ7IQzUIKe2hS+8MpZN+gO/UM5kXNHcloFYmp0dnTMil
   0wkRzu4N3rtEFPFir9Ksb8w7zxYsM41q/Bc1MUENF6VRxvuQCIkYbNUxB
   UIq9wQn59tf6pVaQXJ4dqw2my4PVJsGAOIG80n3wM88Ck+rJTWVzbZYdH
   vNLek/pA8FlW4h/P4klFsp+oDp1zklvmQvjyOJKFtiIT8j0aPR0csH1uW
   Q==;
X-CSE-ConnectionGUID: DOskNJ/YT2i2XBT7Xz5BXg==
X-CSE-MsgGUID: ZN3yhRTBTN6kMD8bTINZ6A==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="697132"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="697132"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 20:09:51 -0800
X-CSE-ConnectionGUID: kdNRQrQcRCKbHARgOFVlbA==
X-CSE-MsgGUID: tNEdan+6QwuWaCU3dE0tDQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="17327581"
Received: from yilunxu-optiplex-7050.sh.intel.com (HELO localhost) ([10.239.47.46])
  by fmviesa005.fm.intel.com with ESMTP; 15 Dec 2026 20:09:46 -0800
Date: Wed, 16 Dec 2026 11:56:55 +0800
From: Xu Yilun <yilun.xu@linux.intel.com>
To: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>
Cc: "kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	"baolu.lu@linux.intel.com" <baolu.lu@linux.intel.com>,
	"Hansen, Dave" <dave.hansen@intel.com>,
	"iommu@lists.linux.dev" <iommu@lists.linux.dev>,
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
	"x86@kernel.org" <x86@kernel.org>,
	"Li, Xiaoyao" <xiaoyao.li@intel.com>,
	"dave.hansen@linux.intel.com" <dave.hansen@linux.intel.com>,
	"robin.murphy@arm.com" <robin.murphy@arm.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"mingo@redhat.com" <mingo@redhat.com>,
	"binbin.wu@linux.intel.com" <binbin.wu@linux.intel.com>,
	"kas@kernel.org" <kas@kernel.org>,
	"Tian, Kevin" <kevin.tian@intel.com>,
	"joro@8bytes.org" <joro@8bytes.org>,
	"will@kernel.org" <will@kernel.org>,
	"hpa@zytor.com" <hpa@zytor.com>,
	"tglx@kernel.org" <tglx@kernel.org>,
	"Gao, Chao" <chao.gao@intel.com>, "bp@alien8.de" <bp@alien8.de>,
	"jgg@ziepe.ca" <jgg@ziepe.ca>
Subject: Re: [PATCH v4 3/6] x86/virt/tdx: Add SEAMCALL wrappers for TDX I/O
 stack setup
Message-ID: <ayIMB+bbJw+jVQ4a@yilunxu-OptiPlex-7050>
References: <20261212035940.504658-1-baolu.lu@linux.intel.com>
 <20261212035940.504658-4-baolu.lu@linux.intel.com>
 <9d40ceb0-d7e2-4705-a7b1-8f1ba607e30c@intel.com>
 <732aae60-24d7-4425-8580-3411437ce315@linux.intel.com>
 <d6f53817380cf149684937097cc8b4d527464031.camel@intel.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <d6f53817380cf149684937097cc8b4d527464031.camel@intel.com>

On Wed, Dec 16, 2026 at 03:11:32AM +0000, Edgecombe, Rick P wrote:
> On Wed, 2026-12-16 at 09:26 +0800, Baolu Lu wrote:
> > > Wait a sec. Is this just a host "gift" of memory for the TDX module? We
> > > have an interface for that, no? Why does this need to be yet another one
> > > but IOMMU specific?
> > 
> > Yes, conceptually it is the same thing: the host gives pages to the TDX
> > module. The existing interface, HPA_LIST_INFO, describes discrete 4K
> > pages, while IOMMU_MT describes memory for one IOMMU using a different
> > format.
> > 
> > - HPA_LIST_INFO is a plain array of HPAs, one 4K page per entry. The
> >    kernel packs the list page's PFN and the first and last entry indexes
> >    into a register value.
> > 
> > - IOMMU_MT is a page with fixed slots. The first two entries describe
> >    the trusted invalidation queue buffers as "HPA | number of 4K pages",
> >    so they require physically contiguous memory. The remaining entries
> >    are HPAs of the metadata pages.
> 
> It seems pretty specific to this call. What is missing from HPA_LIST_INFO I
> guess is a way to describe physically contiguous memory chunks. And the the
> second part about the "metadata pages" could re-use HPA_LIST_INFO?
> 
> One of the issues with a "here is some memory" calls in general, is that the
> kernel has to know what each TDX operation needs memory wise. Normally
> allocators gets told what to provide and so they don't need to internally be
> enlightened to every callers need. They can just find out dynamically at
> runtime. But the back and forth of something like that might not great in this
> TDX case, in the extremes. So maybe not the best as a general solution.
> 
> A simpler halfway step would be to at least have a generic transfer struct that
> could handle *all* types of "lists of pages" needed by TDX. The parameters for
> each type of allocation could be in the SEAMCALL ABI docs. (for example x pages
> of order y) Then we could simply pass those parameters into a common allocator
> on the kernel side. Say we had something like the module update linked list of
> page arrays. A critical difference from today would be that we would not want to
> carefully pack everything into the smallest transfer page memory, or smallest
> number of seamcall registers. We would have something more generic and the cost
> of some transient extra memory usage.

I'm good that we first solve the concern of generic transfer struct.

> 
> So struct tdx_iommu_mt_param can be broken up into two registers that point at
> different page array lists.

Compared to "x pages of 4K", does "x pages of order y" have much use
cases? At least the kernel doesn't have helpers of this kind. So I doubt
if we really need to define an ABI like that.

TDH.IOMMU.SETUP is the only case that requires 2 pages of order y. As
the starter, can we just use 2 registers, instead of one register pointing
to one container page?  something like:

	rdx:	invalidation queue,		a page of order y
	r8:	invalidation queue metadata,	a page of order y
	r9:	other IOMMU metadata,		HPA_LIST_INFO

> 
> Am I missing anything?
> 
> BTW, why do we need to pass the order/length in the 'iq' array elements. The
> later patch uses a fixed value there. Is that a kernel choice or we are telling
> the module a size that it already expects?

It's the kernel choice, the vt-d allows variable IQ length configured by
software, as long as it's 2^N aligned. The module propagates the
flexibility to the host.

> 
> > 
> > In an earlier version, we tried a common helper to build an HPA list in
> > a page. It was dropped because the different formats and encodings added
> > extra complexity.
> 
> Yea, that was trying to make up for the lack of common TDX ABI on the kernel
> side. It did sort of prove the TDX module ABI should be able to be unified.
> 
> > 
> > I agree that the kernel-friendly fix belongs in the ABI rather than in a
> > kernel helper that papers over the two formats. It could be valuable for
> > the TDX ABI to evolve toward a generic interface for handing pages to
> > the TDX module.
> 
