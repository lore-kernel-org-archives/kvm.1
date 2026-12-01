Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796105232;
	b=gVK0I3Kpltwsjd5Q36ij7NEb9ro0j9Bs6ITolgpLRQN7Y4XTLLTChu5kQnqKmc/Z+SYf
	 Gwdapjjkafqn5/knC+H8kgLvfOtETRheHin3N42drd0iT6N1+/kb8SfQj682Qa4qCOExI
	 1OQk+sU3Pfwn4G4UGbz4a8TRNjL5bD3HnCqaYCXb4aahwr2Sr4uYAB63CdCevNxB9KqdX
	 F0/vaJUBl99Rq47g6EGCjwZJKxmbqPKoG8PJlTJAu+OZRR/V7PN43PE1Gf+hmEiQUvhPg
	 TH5kXArpAi4OeJN8xM74aosOTUynav80Ws0pBxI6ew14Qd7cyjzALoESbrjkN/5jKJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796105232;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=TInVpl5YS2ah9M4Y2Pzd+5LBtJV2UWzimFKU1roUkyw=;
	b=sK/IRtg5vDOOsX7FOvYiFYsskP0UinYDUoD/Am3dhgHN/JNsTwJuz8A6dK6GwezkIKeq
	 TMkC2NdvC4cWgcrwosOpPfcPRFXztaN+Hr9GCKhyE6tL1zGb96n/AD4p609vVSRMZWXvp
	 k1z/8T0vHFHDKzDLmiJGAvsxoD+EH2roMphvjsWqVdTuqKgT/qZaBfzN1Sqeai5+jHfSG
	 8CfBwrJsFGf2G410m0V+AQ0iftdZL7bYu9k9k5vyI0QhejvFq+IMG2dRjyLzfMsKdSmTu
	 qYLATRGfTCPO24+7eX2LwPFCVzi5pNIHay4YgzhZGzjrz5HvDnZf1s0RUQlF2kEVfeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ITlxU9fr;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2856606A31A;
	Tue,  1 Dec 2026 06:07:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2856606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ITlxU9fr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796105232; x=1827641232;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=TInVpl5YS2ah9M4Y2Pzd+5LBtJV2UWzimFKU1roUkyw=;
  b=ITlxU9frgCB52ZfVLBqqF9HmpsuIBjptpiXs2LRGq4TRZZdr3Y4WZkrG
   BLbyHe7pSNm71EW78WE6mEy1OLlLWclo+q5NLQ84tQfzHf8NtnHQFNaVN
   KRB8PBGvaSfJVH2OiPZ6oY6l8x+Gtaw7nj33daTNUpYYzzVKA/bvUH2Y9
   6I1mbCzRf62jaCHq++9Sq+FRFoo2Vl1uy7FU1W1HyS/lDDk+6r1fEPOAW
   UeLWARF3puiAO32Lv0v/o3PXKsxE0PQAs+dwVEMwja9K1WuqVPC8c+/i/
   5yRoyceiWcKeTWQXk8p7cZ4bSnyr8ZYDO9XfIbqBLqwvgEW8MIk7Xcdc+
   A==;
X-CSE-ConnectionGUID: cMO5cbzhT7aIw5TbSqIlgA==
X-CSE-MsgGUID: 5bLrwt3dTuyvDy+gDo6cGw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4966979"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4966979"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 22:07:12 -0800
X-CSE-ConnectionGUID: jT9ql42HSc26XKAsLMgfgw==
X-CSE-MsgGUID: nFqMRqMEQNCieYyrYLk9UA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4610108"
Received: from unknown (HELO [10.238.2.182]) ([10.238.2.182])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 22:07:09 -0800
Message-ID: <f600e3fe-07d1-4450-8480-cf5e91bb0e94@linux.intel.com>
Date: Tue, 1 Dec 2026 14:07:06 +0800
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
Subject: Re: [PATCH v10 07/18] KVM: x86/pmu: Query perf-reported capabilities
 instead of RDMSR
To: Zide Chen <zide.chen@intel.com>, Sean Christopherson <seanjc@google.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Peter Zijlstra <peterz@infradead.org>
Cc: kvm@vger.kernel.org, Jim Mattson <jmattson@google.com>,
 Yosry Ahmed <yosry@kernel.org>, Andi Kleen <ak@linux.intel.com>,
 Stephane Eranian <eranian@google.com>, linux-kernel@vger.kernel.org,
 Mingwei Zhang <mizhang@google.com>, Das Sandipan <Sandipan.Das@amd.com>,
 Shukla Manali <Manali.Shukla@amd.com>, Xudong Hao <xudong.hao@intel.com>
References: <20261124213901.120572-1-zide.chen@intel.com>
 <20261124213901.120572-8-zide.chen@intel.com>
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <20261124213901.120572-8-zide.chen@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>


On 11/25/2026 5:38 AM, Zide Chen wrote:
> KVM reads MSR_IA32_PERF_CAPABILITIES directly, which bypasses the
> errata workarounds (e.g. RPL018) and sanitizing that perf applies to
> the value.
>
> Use the capabilities reported by perf instead. This also avoids
> reading the MSR twice during VMX PMU initialization.
>
> Signed-off-by: Zide Chen <zide.chen@intel.com>
> ---
> v10:
> - Re-purposed the patch "Snapshot host IA32_PERF_CAPABILITIES"
>   to simple references update.
> ---
>  arch/x86/kvm/vmx/pmu_intel.c | 7 +------
>  arch/x86/kvm/vmx/vmx.c       | 8 ++------
>  2 files changed, 3 insertions(+), 12 deletions(-)
>
> diff --git a/arch/x86/kvm/vmx/pmu_intel.c b/arch/x86/kvm/vmx/pmu_intel.c
> index 8f72a405e737..f916048b9c54 100644
> --- a/arch/x86/kvm/vmx/pmu_intel.c
> +++ b/arch/x86/kvm/vmx/pmu_intel.c
> @@ -775,16 +775,11 @@ void intel_pmu_cross_mapped_check(struct kvm_pmu *pmu)
>  
>  static bool intel_pmu_is_mediated_pmu_supported(struct x86_pmu_capability *host_pmu)
>  {
> -	u64 host_perf_cap = 0;
> -
> -	if (boot_cpu_has(X86_FEATURE_PDCM))
> -		rdmsrq(MSR_IA32_PERF_CAPABILITIES, host_perf_cap);
> -
>  	/*
>  	 * Require v4+ for MSR_CORE_PERF_GLOBAL_STATUS_SET, and full-width
>  	 * writes so that KVM can precisely load guest counter values.
>  	 */
> -	if (host_pmu->version < 4 || !(host_perf_cap & PERF_CAP_FW_WRITES))
> +	if (host_pmu->version < 4 || !(host_pmu->perf_capabilities & PERF_CAP_FW_WRITES))
>  		return false;
>  
>  	/*
> diff --git a/arch/x86/kvm/vmx/vmx.c b/arch/x86/kvm/vmx/vmx.c
> index b341af4c6057..f04f2d3884d9 100644
> --- a/arch/x86/kvm/vmx/vmx.c
> +++ b/arch/x86/kvm/vmx/vmx.c
> @@ -7889,14 +7889,10 @@ void vmx_vcpu_after_set_cpuid(struct kvm_vcpu *vcpu)
>  static __init u64 vmx_get_perf_capabilities(void)
>  {
>  	u64 perf_cap = PERF_CAP_FW_WRITES;
> -	u64 host_perf_cap = 0;
>  
>  	if (!enable_pmu)
>  		return 0;
>  
> -	if (boot_cpu_has(X86_FEATURE_PDCM))
> -		rdmsrq(MSR_IA32_PERF_CAPABILITIES, host_perf_cap);
> -
>  	if (!cpu_feature_enabled(X86_FEATURE_ARCH_LBR) &&
>  	    !enable_mediated_pmu) {
>  		x86_perf_get_lbr(&vmx_lbr_caps);
> @@ -7909,11 +7905,11 @@ static __init u64 vmx_get_perf_capabilities(void)
>  		if (!vmx_lbr_caps.has_callstack)
>  			memset(&vmx_lbr_caps, 0, sizeof(vmx_lbr_caps));
>  		else if (vmx_lbr_caps.nr)
> -			perf_cap |= host_perf_cap & PERF_CAP_LBR_FMT;
> +			perf_cap |= kvm_pmu_cap.perf_capabilities & PERF_CAP_LBR_FMT;
>  	}
>  
>  	if (vmx_pebs_supported()) {
> -		perf_cap |= host_perf_cap & PERF_CAP_PEBS_MASK;
> +		perf_cap |= kvm_pmu_cap.perf_capabilities & PERF_CAP_PEBS_MASK;
>  
>  		/*
>  		 * Disallow adaptive PEBS as it is functionally broken, can be
