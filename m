Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796967211;
	b=mbHVrdhJJVtuVGICFRYaCDQx9E8cdXji8pBAViLcpAEsHRz0IYQoN+n7S8tsgBGduxuk
	 DJP/ykPxtytxlHFAXYSAoztKuO2W5zeOztXPQnrmWEfVFlT849FC8p1Pjgv0mrLeazfM7
	 1PLY10Beao7G4I85V/Ap5rmSuIxGnAhgtvU8tVYM4BuV1Ut5NbQdWowdHRhie5TRuStSb
	 /rLmmmCTT2VKyEE1d+kgis3YrsbZFTubOIF0vhQdqupNC7H/OJbUviUyKbg05H5FPiOKQ
	 ncKxfFW+zDRZnk5a9gi0GCEqfgetJDkjBw0fI3/FCeCxpDpI7XK1eIXSc8f9VfNFXJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796967211;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=qtZuG+icBzHiX0L2jHgnXVBSuYaKppifk/0Snm6EKGs=;
	b=uIa7lhTmlS1O4Gciibc8eikN9CPNMU07kPaSXHE3tDADhZw/MAkt8t9YzvQrCXzs4Ola
	 CVyLnGPpeVvqctMIzO2dS4M2CUOBZEmjL5+ibdeCkEzkd5tFHNQQuPVAayom1miVsiI4u
	 DZIeOM3mmtEj7O4rgQBZq/VSQONUDITS3Qu8c5FVPeZbJxx7dGa+L44GoBb78iRYLbPFT
	 w5JKq2n1L/TNGwgLiGftHYWVfJ2nqvYtDh2TJjqinXBMUv1hNwavGulY4Wq2ITmrvGTJC
	 WW7umXv/POUsKgYd0zbSJj+Sip9dyPxw2L5OOR4nhIWpgK2VhdobykQbvEc53iGRzSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R4slteoU;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96624606A325;
	Fri, 11 Dec 2026 05:33:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96624606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R4slteoU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796967210; x=1828503210;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=qtZuG+icBzHiX0L2jHgnXVBSuYaKppifk/0Snm6EKGs=;
  b=R4slteoUT4AXaMPGpF96tYnqjAMJYWsTcbuXHqLqrzQ6E+gvTBvu+SKD
   CY3cpCAxBxoPMCd+UNqBFobct00L3qTmXmgkTMsxTEqHaGf/yARjOL/9e
   N4bEBl+I05LWI9IiEYuHv3ChM3LdX6IGGoXAhpdrnVU+S4LO7wB49iN1A
   U3dnvgkxNLV/CkxLYts8rwaeZw52dOSgW610iXJ+eGloW1uxNWw20znRX
   1q/675RqsQ7uw6Hjgt078Hhp1hvKuU/iuSpZ6TKISG2u7/8O5u/lNrJxX
   UYx2kmutzFEQzBwCvDmUOokjCuJAisFZ9dk1urp+opgfsThnzPY/NULET
   Q==;
X-CSE-ConnectionGUID: E3PFD1sbThaiEubvyhvhpw==
X-CSE-MsgGUID: aDJ85U2ERTmhP+hOhBXiqg==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5908462"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5908462"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 21:33:30 -0800
X-CSE-ConnectionGUID: HB/2EetYR7uzfarhvyvmyQ==
X-CSE-MsgGUID: n3qS5LOtSgOkANzs3qF9qg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15896413"
Received: from yilunxu-optiplex-7050.sh.intel.com (HELO localhost) ([10.239.47.46])
  by fmviesa008.fm.intel.com with ESMTP; 10 Dec 2026 21:33:26 -0800
Date: Fri, 11 Dec 2026 13:21:16 +0800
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
Subject: Re: [PATCH v6 1/6] x86/virt/tdx: Move TDH.SYS.CONFIG operations into
 a wrapper
Message-ID: <axuITDpLtPEF4qTV@yilunxu-OptiPlex-7050>
References: <20261202-tdx-module-ext-v6-0-f6d8510fe498@linux.intel.com>
 <20261202-tdx-module-ext-v6-1-f6d8510fe498@linux.intel.com>
 <698e7497-e265-4350-8a10-f4b3332a1e01@intel.com>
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
In-Reply-To: <698e7497-e265-4350-8a10-f4b3332a1e01@intel.com>

On Thu, Dec 10, 2026 at 06:27:48PM +0800, Xiaoyao Li wrote:
> On 12/2/2026 12:43 PM, Xu Yilun wrote:
> > TDH.SYS.CONFIG is currently not wrapped in a SEAMCALL wrapper because it
> > is not exposed to external callers (such as KVM), also because the
> > level of TDX ABI details needed to perform the call is low enough to
> > flow well with the calling code.
> > 
> > But as more configurations are being added to this SEAMCALL leaf, more
> > ABI details are leaked into the surrounding caller code, which decreases
> > the readability of the caller logic. The first case is that the Dynamic
> > PAMT (DPAMT) change [1] tweaks the R8 argument based on whether DPAMT is
> > supported by the loaded TDX module.
> > 
> > A follow-up case comes as the TDX architecture has introduced a new
> > variant of TDH.SYS.CONFIG by adding a new leaf version for it. 
> 
> > The host
> > must select the version to call based on what new features are supported
> > by the loaded TDX module.
> 
> I think this statement is incorrect. The leaf version is selected based on what
> features the kernel wants to enable not what new features are supported by the
> TDX module.

We are on the same page. The kernel wants to enable all new features
supported by the TDX module, so it selects the version based on what new
features are supported by the module.

This is a heads up for future changes, so I want to be concise here. Let
the next patch discuss the details.

Maybe the 'must' confuses people? Let me delete it:

  The host selects the version to call based on what new features are
  supported by the loaded TDX module.

> 
> Otherwise, the patch looks good to me.
> 
> Reviewed-by: Xiaoyao Li <xiaoyao.li@intel.com>
> 
> > Before the version selection makes the caller logic even messier, move
> > the register ABI operations into a wrapper.
> > 
> > Signed-off-by: Xu Yilun <yilun.xu@linux.intel.com>
> > Reviewed-by: Nikolay Borisov <nik.borisov@suse.com>
> > Link: https://lore.kernel.org/all/20260904215841.303070-10-rick.p.edgecombe@intel.com/ # [1]
