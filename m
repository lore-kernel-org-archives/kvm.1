Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410836;
	b=S2Omrv10nTGDhBpzaNo8EMku+EcOJ3H90e22mf2WVSvC2cC7wCiFGYZdKcT1gVE6jym1
	 2CwjAOkbdZTDJiZ7pwn49Ov8RYGJGD1DeptBQtp0h8D/SLvioLEjDR3FGEG8NQ4GEZKQI
	 pGDS5L9zhhTfcACvvA0JKMk8zetXJnTfRNIjN8AXXPs2ZV1WcTPHIPS+aoxqqFhtc/6Jy
	 rrKWgk9hWZxsAQI3SQWGos0eIDnVn+hdS18qLM9Vz+KuTbp690ha25tgR0Z32tlxLB90r
	 Jp6veasxfeu1nKd49XBYpZoL7Rm3LPn33U/RQM9RJkMWjFy0wiX0b2+Tm0m090/TXLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410836;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=f6wyTCZv3xSRN2anpsqxYHc/7gj8de0K7ibS74L1gpI=;
	b=B/GfbWNsS2yqv7ct5EL98Xp3JwVHGSWUGzZfo9zZhYVKW3UuzyGeJfHy2bIBif5rgnCe
	 bEkSx6vX4smT9vQGiB3uWbwV4yhW3qPy1ybO9GRfxhNy6Mlgjvu0X7LjsTckxDtPMJnza
	 p4m+iQO60Fd1XmD2sACtw4zcm+R+7+19y7T7XLjM/9w4iZTm6z+zBVnXzgYem782dx0tz
	 /h0nnjn7pjPLO0PjPYr5OJuspYo2VMfXhQfuR6yRerfetSWcHxu+jkfUznFxg2Yah5uKL
	 rNYwoCYcFITB0CYfPkA7AHfKKElGPWd9LdLAEvbUPWNSVLjvBTyLZwU+aJ9gn/6ojMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="n8ro6Q/h";
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E69F606A327;
	Wed, 16 Dec 2026 08:47:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E69F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=n8ro6Q/h
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797410836; x=1828946836;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=f6wyTCZv3xSRN2anpsqxYHc/7gj8de0K7ibS74L1gpI=;
  b=n8ro6Q/hXR9HVNMk9Y0soOMmQWMnTFm0/MPZC8y0aJWvX6+mv5maHn6f
   7wE/28x8HWZBR2UoCy65ByL1HAZOh3PFB4Mn82f3SbwdLoofRvSIHEC9B
   0qzFysqsk4KB1I3wgWZ/qQwBz06gdhzNvnhiJayU8YajjLxSWxs/Wyq6A
   /NrAcjle/6DvPpr8DgpKRVykUpfhiVz4KSQRdgZVxRDdqT3Vi3Y+pYBJ2
   LygWsHcVUxjDOJyjiysV3jyqpDItdUB3C99vI40kffx9fD+duw7TZWbmO
   ZRGeFvZkj0wvRc7cQkfN8llvxhFj3GfPR4MZy6OHZY++EheOnV4MjEaV4
   A==;
X-CSE-ConnectionGUID: F1JtgbFURtiXrCRpEcZ6vQ==
X-CSE-MsgGUID: 5qNXjasKTeWICWg8QIp7Ng==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6510389"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6510389"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 00:47:15 -0800
X-CSE-ConnectionGUID: nUUYudTVSSWNyjiW9AwNug==
X-CSE-MsgGUID: 2f8aslN3Qpq35Oud/Kt+Mg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="17076009"
Received: from jialinhu-mobl.ccr.corp.intel.com (HELO [10.124.241.10]) ([10.124.241.10])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 00:47:11 -0800
Message-ID: <d9a6840f-7955-4de6-9d3a-dec39fe876d3@linux.intel.com>
Date: Wed, 16 Dec 2026 16:47:07 +0800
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
Subject: Re: [PATCH v3 1/8] x86/virt/tdx: Add interface to generate a Quote
To: Peter Fang <peter.fang@intel.com>
Cc: Nikolay Borisov <nik.borisov@suse.com>,
 Dave Hansen <dave.hansen@linux.intel.com>, Kiryl Shutsemau <kas@kernel.org>,
 Rick Edgecombe <rick.p.edgecombe@intel.com>,
 Sean Christopherson <seanjc@google.com>, Paolo Bonzini
 <pbonzini@redhat.com>, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
 x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>,
 linux-kernel@vger.kernel.org, linux-coco@lists.linux.dev,
 kvm@vger.kernel.org, Xu Yilun <yilun.xu@linux.intel.com>,
 Jason Gunthorpe <jgg@nvidia.com>,
 Tony Lindgren <tony.lindgren@linux.intel.com>, Chao Gao
 <chao.gao@intel.com>, Xiaoyao Li <xiaoyao.li@intel.com>,
 Sohil Mehta <sohil.mehta@intel.com>, Adrian Hunter
 <adrian.hunter@intel.com>, Kishen Maloor <kishen.maloor@intel.com>,
 Elena Reshetova <elena.reshetova@intel.com>
References: <20261204182022.324230-1-peter.fang@intel.com>
 <20261204182022.324230-2-peter.fang@intel.com>
 <02b242bb-088a-42b1-8760-87483a36ecff@suse.com> <axn76QgLsAWX2p8J@intel.com>
 <dab133b2-ccc3-4000-addb-9c8891a9cf76@suse.com> <axprYApj8Efd694S@intel.com>
 <0b35bdf9-b804-4394-847f-a84d09cebd5a@linux.intel.com>
 <ayJDh3AP15TeJgMC@intel.com>
Content-Language: en-US
From: Binbin Wu <binbin.wu@linux.intel.com>
In-Reply-To: <ayJDh3AP15TeJgMC@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/16/2026 3:53 PM, Peter Fang wrote:
> On Wed, Dec 16, 2026 at 11:19:20AM +0800, Binbin Wu wrote:
>>>>
>>>> So the 2nd paragraph states that if there are no more linked entries NULL_PA
>>>> has to be set. And the 3rd paragraph is what you described. I can see why
>>>> having a separate parameter is sufficient but then this makes the spec
>>>> somewhat ambiguous. Unfortunately the spec is written in such a way so as to
>>>> give leeway for interpretation. I guess not having the NULL_PA is fine,
>>>> however I think this aspect must be specifically called out in the
>>>> changelog.
>>>
>>> Yeah totally agree. I'll add that to my next changelog. And I'll raise
>>> this with the TDX module team to improve the language here. Thanks for
>>> pointing this out.
>>>
>>> BTW I confirmed with the module team and not setting NULL_PA in this
>>> case is indeed fine. But this needs to be clear in the spec as well.
>>
>> Chao's [PATCH v6 0/9] TDX: P-SEAMLDR: Support large TDX modules and
>> sigstructs has been queued by Dave.
>> https://lore.kernel.org/kvm/20261210135704.43196-1-chao.gao@intel.com/
>>
>> HPA_LINKED_LIST has essentially the same structure as seamldr_tail_pages.
>> Could you check if we can consolidate these two cases, and whether doing so
>> improves readability or makes it worse?
> 
> Thanks for the pointers. Are you suggesting including it in this series
> or doing it as a follow-up cleanup? Rick was already opposed to prepping
> this struct for migration [1], so I don't think we should add more to
> this series.

I think it depends on how much code can actually be reused vs. the cost 
of working around the differences. If it ends up adding churn rather 
than simplifying things, I'm fine leaving any consolidation as a 
follow-up—or skipping it.

> Happy to sketch and discuss some patterns if you want to
> brainstorm.
> 
> [1] https://lore.kernel.org/all/1a9d23233a1cd68b65c9ab6fb98165ac53a28eb2.camel@intel.com/
> 
>>
> 

