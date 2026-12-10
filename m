Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898477;
	b=xVK02LSQvi0FTNKt4Mp2SEBjUVoGq+Nf0frJvrZzETp85pLtUvVNakK/O0m1iNiyHBjs
	 CHoMV1PHrG3ZQbXHy42+C+aa31N8kRbReo5Or/sM8URnMZS0O2ZonZF3xT4m3URWnw3u0
	 GrGlA1e0ReoNeG0DydbauSTMxmODrUec6obHuPIkqf1TJbUiBwxRO3mp9ATVOi2WpXS9c
	 dK3+AjnNOYCousxCo/5lqU43DQdlaAyBMBvBEXtPDuexoF+QymSLtO+sB85BLkuyZqL30
	 gx4JbGg72UnaJMY00VpGCocFqQiOodXNz6d4iuHR6M4h5Wf0CAwiOQnQ5ar2JO5FyDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898477;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=MAGuNmIGBSAXBuw8Y7TN0jdJF7cFI43q9U1voENAgFc=;
	b=vViFa4asYaf5VqbuQMfAEYcVVg1OI6KS1VzICYOklPSsJ5490n6/qQMV2T2wUjJexhzO
	 GSjuTASQ0PKCpFtOOpeNK5PDrLFgUBbUMxo+b/6iWzmREipvbuhoRTZtHSKf6dg3CKzeM
	 H4/Bc9D/HQkncxzPgAK4pEB6jTLPMVCcuKoz8qOkSAtlPI7S/1/74nZQh8x8RFDErmq0U
	 qT4LBnmgq6ASM9ufdfm21d0PTvFLgQJ98FmuUwNrg50g9UAJkgZYRR7EOlgACNMyLFnS4
	 nFLCwZd69TIZUldmEViYKPOLNR8GNIQV/Nbh1b6C+zauk67J9PbauaNsH7r0c0s/UYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UUBloiYg;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42409606A31D;
	Thu, 10 Dec 2026 10:27:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42409606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UUBloiYg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796898477; x=1828434477;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=MAGuNmIGBSAXBuw8Y7TN0jdJF7cFI43q9U1voENAgFc=;
  b=UUBloiYg+i2NOWtKOoG2g5A6U3S/8x6anaZ43e8Z5rQ8gHfKi7daSgHa
   jQvP7esSTYpePoudF/OPllb2jdZwyVdeq5M/TxryWsi29HFFKYDdnKF6z
   88jEXKDwEiug8Cp9qDfrDvJNn4+nvNLwloc0TLjYVq7S8uUQ/ou3/vYir
   yYWvMqSU0tuifDRefDXjiH6nRVSu0eAM/MJfynKwjUWAJSMe1S9VSetJ0
   e4hfR60XGH7eaZ16WMG/Je2uBo5pTjJIIY3eeNbOPL+s1KirgeCwEOhTX
   1cuxHkHxRL3+u68+L8eb5ZsIg1FWjGbDkgQbuGjK9hXSR8IhtbTBg9H55
   Q==;
X-CSE-ConnectionGUID: P0bVMO+HT0qT3l+RrqkwJg==
X-CSE-MsgGUID: 9bVmFriUSZ+LQ/NMrxE70A==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5764018"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5764018"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 02:27:56 -0800
X-CSE-ConnectionGUID: uZNEc6P9RSaRywrhI2VeiA==
X-CSE-MsgGUID: lVbHfq/aRgWzoPs7Rm8o3Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="17284250"
Received: from unknown (HELO [10.238.0.101]) ([10.238.0.101])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 02:27:52 -0800
Message-ID: <698e7497-e265-4350-8a10-f4b3332a1e01@intel.com>
Date: Thu, 10 Dec 2026 18:27:48 +0800
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 1/6] x86/virt/tdx: Move TDH.SYS.CONFIG operations into
 a wrapper
To: Xu Yilun <yilun.xu@linux.intel.com>, x86@kernel.org,
 linux-coco@lists.linux.dev, linux-kernel@vger.kernel.org
Cc: Kiryl Shutsemau <kas@kernel.org>,
 Rick Edgecombe <rick.p.edgecombe@intel.com>,
 Dave Hansen <dave.hansen@linux.intel.com>, dave.hansen@intel.com,
 kvm@vger.kernel.org, yilun.xu@intel.com, sohil.mehta@intel.com,
 adrian.hunter@intel.com, kishen.maloor@intel.com,
 tony.lindgren@linux.intel.com, peter.fang@intel.com,
 baolu.lu@linux.intel.com, zhenzhong.duan@intel.com, chao.gao@intel.com,
 artem.bityutskiy@linux.intel.com, nik.borisov@suse.com
References: <20261202-tdx-module-ext-v6-0-f6d8510fe498@linux.intel.com>
 <20261202-tdx-module-ext-v6-1-f6d8510fe498@linux.intel.com>
Content-Language: en-US
From: Xiaoyao Li <xiaoyao.li@intel.com>
In-Reply-To: <20261202-tdx-module-ext-v6-1-f6d8510fe498@linux.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/2/2026 12:43 PM, Xu Yilun wrote:
> TDH.SYS.CONFIG is currently not wrapped in a SEAMCALL wrapper because it
> is not exposed to external callers (such as KVM), also because the
> level of TDX ABI details needed to perform the call is low enough to
> flow well with the calling code.
> 
> But as more configurations are being added to this SEAMCALL leaf, more
> ABI details are leaked into the surrounding caller code, which decreases
> the readability of the caller logic. The first case is that the Dynamic
> PAMT (DPAMT) change [1] tweaks the R8 argument based on whether DPAMT is
> supported by the loaded TDX module.
> 
> A follow-up case comes as the TDX architecture has introduced a new
> variant of TDH.SYS.CONFIG by adding a new leaf version for it. 

> The host
> must select the version to call based on what new features are supported
> by the loaded TDX module.

I think this statement is incorrect. The leaf version is selected based on what
features the kernel wants to enable not what new features are supported by the
TDX module.

Otherwise, the patch looks good to me.

Reviewed-by: Xiaoyao Li <xiaoyao.li@intel.com>

> Before the version selection makes the caller logic even messier, move
> the register ABI operations into a wrapper.
> 
> Signed-off-by: Xu Yilun <yilun.xu@linux.intel.com>
> Reviewed-by: Nikolay Borisov <nik.borisov@suse.com>
> Link: https://lore.kernel.org/all/20260904215841.303070-10-rick.p.edgecombe@intel.com/ # [1]
