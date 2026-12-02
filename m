Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796196406;
	b=FfIJtMLINODzMecFnwbi5z/MoUOnHLvkyafiL3gQpGQA4CacM5V8ZYcCZyLu6bhubWdn
	 X2Ijsvq46CWpEuzP4CSpaRf55QYIV+mOUSSra0jX3Op+19uIyw6oFYQggc13gM0M4fnRY
	 7KCM5jKlsxBy4VKhX56/YctjToaD8mL14BVXy6twFqXBD8UI9VDvWhLoPrBt1TovyLjUv
	 lsoqVlnhsCNkkwaJrjch/8AwdG//KWk6SqG1PpLJ7n0LXVWiL1daDtiuPzQExNAGCnOJd
	 msggcdcGkB8FibGnNyFJU1uvU58AIooVoAcDNYMXx1wJb+xvvGzwwt0lS05VSdppzvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196406;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=uk5GnIafO5nk0WxJ5WQjZAZim35is/VORtQ30K00fHY=;
	b=nqB/2yhW7QDaHZjj2VGZQb/RE2PofunlflAIRnFVxLuKXScUxFpqiTLkdp2iV0WSFRCz
	 kyet6PkOryMGhXoYG+HgEqDWRLeoGPQJvIx3kdLdjG0lPccUfw4hOI8wEW718ACRqKZol
	 6jcz6/Dc3TPDfqcWj8+PIYY2B7jqyoC1bGzn65NjSDvY62UU52AbPI/20DaPklFa/H38K
	 +kFUWKdvEGG9yyB8ScoiplLEjZhb/6zH0RX0KLSG+ndpf23Ze/3HCdNI7gx3ZptdABG4O
	 49CN414eidDoQZU1GeHp5f/4JBXsv5m8AHUSK4yDZYIzVSY+KnnYSvI1cg94jDnBaHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BvKoEzeQ;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 954D7606A31A;
	Wed,  2 Dec 2026 07:26:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 954D7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BvKoEzeQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796196406; x=1827732406;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=uk5GnIafO5nk0WxJ5WQjZAZim35is/VORtQ30K00fHY=;
  b=BvKoEzeQo/MZs+VUe5yGb1NPPiraPjbraQLmvYJJA2HkF/SNryqMf0TZ
   jkCPxdK+usp+7kPXF/0Sl++h2psqeZjR1MHmx7TpAU56k2WgYQwQljlWu
   JTbjEFctrBk6nB6tFzM3acFUDBf9qvj+yrpx1wPp2zCCJgexnH8oFcE6k
   +o9GYQ/WJ/Zv+3GIY1B2jgZAyrZQITgFH7p586yXd9mzjgDiC/tXdb6bA
   kMfVdpqYfB/JC/DRjTJhW/6Tnw2DHyMggPVVpky0b0ifRNq0QM9/hqvYj
   xWxvSrmG+pNh5CEjLLwqKnvxccV7+pI4FwpMpZyaumGJot5dg03aOSL+i
   A==;
X-CSE-ConnectionGUID: 1pKYCB5/T+maLIoWk4BCBA==
X-CSE-MsgGUID: x1Gw+U2FTBCy0FN3BCtuLA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4950258"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="4950258"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 23:26:45 -0800
X-CSE-ConnectionGUID: nEKj2grmQI6t0o6wmtgBzA==
X-CSE-MsgGUID: jA3sxkngQNOKMy1s77hnbQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13237405"
Received: from xiaoyaol-hp-g830.ccr.corp.intel.com (HELO [10.124.240.90]) ([10.124.240.90])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 23:26:41 -0800
Message-ID: <4ca101ca-90e2-4245-8b13-c56846c3f081@intel.com>
Date: Wed, 2 Dec 2026 15:26:39 +0800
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
Subject: Re: [PATCH v3 1/9] x86/virt/tdx: Add SEAMCALL wrappers for IOMMU
 setup/clear
To: Baolu Lu <baolu.lu@linux.intel.com>, Xu Yilun <yilun.xu@linux.intel.com>
Cc: iommu@lists.linux.dev, x86@kernel.org, linux-coco@lists.linux.dev,
 kvm@vger.kernel.org, Jason Gunthorpe <jgg@ziepe.ca>,
 Kevin Tian <kevin.tian@intel.com>, Kiryl Shutsemau <kas@kernel.org>,
 Rick Edgecombe <rick.p.edgecombe@intel.com>, Chao Gao <chao.gao@intel.com>,
 Binbin Wu <binbin.wu@linux.intel.com>, linux-kernel@vger.kernel.org
References: <20261112043054.2664857-1-baolu.lu@linux.intel.com>
 <20261112043054.2664857-2-baolu.lu@linux.intel.com>
 <awQNpgjgIlwhXrqT@yilunxu-OptiPlex-7050>
 <ac7208aa-04a0-4fd6-bb32-b9478678fd19@linux.intel.com>
Content-Language: en-US
From: Xiaoyao Li <xiaoyao.li@intel.com>
In-Reply-To: <ac7208aa-04a0-4fd6-bb32-b9478678fd19@linux.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 11/24/2026 1:46 PM, Baolu Lu wrote:
>>> +            u64 *tdx_iommu_id)
>>> +{
>>> +    struct tdx_module_args args = {
>>> +        .rcx = reg_base,
>>> +        .rdx = __pa(param),
>>> +    };
>>> +    u64 ret;
>>> +
>>> +    /*
>>> +     * Retry only on TDX_INTERRUPTED_RESUMABLE:
>>> +     *
>>> +     *  - TDX_INTERRUPTED_RESUMABLE guarantees forward progress between
>>> +     *    calls.
>>> +     *  - On TDX_INTERRUPTED_RESUMABLE, all registers except RAX remain
>>> +     *    unchanged.
>>> +     *
>>> +     * The ABI spec also allows retrying on TDX_OPERAND_BUSY, but that
>>> +     * status doesn't guarantee forward progress, so retrying could spin
>>> +     * forever. The host serializes all TDH.IOMMU.SETUP and
>>> +     * TDH.IOMMU.CLEAR calls for an IOMMU, so the TDX module should never
>>> +     * report the operand as busy.
>>
>> Many SEAMCALLs return TDX_OPERAND_BUSY, and this is the generally expected
>> handling. I don't think we don't need the comment if nothing special.
> 
> I'd like to keep a shorter note. It's the usual handling for TDX folks,
> but people outside TDX may read this path too.

Can we check in what cases it returns TDX_OPERAND_BUSY? Can some SEAMCALLs other
than TDH.IOMMU.SETUP/CLEAR contend resources with TDH.IOMMU.SETUP/CLEAR and can
lead to TDX_OPERAND_BUSY? If so, the statement of "the host serializes all
TDH.IOMMU.SETUP and TDH.IOMMU.CLEAR calls for an IOMMU, so the TDX module should
never report the operand as busy" is not true.
