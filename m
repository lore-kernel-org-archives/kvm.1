Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797917648;
	b=zwXJ6VliQwbHe8SpeD7Iwn+07TU6X1jLXqhWSAxM1vJhidaN0wjwvs/zr1SwFvs7T/+j
	 u2QzhXqZ9k+4ZyA6etTq44JzbeasGabpTPl/lIJ+Ei1W6hSbHAbmZwGzIlFDrJRc+fhXZ
	 wyDHw37Zy3oIJ9esAoyFKOQtIS3RqWXFqWR2yUJTsWitlNQ6XBmxqB1I/FHL+dzeBzEeU
	 8mSjnUfsHiWyuEXAfZFQVpNLye4U3d/wt8CbX1kfdUwvomp7dG/93MavOVRdFVOWMpDvl
	 tHpwc2I3MA1ds/YkT4PK2T2jJdwZRDqjHDLI3GH1bFxkLG8+8oommvMvLsIumKfHMcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797917648;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=n/PYlN4xqAluZT9b2ZIGol7Rg/0k8s2HH9lMtJK9ks4=;
	b=ZhjU/YG2vJRRd98f6wWiEFeldA5GC95b3rINNDPwun97BpqByf6sSEfa9zHfU31O8i5S
	 qqU816BtwlFJXG/eQGytjB8m/e4tT6YFxQpljmqUdTr1l9zDzbpHt8g2uWmNMUTMcyxow
	 31rmXXPdmNT64n6y0eGikpVaWm1Eg/ZYM0an1y1i6MnCzGUmY6B21xb5S1QIM8QcMVoEj
	 JTt31k8WIKZoavFPtVPZ8BMBYM3n+yztYTKXUmfIkbS2lMdyTpTwz1bRg1AItUnUQ73xC
	 I4sCD+Eq4xttMIDYKpDTHz0orxnjOjl8nOJEEbpnOnRwr3wCGnQObVkSxkATsJvwhJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ipcS6pZ4;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A40C7606A333;
	Tue, 22 Dec 2026 05:34:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A40C7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ipcS6pZ4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797917648; x=1829453648;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=E1wI7SsPg4nm/25yNVURBwNyrsrZRzEnRtGdZupHBUo=;
  b=ipcS6pZ4niMRi1TXRnMC3gC7VO3+qtP6Xq8ogU96mHwS0SsP7sofHC7B
   nFWkF6HXq+A66tvgvl8VqyPwz6ZSJIm1QbJHnT0ieevGLHRwoF8G6Mg07
   QF9bc6zeJKD+K9/5ysHWAqtFcTSsRomBk2Zgu95aPP4c7Y2kmN1JHfIn7
   AGrAT7oVOViVR0AqpUB4auJ5cIT7AiZbeYOmnAQX+978JaZxUkNyh1/nl
   yqdhaWeYgffWRywgZHtv5YcuWKhZ4XpmO42p1FpJ2Cs7UX95cQoGdFF8w
   C2Qz5GmJT3SoKmWNGHuKoB9L+FyOZo1sQqw9DM6kuen2Xsnghjv1gezW5
   A==;
X-CSE-ConnectionGUID: n4UukJgXRnabKUQY92+ktQ==
X-CSE-MsgGUID: +0NGSmclQvmvh1p6zVDdcg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="225498"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="225498"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 21:34:07 -0800
X-CSE-ConnectionGUID: O8jiQTZhSWaLeDL7prY1eg==
X-CSE-MsgGUID: /8FH1SpmSUiXgTfXFsJXfQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="19497842"
Received: from soc-5cg2134p5m.clients.intel.com (HELO [10.238.3.131]) ([10.238.3.131])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 21:34:03 -0800
Message-ID: <530a9120-6806-40e6-a131-48aa8824a195@linux.intel.com>
Date: Tue, 22 Dec 2026 13:34:00 +0800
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
Subject: Re: [PATCH v7 6/7] x86/virt/tdx: Re-initialize the extensions on
 runtime TDX module update
To: Xu Yilun <yilun.xu@linux.intel.com>
Cc: x86@kernel.org, linux-coco@lists.linux.dev, linux-kernel@vger.kernel.org,
 Kiryl Shutsemau <kas@kernel.org>, Rick Edgecombe
 <rick.p.edgecombe@intel.com>, Dave Hansen <dave.hansen@linux.intel.com>,
 dave.hansen@intel.com, kvm@vger.kernel.org, yilun.xu@intel.com,
 xiaoyao.li@intel.com, sohil.mehta@intel.com, adrian.hunter@intel.com,
 kishen.maloor@intel.com, tony.lindgren@linux.intel.com,
 peter.fang@intel.com, baolu.lu@linux.intel.com, zhenzhong.duan@intel.com,
 chao.gao@intel.com, artem.bityutskiy@linux.intel.com, nik.borisov@suse.com
References: <20261222-tdx-module-ext-v7-0-712075981c3c@linux.intel.com>
 <20261222-tdx-module-ext-v7-6-712075981c3c@linux.intel.com>
Content-Language: en-US
From: Binbin Wu <binbin.wu@linux.intel.com>
In-Reply-To: <20261222-tdx-module-ext-v7-6-712075981c3c@linux.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/22/2026 12:26 AM, Xu Yilun wrote:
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
       ^
   This should be TDH.SYS.MEM.ADD now.

> 
> Linux runs the updates in stop_machine() context, which prevents memory
> allocation. So for Linux, a compatible update must not install updated
> extensions that require additional memory.
> 
> Given that the memory for the extensions must not increase, the
> re-initialization skips the memory adding steps. It is simplified as:
> 
>    - Check if the extensions are supported via TDX_FEATURES0_EXT. If not,
>      skip the extensions re-initialization.
> 
>    - Re-initialize the extensions via TDH.EXT.INIT. The SEAMCALL leaf
>      will fail if the updated extensions require more memory, which
>      indicates the update image is not compatible.
> 
> Signed-off-by: Xu Yilun <yilun.xu@linux.intel.com>
> Reviewed-by: Tony Lindgren <tony.lindgren@linux.intel.com>
> Reviewed-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
> Reviewed-by: Rick Edgecombe <rick.p.edgecombe@intel.com>
> Reviewed-by: Xiaoyao Li <xiaoyao.li@intel.com>


Reviewed-by: Binbin Wu <binbin.wu@linux.intel.com>

> ---
> v6:
>   - Remove the AI usage in the log (Rick)
> 
> v5:
>   - Better clarify the AI usage
> 
> v4:
>   - Collect Reviewed-by tags
> 
> v3:
>   - Add this patch back because the latest discussion decides the
>     re-initialization won't be integrated in TDH.SYS.UPDATE, a dedicated
>     TDH.EXT.INIT call is still needed (Dave & Rick)
>   - Drop the ext_required check (Rick)
>   - Rename the reinit function as reinit_tdx_module_extensions() (Tony)
>   - Move the reinit function right under tdh_sys_update() (Rick)
> 
> v2:
>   - Removed this patch because the TDX module is expected to
>     re-initialize the extensions on TDH.SYS.UPDATE
> 
> v1:
>   - Don't update the extensions metadata any more, only check the
>     metadata originated at boot time.
>   - Remove memory_pool_required_pages check, let TDH.EXT.INIT fail if
>     more memory required.
>   - Changelog & code comments
> ---
>   arch/x86/virt/vmx/tdx/tdx.c | 19 ++++++++++++++++++-
>   1 file changed, 18 insertions(+), 1 deletion(-)
> 
> diff --git a/arch/x86/virt/vmx/tdx/tdx.c b/arch/x86/virt/vmx/tdx/tdx.c
> index 5e00a6f8d013..c560dfb1d38d 100644
> --- a/arch/x86/virt/vmx/tdx/tdx.c
> +++ b/arch/x86/virt/vmx/tdx/tdx.c
> @@ -1344,7 +1344,7 @@ static __init int tdx_ext_mem_setup(void)
>   	return ret;
>   }
>   
> -static __init int tdx_ext_init(void)
> +static int tdx_ext_init(void)
>   {
>   	struct tdx_module_args args = {};
>   	u64 ret;
> @@ -1375,6 +1375,19 @@ static __init int init_tdx_module_extensions(void)
>   	return tdx_ext_init();
>   }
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
>   static __init int init_tdx_module(void)
>   {
>   	int ret;
> @@ -1558,6 +1571,10 @@ int tdx_module_run_update(void)
>   	if (ret)
>   		return ret;
>   
> +	ret = reinit_tdx_module_extensions();
> +	if (ret)
> +		return ret;
> +
>   	ret = get_tdx_sys_info_version(&tdx_sysinfo.version);
>   	/*
>   	 * Only fails if there is something unexpected
> 

