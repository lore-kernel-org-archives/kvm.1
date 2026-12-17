Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501490;
	b=Pn+Ya0sAKq2oa2u1ZJe81md3HqPr3Rls3szQH8JIwpxL0LOUlMzOpXfuGFwBQsVufttv
	 irVb6LdGJLtOtg9D5qcak0AiYMd9AFa8oyaX/oRDTuqz0hfkpw87CR6IRmzVwTid4OexM
	 OLD6m/J51FnwEpYojnSjHEV7w5+DAlIY1eMKQEyg2SuFb+MSlz+YdgVVNiUNtlbpUgRXQ
	 CAqoKFoKbO98jhB0nmmutgKAx3qO5SYin8t7tKQUsNInTZZYb0dz95yWIOWoDN+x77hI/
	 4s1+zieBglGebAgWhDIICwqcfeAbkO5aB3hW/2GIXfb0SzB/MVK7+RQouFXwQAzY6mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501490;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=owKnw823MAJuOa5xEwGSSLsROWebfyoNOWCVvilG0pY=;
	b=T9GzAFxcq8LVXWO01FCA1XTTcple86e0hQ/YTwHDYvlIhPapVu6nLy/P4tShhS4yIUt2
	 a6Fv2/3O44PBJcc0wIihAAEK30Zr7JjQWSjNBsiNkthjqpf6d0TF3YxDwFDWYxUgQWllZ
	 LtnbDhsFlTe7j4/U9niN5E995TMhgtW05jrrtTnbucQPwC1wltyF0uvcS4na146hVj2I1
	 rzSWNDBMDIUsW3LJL+wfR/LrZ+CXFzWI3weNF/KUeWrBh9haaQx0FvzeOpwXFEyl763bU
	 XhpuYFrPa8bOoHMVyvL3tQGZHzHRzPnVQlv1mJpOVh5s4I8YWiZt5XeYiOer2MKHnkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LHWpZruk;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EC88606A31D;
	Thu, 17 Dec 2026 09:58:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EC88606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LHWpZruk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797501489; x=1829037489;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=bt7EN8VXR1zQK1lUg0auNDTEX5E4nGxPkCsDNN3lkGc=;
  b=LHWpZrukJ2HqhiZcJoQHXsu36AoxX6xRbtFjqKSIQExHjQJ2Jx2+4dfh
   bFM6QLxZKwY4NX1HYLat/Ekj+winAt6OaVQIwAQYDUNkVS5jiOi2vFzxQ
   JuSogljd4FOZleX16TOx1JGfC3cQPwYUcJQuzUp7kghlfBbJS1ZN2oRMu
   +CbSPAf5EpFdsvuHM5LTK/MTpauiPOx8eo90r3o6j5/a5LVGFjgQt7kPo
   Eo5xcwkk8MTi49a/oaTJR4AuCF9c41dkX0IliPDOC0zNsp4HXCDIJAuFN
   jDjCreA+qG5hQiBAF6F683HuLouL8XEnTBiCPM30Z9a3Oc9J4jo1b9m2f
   A==;
X-CSE-ConnectionGUID: s+09xo94SaKceqS6lNbUPg==
X-CSE-MsgGUID: 31l8+od1SZuDiwIER0ojXA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="1377889"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="1377889"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 01:57:57 -0800
X-CSE-ConnectionGUID: 5/wiF4/jRjqowJxd/j2SFg==
X-CSE-MsgGUID: 8ftBmKOmRyqTsVM3jCtMIg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17493528"
Received: from yilunxu-optiplex-7050.sh.intel.com (HELO localhost) ([10.239.47.46])
  by orviesa008.jf.intel.com with ESMTP; 17 Dec 2026 01:57:54 -0800
Date: Thu, 17 Dec 2026 17:44:52 +0800
From: Xu Yilun <yilun.xu@linux.intel.com>
To: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>
Cc: "linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"x86@kernel.org" <x86@kernel.org>,
	"kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	"Li, Xiaoyao" <xiaoyao.li@intel.com>,
	"Hansen, Dave" <dave.hansen@intel.com>,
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
Message-ID: <ayOvFD6WGHvsjFMH@yilunxu-OptiPlex-7050>
References: <20261202-tdx-module-ext-v6-0-f6d8510fe498@linux.intel.com>
 <20261202-tdx-module-ext-v6-4-f6d8510fe498@linux.intel.com>
 <c9b9bb654c2f72cafa27cf539b7ba99c929652f2.camel@intel.com>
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
In-Reply-To: <c9b9bb654c2f72cafa27cf539b7ba99c929652f2.camel@intel.com>

> Change looks good. But there shouldn't really be much needed to explain this
> patch. I think the only things to know are:
>  - extension memory needs pamt backing
>  - Skip supporting the dpamt combo for simplicity
>  - Not enabling any extensions prevents needing to add any memory for them.
> 
> It is sufficient to understand the change I think? How about something like this
> for a log then:
> 
> x86/virt/tdx: Don't enable any add-on feature when DPAMT is on
> 
> Like other memory handed to the TDX module at runtime, the TDX module tracks
> extension memory with the PAMT. This means when Dynamic PAMT (DPAMT) is enabled,
> the kernel could need to provide DPAMT backing memory to cover the extension
> memory it gives to the module.

I want to keep the 4KB page statement for DPAMT.

> 
> Simplify the initial implementation of extensions by skipping that DPAMT
> maintenance work. Just don't enable any TDX extensions when DPAMT is in use,
> which is currently whenever supported. Rely on that the TDX module will not
> request any memory for extensions when none are configured and just force the
> supported list to zero in that case.
> 
> Don't worry about bisectability because the extensions can't
> be enabled yet until some subsequent kernel change enables a feature
> that uses them.
> 
> ---
> Please consider edits. It was just a quick attempt to cut it down.

Generally good to me, thanks for writing up the log!

Edited a little:

    Like other memory handed to the TDX module at runtime, the TDX module
    tracks extension memory with the PAMT. Moreover, the TDX module manages
    this memory as a list of 4KB pages. This means when Dynamic PAMT (DPAMT)
    is enabled, the kernel needs to provide DPAMT backing memory to cover
    the extension memory it gives to the module.

    Simplify the initial implementation of extensions by skipping that DPAMT
    maintenance work. When DPAMT is in use, just don't enable any TDX
    extensions so that the TDX module will not request any memory of this
    type, avoiding DPAMT-missing errors. For simplicity, force the supported
    add-on feature list to zero in that case.

    Don't worry about bisectability...
