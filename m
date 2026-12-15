Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797300552;
	b=p1rU2bDcWFfwfMJOcWZamnQPUhU4rCzRxa5w0FC6CJZEKyJGnoj9QRAOtOqwksN8MlAT
	 kWpeN/fQbAnqu6PCq5/g60EhEE9Ff48GHPvyQsQRtgYmCFJzz1unrMsFXKbZxwr6/Xzjv
	 Nb8P2a5kBU4aDfOGs47KbPkfYZZAOUDHJv+Sb+XBKoLcCIzSArNAC3AmTgCFivVPhQgAK
	 h2m6InmAbZY6/BpjQfkLMQkSEzlq2Ybr7zT3G0eHt7wj2vYGDmbfWQk+cFusmpNM0RiZq
	 DlDMGWaAuBtcXyBj/OWMTqvtExmR46AL9Cjtde4RU28lyQevdUJIPoveRjsVTPlFvyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797300552;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=TTPb7P9pSQJDooqRZivSWzwVfldpZspXwIL131QjMU8=;
	b=aYfuv6jF+ut3CJnvdOIbqtuplvWnLq85LHLTfidRIhOlOXeOfVGZfpNcaC4Oshb8YDyR
	 /bw4GpDgpq2BqnL3vxNZECU3GFSvvGvDAtfAw3IHRPcQFgnGvKiN1LRztqHZpkGfGjt+F
	 dWQhSMsu3IBfrD2rjKAc7m68DJM9h3Zd91zvEyUbG6drZa/7cWVUMTGfNdHvz8WX6vLgL
	 KTPF9kFTbc0UTUoMLVZpnzBoI1F7MwFSqzlDEnPsxChSpZ21uEZL8yx7Q6+zickkI36I4
	 zPGRQc+D+MrPd3bnYYFZboCrkR6NMc8qKb8ZVc9uONTkWByPEInQbmytzDcxplCdKMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bn1axDoo;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2BB1606A31D;
	Tue, 15 Dec 2026 02:09:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2BB1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bn1axDoo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797300552; x=1828836552;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=TTPb7P9pSQJDooqRZivSWzwVfldpZspXwIL131QjMU8=;
  b=bn1axDooqEP34A4XCKeSs8jq36qokFo19fFZyAV/Cks3tcmgAccEUbCn
   kJpRXbrYX+Fh5ZrANnVkFzxUj5vI+LdL5VZlFcRWf0EyembSo1PqECcyY
   FPUzHpMQioF6xweA0Gpx3pTBFQSxgRMwF+uQwRFoQuRSDAkQyyt6ERQ+N
   4ypVcHIFiGlk3qpmqQSybBXuProYHK89uWEaRK+GiYdAtJDW4NkHGk7YN
   wGHOI6gy1tFp61HyLW86WmTNpL1GjwECyMHXCzXvPQr5OyNJiox5TijJS
   Rbl3jx5UaGJGT+Jime4SYKI72MpG8n3iPpvwquYtQTE+zIs/L7U2IB/Cn
   w==;
X-CSE-ConnectionGUID: y4SpvS2IQEqW1sDiWhxMjg==
X-CSE-MsgGUID: UISqu1K5SYCX4TQIU/Cqgg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6240406"
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="6240406"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 18:09:11 -0800
X-CSE-ConnectionGUID: fXJwOpiYSc+AUsyi6Eg9/g==
X-CSE-MsgGUID: TR5j9LP+R3iMSMCSQyfnTQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="16842323"
Received: from unknown (HELO [10.238.0.101]) ([10.238.0.101])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 18:09:07 -0800
Message-ID: <6e58b379-5edb-40b4-8935-45c885bfa473@intel.com>
Date: Tue, 15 Dec 2026 10:08:51 +0800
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
 <20261202-tdx-module-ext-v6-1-f6d8510fe498@linux.intel.com>
 <698e7497-e265-4350-8a10-f4b3332a1e01@intel.com>
 <axuITDpLtPEF4qTV@yilunxu-OptiPlex-7050>
Content-Language: en-US
From: Xiaoyao Li <xiaoyao.li@intel.com>
In-Reply-To: <axuITDpLtPEF4qTV@yilunxu-OptiPlex-7050>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/11/2026 1:21 PM, Xu Yilun wrote:
> On Thu, Dec 10, 2026 at 06:27:48PM +0800, Xiaoyao Li wrote:
>> On 12/2/2026 12:43 PM, Xu Yilun wrote:
>>> TDH.SYS.CONFIG is currently not wrapped in a SEAMCALL wrapper because it
>>> is not exposed to external callers (such as KVM), also because the
>>> level of TDX ABI details needed to perform the call is low enough to
>>> flow well with the calling code.
>>>
>>> But as more configurations are being added to this SEAMCALL leaf, more
>>> ABI details are leaked into the surrounding caller code, which decreases
>>> the readability of the caller logic. The first case is that the Dynamic
>>> PAMT (DPAMT) change [1] tweaks the R8 argument based on whether DPAMT is
>>> supported by the loaded TDX module.
>>>
>>> A follow-up case comes as the TDX architecture has introduced a new
>>> variant of TDH.SYS.CONFIG by adding a new leaf version for it. 
>>
>>> The host
>>> must select the version to call based on what new features are supported
>>> by the loaded TDX module.
>>
>> I think this statement is incorrect. The leaf version is selected based on what
>> features the kernel wants to enable not what new features are supported by the
>> TDX module.
> 
> We are on the same page. The kernel wants to enable all new features
> supported by the TDX module, so it selects the version based on what new
> features are supported by the module.

I doubt the former part of "the kernel wants to enable all new features".

> This is a heads up for future changes, so I want to be concise here. Let
> the next patch discuss the details.
> 
> Maybe the 'must' confuses people? Let me delete it:
> 
>   The host selects the version to call based on what new features are
>   supported by the loaded TDX module.

If you want to be concise. I think it needs to be something like:

  The host selects the version to call based on the new features it wants
  to enable and whether they are supported by the loaded TDX module.

>>
>> Otherwise, the patch looks good to me.
>>
>> Reviewed-by: Xiaoyao Li <xiaoyao.li@intel.com>
>>
>>> Before the version selection makes the caller logic even messier, move
>>> the register ABI operations into a wrapper.
>>>
>>> Signed-off-by: Xu Yilun <yilun.xu@linux.intel.com>
>>> Reviewed-by: Nikolay Borisov <nik.borisov@suse.com>
>>> Link: https://lore.kernel.org/all/20260904215841.303070-10-rick.p.edgecombe@intel.com/ # [1]

