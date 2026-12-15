Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336784;
	b=4y+NQ6Faxe/UCDALd1IWx9eZ/v04c389nIJJeOoOcqD2QxktE+92haQBrn+fQ7WcpRsN
	 dvFH/kbdTMLHiL6XO2me7rEw4pxgKx4dzoBZzLdtxaB2sQWpk3RpfjXJBBCsbXKfTYOeV
	 tJfpIXt5L8CG/pZMK9/qzknmil9oueix7x+rXnXmuWKmWX/fHfp9ZrgwPQyba9UG2/Qbm
	 tfBS1rb7XEWRCS/ltYibRKKXHQy5TK/piPsSHFBqWgWQrvdFJcFdVsarnUBEkfObunq6n
	 4Bxi5861U33BSRXwFvWgwhCu1cRyW/evuBGy4t2KQAlwYHWWKNVMw9t9NP4GmXwkatg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336784;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=mBZz9zSCYGSkypNRJlhvp8nePm/94jdxnU+RWxEh814=;
	b=2DFCwrLM4Gare2z7S4+2SkEL2ldCFk1otpjMvDtZX4j1ADJ2UUmQf4u8iI21BU/ABmdI
	 Qyj1fAkOtAiwt1KB3jvcydtYzPgDpdl0NnKzL9cCH5txfVBGyOZReUgWJFMo24opkaoOn
	 qy97gLrDNXHfWd6tM6bWnYciIJdSTTFg+k56InWyxxn6HQgTc7IYzvmEvmUH1+9fxmiUi
	 eVS8nliEZjw8PzhBqqrBTHX/Ax2WTWBNi7cIDstW0A9IrGFH/OKdliuIjIBgN1D7qhKrO
	 QNA3CpBlVa9/BZRJJ5v0dyyhQtIGy6b9O0gtSsp3UU0uzIHvV5YQICfS+KDGp6kK8Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nMv0bIli;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5304606A68A;
	Tue, 15 Dec 2026 12:13:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5304606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nMv0bIli
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797336784; x=1828872784;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=mBZz9zSCYGSkypNRJlhvp8nePm/94jdxnU+RWxEh814=;
  b=nMv0bIliH+8cZrbOdqC1LPkO2D9NMPrNUr7G9fgERYPokqi0b7Y5R0hH
   FUVBxpyVDJfV1oMY4h8G4BOR6nq5D9skulhcUsyYflM1o+5uYlW4WJLiZ
   1usKvoQoRybfqEPZMqL3ETNln+OWo2SEb9KgpzwGC0yCEnolczxbzD2ui
   ux9SjIMyC27HhEXf8fuGbXfel+grvHZ88+ziaffR39r75/HfmV3tWbgww
   xN6r8knx8dqLW8QLmqDpf7P41If5cJi1M80elnFK7XV23q0oJ9FNlsvmh
   9MrAEqD7hVd7LKPhmFXD76EK4OJlwhMLYo9955ze2wZTCINTmZgkBsF41
   w==;
X-CSE-ConnectionGUID: aC6xDvJNS+CWUlFoQiKzjQ==
X-CSE-MsgGUID: D7eKueStRfqS57MozqbfMg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6400315"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6400315"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 04:13:03 -0800
X-CSE-ConnectionGUID: zr6HyjxqRGSQUF7MhWqi5g==
X-CSE-MsgGUID: yW6UkQAXSE+ScHupk3eQcg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="17062542"
Received: from yilunxu-optiplex-7050.sh.intel.com (HELO localhost) ([10.239.47.46])
  by orviesa007.jf.intel.com with ESMTP; 15 Dec 2026 04:12:58 -0800
Date: Tue, 15 Dec 2026 20:00:14 +0800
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
Message-ID: <ayErzsCNo82QaWUa@yilunxu-OptiPlex-7050>
References: <20261202-tdx-module-ext-v6-0-f6d8510fe498@linux.intel.com>
 <20261202-tdx-module-ext-v6-4-f6d8510fe498@linux.intel.com>
 <d872ca71-b73c-4b4d-b925-386de162cbdb@intel.com>
 <axuVQ3rlFNWqJD+1@yilunxu-OptiPlex-7050>
 <937f723b-16e1-4259-aaaa-3330181e8216@intel.com>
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
In-Reply-To: <937f723b-16e1-4259-aaaa-3330181e8216@intel.com>

On Tue, Dec 15, 2026 at 10:24:24AM +0800, Xiaoyao Li wrote:
> On 12/11/2026 2:16 PM, Xu Yilun wrote:
> >>> Don't enable any add-on features when DPAMT is on. In this case, the
> >>> extensions are inactive and the memory-adding process remains
> >>> unreachable, which avoids DPAMT-missing errors.
> 
> I found the "the extension are inactive" is not true. Patch 5 calls
> tdx_ext_init() even when tdx_ext_mem_setup() adds no memory.

It's not wrong, tdx_ext_init() will do nothing, just return success in
this case.

> 
> So just say,
> 
>   In this case, ext.required_pages is 0 and the memory-adding process is

I try to avoid describing the code literarily, I prefer to describe the
actual state of the extensions, so I'm thinking of:

  In this case, the extensions are disabled/off/unconfigured/inactive

Maybe 'unconfigured' is slightly better.

>   unreachable, which avoids DPAMT-missing errors.
