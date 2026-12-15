Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797301478;
	b=DO8SYymCJTHCRZLGYJB+Pw9eNktiv9VAjzVe/2/tzb7vJwfU7cyxKc+VtLHqiksJNkJA
	 pjTbnKXlnWbQwsmpjPqqYlBOaIg7X1fN1Iryj01DMjknKVU1L8DkI24ZVyC0o42VNybvk
	 2TzIP+cf5rXgItt0Wji2Ss6/gp8eFQwvHCsALNRH5s5nEKKPvGgY54vxu35SPNmOIQdyQ
	 IG4+T/5xsR3enySnn75g8U3jqZxQlNh6SuIk/rsfKgj9ArrZRsugMphQh0O9o1MbiPvAz
	 qO+qQpbQiKb1zUIrm6oVEWMqpA95f1b1ecl04y2kfvzbfhyW/p21F+xMu+GiHUdP4Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797301478;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=GqBuEvIlSJNeZDMwyYkr14AHKWawR8wml0AYKvmZaHM=;
	b=Uci2cRrPC2aSwIKkpBcZtbiYtaC051i7ja0t9U94k5imGwnf9VMJNYi7+h/pXXJOYjyq
	 4qkQuOP9cX34dUwudtMUvaSmypZX+O51Vz4Z8nw0rG9jWFINKg4f99IADny9Iimusr9jm
	 dJ95ggKc/pAs5tgYbb344/WSbXNzNmDiZlRIxlo78aCV+kMCSM352bq5Yw8nzKfwzl5IW
	 xU6RXJB/wFmbHMtTGvwvW74oW2D/SyRvLm841X+mSmskBVOFfSJk/33W1SCDelU0s9AIY
	 8pvenNbTQlYVyUu4qDouqJ7Cla07Ggyb7JfvoxnGWae574Ns8AczuydL8jO0PhCQ1kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cAAnqrLY;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E56CD606A31D;
	Tue, 15 Dec 2026 02:24:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E56CD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cAAnqrLY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797301477; x=1828837477;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=8C7Qz2UelxWExtme0sidycrEsitnV344fQDuSU//mV4=;
  b=cAAnqrLYc4s70w/07mx/b5VqBioEa4j7yS5cqrIxDgFQ/K0LLA30FaMq
   zgATyyPiAY2r0L1JAWg/7XqnDqMmRK3dYLP3OX3Tg5r4iBEHmJoRkLp7K
   3CBLy4nAQgCwTASTHuQio/9e3S/pkfy7CnK9WYlEgcYAYC3qawz4JzuxP
   zwgqfzzzQ6smHxR2e7UyXjNAbMl1LnWreWoX76+kAe2IpemAkr+k3er5F
   pj21bL196qKlgqiyqfVIIV7ct2DyLRsKSzbY5JRJ5DSDJbBj/vAO4PQf+
   mZropxoD4IAza3zya9lGas1lTtpwh0mq/+UM+2M3D9lwgY+DmSNFrOQr4
   A==;
X-CSE-ConnectionGUID: gALxWJsERQaEc7CTyn1/Ug==
X-CSE-MsgGUID: 7rTh9dC1SkW3FjhlKB9mpA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="1106973"
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="1106973"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 18:24:32 -0800
X-CSE-ConnectionGUID: kpvUYNZbS5yDERZDZ5+Dtg==
X-CSE-MsgGUID: n8p+Px5rSByLApONrULc3Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="17030074"
Received: from unknown (HELO [10.238.0.101]) ([10.238.0.101])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 18:24:27 -0800
Message-ID: <937f723b-16e1-4259-aaaa-3330181e8216@intel.com>
Date: Tue, 15 Dec 2026 10:24:24 +0800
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
 <20261202-tdx-module-ext-v6-4-f6d8510fe498@linux.intel.com>
 <d872ca71-b73c-4b4d-b925-386de162cbdb@intel.com>
 <axuVQ3rlFNWqJD+1@yilunxu-OptiPlex-7050>
Content-Language: en-US
From: Xiaoyao Li <xiaoyao.li@intel.com>
In-Reply-To: <axuVQ3rlFNWqJD+1@yilunxu-OptiPlex-7050>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/11/2026 2:16 PM, Xu Yilun wrote:
>>> Don't enable any add-on features when DPAMT is on. In this case, the
>>> extensions are inactive and the memory-adding process remains
>>> unreachable, which avoids DPAMT-missing errors.

I found the "the extension are inactive" is not true. Patch 5 calls
tdx_ext_init() even when tdx_ext_mem_setup() adds no memory.

So just say,

  In this case, ext.required_pages is 0 and the memory-adding process is
  unreachable, which avoids DPAMT-missing errors.

>> From the code, no add-on feature doesn't mean ext.required_pages is 0.
>> That is, it is still possible tdx_ext_mem_setup() can call tdx_ext_mem_add() to
>> add memory to TDX module and cause DPAMT-missing error.
> 
> No it's not possible.
> 
> I have a comment in patch 3.
> 
>    /*
>     * Skip the memory setup if no memory is required. This may happen when
>     * no add-on features requiring TDX module extensions are configured
>     * via TDH.SYS.CONFIG.
>     */
>    if (!ext.required_pages)
> 	return 0;
> 
> I feel the "This may happen" cause the confusion. Let me change
> something confirmative:
> 
> 	/*
> 	 * Skip the memory setup if no memory is required, for example, when no
> 	 * add-on features requiring TDX module extensions are configured via
> 	 * TDH.SYS.CONFIG.
> 	 */

yeah. The changed comment helps.
