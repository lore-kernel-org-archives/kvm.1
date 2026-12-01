Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796103843;
	b=2JbLsYxCUFDhW6XD2R1/3CbDogFlswZQ4nDwV5Z1lrOySWlYFv6h6fsqjEh2KbBYlhif
	 sZRpgoHO14X0U9LUTiOoO6wB86EBFV5ajjqQyBRgDFcdDDQ+ooXWn+wn+zgtjtd/EGC/f
	 fH4wn/7x+Bixwq10TGjs1H4Y7Of0bwwGeeP/agRbLKk55Icj0PXrj2dMntG3pqeog/7B/
	 V+MJVd3ffq/OASrNrFD/01c0bJcsotFevzfn6Y14cO5Lw9bSSPF/hTMJhrVuSYR/8pNBR
	 iatLXDaBVE00iAJWW03DJnNzGifTXLdJImAGjtbDhPTloci2DvU3OwBdlZ3QbBSg78w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796103843;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=QeDYKdprRTlzd+kkbyUJnQ1r0nmEZjraKdb6CDIQpug=;
	b=28Ul3TxZx4/8156ivllTU6pSXigc80CKJXC7fIrXHpHg7AbEt3utrsoyDzfyQFnI8Bsl
	 4U3KFXO48RRNsK068OACcRY5iszhVGAFN3mqyRO9jfBJvw1HW9OTA5wINDArx2V42kjkD
	 uGyfWHqye8J9dR9Yudyz5XttVSOJ2Pz7Eskw8JKS6jElu0R5iZlxSDwpOb0tXCxo2PSiC
	 zyIJnWOqVGjQIPsyz228tmnEZUU78ahROWY+lL36181UdBT9Em5ZDNC9zVqrYS3S7rNSU
	 tjeSLY8CzuH0Jlh8vy2+NqqEOel4vhgdPrMa2eZg+OP9gKupdHcuy5CJuzEcqcV/QNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EJNegENy;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7714D606A31A;
	Tue,  1 Dec 2026 05:44:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7714D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EJNegENy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796103842; x=1827639842;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=QeDYKdprRTlzd+kkbyUJnQ1r0nmEZjraKdb6CDIQpug=;
  b=EJNegENy/2yoMX7+eW9cgvjX70srSjxf1A3/2wYL8DCGrh03yAM0jxs3
   py2lUHz4mfkI2H9A9NZiyDyKmgtcjRitDWS5lWKH/AzeOO8FXD/WhZJUT
   qHjWPaNfRfwwPkeczmccqR8PhkyglKVYjvOmmVVnlwEwJpeNMzatO+BGP
   kjtKxFJZifweQcI67n3a6L2PA1hn76eb3oqEIaJjhlk9gAbVR5vs7A8g8
   3AGsjqB3fRjlp+1xD1yqpaRNJO1hvLs0anxO48qi0i0zlRAmXCYgdg6YG
   psfJxM5AmGUzZgZLzAEcQhIsKkzf0GrjrQqOtYUiMrV8+vIiGzAbGXyW3
   g==;
X-CSE-ConnectionGUID: EOLLyBv6RSGIuRVnHRYCag==
X-CSE-MsgGUID: EwTHvXjDSVe13+cEOj6edQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4875780"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4875780"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 21:44:02 -0800
X-CSE-ConnectionGUID: 8tb5RblcThGq0P4KtRRnQw==
X-CSE-MsgGUID: PfCH41j4RgC2c1e35uO4Fw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13103349"
Received: from unknown (HELO [10.238.2.182]) ([10.238.2.182])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 21:43:59 -0800
Message-ID: <0087b250-32e7-4350-a2b4-21ae8f993050@linux.intel.com>
Date: Tue, 1 Dec 2026 13:43:56 +0800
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
Subject: Re: [PATCH v10 02/18] perf/x86/intel: Do not inflate capabilities for
 guests
To: Zide Chen <zide.chen@intel.com>, Sean Christopherson <seanjc@google.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Peter Zijlstra <peterz@infradead.org>
Cc: kvm@vger.kernel.org, Jim Mattson <jmattson@google.com>,
 Yosry Ahmed <yosry@kernel.org>, Andi Kleen <ak@linux.intel.com>,
 Stephane Eranian <eranian@google.com>, linux-kernel@vger.kernel.org,
 Mingwei Zhang <mizhang@google.com>, Das Sandipan <Sandipan.Das@amd.com>,
 Shukla Manali <Manali.Shukla@amd.com>, Xudong Hao <xudong.hao@intel.com>
References: <20261124213901.120572-1-zide.chen@intel.com>
 <20261124213901.120572-3-zide.chen@intel.com>
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <20261124213901.120572-3-zide.chen@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>

On 11/25/2026 5:38 AM, Zide Chen wrote:
> intel_pmu_broken_perf_cap() works around erratum RPL018 by forcing
> perf_metrics on for RPL and MTL P-cores. When running as a guest, this
> may erroneously advertise a feature the vCPU does not possess.
>
> Skip the workaround when running under a hypervisor.
>
> Fixes: 97588df87b56 ("perf/x86/intel: Add common intel_pmu_init_hybrid()")
> Fixes: dd384d661f06 ("perf/x86/intel: Fix intel_cap handling on hybrid PMUs")
> Signed-off-by: Zide Chen <zide.chen@intel.com>
> Cc: Peter Zijlstra <peterz@infradead.org>
> ---
> v10: new patch.
> ---
>  arch/x86/events/intel/core.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/arch/x86/events/intel/core.c b/arch/x86/events/intel/core.c
> index c76d9aa8e5eb..dbd84d82f36d 100644
> --- a/arch/x86/events/intel/core.c
> +++ b/arch/x86/events/intel/core.c
> @@ -6163,6 +6163,10 @@ static void intel_pmu_check_extra_regs(struct extra_reg *extra_regs);
>  
>  static inline bool intel_pmu_broken_perf_cap(void)
>  {
> +	/* Don't inflate capabilities when running as a guest. */
> +	if (boot_cpu_has(X86_FEATURE_HYPERVISOR))
> +		return false;
> +
>  	/*
>  	 * The Perf Metric (Bit 15) is always cleared on P-core of
>  	 * RPL and MTL. Details can be found in RPL018 erratum.
