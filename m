Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796103568;
	b=s5DTAjtTht/98IoazoMus6TfOBDZ8YhRJxmpT8DMwBCjWZjhzR4+OpBIOIyympXPrV0U
	 +KbhspdUS9CKWSbgad/XC7FHkmVbm4KLySGVqAJmdSaw6kiqAXV8eeEFbU2PR2dL46uP5
	 PcjQKxioOGuRhtvEB7/LhCXpNFv0pQchmk5v70dHu+T3hXWF5Bq07CifnHSAtrguiMTK/
	 al5YPsScovwFIg+xwLnzEmyPAp2kZTy97W+RsqhNRn+KZC592OP4FyZp4J0runjVP6+R3
	 WMQaF1QOGVnYfKD9jbYRdtnILeYzGPUMW/x/vTiWpUtEXmU1cchCSbumAgFrGprqQcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796103568;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=eYo9T8XZB6CIzIukR3Z9VCMnj8WfZe3Drm0V6Ol6tn8=;
	b=t6nzXqijtiRshBnvMIDjGdcaHzIqjWLjwx2TS80WFt9g19yy9ef5Inkr/FCJD09O62jH
	 ecqcKF+e0uke2ZfJAoF0ILdMlUWNbkNFyA+29RlrZLCOHIWakqBLim9tJWQr/5Lkcygf7
	 r82fElfbuZkcHh2NKpgQmqUZNlr4xWt+XFZsAm3S/JJ9DllhljnV75Lei5nS/cD/9dbGH
	 P46d1as4TxNIjtbhXViEXYVUZpgA1ImntLmRj9IFyiBE6VZm+mY9kjO9rqdMGfVtdt5K0
	 ptaj2ANzLES3TpHZDWERAlfRpamCcu+YqL9cRoceg+XeHVEcBEVOlUq62kMmhkFYr0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=b6xspuqf;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4521606A31A;
	Tue,  1 Dec 2026 05:39:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4521606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=b6xspuqf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796103567; x=1827639567;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=eYo9T8XZB6CIzIukR3Z9VCMnj8WfZe3Drm0V6Ol6tn8=;
  b=b6xspuqfVWbklm8vs3L7njsrmFRFuCJuEFLwl0f3r9BiJEqp8uO8nAe7
   5QDYDbi/TnK83CnZ/k1z8nA03jwZ8FwtfrStrAXetw8R8SmeM387JXiuR
   eGlU1AtZGtauGBW+CWtbN7W+YR1eHVtKQxwnpaY7zqWJDy3J3TlcDouRX
   OG9KJ2NBHv1+qLa0dJmXR23/0ccMlmsadavuWMXXCQGXdTEmtNlmkcH4e
   kEKYeAnNeWHGdOjeeiOtG/Nb7KCgrO8ri78XFIvvQbjNEoc1/f83OyayQ
   IAUgC2Gm64w7lc2hI1hexxgyXXgrjFVQJyzvVbZIUwqdXelAq9Xw2vXnZ
   A==;
X-CSE-ConnectionGUID: vrEsOFMTT5SsMdUgimb8Zg==
X-CSE-MsgGUID: XPzSF5yISfS3yXfUgbUKVQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="5006807"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="5006807"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 21:39:27 -0800
X-CSE-ConnectionGUID: BBu8Qc1YSOGP6uOZu1pEpA==
X-CSE-MsgGUID: 33Qa+KVER0eP4mnwz4qQ+Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13102671"
Received: from unknown (HELO [10.238.2.182]) ([10.238.2.182])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 21:39:24 -0800
Message-ID: <8d16e96d-1c25-4280-857a-34a11ff3bf64@linux.intel.com>
Date: Tue, 1 Dec 2026 13:39:21 +0800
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
Subject: Re: [PATCH v10 01/18] perf/x86: Add INTEL_TD_METRIC_FIELD_{BITS,MASK}
 constants
To: Zide Chen <zide.chen@intel.com>, Sean Christopherson <seanjc@google.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Peter Zijlstra <peterz@infradead.org>
Cc: kvm@vger.kernel.org, Jim Mattson <jmattson@google.com>,
 Yosry Ahmed <yosry@kernel.org>, Andi Kleen <ak@linux.intel.com>,
 Stephane Eranian <eranian@google.com>, linux-kernel@vger.kernel.org,
 Mingwei Zhang <mizhang@google.com>, Das Sandipan <Sandipan.Das@amd.com>,
 Shukla Manali <Manali.Shukla@amd.com>, Xudong Hao <xudong.hao@intel.com>
References: <20261124213901.120572-1-zide.chen@intel.com>
 <20261124213901.120572-2-zide.chen@intel.com>
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <20261124213901.120572-2-zide.chen@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>


On 11/25/2026 5:38 AM, Zide Chen wrote:
> Replace the hardcoded field width (8) and the equivalent 0xff mask
> used for PERF_METRICS MSR field access with named constants
> INTEL_TD_METRIC_FIELD_{BITS,MASK}.
>
> KVM will use INTEL_TD_METRIC_FIELD_BITS to derive the reserved bits of
> the PERF_METRICS MSR.
>
> No functional change intended.
>
> Signed-off-by: Zide Chen <zide.chen@intel.com>
> Cc: Peter Zijlstra <peterz@infradead.org>
> ---
> v10:
> - Keep literal 8 for umask shift in INTEL_TD_METRIC_AVAILABLE_MAX. (Sashiko)
> - Sync icl_get_metrics_event_value() comment with INTEL_TD_METRIC_FIELD_MASK.
> v9: new patch.
> ---
>  arch/x86/events/intel/core.c      | 11 ++++++-----
>  arch/x86/include/asm/perf_event.h |  4 ++++
>  2 files changed, 10 insertions(+), 5 deletions(-)
>
> diff --git a/arch/x86/events/intel/core.c b/arch/x86/events/intel/core.c
> index 1ac2ca35db53..c76d9aa8e5eb 100644
> --- a/arch/x86/events/intel/core.c
> +++ b/arch/x86/events/intel/core.c
> @@ -3180,15 +3180,16 @@ DEFINE_STATIC_CALL(intel_pmu_set_topdown_event_period, x86_perf_event_set_period
>  
>  static inline u64 icl_get_metrics_event_value(u64 metric, u64 slots, int idx)
>  {
> +	int shift = (idx - INTEL_PMC_IDX_METRIC_BASE) * INTEL_TD_METRIC_FIELD_BITS;
>  	u32 val;
>  
>  	/*
> -	 * The metric is reported as an 8bit integer fraction
> -	 * summing up to 0xff.
> -	 * slots-in-metric = (Metric / 0xff) * slots
> +	 * The metric is reported as an integer fraction
> +	 * summing up to INTEL_TD_METRIC_FIELD_MASK.
> +	 * slots-in-metric = (Metric / INTEL_TD_METRIC_FIELD_MASK) * slots
>  	 */
> -	val = (metric >> ((idx - INTEL_PMC_IDX_METRIC_BASE) * 8)) & 0xff;
> -	return  mul_u64_u32_div(slots, val, 0xff);
> +	val = (metric >> shift) & INTEL_TD_METRIC_FIELD_MASK;
> +	return mul_u64_u32_div(slots, val, INTEL_TD_METRIC_FIELD_MASK);
>  }
>  
>  static u64 icl_get_topdown_value(struct perf_event *event,
> diff --git a/arch/x86/include/asm/perf_event.h b/arch/x86/include/asm/perf_event.h
> index 1eb13673e889..ca630bc282fb 100644
> --- a/arch/x86/include/asm/perf_event.h
> +++ b/arch/x86/include/asm/perf_event.h
> @@ -418,6 +418,10 @@ static inline bool use_fixed_pseudo_encoding(u64 code)
>  #define INTEL_TD_METRIC_MAX			INTEL_TD_METRIC_MEM_BOUND
>  #define INTEL_TD_METRIC_NUM			8
>  
> +/* Width and mask of each metric field in the PERF_METRICS MSR. */
> +#define INTEL_TD_METRIC_FIELD_BITS		8
> +#define INTEL_TD_METRIC_FIELD_MASK		GENMASK_ULL(INTEL_TD_METRIC_FIELD_BITS - 1, 0)
> +
>  #define INTEL_TD_CFG_METRIC_CLEAR_BIT		0
>  #define INTEL_TD_CFG_METRIC_CLEAR		BIT_ULL(INTEL_TD_CFG_METRIC_CLEAR_BIT)
>  
