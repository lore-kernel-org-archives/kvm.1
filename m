Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901802;
	b=vB2krezD5Ife4qvrGxsil3A0YgaxkWB1hB7eFXRYCB8O7XkFFp4s1+0rZ01vFgedxcGT
	 vkXkN4A91nRcfi6n5Hio6VoReAfk8TJ9yYSo5RO7tQQgqqap4zAZVPLFOvtkwDOerTojh
	 eimGJH004TwTKLePGD5JQuRlJ2PQ6hxmpNu7Pl8KwDG7kLT8Qq9GYKOaRFBsu9lqeRNXO
	 ocxrbceb7VQ48/k/pAqXi9GXS2YhCfCmVt846G24I0D1krgcrrREAErStr3zL5n+PZmZ3
	 8yFOVIXldgkh+Rxfm/lFqrZ1h8qWe4iw/C1o9urASKkTcP/oZs43DwspEedru+nyCGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901802;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Gz08ScuVjRvIEVooMmQqpIm1hKTLBu3XtGu4bDmMDkk=;
	b=UH/+5lnVMVOlfP0jwF+mTI2OL7kKL4URrNpUOOBGd/LxHIh3JcGkp+tXeLDCI58wLgoQ
	 hvp+OItQugbJzG7ega8n3Bc/MfsVuxhO3glwHZ7HrzvzVTpKQNuJyIloblHB24voGGAon
	 yhxbFKqXkNy2FTnen/+tCqpd399RHM/8HH9WplI9bIZEzLdR3f2TcayUGvWXOoO1f09J6
	 8hBE4VhbguqDG9/U665xr0LHaQyASHNL0DAzJzARCKekzfFSecPEQIa81aHVi5hx2W6qY
	 Ljq7xpTJoz5lqA+NCAqwOaO/yvEpVv49IryhujibsXWoT07mNO0JOVIvez3SwJfSVGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CMthpUDW;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 964AE606A336;
	Thu, 10 Dec 2026 11:23:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 964AE606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CMthpUDW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796901802; x=1828437802;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=Gz08ScuVjRvIEVooMmQqpIm1hKTLBu3XtGu4bDmMDkk=;
  b=CMthpUDW/C93a8oOmP1bnhU9Bp9LLIcG6vSFurlVi1OkrP+xsq0g8mBy
   93LKNzu7VXVT0T49AXVcDSHdd3QF1UgOX4ydiG1T46Qiz53ZJzsKxtr95
   pwTSEH/FbpWpVIhRcLlq7lEgVgwU6XF+CrZ/QOLqgXUZ7Ywx6QHbhWlbf
   1HCMEyWBJ8axJic5JP/jCLBzfxEo+uszWDWqARYzyXoSP6QYX4EXzNCLC
   OI4UNs5fj+ljJXljS0HlAIJSHl77kz158IdS5ZIzOmT8HMkcpQxF4Ddmx
   HofnShJqlWz95UZ1CCvtSuX+X/MRdcq9IqSIsgfdvPIksxr0e7EU01MGf
   Q==;
X-CSE-ConnectionGUID: FUizXOd3RqiLKOYkbjuUkw==
X-CSE-MsgGUID: xch7UD3iTm6jmomGnwORqQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5814720"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5814720"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 03:23:20 -0800
X-CSE-ConnectionGUID: bPt43ZplTSWdDF2XOv8sgw==
X-CSE-MsgGUID: HftpkjX2R1GiLKUMqmkUhA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15455294"
Received: from unknown (HELO [10.238.0.101]) ([10.238.0.101])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 03:18:59 -0800
Message-ID: <8829ed85-a6d5-431a-9fc0-724a40b5cff4@intel.com>
Date: Thu, 10 Dec 2026 19:18:56 +0800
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
Subject: Re: [PATCH v6 6/6] x86/virt/tdx: Re-initialize the extensions on
 runtime TDX module update
To: Xu Yilun <yilun.xu@linux.intel.com>, x86@kernel.org,
 linux-coco@lists.linux.dev, linux-kernel@vger.kernel.org
Cc: Kiryl Shutsemau <kas@kernel.org>,
 Rick Edgecombe <rick.p.edgecombe@intel.com>,
 Dave Hansen <dave.hansen@linux.intel.com>, dave.hansen@intel.com,
 kvm@vger.kernel.org, yilun.xu@intel.com, sohil.mehta@intel.com,
 adrian.hunter@intel.com, kishen.maloor@intel.com,
 tony.lindgren@linux.intel.com, peter.fang@intel.com,
 baolu.lu@linux.intel.com, zhenzhong.duan@intel.com, chao.gao@intel.com,
 artem.bityutskiy@linux.intel.com, nik.borisov@suse.com
References: <20261202-tdx-module-ext-v6-0-f6d8510fe498@linux.intel.com>
 <20261202-tdx-module-ext-v6-6-f6d8510fe498@linux.intel.com>
Content-Language: en-US
From: Xiaoyao Li <xiaoyao.li@intel.com>
In-Reply-To: <20261202-tdx-module-ext-v6-6-f6d8510fe498@linux.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/2/2026 12:43 PM, Xu Yilun wrote:
> Runtime TDX module update introduces a mechanism to update the module
> firmware while preserving and restoring TDX operations. The extensions
> functionalities should also be re-initialized as part of the restoration
> process.
> 
> The TDX architecture supports an update flow which allows updated
> extensions to consume more memory than their original boot-time
> requirement. So the arch defines the extensions re-initialization flow
> the same as boot-up initialization: the host queries TDX module how much
> additional memory needed, allocates it, adds it to the module via
> TDH.EXT.MEM.ADD, then re-initializes the extensions via TDH.EXT.INIT.
> 
> Linux runs the updates in stop_machine() context, which prevents memory
> allocation. So for Linux, a compatible update must not install updated
> extensions that require additional memory.
> 
> Given that the memory for the extensions must not increase, the
> re-initialization skips the memory adding steps. It is simplified as:
> 
>   - Check if the extensions are supported via TDX_FEATURES0_EXT. If not,
>     skip the extensions re-initialization.
> 
>   - Re-initialize the extensions via TDH.EXT.INIT. The SEAMCALL leaf
>     will fail if the updated extensions require more memory, which
>     indicates the update image is not compatible.
> 
> Signed-off-by: Xu Yilun <yilun.xu@linux.intel.com>
> Reviewed-by: Tony Lindgren <tony.lindgren@linux.intel.com>
> Reviewed-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
> Reviewed-by: Rick Edgecombe <rick.p.edgecombe@intel.com>

Reviewed-by: Xiaoyao Li <xiaoyao.li@intel.com>

> ---
> v6:
>  - Remove the AI usage in the log (Rick)
> 
> v5:
>  - Better clarify the AI usage
> 
> v4:
>  - Collect Reviewed-by tags
> 
> v3:
>  - Add this patch back because the latest discussion decides the
>    re-initialization won't be integrated in TDH.SYS.UPDATE, a dedicated
>    TDH.EXT.INIT call is still needed (Dave & Rick)
>  - Drop the ext_required check (Rick)
>  - Rename the reinit function as reinit_tdx_module_extensions() (Tony)
>  - Move the reinit function right under tdh_sys_update() (Rick)
> 
> v2:
>  - Removed this patch because the TDX module is expected to
>    re-initialize the extensions on TDH.SYS.UPDATE
> 
> v1:
>  - Don't update the extensions metadata any more, only check the
>    metadata originated at boot time.
>  - Remove memory_pool_required_pages check, let TDH.EXT.INIT fail if
>    more memory required.
>  - Changelog & code comments
> ---
>  arch/x86/virt/vmx/tdx/tdx.c | 19 ++++++++++++++++++-
>  1 file changed, 18 insertions(+), 1 deletion(-)
> 
> diff --git a/arch/x86/virt/vmx/tdx/tdx.c b/arch/x86/virt/vmx/tdx/tdx.c
> index 85387c3f606f..dbe17a136dce 100644
> --- a/arch/x86/virt/vmx/tdx/tdx.c
> +++ b/arch/x86/virt/vmx/tdx/tdx.c
> @@ -1344,7 +1344,7 @@ static __init int tdx_ext_mem_setup(void)
>  	return ret;
>  }
>  
> -static __init int tdx_ext_init(void)
> +static int tdx_ext_init(void)
>  {
>  	struct tdx_module_args args = {};
>  	u64 ret;
> @@ -1375,6 +1375,19 @@ static __init int init_tdx_module_extensions(void)
>  	return tdx_ext_init();
>  }
>  
> +/*
> + * Don't update the memory requirement metadata or try memory allocation in
> + * stop_machine(). If an incompatible update requires more memory, let the
> + * extensions re-initialization fail.
> + */
> +static int reinit_tdx_module_extensions(void)
> +{
> +	if (!(tdx_sysinfo.features.tdx_features0 & TDX_FEATURES0_EXT))
> +		return 0;
> +
> +	return tdx_ext_init();
> +}
> +
>  static __init int init_tdx_module(void)
>  {
>  	int ret;
> @@ -1558,6 +1571,10 @@ int tdx_module_run_update(void)
>  	if (ret)
>  		return ret;
>  
> +	ret = reinit_tdx_module_extensions();
> +	if (ret)
> +		return ret;
> +
>  	ret = get_tdx_sys_info_version(&tdx_sysinfo.version);
>  	/*
>  	 * Only fails if there is something unexpected
> 

