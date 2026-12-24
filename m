Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798129571;
	b=qFxPBPKhz4XpNhQFVyXOKka9dVrYCxh/9qFLisgqcCFfL9VROpAoi9sD9QX01wIoGQbn
	 NgcQBpyJiKZxiBIpJuGgkV7llMMXAKZz7fLBSRDYuvM9m14EfkoW9080nJjKrnZtxHSfD
	 PQL4o7flmPXS37Pt1uHlNCsBIXIURAZIT8zPmoB8UVcMbqMErsY8p+KuJz8Cf/tXX8KRb
	 uPDIAuZokMmY09e6D7atIhDsMpE+5VNcnmnLQyz8/3b8hg8EtRCIIiPYhharxZ1qpa5gj
	 HVd198j6uAFqkV+GeKbxjGtGSHpr7oJWyd4efneUNIiz3rqMMOKq4sFhINnOOXX35+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798129571;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=V0CvceSGKw8k2CY3SIg13UdOF8yDDDzwFu33kI9SN9Q=;
	b=hwBTWmb0M+VW4Ooa8Cj/IRz8POyk3sHXQD8wm7ROmek1rInWXPTdb2wYoVdAJhI6IEgQ
	 eARdh/Q/dfGFDhSAt3jexxc5i7BIX/6fevpK5TpBXv26FqaVoaWmn1cBSb8cSsftnubWK
	 yW99YLQfxb8EpBwrlnA9IvsBxS/qmopCXXhlgFXTGWec7pvA0UOuqJRKuolDX7Bbeuo10
	 EL71xZz5rxs4z368VDzG3fkqhAqwmvPYxavfDW2sH4JcFnNnP0o6XtulPBoi/zc65DOex
	 JZJF1GiwUVw+Wt+UQ6ZPSEyrk5iD0tNParo5V4/v6cdDGDC7puT5LX8EDmfuoCtRVrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EJbhwXpn;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C55C2606A31F;
	Thu, 24 Dec 2026 16:26:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C55C2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EJbhwXpn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798129571; x=1829665571;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=V0CvceSGKw8k2CY3SIg13UdOF8yDDDzwFu33kI9SN9Q=;
  b=EJbhwXpnn3INdejrcid4nCp3F5467e4FzbhPwKFTUhvc4ihYCUtyq2wL
   Mpzny3vuiyzOg2euJHIBu74DGaHHO/Yp3qvrParKpswlAZdIVlS0Lin5u
   ASIZADpEmp2IV3ZFPFV/U9oraRhr3GN/a6v4bLSu1lnwLf53QgbFQOBCy
   IQNedTE1MwovPc+d2kC5755QoYFiZ68Ca/GZjSX73c1kcWuAfDlHZh4td
   +bafEGgf9cvvTwxGJ2v9QwP3F7c+pShDKnrCYzRjEh0S6a/Ajd0J5qvjV
   J1b2e5HsRnsczO+YMaEC8qNOTT4+kOumsCbMYtmhLBJkUOo8DWxvF0e4m
   g==;
X-CSE-ConnectionGUID: ktv+wLvYRzKMwqZYJRsM2g==
X-CSE-MsgGUID: 810fmNyPSr+syj/b153jlQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7264710"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7264710"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 08:26:10 -0800
X-CSE-ConnectionGUID: oA3qkopJRQSHsh9km0r/sg==
X-CSE-MsgGUID: KwKxQLZLTEGv6/g4Rz4GnA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="19733479"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 24 Dec 2026 08:26:06 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgldj-000000001th-00xj;
	Thu, 24 Dec 2026 16:26:03 +0000
Date: Thu, 24 Dec 2026 17:25:12 +0100
From: kernel test robot <lkp@intel.com>
To: Guanghui Feng <guanghuifeng@linux.alibaba.com>
Cc: oe-kbuild-all@lists.linux.dev, bp@alien8.de,
	dave.hansen@linux.intel.com, hpa@zytor.com, iommu@lists.linux.dev,
	joro@8bytes.org, kvm@vger.kernel.org, linux-kernel@vger.kernel.org,
	mingo@redhat.com, pbonzini@redhat.com, robin.murphy@arm.com,
	seanjc@google.com, suravee.suthikulpanit@amd.com, tglx@kernel.org,
	vasant.hegde@amd.com, will@kernel.org, x86@kernel.org
Subject: Re: [PATCH v2 1/2] iommu/amd: Notify KVM when the guest APIC log
 overflows
Message-ID: <20261224172008.eYWmDCal-lkp@intel.com>
References: <20261224080719.180959-2-guanghuifeng@linux.alibaba.com>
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
In-Reply-To: <20261224080719.180959-2-guanghuifeng@linux.alibaba.com>

Hi Guanghui,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 204d9a62039b78714199e4e77b03d07618af1f3e]

url:    https://github.com/intel-lab-lkp/linux/commits/Guanghui-Feng/iommu-amd-Notify-KVM-when-the-guest-APIC-log-overflows/20261224-160718
base:   204d9a62039b78714199e4e77b03d07618af1f3e
patch link:    https://lore.kernel.org/r/20261224080719.180959-2-guanghuifeng%40linux.alibaba.com
patch subject: [PATCH v2 1/2] iommu/amd: Notify KVM when the guest APIC log overflows
config: x86_64-randconfig-2301-20261224 (https://download.01.org/0day-ci/archive/20261224/20261224172008.eYWmDCal-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261224/20261224172008.eYWmDCal-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261224172008.eYWmDCal-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/iommu/amd/iommu.c:1049:18: sparse: sparse: incorrect type in assignment (different modifiers) @@     expected void ( *notifier )( ... ) @@     got void ( [noderef] * )( ... ) @@
   drivers/iommu/amd/iommu.c:1049:18: sparse:     expected void ( *notifier )( ... )
   drivers/iommu/amd/iommu.c:1049:18: sparse:     got void ( [noderef] * )( ... )
   drivers/iommu/amd/iommu.c:1088:34: sparse: sparse: incorrect type in assignment (different modifiers) @@     expected int ( *notifier )( ... ) @@     got int ( [noderef] * )( ... ) @@
   drivers/iommu/amd/iommu.c:1088:34: sparse:     expected int ( *notifier )( ... )
   drivers/iommu/amd/iommu.c:1088:34: sparse:     got int ( [noderef] * )( ... )

vim +1049 drivers/iommu/amd/iommu.c

  1043	
  1044	static void iommu_notify_ga_log_overflow(void)
  1045	{
  1046		void (*notifier)(void);
  1047	
  1048		rcu_read_lock();
> 1049		notifier = rcu_dereference(iommu_ga_log_overflow_notifier);
  1050		if (notifier)
  1051			notifier();
  1052		rcu_read_unlock();
  1053	}
  1054	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
