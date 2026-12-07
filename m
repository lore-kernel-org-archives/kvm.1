Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636951;
	b=lZoImvj9a+S1cB5kTjHpFZFR+digPyk0SI7VPkuMSRbxM4lsUrc9Wa5ZmrP/gEAJ0dRc
	 OeJOUE4VkWmffiCCnBg6LP/nan8SrM2LyjZjTJ3s4nJZatiyyGhcCAINNVm19DyS+vkgK
	 3Jd7oFuxIW9/WJOvpYrNspn3aIVo33/RQwYceZlPrlOISlIbCfdb6uDXbFMQS5wxMSuzg
	 LMigJSSXMTnHfNxVh07/0irKz8eJ/JpuwGvaj5k9VQV84q1/oZwDbFr8wSzgfF3ewHQ5u
	 4JQ/5j5wR1yLYAXKik20oEz6uoh0I44FMlBI1gu4QRFaCgL2vGe9YoLFrHzEvKcS6oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636951;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=M6QW6HiOB7xRBoY+xMUAgdK4m+Gmp5TQQgNYkJ6GUK4=;
	b=1maTZ8Rim4aw35nl9vujVKy591Q2+qfGa0xKZvncB70S70PqU59toN35lRxaEUWXwLiz
	 DKuBySdjhiZ+m7z97tKoAZ2ClyfIPh9HEpnkNHmIvcKv42JN9Ign7bNZ4dnZyiblZbpda
	 ItQ10opbzADW/QsL/Zs7x92gK6ddZLrlJ3pxKqnEfKqlzshVKDKXFbriJADL9nM+nxFub
	 1NtQpw2FpVE4kno8r9y66ZMl18i4aP3zGjrGmcDUj7CJmUiCodN/850mlO8Adis3bZvsy
	 rkHYdA778AEWjo/bvPClmcoRnjEPqppvA3mN30NtBPO997pD+nDM9t0+yjGEh5yPMkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IVa1RPZP;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0762606A682
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 09:49:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0762606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IVa1RPZP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796636951; x=1828172951;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=M6QW6HiOB7xRBoY+xMUAgdK4m+Gmp5TQQgNYkJ6GUK4=;
  b=IVa1RPZPRoUPx/b3lYeyTh9bqj/FgHit4fG5b+nbYsfC/BEU7le1suk/
   NeFHUXdfsIoy1HUzK6ZyB4kTlSuwedSe0p3cJyf0BAHGBfukXOu74OVq4
   W0izJzgocJO/K2gTU44ApA3kdX20S9HzXnsuP4e8Ivk8XipPmEwrF2Sa5
   wAg4/u4c2I7pawpVrm9P0wn3FETGd5GTXYWTUW60E1gF63Ce6A89VjLUe
   w9OO61ErJSfC90JR9g0FdqVLWiaRgAz3z/HQ+zl/SQMpWIOVChK1U/JBy
   G9fYv4H3OgpXUWEfuvBelaPTPGgS9KLCSt1uCE36pkEmbsDRx3PwIQmvB
   A==;
X-CSE-ConnectionGUID: BxLkwlZNRoiaBhxMRcTnow==
X-CSE-MsgGUID: iAYQzS/ERmGsu5qiNENUoQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5466408"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5466408"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 01:49:11 -0800
X-CSE-ConnectionGUID: UZrV9Qi7Q0uY+/9B5ql8+Q==
X-CSE-MsgGUID: Jsb3Tp5rRea8b4+dY/63xw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14952161"
Received: from yilunxu-optiplex-7050.sh.intel.com (HELO localhost) ([10.239.47.46])
  by fmviesa007.fm.intel.com with ESMTP; 07 Dec 2026 01:49:09 -0800
Date: Mon, 7 Dec 2026 17:37:32 +0800
From: Xu Yilun <yilun.xu@linux.intel.com>
To: sashiko-reviews@lists.linux.dev
Cc: Peter Fang <peter.fang@intel.com>, kvm@vger.kernel.org
Subject: Re: [PATCH v3 7/8] x86/virt/tdx: Enable the quoting extension
Message-ID: <axZ+XDsUQmdH/Y/q@yilunxu-OptiPlex-7050>
References: <20261204182022.324230-1-peter.fang@intel.com>
 <20261204182022.324230-8-peter.fang@intel.com>
 <sashiko-outbox-250464@kernel.org>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-250464@kernel.org>

> [Severity: Medium]
> Does tdx_ext_mem_setup() need to flush dirty KeyID-0 cachelines before
> passing newly allocated extension pages to TDH_EXT_MEM_ADD?
> 
> Enabling TDX_FEATURES0_QUOTE makes ext.required_pages non-zero, activating
> tdx_ext_mem_setup() after config_global_keyid()'s wbinvd_on_all_cpus().
> It allocates fresh pages with alloc_contig_pages() and passes them to
> tdx_ext_mem_add() without clflush_cache_range() or wbinvd_on_all_cpus().
> 
> Both config_global_keyid() and tdx_clflush_page() flush KeyID-0 cachelines
> because hardware does not guarantee coherency across KeyIDs.  Unless

This is not the case anymore.  The flush turned out to not be needed by the
final TDX HW. A patch is fixing the historical misunderstanding:

https://lore.kernel.org/all/20261015191710.3632302-1-rick.p.edgecombe@intel.com/

> TDH_EXT_MEM_ADD flushes them internally, later writeback of dirty KeyID-0
> cachelines could corrupt encrypted extension memory or trigger #MC.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261204182022.324230-1-peter.fang@intel.com?part=7
> 
