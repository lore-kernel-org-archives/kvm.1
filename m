Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796105768;
	b=w8hZhlCH6DkQaDM41f3V52kIOiPW5YfJ4ZC377g2wMXnlSrOAC//9V2jMXzluTL57bbF
	 0qwl+7C7o+SXAmaImtMZ0q59+2frQh7ZXK9caiXqYsiBlcGsVbXzsxgIRSZFbDMRRE9Ft
	 m6PyPVMM0JNnHKskoTZlILWLnHPTgM3CH1+OuY7G5ipqUWjVNlOo5hyzBo4LXezqP2L2+
	 GiJT9zOFX6V38cnHiJNXF2gMi/3JGwyO4T6qXONGWDQJWDWZVkQ4JLYHlIWlsBBcAFpOs
	 gPZwFgWW5x1haaeBNlr/td75QT72tzRe1dmaei+jb/WLGZmnG5QyHP5MxSjYNTIP6ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796105768;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=NrTIUuFMzRUbfiQBFrRrCE6ofz6gDhTo2iHY7Dkmb3M=;
	b=b5M/DJy4MozCL5W6LUPVmqgioc2X2ebE1CGbfuXI5y/vtHTk6rgJtWmJMosD8cKbn2Us
	 XDxCfVo/DQ5hqCPcbf5e8rl0VSvuMhUzu+fhrekNe9bdaaZbX5fE+Dx8j0Xs9aqhGNz4N
	 XChKJ+Wejk69/Ae10h+mPU7KLb+Q05Ra8AvdmYb1O3IkC9nmve5LkD2tVUvI8e2950BNv
	 wA0daTChdAf01gz7118xxFsjR7fvltdrCXDbSM0HMuZ4O9pC+FyqpWXPHrlzDAPjWENF7
	 fLPAOz/8HTQyNPZFf0Hg9uitizRdxQFEoPiqkP1duY4oX/HEZInfFEHWe420tShATZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=USr9GHOL;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B490606A31A;
	Tue,  1 Dec 2026 06:16:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B490606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=USr9GHOL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796105769; x=1827641769;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=NrTIUuFMzRUbfiQBFrRrCE6ofz6gDhTo2iHY7Dkmb3M=;
  b=USr9GHOLv1YW8zhfjHvcAanc9TaDimrMhven8Lem5Y0mBn3nqpZSvRMv
   Tf9ZHkA+7hZYmxIdFM9BA2qSFplqEnxO+w0Hsw/TPwoEqmV+3us33BImS
   gtA6dlcCUbOwl/q1LE06L+Y2C+QNInoyCcFVWa3yvsGwcPkULCpqA1AHk
   FknWaMMz/h6TNi3RNpo9l7Z9zehmJQNZjI1Dghrg+IIn2WkO1zidu9CH5
   7Iy4zIe1J+7J2cK56+sJ41gI6nb/uwFvuTKCpku8l7+W4IJNlVha/I5YE
   JVYVntb5gX30OnKd67IAieI5Qde1CDHA/nkejtN3HIk6WUsw6YWbRpFwr
   g==;
X-CSE-ConnectionGUID: jdIaASlJQI6lKf65mIPgIQ==
X-CSE-MsgGUID: wW/+1GxWSmuRYW7ZOwb+Yw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4967879"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4967879"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 22:16:03 -0800
X-CSE-ConnectionGUID: dBRl2A5UTxq01yBgriuIUg==
X-CSE-MsgGUID: fH5KbWb7RNuAzB+nDhXxRg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4611595"
Received: from unknown (HELO [10.238.2.182]) ([10.238.2.182])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 22:15:59 -0800
Message-ID: <11dedaf5-b7bc-4635-aaa3-10b1ffff3a6a@linux.intel.com>
Date: Tue, 1 Dec 2026 14:15:56 +0800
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
Subject: Re: [PATCH v10 09/18] KVM: x86/pmu: Mask only OS/USR bits when
 filtering fixed counters
To: Zide Chen <zide.chen@intel.com>, Sean Christopherson <seanjc@google.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Peter Zijlstra <peterz@infradead.org>
Cc: kvm@vger.kernel.org, Jim Mattson <jmattson@google.com>,
 Yosry Ahmed <yosry@kernel.org>, Andi Kleen <ak@linux.intel.com>,
 Stephane Eranian <eranian@google.com>, linux-kernel@vger.kernel.org,
 Mingwei Zhang <mizhang@google.com>, Das Sandipan <Sandipan.Das@amd.com>,
 Shukla Manali <Manali.Shukla@amd.com>, Xudong Hao <xudong.hao@intel.com>
References: <20261124213901.120572-1-zide.chen@intel.com>
 <20261124213901.120572-10-zide.chen@intel.com>
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <20261124213901.120572-10-zide.chen@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>

On 11/25/2026 5:38 AM, Zide Chen wrote:
> In preparation for supporting AnyThread deprecation and RDPMC Metrics Clear
> Mode, mask only INTEL_FIXED_0_KERNEL and INTEL_FIXED_0_USER when updating
> fixed_ctr_ctrl_hw in kvm_mediated_pmu_refresh_event_filter().
>
> Masking the full 0xf nibble would cause two issues:
>
> 1. AnyThread for fixed counters 0-2: When a counter is allowed, copying
>    the full nibble from guest-visible pmu->fixed_ctr_ctrl back into
>    hardware-visible pmu->fixed_ctr_ctrl_hw would resurrect AnyThread in
>    hardware, defeating SMT cross-VM isolation.
>
> 2. Metrics Clear for fixed counter 3: If an event filter denies fixed
>    counter 3, clearing 0xf inadvertently strips METRICS_CLEAR_EN from
>    hardware. If the guest sets METRICS_CLEAR_EN and executes native RDPMC,
>    metrics will remain uncleared, returning stale data.
>
> Masking only the OS/USR bits gates hardware counting without
> clobbering other control bits, matching general-purpose counter
> filtering which only masks the event ENABLE bit.
>
> Suggested-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
> Signed-off-by: Zide Chen <zide.chen@intel.com>
> Reviewed-by: Jim Mattson <jmattson@google.com>
> ---
> v10:
> - New patch split from "KVM: x86/pmu: Support RDPMC Metrics Clear Mode".
> ---
>  arch/x86/kvm/pmu.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
>
> diff --git a/arch/x86/kvm/pmu.c b/arch/x86/kvm/pmu.c
> index eef2f792dc9e..dba651d4e449 100644
> --- a/arch/x86/kvm/pmu.c
> +++ b/arch/x86/kvm/pmu.c
> @@ -557,7 +557,10 @@ static void kvm_mediated_pmu_refresh_event_filter(struct kvm_pmc *pmc)
>  			pmc->eventsel_hw |= pmc->eventsel &
>  					    ARCH_PERFMON_EVENTSEL_ENABLE;
>  	} else {
> -		u64 mask = intel_fixed_bits_by_idx(pmc->idx - KVM_FIXED_PMC_BASE_IDX, 0xf);
> +		u64 mask;
> +
> +		mask = intel_fixed_bits_by_idx(pmc->idx - KVM_FIXED_PMC_BASE_IDX,
> +					       INTEL_FIXED_0_KERNEL | INTEL_FIXED_0_USER);
>  
>  		pmu->fixed_ctr_ctrl_hw &= ~mask;
>  		if (allowed)
