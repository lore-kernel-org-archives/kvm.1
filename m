Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797916898;
	b=z3BA1gwoBGoeSvjGawyslmvhpQJR3D8fxN5LdfxWapWyPHLsmHOIby8FU72TCTLaQGMF
	 tI2tw/cVqaHD9ZoPpOPy4gnOtUqo0n9hJYFYnEhzFdwAB74kzEWJIDpHf9Sc9Augs59VN
	 teUWXiLUDMqR+yQo6n9gX6MYNYfM07ApALXhWMD2estDOMQ9TptAgJ6dLzKzxp3bweWXh
	 m+lBckUCAqWD9WB9TaOjsOqmoCdvI/y3d7HyjcqNx7fH50jfkMdU7KSlYAwOyv+VuyfN2
	 5jud1aekYW8/Rm2Z56SdKSdmp+um7TVFbc7kxDa7lMgeQ/H2r1TQ6jJ//6RPTu5LI6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797916898;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ESxL/rjeircZ2uKtg142qj6ShLRwO5H6iZzD6DJzAGs=;
	b=K6WmwwxLIh4dycwtl50MKu0etpJhlD6oHuK3eEMxF5vyayuvq2Awa9HVKIzKUAgqrVXw
	 nmzWuHpS8KjfF49Ze84QSY+MRlXucEqbF1vQ2ECvC7ON4+XGEoojQKfmXTG7zpJVE3Q3T
	 3mOC0hB0ya3rLfLjhgaJYkVwVYtQyqbmff3mfYGMcDqHt8K9MwwCeVYWv8cJ3XB6fA+NY
	 0BWi6vGC2epGFATbMyDnLBHay4uE87jxNVlYy6pw+MvPAV0LOdmhFSPC5Xhq4pq6ZRSyt
	 4wG6tYsKM+SuZxcmw4pvXJh0usr9zUNxmDWsJEZ7Pi7xyAAQ3/o3J9yZVSufQkSVXEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=avDiGcNs;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AB9C606A31A;
	Tue, 22 Dec 2026 05:21:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AB9C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=avDiGcNs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797916898; x=1829452898;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=ESxL/rjeircZ2uKtg142qj6ShLRwO5H6iZzD6DJzAGs=;
  b=avDiGcNsk486JMm/YeGBSPGbT6648z6jDUqImkm6YbrFnIIl/H0B26yg
   OwYZquzSxMUR/SmlGEVeXUjOHiRfpSissAj/ADEYs4snsCrW6qlV8Je4C
   D2Ond2Nu/pASej0dCNuL8S53+qXz2yiNd0Qi+u337fhpnHpIVPWQDs/tY
   wIvWDTG4F1lnWCU+k35wWagHQi3lw9EC8pNllWhonJ4gtBm10RUp8hTmY
   nbEzeLZ+zY3cwBmPb3vD+76ogp+dWmcOyapN2JhwFJ2drsES7E9LRlBYA
   oA8qG9sHRk9R/+VdIqSV4SNCE2EA38CTyNBmcqDXpCo49kVwWC8L3nAut
   Q==;
X-CSE-ConnectionGUID: mPVHZKnnSNyHwL/t0a3TjQ==
X-CSE-MsgGUID: aMfbLxxOQ2eu+kiSvtIUaA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6902736"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6902736"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 21:21:37 -0800
X-CSE-ConnectionGUID: QZQc2a6uSQyZSTEfh7cm/A==
X-CSE-MsgGUID: eLeCbambSISYgnUDZqdo1A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="20902930"
Received: from soc-5cg2134p5m.clients.intel.com (HELO [10.238.3.131]) ([10.238.3.131])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 21:21:33 -0800
Message-ID: <820c0efc-e2b4-43ed-bba7-4b4140670c9b@linux.intel.com>
Date: Tue, 22 Dec 2026 13:21:30 +0800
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
Subject: Re: [PATCH v7 5/7] x86/virt/tdx: Make TDX module initialize the
 extensions
To: Xu Yilun <yilun.xu@linux.intel.com>
Cc: x86@kernel.org, linux-coco@lists.linux.dev, linux-kernel@vger.kernel.org,
 Kiryl Shutsemau <kas@kernel.org>, Rick Edgecombe
 <rick.p.edgecombe@intel.com>, Dave Hansen <dave.hansen@linux.intel.com>,
 dave.hansen@intel.com, kvm@vger.kernel.org, yilun.xu@intel.com,
 xiaoyao.li@intel.com, sohil.mehta@intel.com, adrian.hunter@intel.com,
 kishen.maloor@intel.com, tony.lindgren@linux.intel.com,
 peter.fang@intel.com, baolu.lu@linux.intel.com, zhenzhong.duan@intel.com,
 chao.gao@intel.com, artem.bityutskiy@linux.intel.com, nik.borisov@suse.com
References: <20261222-tdx-module-ext-v7-0-712075981c3c@linux.intel.com>
 <20261222-tdx-module-ext-v7-5-712075981c3c@linux.intel.com>
Content-Language: en-US
From: Binbin Wu <binbin.wu@linux.intel.com>
In-Reply-To: <20261222-tdx-module-ext-v7-5-712075981c3c@linux.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/22/2026 12:26 AM, Xu Yilun wrote:
> Continue fleshing out the extension initialization process. At this
> point the kernel has provided all memory and the TDX module is ready to
> initialize the extensions on the memory.
> 
> Initialize TDX module extensions via TDH.EXT.INIT. This process takes on
> the order of 100's of milliseconds, during which the TDX module loads
> its internal extension image into this memory and builds the execution
> environment. Once initialized, those add-on features can use their
> SEAMCALL leafs normally.
> 
> Note that TDH.EXT.INIT builds all configured extensions. The SEAMCALL
> leaf fails if any extension fails to initialize. The kernel does simple
> error handling: just fails the whole TDX initialization on any error.
> This aligns with the kernel's expectation that all configured extensions
> are essential to TDX runtime. If a nice-to-have extension appears in the
> future, this can be revisited. A potential solution is to have a new
> metadata field indicating which extensions get enabled/failed, then the
> kernel decides whether to continue or abort.

Nit:
The last sentence, is it a speculative future design?
If so, I don't think it's necessary to have it in the changelog.

> 
> Signed-off-by: Xu Yilun <yilun.xu@linux.intel.com>
> Reviewed-by: Xiaoyao Li <xiaoyao.li@intel.com>
> Reviewed-by: Tony Lindgren <tony.lindgren@linux.intel.com>
> Reviewed-by: Adrian Hunter <adrian.hunter@intel.com>
> Reviewed-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
> Reviewed-by: Rick Edgecombe <rick.p.edgecombe@intel.com>
> Reviewed-by: Nikolay Borisov <nik.borisov@suse.com>

Reviewed-by: Binbin Wu <binbin.wu@linux.intel.com>
