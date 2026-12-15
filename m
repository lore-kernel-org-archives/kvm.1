Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351746;
	b=zprSstczHD1o6EJTwFzBXioIu6s4lZMNW1CVM+/k3H2lD+t8QlBsJ3uDnPuS1x5T+j/y
	 DCTH6aGIgnNRw08W0iMNWG8W7xgBDmPe353d1otqNUtaeKWi6CqxzF47S7kAxvlRA1ORG
	 MTstp33CQF+L/kOJNKwaWmSWR8GON25thx2jwC7dcvFt4nFZowLiUrlMvy5InOLhzwnF1
	 9EO3/0rczUBwXruRRdlLO2j+hnrIy5iga0IscnbsKWhp4nMKAjcMXshUOS+4UrSk4ySzr
	 2SKY+a/Ur3ZXtVHrNad6zuoKgNA1NxrBxZHsqXUXRyBV4fpIHCOeHgVAQ6SxTv9G5WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351746;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=TE5bSchntGnw4A1de66U7uk96F2XGPLRD54f1wiJX8E=;
	b=hmxf/V53urisMduvc4esrhXkuqa+9nODQraAg//WUgGD81Mn0iIAm2YFgaNbAkpKCfWa
	 UetrYTHhEGcgHftqpTCsLVBO88R7YnJcN/CdWRpODUYtS9pBDHp7qC04BFJVZW31OtLRO
	 YZGf9ntu51Wn1yPzFjweaeFNS6UggcXYncGaU+5r9aAFQkhltBsl+er4Id6LOXSNUjUxp
	 aoOf/xJbcJJk01+tGUANyXHgu/Y2F8M77BFyAW5NQhEE67eddUC8WcvG87JqxncIio0z0
	 ksm9K77W6JubSRfCtMOMIZcd46zsCDYZ3eTECL1aeL9sT9U2MVU92ZoHImfh6xg2Tbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=X5yQUfk5;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 899D2606A31F;
	Tue, 15 Dec 2026 16:22:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 899D2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=X5yQUfk5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797351746; x=1828887746;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=TE5bSchntGnw4A1de66U7uk96F2XGPLRD54f1wiJX8E=;
  b=X5yQUfk52bzzRMjSKl82UD/4SUfpC6dFtnjmj2nlmnpP4OdvLOE/NsXh
   ODeNW3yJFCEgsEeBBXhpks0aTFCYhm1YAKZUk1/UKOAoM20T/co7e74xx
   Ezcr+RLLmG5ew9D1+pXIFA5WJlaINEI6Lys7413piq5KBBcwo74wzS8wq
   ihxJSbiZ+NagWNo4YwY2sNwmmhm9ALeoM38wxFiL2zWNcXIRE+a4lyI0i
   MpKqYbt6SbawG4GtJngvgbuaQiMUEZ4M7TxedJuUnHps8MrDv1s5yhZuD
   DEExR7CnxExZXf8zocQfEh7q1DKYANc/x3fDfl116jAXRSHWi6wxkJKKv
   Q==;
X-CSE-ConnectionGUID: 8kQ3Tg3qRS6OChXqp3oJwQ==
X-CSE-MsgGUID: B4IJivKaR86Fb1P1sZddZQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6305727"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6305727"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 08:22:25 -0800
X-CSE-ConnectionGUID: 00G7wZQUS9qUK0swVWF7BA==
X-CSE-MsgGUID: rI5PKuKzQbm/n3B7iz/d2w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="17540509"
Received: from yilunxu-optiplex-7050.sh.intel.com (HELO localhost) ([10.239.47.46])
  by fmviesa006.fm.intel.com with ESMTP; 15 Dec 2026 08:22:20 -0800
Date: Wed, 16 Dec 2026 00:09:34 +0800
From: Xu Yilun <yilun.xu@linux.intel.com>
To: Chao Gao <chao.gao@intel.com>
Cc: Xiaoyao Li <xiaoyao.li@intel.com>, x86@kernel.org,
	linux-coco@lists.linux.dev, linux-kernel@vger.kernel.org,
	Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Dave Hansen <dave.hansen@linux.intel.com>, dave.hansen@intel.com,
	kvm@vger.kernel.org, yilun.xu@intel.com, sohil.mehta@intel.com,
	adrian.hunter@intel.com, kishen.maloor@intel.com,
	tony.lindgren@linux.intel.com, peter.fang@intel.com,
	baolu.lu@linux.intel.com, zhenzhong.duan@intel.com,
	artem.bityutskiy@linux.intel.com, nik.borisov@suse.com
Subject: Re: [PATCH v6 1/6] x86/virt/tdx: Move TDH.SYS.CONFIG operations into
 a wrapper
Message-ID: <ayFmPp4EQT5jaYGf@yilunxu-OptiPlex-7050>
References: <20261202-tdx-module-ext-v6-0-f6d8510fe498@linux.intel.com>
 <20261202-tdx-module-ext-v6-1-f6d8510fe498@linux.intel.com>
 <698e7497-e265-4350-8a10-f4b3332a1e01@intel.com>
 <axuITDpLtPEF4qTV@yilunxu-OptiPlex-7050>
 <6e58b379-5edb-40b4-8935-45c885bfa473@intel.com>
 <ayCu6u5YJCwVhtlP@intel.com>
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
In-Reply-To: <ayCu6u5YJCwVhtlP@intel.com>

On Tue, Dec 15, 2026 at 11:07:22AM +0800, Chao Gao wrote:
> On Tue, Dec 15, 2026 at 10:08:51AM +0800, Xiaoyao Li wrote:
> >On 12/11/2026 1:21 PM, Xu Yilun wrote:
> >> On Thu, Dec 10, 2026 at 06:27:48PM +0800, Xiaoyao Li wrote:
> >>> On 12/2/2026 12:43 PM, Xu Yilun wrote:
> >>>> A follow-up case comes as the TDX architecture has introduced a new
> >>>> variant of TDH.SYS.CONFIG by adding a new leaf version for it.
> >>>
> >>>> The host
> >>>> must select the version to call based on what new features are supported
> >>>> by the loaded TDX module.
> >>>
> >>> I think this statement is incorrect. The leaf version is selected based on what
> >>> features the kernel wants to enable not what new features are supported by the
> >>> TDX module.
> >>
> >> This is a heads up for future changes, so I want to be concise here. Let
> >> the next patch discuss the details.
> >>
> >> Maybe the 'must' confuses people? Let me delete it:
> >>
> >>   The host selects the version to call based on what new features are
> >>   supported by the loaded TDX module.
> >
> >If you want to be concise. I think it needs to be something like:
> >
> >  The host selects the version to call based on the new features it wants
> >  to enable and whether they are supported by the loaded TDX module.
> 
> How about:
> 
>   Selecting the version will add another branch, like the DPAMT one.
> 
> How the kernel decides which version to use doesn't matter in _this_
> patch. What matters is that there will be a new branch, which hurts
> readability if it is also open-coded.

Yeah, agreed.

> 
> Even just dropping "The host must ..." looks fine to me.

No, Imperative mode would sound like we select versions in this patch.

My version:

 A follow-up case comes as the TDX architecture has introduced a new
 variant of TDH.SYS.CONFIG by adding a new leaf version for it. Selecting
 the version will add another branch, similar to how DPAMT is handled.
