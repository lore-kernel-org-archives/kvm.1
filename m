Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797579705;
	b=ZwliMEx/Oi07SvAat4yh13QpxbOyMO426K9o/JPMSk7GzQXkBcpZuQCHxzQq4MxynsE8
	 FWJCfL24byPo2z8kcrQTnNBrLC0imNmufrvJ7MN1HMNvlMtbzNpGkURVpIOPQe0XjaWr2
	 nTxavJkPYi0wnK2S52vRbUQcwX6Q4GK6hWVzEqE3D+hMR4IuQFrpzGFFvh9wIAgDvtlyA
	 AQ7Ue/fOMZwbI/TiwVtT0ua5kO5iGvxqoGkE8pQ6vhII74ZFUF9bB2EnpOJkxPnAgBzEk
	 hqf8btNbbNmlvRqLdVVlSvefrKbTaJKtqBJX/hI63V9Q207l6evl1NWEB7BANCVk1/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579705;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=I1QljOe1YnOhIcbBHh4abO1zEAIsltH2FNA4ZOaT9YU=;
	b=ntxAx7teFDAWEw/cBfWXEKGRLTKDIbJIk34i/oI9tHYLr68O62fz8+qe9OoLelkjhUVY
	 6+xTuCOC6L97DMzZNLPmDwU8aP60pIFFf2l9zWIOZUBj379NNHwBzuOMIzB7goqZL9Jmj
	 55eX7trxbPyzsABHmvZxckni+SD51IH4jUtCYnhOQuTDJC7dKy9h4V88vP0y2ITipmoH9
	 qoNQ7e/AP6CGLcoiFAHqc5+XNjD16nFGf/6/P7wAkAgPPIH8ZOIb8ikW6aaGIw9pyd1r+
	 yYI8VqpD7vpD03IaifRgpIrm+LTv8Btoce7aLJip07L8KMOZMih9GmJsWCR48LWF5WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YqKXqJRH;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B8BD606A688;
	Fri, 18 Dec 2026 07:41:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B8BD606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YqKXqJRH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797579705; x=1829115705;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=x+jphXYhu+J/eeE8U6mkOuXMfssna/jotLhZUIUHTvQ=;
  b=YqKXqJRHnHOqBQpUkZa/5ZA6DE5dn9CYT3C+inJ/5FUVqHVF0UuZ7wUQ
   MjzLOhu0E+/0fHglQhaBqMEfyi+eMC/LuOO8XwhCJVUCYSZ2KJCatKRPs
   g+DQzXfksYWU6BC42jQejrhae42f+KVbcrCR5oLTmj6ZdgublPmLcgjyY
   OtY+0PcHr1LsJ46M3UsThyazccen/9USZb59aBG496dKX+TZIa5JP5W4C
   GaRgkqalXOdziAvv4b0TeJIPoE93sSmOto3bUiCUkkjbAEeApjAZyRa9+
   +5Dn9SJ1ablANOoPiMND1TUqgLELsj+VHl+1vsFzGC3YcL0aOFJ12nmOM
   A==;
X-CSE-ConnectionGUID: +6/PsREGTW2ZPj071ZQ+Bg==
X-CSE-MsgGUID: 7n57KwZoROCAVo+9sVik4A==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="183376"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="183376"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 23:41:45 -0800
X-CSE-ConnectionGUID: V24G9q2qRTGFoc3C4HyJ/Q==
X-CSE-MsgGUID: 3oC0UXSAQ1mmrocfV22gYQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18191226"
Received: from yilunxu-optiplex-7050.sh.intel.com (HELO localhost) ([10.239.47.46])
  by fmviesa009.fm.intel.com with ESMTP; 17 Dec 2026 23:41:40 -0800
Date: Fri, 18 Dec 2026 15:28:31 +0800
From: Xu Yilun <yilun.xu@linux.intel.com>
To: Dave Hansen <dave.hansen@intel.com>
Cc: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>,
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"x86@kernel.org" <x86@kernel.org>,
	"kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	"Li, Xiaoyao" <xiaoyao.li@intel.com>,
	"dave.hansen@linux.intel.com" <dave.hansen@linux.intel.com>,
	"baolu.lu@linux.intel.com" <baolu.lu@linux.intel.com>,
	"Hunter, Adrian" <adrian.hunter@intel.com>,
	"tony.lindgren@linux.intel.com" <tony.lindgren@linux.intel.com>,
	"kas@kernel.org" <kas@kernel.org>, "Xu, Yilun" <yilun.xu@intel.com>,
	"artem.bityutskiy@linux.intel.com" <artem.bityutskiy@linux.intel.com>,
	"nik.borisov@suse.com" <nik.borisov@suse.com>,
	"Mehta, Sohil" <sohil.mehta@intel.com>,
	"Duan, Zhenzhong" <zhenzhong.duan@intel.com>,
	"Gao, Chao" <chao.gao@intel.com>,
	"Fang, Peter" <peter.fang@intel.com>,
	"Maloor, Kishen" <kishen.maloor@intel.com>
Subject: Re: [PATCH v6 4/6] x86/virt/tdx: Don't enable any add-on feature
 when DPAMT is on
Message-ID: <ayTgn9RSsZr70OHT@yilunxu-OptiPlex-7050>
References: <20261202-tdx-module-ext-v6-0-f6d8510fe498@linux.intel.com>
 <20261202-tdx-module-ext-v6-4-f6d8510fe498@linux.intel.com>
 <c9b9bb654c2f72cafa27cf539b7ba99c929652f2.camel@intel.com>
 <ayOvFD6WGHvsjFMH@yilunxu-OptiPlex-7050>
 <44e37a60-3bee-4411-a097-3baf60e81ed7@intel.com>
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
In-Reply-To: <44e37a60-3bee-4411-a097-3baf60e81ed7@intel.com>

On Thu, Dec 17, 2026 at 06:15:45AM -0800, Dave Hansen wrote:
> On 12/17/26 01:44, Xu Yilun wrote:
> >     Like other memory handed to the TDX module at runtime, the TDX module
> >     tracks extension memory with the PAMT. Moreover, the TDX module manages
> >     this memory as a list of 4KB pages. This means when Dynamic PAMT (DPAMT)
> >     is enabled, the kernel needs to provide DPAMT backing memory to cover
> >     the extension memory it gives to the module.
> 
> The 4k detail is going a bit too far. Point to Documentation/ if you
> think someone would care.

OK, I think everyone is pretty familar with the DPAMT rule. I'll drop
the 4k detail.

> 
> Also, a nit. The Documentation says:
> 
> > Dynamic PAMT is an add-on feature that allows a VMM to dynamically
> > allocate the part of the PAMT which tracks 4KB pages. This reduces the
> > amount of memory that TDX consumes while TDs are not in use.
> 
> Calling DPAMT an "add-on feature" is unfortunate because that
> nomenclature is used in this series for TDX Module Extensions which are
> a _very_ different beast.

Agree. They are different. The separation makes it easier to refer to both.
Since we are adding a cmdline param for DPAMT, let me call it 'an optional
feature'.

> 
> Second, the doc talks about TDs being in use or not determining how much
> PAMT memory is needed. That needs a tweak to be consistent with
> extension memory.

OK, how about I add an Documentation patch in the end:

----8<----
-Dynamic PAMT is an add-on feature that allows a VMM to dynamically
+Dynamic PAMT is an optional feature that allows a VMM to dynamically
 allocate the part of the PAMT which tracks 4KB pages. This reduces the
-amount of memory that TDX consumes while TDs are not in use.
+amount of memory that TDX consumes while TDs or some add-on features are
+not in use.
