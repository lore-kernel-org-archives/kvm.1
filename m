Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797836465;
	b=xvLQFRcqJXrXv/vbuN3xC/Zhr3jSgU5BXCIQ3hxQUkdx/YlgHzAC6jnVmbjGUFnBXnyz
	 y/5us0ijrQHQCfUj56qtgnxJ87nWXzcz3B0SU22MmGgzusTLlWr+H83WOlWcka0kKzMRH
	 RYI5BsdGxNQpG2uLdcH5279EcgT4kMEG5wGVXF9SEl2+HPq9XigK14g/OvNSd9lL/HxLK
	 g33h5etiyltdH/QXe5FmJtvHFTnh8XZTqXeHV3b1SxPJ9OhGMjj60U5ebogXM7j+pZ1rA
	 BCqw5V68zR/u5OgMVmKzmqcPUqghAa7s1DFGKkeuIscq0GeFgoCK/0N5jebspr5Cbjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797836465;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Cc:Subject:To:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Kgg9l6zxF3MXcv4AxSp4F6Rn5iyOc7DchzcLUTbg55k=;
	b=nqVBOuiuzYWi2BgVZBUhI/+GUxazoWNJjmwjxPz1tYiizyAQJBJAxAtNzDxph6iyvRv2
	 mlSaXnFNaQ+D3Hm2mKiMqwG8sCS9DdxxDszcakRKVDhQ1nFV2AhSEnOb2VY8BPj/7tQdD
	 FtJWv+wTZ8oYlu6J5xec/pTUEuJZPmZO8Bjbbo9MF5IEdZ/I/iU7jzC2gEm71XNhonB7e
	 2Peog4j/nMCXfm6INLjKwXKvmM1H7PUbis4iZlGSjCP8Zvi7ckAusPcIrrCvxK/vr/iPw
	 xS/s8QbcUf0bMiFpppIi1IgsTxuilaXG6exh8RkkEX+T8cUtc0x3qubHWCLmmipbuzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WAPmF9dU;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB368606A335;
	Mon, 21 Dec 2026 07:01:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB368606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WAPmF9dU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797836465; x=1829372465;
  h=message-id:date:mime-version:cc:subject:to:references:
   from:in-reply-to:content-transfer-encoding;
  bh=Kgg9l6zxF3MXcv4AxSp4F6Rn5iyOc7DchzcLUTbg55k=;
  b=WAPmF9dU+S+PGoHeGWInYAGcSE55F0na6TjZ+VPOl55eoXdR8LsRQY0C
   2YWScPLL8bE+yBetJjpo6c6eS6ARXk3NKcedvM4IVFXy8V4BTf8QQDLOM
   VIFfnILT7ofjmu8TcY/X1IZqP/f0IeEk0W6GDS4BeF/8mAxO1J+U3i4p8
   9AvQ0z+cciRVtKIrRVg/7jP3R9LHY0edBibwGCm1qqtQTTQmS6LUZpeaw
   0eYQY1uE8+Easw69QMSiSHcnQrJZqRzdSsqHZL4oYp8m/domqs0UHqM20
   nD6kR3xosyczmkC3KrCmUP4b4d9I07lSnq5TAyxb+o6EgRhYSA8w8QBty
   w==;
X-CSE-ConnectionGUID: j/OExSnVROWxv+phHg50sg==
X-CSE-MsgGUID: 4NibQ/vaRLm7Ci5DME77nA==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6831814"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6831814"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 23:01:04 -0800
X-CSE-ConnectionGUID: x2IAFzP5RBS/UDnZJEu43A==
X-CSE-MsgGUID: WkXfu6sWTgSEu+AkIYgPoA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="20603734"
Received: from unknown (HELO [10.238.1.144]) ([10.238.1.144])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 23:00:59 -0800
Message-ID: <22469b1d-7a79-4fe4-b32b-40f9931bf971@linux.intel.com>
Date: Mon, 21 Dec 2026 15:00:57 +0800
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
Cc: baolu.lu@linux.intel.com, Jason Gunthorpe <jgg@ziepe.ca>,
 Kiryl Shutsemau <kas@kernel.org>,
 "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>,
 "yilun.xu@linux.intel.com" <yilun.xu@linux.intel.com>,
 "Li, Xiaoyao" <xiaoyao.li@intel.com>, "Gao, Chao" <chao.gao@intel.com>,
 Binbin Wu <binbin.wu@linux.intel.com>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
 Dave Hansen <dave.hansen@linux.intel.com>, "H . Peter Anvin" <hpa@zytor.com>
Subject: Re: [PATCH v4 5/6] coco/tdx-host: Add skeleton to support PCI link
 encryption
To: "Tian, Kevin" <kevin.tian@intel.com>,
 "iommu@lists.linux.dev" <iommu@lists.linux.dev>,
 "x86@kernel.org" <x86@kernel.org>,
 "linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
 "kvm@vger.kernel.org" <kvm@vger.kernel.org>
References: <20261212035940.504658-1-baolu.lu@linux.intel.com>
 <20261212035940.504658-6-baolu.lu@linux.intel.com>
 <SA2PR11MB4844685096F3EC7949A03EA68C5C2@SA2PR11MB4844.namprd11.prod.outlook.com>
Content-Language: en-US
From: Baolu Lu <baolu.lu@linux.intel.com>
In-Reply-To: <SA2PR11MB4844685096F3EC7949A03EA68C5C2@SA2PR11MB4844.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/18/2026 4:09 PM, Tian, Kevin wrote:
>> From: Lu Baolu <baolu.lu@linux.intel.com>
>> Sent: Saturday, December 12, 2026 12:00 PM
>>
>> +static bool tdx_supports_tdisp(const struct tdx_sys_info *sysinfo)
>> +static void tdx_tdisp_init(struct device *dev)
> 
> why 'tdisp'? it's never mentioned or explained in any patch...

Fair point. 'tdisp' is beyond this series. These helpers actually gate
and register the link TSM, so I'll rename them to
tdx_supports_link_tsm() and tdx_link_tsm_init().

Thanks,
baolu
