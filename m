Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797300827;
	b=rIVoPx1+N0Gz+v4m8lV6hTQid4rqkq7ZNKBUD3b8jacXziEzbnSWPcltA6VRF0io96i1
	 PiO8xaUJuxsa/9cXPoe8e52Wn010oP4M4KMjktkAvV/+Qa3EpKXBm0ADG+XBtE8n8htXN
	 0eRuGbXVSj2fmdUN07LDRJM898F/uUVtqmw6TpYB6jGv0kFPEt7nzAFZwKFlZ12s5mn9I
	 IzcrphOe8OSAvrqhcA82xSHmky9Qr82jcqdow8m2ve+r5qMKnulY9qb3N7AcUoFWJWugt
	 dVmyy3CKAm8B/JMh35rv9O7uRNx0nmgAYOyatUIEFtPSZOwi6npxZI23DnUnLgzby9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797300827;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=hv35K6sJMfXNF+C5Wc/kFE6Yu8FnauCrrThLf+iIXd8=;
	b=qdCDHvTA6uXuor1YT2Lfml0Si5We5WecxGpon2+/vDDY1L/KU1RXuieq04i8HdOJciRR
	 u+wj0VKL8MH/j/bqMqKyMzBlw3ANxsi98ZR2gPi/UIHvVGMj7R4IqAgeo8NiSzi2oGAkj
	 ow4xDGkeOyk39QFc4rGiMzH0551jijLIZHQnK9mVBMOEp4BmxL7PX5r5HHyliBQyHuS7C
	 wQ+qAMBVmucqrKdj1H/WSiDso0OjKZX0EzQTS+7QRYtXZFa2dbKkPmVq8CcEVQKJCGOkp
	 CSjTbu31pV6zj7qJihMb4oRMGZte90T7GA8jZ87nAL6+Sy6exLPPJTbuCdwHlQUaEeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=b9VAbClc;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2DF7606A31F;
	Tue, 15 Dec 2026 02:13:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2DF7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=b9VAbClc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797300827; x=1828836827;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=hv35K6sJMfXNF+C5Wc/kFE6Yu8FnauCrrThLf+iIXd8=;
  b=b9VAbClcf2v2SPVzxRkSuSptBfgBW/Y6k0OVuoBsDFXUlByHO8+WWwz+
   z7KZq6SJEpRuvzj8U7MjK9+zF11mV8YiKbG/dRaFXG7Kj3AQBTCYxYNP+
   TtK+U2D+fC1MU6gVkPKIb2BEVwaD6pP1WZWfWnuIJWoj5d3gK3lUiaIZq
   lyiCWBzlnrW1Lvjq7GVGWbzB3xxqQr3G4ih9ldMHc9JlFRHWoJ4LUtnNQ
   2QeP4/6wanwQOg/3zRiGr2Cxjp0LO7xaCyLldoHE/WNLAPylo285el0WC
   UwNFeNV+EsSgHTm45HLeE/Bc21lj0r3x4dJDEs8JUG3B+xDspS4SGIiFw
   Q==;
X-CSE-ConnectionGUID: CKwCfOXZSgurMaUw2JVHUg==
X-CSE-MsgGUID: LxiPzzemSPSrqdAbIr+INg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6240667"
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="6240667"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 18:13:45 -0800
X-CSE-ConnectionGUID: g7d/N06WSf6m5We/TzqAzA==
X-CSE-MsgGUID: /LSQuGoYR3OllyYT3EVqDQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="16843558"
Received: from unknown (HELO [10.238.0.101]) ([10.238.0.101])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 18:13:38 -0800
Message-ID: <59fdb87b-c777-4eff-a7f7-1384aba096b7@intel.com>
Date: Tue, 15 Dec 2026 10:13:35 +0800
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
Subject: Re: [PATCH v6 2/6] x86/virt/tdx: Configure add-on features on TDX
 module init
To: Xu Yilun <yilun.xu@linux.intel.com>
Cc: x86@kernel.org, linux-coco@lists.linux.dev, linux-kernel@vger.kernel.org,
 Kiryl Shutsemau <kas@kernel.org>, Rick Edgecombe
 <rick.p.edgecombe@intel.com>, Dave Hansen <dave.hansen@linux.intel.com>,
 dave.hansen@intel.com, kvm@vger.kernel.org, yilun.xu@intel.com,
 sohil.mehta@intel.com, adrian.hunter@intel.com, kishen.maloor@intel.com,
 tony.lindgren@linux.intel.com, peter.fang@intel.com,
 baolu.lu@linux.intel.com, zhenzhong.duan@intel.com, chao.gao@intel.com,
 artem.bityutskiy@linux.intel.com, nik.borisov@suse.com
References: <20261202-tdx-module-ext-v6-0-f6d8510fe498@linux.intel.com>
 <20261202-tdx-module-ext-v6-2-f6d8510fe498@linux.intel.com>
 <25e8579e-f2cf-43b6-99eb-b1e505160580@intel.com>
 <axuLaoHHqyCEM0bl@yilunxu-OptiPlex-7050>
Content-Language: en-US
From: Xiaoyao Li <xiaoyao.li@intel.com>
In-Reply-To: <axuLaoHHqyCEM0bl@yilunxu-OptiPlex-7050>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/11/2026 1:34 PM, Xu Yilun wrote:
>>>  #define TDX_SYS_CONFIG_DYNAMIC_PAMT	BIT(16)
>>>  
>>> +/* List kernel-supported add-on features0 bits here */
>>
>> This comment helps nothing. I think we can drop it.
> 
> I tend to keep it. Defining the bitmap macro as 0 is a bit wierd to me
> without a note. Also give a hint to following feature developers to
> notice the touchpoint.

Then write a comment to explain why it is 0, not something repeat the name of
the MARCO.

>>
>> Other than it,
>>
>> Reviewed-by: Xiaoyao Li <xiaoyao.li@intel.com>
>>
>>> +#define TDX_KERNEL_SUPPORTED_ADDON_FEATURES0	(0)
>>> +
>>> +static __init u64 get_tdx_usable_addon_features0(void)
>>> +{
>>> +	return tdx_sysinfo.features.tdx_features0 &
>>> +		TDX_KERNEL_SUPPORTED_ADDON_FEATURES0;
>>> +}
>>> +
>>>  static __init int tdx_sys_config(u64 *tdmr_pa_array, unsigned int nr_tdmr_pa,
>>>  				 u64 global_keyid)
>>>  {
>>> +	u64 addon_features0 = get_tdx_usable_addon_features0();
>>>  	struct tdx_module_args args = {
>>>  		.rcx = __pa(tdmr_pa_array),
>>>  		.rdx = nr_tdmr_pa,
>>> @@ -1047,6 +1057,15 @@ static __init int tdx_sys_config(u64 *tdmr_pa_array, unsigned int nr_tdmr_pa,
>>>  		args.r8 |= TDX_SYS_CONFIG_DYNAMIC_PAMT;
>>>  	}
>>>  
>>> +	/*
>>> +	 * Avoid unnecessarily using version 1 when no add-ons to request. This
>>> +	 * retains compatibility with older modules that don't recognize v1.
>>> +	 */
>>> +	if (addon_features0) {
>>> +		args.r9 = addon_features0;
>>> +		args.version = 1;
>>> +	}
>>> +
>>>  	return seamcall_prerr(TDH_SYS_CONFIG, &args);
>>>  }

