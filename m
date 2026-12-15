Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338689;
	b=QeTX9kJ4sthjTsHTetjTU0n73g9nVmW4Gmp5rbM1Y44kjC+XpWWTT93JRSz79+hxokLR
	 59lZZu7m0WlBYJ5lvgoBG7swCtf+J8ndyo5GAv3gZt8zJtzJJl9H4+BRPTZNLhoMB3IQz
	 N5YqIPjxv3Vwe1vBBRhrrHR7lmcc11JZSc/8jm/c2XjfE888SN54+CBtwrX/ZtBxgjUE7
	 pqtsjtTxCfAF9uGr02FgZ3MR5OVdu+YW+Trh8jzRIIUdBKjvHrVRSn7LT7HOYHUiSwU7Y
	 4XyMm4ZzGb0fOneEBGUgtwm52R7tmQfEAd0gIyQjx6h/67KMu62zCSBx7tu1nfphopQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338689;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=E1LP4baYtlYhnqfdqZGoOMp8bnWJnMlgMLdzVXCghd4=;
	b=d9873fc7TWfqZo4rP2hC2ZJo/MfJWA1zE3TI5mvFI5dmQeUQPiIRmwIe3Yel4nULbMdg
	 6S5XZHvflu/RUV5UgDoXCHp2Ek9DMUaiFFiwnWWYRWeErIb6fPnXSpcSMnWHZsOOVp3yT
	 VO44MMTDVMrJgoE5SwKV3/qkjTooiGdGAbgGObdyelCK0aA5KLxK8G82Qw2YY1BlNLRGH
	 85NF+1Gvs+xbFxCZnZv5edgUuP14zqhSD6lSNytEur77rlosx46BQdH3rTmgtwVwP5/lC
	 Bip0vSwSZ55lhkxr2qICoi+9UxhcNBrSQIShBJzmxGIggWb88eB2V4tb5dxnklUlK5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CvlgVhO4;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34AB0606A31F;
	Tue, 15 Dec 2026 12:44:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34AB0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CvlgVhO4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797338690; x=1828874690;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=E1LP4baYtlYhnqfdqZGoOMp8bnWJnMlgMLdzVXCghd4=;
  b=CvlgVhO4K+S7WWLYO7NJxLTAK3k7o0YPc6QetItK4i3D2UoMkADO+41S
   HYVToZqwQU807jlyFIM8Uhczy3F8eG/id47Qnd1jNNreJMG/qNb+l2I2k
   pSQ6+tUGJmnt4EgQYyc1WFUVyAO5JP5Dk9PPa0ppZsz/1C4O1/8rF7qF7
   SKjkAJR4+ZGsGa+lTEilTgNZIzBb6Qoe0PoQCbVRD81JfP2oikDjcBfJb
   FYtikq8yBTZCdn82QC/sPaE3tPWIkRKm04LWEOvO01Qb3j0DDxNbDmvCI
   N5HEtjX5JZlPJdgiWp5KzqirUEBu00tAhVIBDzI34XwQtpgG7ZnRJVfxd
   Q==;
X-CSE-ConnectionGUID: YkiKYUgGRPaotWtFU9Xlsw==
X-CSE-MsgGUID: YGBljr0QT1iFbKSVBO21Rw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6377879"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6377879"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 04:44:49 -0800
X-CSE-ConnectionGUID: gX1NALYGTzOIMtWo3n7mhg==
X-CSE-MsgGUID: Y1lw/fzcQm+xpZJyoWOqtw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="17240870"
Received: from yilunxu-optiplex-7050.sh.intel.com (HELO localhost) ([10.239.47.46])
  by fmviesa009.fm.intel.com with ESMTP; 15 Dec 2026 04:44:45 -0800
Date: Tue, 15 Dec 2026 20:31:59 +0800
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
Subject: Re: [PATCH v6 2/6] x86/virt/tdx: Configure add-on features on TDX
 module init
Message-ID: <ayEzPxcyV0urFHtJ@yilunxu-OptiPlex-7050>
References: <20261202-tdx-module-ext-v6-0-f6d8510fe498@linux.intel.com>
 <20261202-tdx-module-ext-v6-2-f6d8510fe498@linux.intel.com>
 <25e8579e-f2cf-43b6-99eb-b1e505160580@intel.com>
 <axuLaoHHqyCEM0bl@yilunxu-OptiPlex-7050>
 <59fdb87b-c777-4eff-a7f7-1384aba096b7@intel.com>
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
In-Reply-To: <59fdb87b-c777-4eff-a7f7-1384aba096b7@intel.com>

On Tue, Dec 15, 2026 at 10:13:35AM +0800, Xiaoyao Li wrote:
> On 12/11/2026 1:34 PM, Xu Yilun wrote:
> >>>  #define TDX_SYS_CONFIG_DYNAMIC_PAMT	BIT(16)
> >>>  
> >>> +/* List kernel-supported add-on features0 bits here */
> >>
> >> This comment helps nothing. I think we can drop it.
> > 
> > I tend to keep it. Defining the bitmap macro as 0 is a bit wierd to me
> > without a note. Also give a hint to following feature developers to
> > notice the touchpoint.
> 
> Then write a comment to explain why it is 0, not something repeat the name of
> the MARCO.

OK. I'll change to:

 /* List kernel-supported add-on features0 bits here. None supported yet. */
