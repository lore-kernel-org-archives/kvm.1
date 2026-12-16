Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416383;
	b=2e6qYM065tdOh5YRvlqbVcOzdaQmPlPC+uohwD+LLCDH8aREAFy6gid7v/hBsU9NYMQQ
	 nB6JWwB8Bgny67oXYGwJhOOXEpgzaU+UJ64v+7nTF4ZE2XxPuS4QVWPnKDfAPJu6k4gm/
	 Y9RgK16MhPR9F7HowyA0fb60AoiuASBAC7y2i9tzXaLrcto3zHGLLqTkALtFzrH4igYbo
	 L9qxEKudPzNosGpGZ6ORx7GZUUcCA+pGGVsD0B8UqPNptJA2opsOs0rL3dZB9diWWiDnn
	 LmsmYizx3Q6EM1m7UNzdvG1jj9/e47uavEGBo9HtMnNbmCVZdgILABIwmv02CYJzOMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416383;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=nv4Gk991LjWXuoo9IgrT3hlh9gsqjY/ZSRnvwS72Niw=;
	b=BqF4riE+zrjwozPJQcP7QfVCwGTlyLrkF2ulD1uu12PIaeQC5Ce/eHlpq+wF/Xjcmk1w
	 qJtfp0S2W3U5l86y2b5iUvmKCX7QBLBigW4lns97OfLEHOUdIKIm8Gs5bDgzsFdnyXxw0
	 TzCq159jlGQHx6Sw+9x5pBOevHSuLy+AeF/M5BzJeBKHJwvPH0aDCpADmwPsVYd99Rxv3
	 32VGVp89g+UyQuyc4oOBaLWL1eg/SMGS4b1LhSzNf/abGWKAfF/LhOIwE/nVgVShTrBFO
	 +zUNAsT4jU1KCy7wBGO8dsy2PPXSHooDIm7PCB+aMCFnUJdcwAVW1kK/R8Ie/BiE3aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hI5XrXRw;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 143CA606A320;
	Wed, 16 Dec 2026 10:19:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 143CA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hI5XrXRw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797416382; x=1828952382;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=nv4Gk991LjWXuoo9IgrT3hlh9gsqjY/ZSRnvwS72Niw=;
  b=hI5XrXRwArymGdPh6foUowKqKyNMv8AAKAzyzXwUXegpKICJTxMmcTwd
   sZ0P0QKqit2xLYsQUvW9ETXQ/6FG/KF2ey1fV67ModuOvsj+Jh06BGVb3
   6WbGzXNOd7baNegIMsm3t0qaNS7H38fIrO87OpORc9ZPG9aXouomi+mWD
   aMDRcxqDGOy7R9afLkuBNg+uK/iugNTvZxQSGzbnUrC9LqqcO8UFDbaVM
   hg1Xj5b2W0pIqiw3SG+5TkddxxtE7wqbFqI8vjdKfwXoNZ8VR4s8/1DQR
   qU917ojGnFX8yIamTKwi1O8aPG0CLDX8R8DW7Bhl0G247cbppIxoFUDbc
   A==;
X-CSE-ConnectionGUID: 9uk9N3B+Ts2GI88w384S/g==
X-CSE-MsgGUID: ndKu5nd0TWqqa6dJb6aEnQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6520421"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6520421"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 02:19:42 -0800
X-CSE-ConnectionGUID: i86Ux6ftThGTxwMQjIImvA==
X-CSE-MsgGUID: qf0ZOb3ATBONZL+zS8pqbw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="19289621"
Received: from yilunxu-optiplex-7050.sh.intel.com (HELO localhost) ([10.239.47.46])
  by fmviesa013.fm.intel.com with ESMTP; 16 Dec 2026 02:19:38 -0800
Date: Wed, 16 Dec 2026 18:06:45 +0800
From: Xu Yilun <yilun.xu@linux.intel.com>
To: Xiaoyao Li <xiaoyao.li@intel.com>
Cc: Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	Binbin Wu <binbin.wu@linux.intel.com>, linux-kernel@vger.kernel.org,
	linux-coco@lists.linux.dev, kvm@vger.kernel.org, chao.gao@intel.com,
	baolu.lu@linux.intel.com, zhenzhong.duan@intel.com,
	kevin.tian@intel.com
Subject: Re: [RFC PATCH 2/3] x86/tdx: Convert all TDCALL users to __tdcall()
Message-ID: <ayJitbih+oEosg4+@yilunxu-OptiPlex-7050>
References: <20261216085857.342240-1-xiaoyao.li@intel.com>
 <20261216085857.342240-3-xiaoyao.li@intel.com>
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
In-Reply-To: <20261216085857.342240-3-xiaoyao.li@intel.com>

On Wed, Dec 16, 2026 at 08:58:56AM +0000, Xiaoyao Li wrote:
> __tdcall() now uses all registers in 'struct tdx_module_args' as both
> input and output, which makes it functionally identical to
> __tdcall_saved_ret() and a superset of __tdcall_ret().
> 
> Convert the sole __tdcall_saved_ret() user, __tdx_hypercall(), to
> __tdcall().  It sees no change at all since the two functions are now
> identical.  Update the __tdcall() comment accordingly, as it is now
> also used to request services from the VMM.
> 
> Convert the __tdcall_ret() users (TDG.VM.RD and the tdcall() helper
> used for TDG.VP.INFO and TDG.VP.VEINFO.GET) to __tdcall() as well.  The
> only difference for them is that R12-R15, RBX, RDI and RSI are now also
> passed to and copied back from the TDX module.  Those registers are
> passed as zero since all users zero-initialize 'struct tdx_module_args',
> the TDX module doesn't consume them for these leafs, and the users don't
> look at them after the TDCALL.
> 
> No functional change intended.
> 
> Signed-off-by: Xiaoyao Li <xiaoyao.li@intel.com>
> ---
>  arch/x86/coco/tdx/tdcall.S     | 2 +-
>  arch/x86/coco/tdx/tdx-shared.c | 8 ++++----
>  arch/x86/coco/tdx/tdx.c        | 4 ++--
>  3 files changed, 7 insertions(+), 7 deletions(-)
> 
> diff --git a/arch/x86/coco/tdx/tdcall.S b/arch/x86/coco/tdx/tdcall.S
> index ecf8917a3445..bc5b039b0e9e 100644
> --- a/arch/x86/coco/tdx/tdcall.S
> +++ b/arch/x86/coco/tdx/tdcall.S
> @@ -11,7 +11,7 @@
>  
>  /*
>   * __tdcall()  - Used by TDX guests to request services from the TDX
> - * module (does not include VMM services) using TDCALL instruction, with
> + * module (including VMM services) using TDCALL instruction, with

I feel the VMM services description is quite a distraction, why we have
to call that out?

I can see it mattered before 90f5ecd37fae ("x86/tdx: Reimplement __tdx_hypercall() using TDX_MODULE_CALL asm"),
at that time tdx hypercall was implemented by a separate asm routine so
it was worth a note.

Can we delete the note at the beginning, in a separate patch or in the
first patch, so we don't have to keep unnecessary alignment.

>   * saving output registers to the 'struct tdx_module_args' used as input.
>   *
>   * __tdcall() function ABI:
> diff --git a/arch/x86/coco/tdx/tdx-shared.c b/arch/x86/coco/tdx/tdx-shared.c
> index 29661d8dfe8e..071de402b750 100644
> --- a/arch/x86/coco/tdx/tdx-shared.c
> +++ b/arch/x86/coco/tdx/tdx-shared.c
> @@ -79,11 +79,11 @@ noinstr u64 __tdx_hypercall(struct tdx_module_args *args)
>  	args->rcx = TDVMCALL_EXPOSE_REGS_MASK;
>  
>  	/*
> -	 * Failure of __tdcall_saved_ret() indicates a failure of the TDVMCALL
> -	 * mechanism itself and that something has gone horribly wrong with
> -	 * the TDX module.  __tdx_hypercall_failed() never returns.
> +	 * Failure of __tdcall() indicates a failure of the TDVMCALL mechanism
> +	 * itself and that something has gone horribly wrong with the TDX
> +	 * module.  __tdx_hypercall_failed() never returns.
>  	 */
> -	if (__tdcall_saved_ret(TDG_VP_VMCALL, args))
> +	if (__tdcall(TDG_VP_VMCALL, args))
>  		__tdx_hypercall_failed();
>  
>  	/* TDVMCALL leaf return code is in R10 */
> diff --git a/arch/x86/coco/tdx/tdx.c b/arch/x86/coco/tdx/tdx.c
> index 8bacbef62891..8e6c5a7a2695 100644
> --- a/arch/x86/coco/tdx/tdx.c
> +++ b/arch/x86/coco/tdx/tdx.c
> @@ -74,7 +74,7 @@ EXPORT_SYMBOL_GPL(tdx_kvm_hypercall);
>   */
>  static inline void tdcall(u64 fn, struct tdx_module_args *args)
>  {
> -	if (__tdcall_ret(fn, args))
> +	if (__tdcall(fn, args))
>  		panic("TDCALL %lld failed (Buggy TDX module!)\n", fn);
>  }
>  
> @@ -86,7 +86,7 @@ static inline u64 tdg_vm_rd(u64 field, u64 *value)
>  	};
>  	u64 ret;
>  
> -	ret = __tdcall_ret(TDG_VM_RD, &args);
> +	ret = __tdcall(TDG_VM_RD, &args);
>  	*value = args.r8;
>  
>  	return ret;
> -- 
> 2.53.0
> 
