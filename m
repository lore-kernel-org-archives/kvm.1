Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796970530;
	b=fRi1tpVzLuGys16kSpl49gs+DBMbuHgtdbxTexHz0BvseOphX5mzvJS9MXRlI1vGYWKC
	 4pm5vw0SKlW4yJ2vX9cBcFp5LcIHQ0aV9xPfNm5i5usZogXQJPkDTAdTKho1eUe21G3fz
	 gBrP9PiWDU7ckDX9IuaPp9J41JY7ia7oia7UBCDnpuPrysGNczRWDAGfZlMB4ojYoNjU9
	 /HY9XY4MGtExq1R71fm4hk8LhMkzgGcg/IOvIIyF83zjzGzu1LHzS9krL0dhInb8e6rTl
	 rQKPMoxM5GeN8uPPMxHkYLe9nnW3gD93wN9m7o66BAkbIFw+diuXI9XW2hRqMHCtROg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796970530;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=7fnpEkVHpLj25c4s5+IgF7D1P64eJuJBTZweTZddP4s=;
	b=2HiM3pexAMKkxmlWMuvahm6fD1B7958Q5G7XQXZ92typumRgEe0sSenB17Gnvu9V8TqP
	 kcI42XCmqpCmHI6Rz4AWcvBAv+YKkg0g1OtfUQHD2GfxczdRN7kB1bWTo6w9SyWDEOj3+
	 Dx9uOE+OQ/4LltU76G903PFOay21m+2dTl0jv4VWds51734R9whJRemlwtq7l9WuhOzEH
	 tdSDJ7g2KkrHOsVQSXivfkf3m3h3y6J3GXA7GzvpwfjamvKci1itiZS17PBnovD1kK6XH
	 jOK+uuXZ4A5IOHrJ2xXhrGC5tn1en38k1k/h9ZPMdwlQgj08+d7SWBUogPJwrgV7XAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eRZWRzwz;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46801606A699;
	Fri, 11 Dec 2026 06:28:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46801606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eRZWRzwz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796970530; x=1828506530;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=7fnpEkVHpLj25c4s5+IgF7D1P64eJuJBTZweTZddP4s=;
  b=eRZWRzwzFbDEX84afM3KXgKJWhw52XFOzabQe0FmFFfy3I0tYUUYWoPR
   ERIMAgS5G5laQSmqAxmbkzCTCE0cqJmG+a5Jr1N/T7YNfsKamop6fyQvd
   eDzReBSeJGQKnkCmDe2/vKulHDgRi6p3uqW9CKFVJBQ0MTkkKLOUQ6eqj
   kJFUshFalmudacpnMZ0i5sedHtfJF+mqEv0fKxCBYuh0wuYCbHYSCmTBI
   fxfayh2ZvJQzot+85og19x81g8EFqMalU4bFhVqjEcFpnPP+cXYnzNa/9
   BVCN63ISE4kqanNbcg1l414Q2DkA44TJLPvNY99XLK6L4Ch48KkrhiQPC
   g==;
X-CSE-ConnectionGUID: PmfSnghkToGBxbjnMjWZkQ==
X-CSE-MsgGUID: QcjY8LMjT++9Gm/oN1uUDw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="6033817"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="6033817"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 22:28:49 -0800
X-CSE-ConnectionGUID: I0Rrz/7wQe6GYdMCXzhI0A==
X-CSE-MsgGUID: 0MkAxSP2TcWmEF0PQf8BXw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15736916"
Received: from yilunxu-optiplex-7050.sh.intel.com (HELO localhost) ([10.239.47.46])
  by orviesa006.jf.intel.com with ESMTP; 10 Dec 2026 22:28:45 -0800
Date: Fri, 11 Dec 2026 14:16:35 +0800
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
Subject: Re: [PATCH v6 4/6] x86/virt/tdx: Don't enable any add-on feature
 when DPAMT is on
Message-ID: <axuVQ3rlFNWqJD+1@yilunxu-OptiPlex-7050>
References: <20261202-tdx-module-ext-v6-0-f6d8510fe498@linux.intel.com>
 <20261202-tdx-module-ext-v6-4-f6d8510fe498@linux.intel.com>
 <d872ca71-b73c-4b4d-b925-386de162cbdb@intel.com>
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
In-Reply-To: <d872ca71-b73c-4b4d-b925-386de162cbdb@intel.com>

> > Don't enable any add-on features when DPAMT is on. In this case, the
> > extensions are inactive and the memory-adding process remains
> > unreachable, which avoids DPAMT-missing errors.
> 
> From the code, no add-on feature doesn't mean ext.required_pages is 0.
> That is, it is still possible tdx_ext_mem_setup() can call tdx_ext_mem_add() to
> add memory to TDX module and cause DPAMT-missing error.

No it's not possible.

I have a comment in patch 3.

   /*
    * Skip the memory setup if no memory is required. This may happen when
    * no add-on features requiring TDX module extensions are configured
    * via TDH.SYS.CONFIG.
    */
   if (!ext.required_pages)
	return 0;

I feel the "This may happen" cause the confusion. Let me change
something confirmative:

	/*
	 * Skip the memory setup if no memory is required, for example, when no
	 * add-on features requiring TDX module extensions are configured via
	 * TDH.SYS.CONFIG.
	 */
