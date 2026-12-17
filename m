Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517012;
	b=ePIKwsoiGZcVuo9CmAjmXcLxRLarU4/v9PW5vtoDayDy9AKkMxusx7wNclJ9cK2/V8eK
	 DNf4+3vw8oKAoa8YevJvDCjiDWmaiS7nJW2Q5rWoPKMvsLIwmPTzjn/3T1QYNKH9NFrWb
	 kPfRMiAc9btHT78Dp1DWEk3COg7BJ+Ug13hkxq3hpYK53smL3kQSQ4aynfmPTjsS9bI0E
	 2jgOrStGUUOR9lag9FU96hCuQU+z2y9VWVH7Wq63HdxztRNZjE7mhgJPy7+zef7bp+1I+
	 ohrXTp1kG1KaPlsC1G3PQaQ9hGMjPRWu3hcXewnWelZ7lGuJ2v1Pg1UvaETmsqSrEEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517012;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=boYZ2FB+eqry/hp3vZKomt3Oh1kPCh+8J1K5NTzes2w=;
	b=xNniPOTbtZX+jbl+7KZjXKmQq/OmawoLEBFACYIzH4aIdZBLsEu/TxBOo5zDUx1rrYLL
	 ZtiVZVvh6elAHiKnBi73bh/eVxyiZ8KozOE/XnGmIBEuxGlWqRRQ54QKVwGqyL4gpstxs
	 e0zwmI3QKS/23cm3VtTzIRD1mlAqLj9iuGjdK0DWKqSqBNpwstiyI2U/jiYhIMHV6ujyX
	 vxcik1H3eyf2pHltXcNwKXszbj3DO5PIJKO9R9DvzWza3BbiXhl5pUxpTyq30iLTihsek
	 uyZ03JmpmcRM7pkLgoMTTbG8RtnvbQ/m8eXxuFrIpFxhkXSd7QNQUfsBrZ1inJXlt9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=U6ab5ZKW;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3CB3606A323;
	Thu, 17 Dec 2026 14:16:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3CB3606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=U6ab5ZKW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797517007; x=1829053007;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=boYZ2FB+eqry/hp3vZKomt3Oh1kPCh+8J1K5NTzes2w=;
  b=U6ab5ZKW/hD8fnxAitano5BUxvYJ3lF1B8+ZL8toeWa8+FREx8n4rPT8
   C0niw0tjQ/PHOHOiniUupoGQcXemIIFWYsGZsEeBOYYqQ6wnZXf3fkltp
   h0h8V+aKzScdjgrOu0b78z4vy06NDoNEo7rxOvI/VPOpTe5LPRAtvWrLt
   BeYkggzZKsTxbttPfwfZwr29yZptBIzh/ajVo5U246Cg6gktO5v8wy/eR
   dXUPnwtJAdvc6EaEh/N+PMbSexU4lKgQXdTJskQtPBVH7RshKZ8T2mXGw
   iHxzIootABSqvAR2R6w4Ox8L2jggTJff3G5gLb5afj3HelTG/lzLdajx+
   Q==;
X-CSE-ConnectionGUID: uH5/RgB3SyOxESGqmnHXyA==
X-CSE-MsgGUID: O0Ad7aHmR0Kn//bQ0YKHPg==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6519658"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6519658"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 06:15:53 -0800
X-CSE-ConnectionGUID: 2FrD14cRTW2y6Au8cpZNpg==
X-CSE-MsgGUID: srak7tn2S8yvIEQ3kn4MtA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17928167"
Received: from iherna2-mobl4.amr.corp.intel.com (HELO [10.125.110.135]) ([10.125.110.135])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 06:15:51 -0800
Message-ID: <44e37a60-3bee-4411-a097-3baf60e81ed7@intel.com>
Date: Thu, 17 Dec 2026 06:15:45 -0800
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
Subject: Re: [PATCH v6 4/6] x86/virt/tdx: Don't enable any add-on feature when
 DPAMT is on
To: Xu Yilun <yilun.xu@linux.intel.com>,
 "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>
Cc: "linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 "x86@kernel.org" <x86@kernel.org>, "kvm@vger.kernel.org"
 <kvm@vger.kernel.org>, "Li, Xiaoyao" <xiaoyao.li@intel.com>,
 "dave.hansen@linux.intel.com" <dave.hansen@linux.intel.com>,
 "baolu.lu@linux.intel.com" <baolu.lu@linux.intel.com>,
 "Hunter, Adrian" <adrian.hunter@intel.com>,
 "tony.lindgren@linux.intel.com" <tony.lindgren@linux.intel.com>,
 "kas@kernel.org" <kas@kernel.org>, "Xu, Yilun" <yilun.xu@intel.com>,
 "artem.bityutskiy@linux.intel.com" <artem.bityutskiy@linux.intel.com>,
 "nik.borisov@suse.com" <nik.borisov@suse.com>,
 "Mehta, Sohil" <sohil.mehta@intel.com>,
 "Duan, Zhenzhong" <zhenzhong.duan@intel.com>, "Gao, Chao"
 <chao.gao@intel.com>, "Fang, Peter" <peter.fang@intel.com>,
 "Maloor, Kishen" <kishen.maloor@intel.com>
References: <20261202-tdx-module-ext-v6-0-f6d8510fe498@linux.intel.com>
 <20261202-tdx-module-ext-v6-4-f6d8510fe498@linux.intel.com>
 <c9b9bb654c2f72cafa27cf539b7ba99c929652f2.camel@intel.com>
 <ayOvFD6WGHvsjFMH@yilunxu-OptiPlex-7050>
From: Dave Hansen <dave.hansen@intel.com>
Content-Language: en-US
Autocrypt: addr=dave.hansen@intel.com; keydata=
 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
In-Reply-To: <ayOvFD6WGHvsjFMH@yilunxu-OptiPlex-7050>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/17/26 01:44, Xu Yilun wrote:
>     Like other memory handed to the TDX module at runtime, the TDX module
>     tracks extension memory with the PAMT. Moreover, the TDX module manages
>     this memory as a list of 4KB pages. This means when Dynamic PAMT (DPAMT)
>     is enabled, the kernel needs to provide DPAMT backing memory to cover
>     the extension memory it gives to the module.

The 4k detail is going a bit too far. Point to Documentation/ if you
think someone would care.

Also, a nit. The Documentation says:

> Dynamic PAMT is an add-on feature that allows a VMM to dynamically
> allocate the part of the PAMT which tracks 4KB pages. This reduces the
> amount of memory that TDX consumes while TDs are not in use.

Calling DPAMT an "add-on feature" is unfortunate because that
nomenclature is used in this series for TDX Module Extensions which are
a _very_ different beast.

Second, the doc talks about TDs being in use or not determining how much
PAMT memory is needed. That needs a tweak to be consistent with
extension memory.
