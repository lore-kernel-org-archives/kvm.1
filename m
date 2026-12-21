Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797822210;
	b=tRKuRLo8l1HUmeSs20IVFkaS5eJMiWq0WJr+WgOmAG0EhdRoXl+kyYzzXYU2sesea9hv
	 PrUBtrUM5bwuolQxwaEopQhMLx1FjOsowxp/t/+j5X16mHiy8wKnx021bL/cliupMLd+d
	 DUnUxb0kNEPT/44/paWHWJn8SWG0vk/UabioR7ulp2dQhACLWw83nm3WaKRnqU1U1OlOt
	 D8klLd5cHeJICLAlomFAC/bMrHCnljZEP2tXUoP4zJnN7IyPFp/pFUztQarZShS2VDrWM
	 2kGt84W/sgVLur/Sj5VnbpYyvsAN3uANhYUo4c09fVRbCW5FoEbLldMYsM+zyIsaJow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797822210;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Cc:Subject:To:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=+CK1rET4QVMZob1e2bAXbwNg7BXZ8hCHsaw61mBC9d8=;
	b=ek1liU/2kGfxcMkyxXFK0P3t9iWepPapdWfy59gkFMBmnzyE335fAR3QMYtWyR7HF8Ri
	 AH0pY0bhaBcUzX1k/OFm4Rgmc5wWVHQLamk+DIpa6OpuGWcBBgeymyE4a6JJuj1Fc1xAY
	 +Tk3yAFvyfcPi9sPGd+RTmhfnhKY5AkAnofeRCJdxXcEVLuK77cIK4tfLRrPPFnq7q4UL
	 8xaAoXR+eWB71QG1dQ8ye5TEmcCbe4TrhmitaUowLUiTFMFS07dnny3K+Vkun48WPLFzM
	 ag0xz4u9spK9jduZ+JEOhCh6W7ZlS4U67OucrZUOUzk/3XKhZUgCySEbqdgUs0hNseA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fjTgktTG;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AA8C606A31A;
	Mon, 21 Dec 2026 03:03:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AA8C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fjTgktTG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797822210; x=1829358210;
  h=message-id:date:mime-version:cc:subject:to:references:
   from:in-reply-to:content-transfer-encoding;
  bh=+CK1rET4QVMZob1e2bAXbwNg7BXZ8hCHsaw61mBC9d8=;
  b=fjTgktTGLUW4INGDyGLqah55Ri7YyY7m4Z5TspUlNXxaVF+elHY1/Ki2
   SJHsRj4TMJTVuzkZmNd8kIEoen2PBEhNTcBTKdCytIcNG6dgH32lPUBWX
   M67fPwvSAuCdJzvTS/TKmdkEN/jzy5RoxISoW0Q3ktNP34TJJ42vYlTrK
   Di6c8nsY8XsgaDkfOUULsDAWi/FvQoCZQPnSjlVIsaoi8lW91CaAiVbk8
   GFQ/BfjfLfN6K4fmzSOrLiEv0Yn1WE0mXxcsHiCiBvBSRc0ZJgf1JGcJz
   UZkMYThcGRaoe230pg0MKgde2JBWaYtlVi/oYn5BE5N2h6ZFEFka97krG
   Q==;
X-CSE-ConnectionGUID: FM9iStVQSDGhVv4ZrBvgsA==
X-CSE-MsgGUID: qL7Vf3iRRXiRsK4pfv3org==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6836372"
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="6836372"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 19:03:29 -0800
X-CSE-ConnectionGUID: PrKMjrf9SRmqs/tx39BpMw==
X-CSE-MsgGUID: LqOGKo8SQ9KAVHKEHao3nA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="18856375"
Received: from unknown (HELO [10.238.1.144]) ([10.238.1.144])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 19:03:25 -0800
Message-ID: <16f7ed4f-5ebe-451b-8eff-b78cc8a53377@linux.intel.com>
Date: Mon, 21 Dec 2026 11:03:22 +0800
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
Subject: Re: [PATCH v4 1/6] iommu/vt-d: Add interface for tdx-host trusted DMA
To: "Tian, Kevin" <kevin.tian@intel.com>,
 "iommu@lists.linux.dev" <iommu@lists.linux.dev>,
 "x86@kernel.org" <x86@kernel.org>,
 "linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
 "kvm@vger.kernel.org" <kvm@vger.kernel.org>
References: <20261212035940.504658-1-baolu.lu@linux.intel.com>
 <20261212035940.504658-2-baolu.lu@linux.intel.com>
 <SA2PR11MB484404DC69229FE5FAD7A13E8C5C2@SA2PR11MB4844.namprd11.prod.outlook.com>
Content-Language: en-US
From: Baolu Lu <baolu.lu@linux.intel.com>
In-Reply-To: <SA2PR11MB484404DC69229FE5FAD7A13E8C5C2@SA2PR11MB4844.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/18/2026 3:36 PM, Tian, Kevin wrote:
>> From: Lu Baolu <baolu.lu@linux.intel.com>
>> Sent: Saturday, December 12, 2026 12:00 PM
>> Subject: [PATCH v4 1/6] iommu/vt-d: Add interface for tdx-host trusted DMA
> 
> remove 'tdx-host'

Done.

> 
>>
>> An Intel IOMMU supporting trusted DMA (ECAP.TDXCS) provides a second
>> set
>> of DMA translation resources managed by the TDX module for devices
>> assigned to TDs. The tdx-host driver puts the IOMMU into TDX mode via
>> TDH.IOMMU.SETUP and exits it via TDH.IOMMU.CLEAR.
> 
> "An Intel IOMMU reporting the trusted DMA capability introduces a TDX
> mode in which a new set of DMA translation resources, managed only by
> the TDX module, control how a device accesses TD private memory securely."
> 

Taken as is.

>>
>> Because the VT-d driver holds the IOMMU hardware information and owns
>> the
> 
> s/VT-d driver/intel-iommu driver/
> 
> as commented before, let's try to minimize terminologies. This series goes
> beyond the IOMMU sub-system so we really want to be precise with descriptive
> words for others lacking IOMMU background to understand.

Agreed. I replaced "VT-d driver" with "intel-iommu driver" and dropped
terms like "DMAR unit" and "ECAP.TDXCS" from the commit message.

> 
>> host hardware state that the second set of DMA translation resources
>> depends on, add an interface for tdx-host to query these parameters,
>> acquire that state before TDH.IOMMU.SETUP, and release it after
>> TDH.IOMMU.CLEAR succeeds:
> 
> here we want to say that the tdx mode entry/exit is managed by the
> tsm driver which needs an interface to connect with the IOMMU instances
> enumerated by intel-iommu driver. The architecture also imposes certain
> restrictions on the host-side operations.
> 

Yes. I rephrased it like this:

Entering and leaving TDX mode is managed by the TSM driver (tdx-host)
through the TDH.IOMMU.SETUP and TDH.IOMMU.CLEAR calls to the TDX
module. The TSM driver needs an interface to connect with the IOMMU
instances enumerated by the intel-iommu driver. The architecture also
imposes certain restrictions on the host-side operations while an
IOMMU is in TDX mode. For example, the TDX module owns half of the
domain ID space, and the hardware ignores some host register writes.

> 
>>
>> - dmar_tdx_get_params() resolves the DMAR unit for a PCI device and
>>    returns its register base address (used by the TDX module to identify
>>    the IOMMU) and NUMA node (for TDX metadata allocation).
>>
>> - dmar_tdx_acquire() runs before TDH.IOMMU.SETUP. It checks required
>>    preconditions, reserves the upper half of the domain ID space for
>>    the TDX module, and marks the IOMMU acquired.
> 
> I'd move DID reservation into a new patch.

Done. It's now a separate patch.

> 
>>
>> - dmar_tdx_release() undoes dmar_tdx_acquire() if TDH.IOMMU.SETUP fails
>>    or after TDH.IOMMU.CLEAR succeeds.
> 
> I still dislike leaking dmar into interfaces consumed by drivers outside of
> iommu. 'intel_iommu_tdx_" prefix looks a lot cleaner IMHO.
> 
> and let's move them into iommu.c.
> 
> dmar.c should be really about init/enumeration/hotplug/etc. iommu.c then
> includes everything about run-time resource/operations around an iommu.
> 
> previously we didn't pay much attention on it. but gradually we should make
> it split more cleanly.

Agreed. The interface is renamed to intel_iommu_tdx_{get_params,acquire,
release}() and struct intel_iommu_tdx_params, and all of it is moved
into iommu.c.

> 
>>
>> Reject DMAR hotplug on units advertising ECAP.TDXCS, as no platform
>> supports both features and this keeps cached DMAR pointers valid for
>> the system lifetime. Export the new symbols only to the tdx-host module.
> 
> " Reject DMAR hotplug on units advertising ECAP.TDXCS " should be in a
> separate patch. It needs nothing new interfaces.

Done. It's now a separate patch.

> 
>>
>> Signed-off-by: Lu Baolu <baolu.lu@linux.intel.com>
>> ---
>>   drivers/iommu/intel/iommu.h |   3 +
>>   include/linux/dmar.h        |  19 +++++
>>   drivers/iommu/intel/dmar.c  | 139
>> ++++++++++++++++++++++++++++++++++++
>>   drivers/iommu/intel/iommu.c |   7 +-
>>   4 files changed, 165 insertions(+), 3 deletions(-)
>>
> [...]
>   > @@ -47,9 +47,28 @@ struct dmar_drhd_unit {
>>   	u8	ignored:1; 		/* ignore drhd		*/
>>   	u8	include_all:1;
>>   	u8	gfx_dedicated:1;	/* graphic dedicated	*/
>> +	struct mutex tdx_lock;		/* serializes acquire/release */
> 
> this can be moved to struct intel_iommu once the majority logic is moved there.

Done.

> [...]
> 
>> +
>> +static struct dmar_drhd_unit *dmar_tdx_find_drhd(struct pci_dev *pdev)
>> +{
>> +	struct dmar_drhd_unit *drhd;
>> +
>> +	if (!intel_iommu_enabled)
>> +		return ERR_PTR(-EOPNOTSUPP);
>> +
>> +	guard(rwsem_read)(&dmar_global_lock);
>> +
>> +	drhd = dmar_find_matched_drhd_unit(pdev);
>> +	if (!drhd || drhd->ignored || !drhd->iommu)
>> +		return ERR_PTR(-ENODEV);
>> +
>> +	if (!ecap_tdxcs(drhd->iommu->ecap))
>> +		return ERR_PTR(-EOPNOTSUPP);
>> +
>> +	return drhd;
> 
> can we use device_lookup_iommu() plus a check on ecap_tdxcs()?

Yes. Done.

Thanks,
baolu
