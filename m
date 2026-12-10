Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899811;
	b=oTB6AcW4142BISHo01aPj3c7T81o2c21BGzOkMRAu3WpQAOvNG3FywYb2I54Cn+xtLw9
	 dMhodVTEVOFk3SAR86TNQ9rvoB4/iSvSlLKbpvCvWpDA6CHi6LjPaGxR95trASjlWU5JV
	 E/nXW/JFegkG54dFimStsLFlvLoiwQpzwx8U3Ryk7rv/kMO2jTKKSgb/Pouvcgg0kozcN
	 goCf6dUh/RkuWlyX6r/HC+woCYNCGqF8h44oKjdu6Miv9b/qm99+4jYrn3OqB6JUJDlwx
	 EOCATWfT2pvPyKdfQPr1zcLhmWWwwYl4G2sNeZ1oMzwxbNHf1++etRW3qJb1K9qImrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899811;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=LkZ39BHptsWUdqK45TeQjfuSigB77cQ5ZNuIYULMQZE=;
	b=E43tBB2Vv+05Nk2HNcpbyv/LfnlRZPXhNxZULoFzEgNR/yFJ0+jRV6dvaGrS7NjyQGAS
	 iBFcGB5oITmxZW/TyZ7+ngiCAMUuU80LaKfREUOwZcFMKFTQiUAp5aliSRLZjBoEisDF6
	 wH2eoau1WgNyrYAxhQSLXPZg6N8Ww9cS6aqQQ2q7+7aAKPl1qjBwPAEFEhws31KRZLNPD
	 iTBHMlrl5s3GRKqyHoNV7b8cTtFErL4Yfc920qDwItbrPwwoFOfH631qv06acC5LQPIyT
	 ivMDlV/tuY17heqd1j8tXSKK5sX+/OFT/r22ZCSanLeMY7XEAfl8WQknL1do49uezWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZCuVnjVi;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15E8E606A331;
	Thu, 10 Dec 2026 10:50:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15E8E606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZCuVnjVi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796899810; x=1828435810;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=LkZ39BHptsWUdqK45TeQjfuSigB77cQ5ZNuIYULMQZE=;
  b=ZCuVnjViVWl2UEA74iS/Ve/mMhqEHUCMQpWV9+a7AdPJnof7OTLxBdYA
   pl/s3i86Qf1OWBIdmCqAokPjlbyD0ttnxZ1A0P0r3Jk028XYDu3zVVV6t
   qqJ0ztbZG2LZ7YIQleMbpyQa4TVv2k0iLIB/YOWS+BvuDPWHkjnawC2TG
   owpAqcv0Z9tI8At9Kv/9BygguG01IMzI60+UGHf2/hVXaYyn3UKiaxriK
   EcJs6C+WA0qSOPE0GBT7pmefrFcZtPipKEHQRrcD9cMNcpOfup7+J6qQs
   VBd0/TpS6Vu5u3qfYnOL3xrva0rEK6d4YWgTtNdTdFPRssIl6HSTqXBo6
   Q==;
X-CSE-ConnectionGUID: QrW2SljIT8mIK74imuk+4A==
X-CSE-MsgGUID: tx6q0Fg8Ri6eFl3V7IbwRQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5969514"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5969514"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 02:50:09 -0800
X-CSE-ConnectionGUID: 0RDzO0raSk6KqdpD+Vzx+g==
X-CSE-MsgGUID: 0VubSjOsQt2+MydKNz89JQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="17287552"
Received: from unknown (HELO [10.238.0.101]) ([10.238.0.101])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 02:50:05 -0800
Message-ID: <f907a639-904b-4d72-b603-2925f5ac8bd9@intel.com>
Date: Thu, 10 Dec 2026 18:50:02 +0800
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
Subject: Re: [PATCH v6 3/6] x86/virt/tdx: Add extra memory to TDX module for
 the extensions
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
 <20261202-tdx-module-ext-v6-3-f6d8510fe498@linux.intel.com>
Content-Language: en-US
From: Xiaoyao Li <xiaoyao.li@intel.com>
In-Reply-To: <20261202-tdx-module-ext-v6-3-f6d8510fe498@linux.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/2/2026 12:43 PM, Xu Yilun wrote:
> The TDX module needs memory to build the extensions. The TDX
> architecture implements the extensions in such a way that they use the
> memory outside of SEAM range, so the kernel should add the memory
> upfront at initialization time.
> 
> Introduce a new memory adding process backed by a new SEAMCALL leaf
> TDH.EXT.MEM.ADD. The kernel queries TDX module how much memory needed,
> allocates it, adds it to the module, and never gets it back. Note that
> the initial implementation can't work with DPAMT. A subsequent patch
> ensures these 2 features can't be enabled simultaneously. This doesn't
> break bisectability because the extensions remain inactive until some
> subsequent kernel change enables an feature that uses them.
> 
> The TDX module accepts the memory in the form of an HPA array. This
> array is passed via a single 64-bit SEAMCALL leaf parameter, which
> encodes two values: the PFN of the container page holding the array, and
> the number of entries in the array. Create a helper to encode this
> format and name it after the TDX module term: HPA_LIST_INFO.
> 
> TDX module extensions consume tens of megabytes memory that will never
> be returned to the host. Use contiguous page allocation to isolate these
> large blocks entirely. This is a simple way to avoid permanent memory
> fragmentation: requiring the full size to be contiguous is more
> expensive than needed but should be good during the boot time. Print the
> allocation amount on TDX module extensions initialization for
> visibility.
> 
> The TDX module provides a metadata field "required_pages" to indicate
> the required memory size. This metadata is meaningful only after the
> add-on feature configuration. Don't read and cache the metadata in
> tdx_sysinfo. Instead read it right before allocating memory for the
> extensions, when it is guaranteed to be valid.

It doesn't explain why the extensions needs to be enabled. It's for add-on
features right? If so, ...

> +static __init int init_tdx_module_extensions(void)
> +{
> +	if (!(tdx_sysinfo.features.tdx_features0 & TDX_FEATURES0_EXT))
> +		return 0;

... seems we can add a check like below?

if (!get_tdx_usable_addon_features0())
	return 0

> +	return tdx_ext_mem_setup();
> +}
> +
