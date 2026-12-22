Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797906721;
	b=L66KOOgv37C00Kf6j+hmbns4Dorf4uroC/sg0g+jHYmqsspKPeyvk3V2LUR5Z0CvjgwO
	 Wo8uortSubMgYMIYU7TLUKl1ulqo/ggO5qPQ5qV1IypRw0qESrTJoM3GkMDXtML7ExqWU
	 Q2l5FBKDJH1UYOiP43z+RXV4x7dFH3Jaxbi1vMd4Q+P2z03A3OBtP6AH9AqILPgD11VnU
	 PLF+KqLzdqJeFxpnNDR6yknhPtP47Jfn6CD4GhL9e+bPQt6H8g+dKFH/ePIWYupFUBt0t
	 fkxyjYMgQVV/iSpDByE1kJl4DlWAIFTsUow+kcOkTSpCR1pZKHpaHpSUEuEw3vuCiDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797906721;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=6HjY238hgZODkxenx2gLdqSA0BfmHm+v4ALXAMHB844=;
	b=szzVPMCCC4FCbWYJXwPfJ1VP3oRvdJVxFFFv6DHdQqZ8Y65kV+6Xrf6n1e6XEyscr9N/
	 rH4bB6ah9zmTx5oidz2hun3FKZx7Udgqd21oTd6DUnP7OnVWlcHaW7p3p9eRWnxlkVQ5p
	 psYB5Sks/3R1RSOFCZQZBY2asq2mtd6LEpdLEGxNVr9pWiFX5D75+xEtffbsYsZ52O4HG
	 MjOvvsY9kxBHFjZwfAP50DRYfhYD+tjAmk6TVcSVzHR/EMUE6T3Z88Fa/IVwR+YzbyVFm
	 KjpXuYHel2eDh1dTUA/WlA6itPnJ8YLMxj0kqImF/QU+7SP6MeTopGxcuvfm6/p2SAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gI2JbpbO;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B886A606A33A;
	Tue, 22 Dec 2026 02:31:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B886A606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gI2JbpbO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797906720; x=1829442720;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=GtXSVYiURLkW9DXo4bcqfUUW5fjqUoEVqU/fh42U1Xc=;
  b=gI2JbpbO0j7KW4mGMC8ges5Xe0FvY6cZ55FCP+vxFlYje7CN7F/nWw5e
   3Qy8bq7WbQUzubLOLYFqQ2kUJNcQ8oJiDgaiW4N2WDrGTQAlQY/Xklc0+
   xeomLKoWsccgxRXuN6U4T8T1Fu4tZIDMfKkoMO9hVqo12Z3EW5Dz9YmB1
   LbRhVprhFTtgS6Zznl/AMFYWdOUtq0AMKrPzeyJPQ+aq6Mij8z0vU+tmR
   EsWTU5kTj4EC4fqHTbQR/Kln0P7RCnVSn914wtm628y9evZWaKwDaSQAV
   ebG7rE/u8vh4HXvGP/tYxNkWWD8PFt7WMUKOVTfcT4wvM3YkxUM+hFFJl
   Q==;
X-CSE-ConnectionGUID: nenHkzBTRrOLRstFwoqF5w==
X-CSE-MsgGUID: NTJJXL7BQmOLlcUHvfS3tA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="1762729"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="1762729"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 18:31:59 -0800
X-CSE-ConnectionGUID: MZGbp8zCRT2R6KZv5VJiUA==
X-CSE-MsgGUID: Rc/LhW5dTj219u/kxa64BA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18632899"
Received: from soc-5cg2134p5m.clients.intel.com (HELO [10.238.3.131]) ([10.238.3.131])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 18:31:55 -0800
Message-ID: <1da1eb24-b996-460d-946e-7b24518f6053@linux.intel.com>
Date: Tue, 22 Dec 2026 10:31:52 +0800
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
Subject: Re: [PATCH v7 1/7] x86/virt/tdx: Move TDH.SYS.CONFIG operations into
 a wrapper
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
 <20261222-tdx-module-ext-v7-1-712075981c3c@linux.intel.com>
Content-Language: en-US
From: Binbin Wu <binbin.wu@linux.intel.com>
In-Reply-To: <20261222-tdx-module-ext-v7-1-712075981c3c@linux.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/22/2026 12:26 AM, Xu Yilun wrote:
> TDH.SYS.CONFIG is currently not wrapped in a SEAMCALL wrapper because it
> is not exposed to external callers (such as KVM), and also because the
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
> variant of TDH.SYS.CONFIG by adding a new leaf version for it. Selecting
> the version will add another branch, similar to how DPAMT is handled.
> 
> Before the version selection makes the caller logic even messier, move
> the register ABI operations into a wrapper.

Nit:
Since this patch is the cleanup/prep patch without functional change.
Better to add "No functional change intended." ?

> 
> Signed-off-by: Xu Yilun <yilun.xu@linux.intel.com>
> Reviewed-by: Nikolay Borisov <nik.borisov@suse.com>
> Reviewed-by: Xiaoyao Li <xiaoyao.li@intel.com>
> Reviewed-by: Chao Gao <chao.gao@intel.com>
> Reviewed-by: Rick Edgecombe <rick.p.edgecombe@intel.com>
> Link: https://lore.kernel.org/all/20260904215841.303070-10-rick.p.edgecombe@intel.com/ # [1]

Reviewed-by: Binbin Wu <binbin.wu@linux.intel.com>

