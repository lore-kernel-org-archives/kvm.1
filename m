Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797827462;
	b=Olsyt+B0l6CmexrB6LHQDOW2mIary0OemM8jMLA7isj8LtJwxWmO/2ZQfdADJz9R4omD
	 IFTFEwg+FijavhFsrH8qjWTkZMihU/RldFa4o3BZKhCVctce8Ce7XeBHi26ISpqf9fHD+
	 fIOqpXe8L/JRAct240wesvbiXVpe3i0jj2cf1PQ3QUF/c8eezYc/01BN3/8y+4MCKRRRJ
	 FL6RVvtzGBpcgxWTUEsP45omhqcDncB2bauZzsT+C3D/iMtD7OEanPiSC1BFBn/nutn35
	 ykQc/QmxlnKGiCBTLVncYLYXMcnjYb3YkAo0o1WTwfA0C/scPFuyGrMGOmFeMafnAtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797827462;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=AJHW2LzSeVThTGNNOknDQ0HmSZTD3xZjhyqbovP4yH0=;
	b=al102oXl2+RHhCwKS66nQlzm1G6L0dcmlBnDb7T+0nsbIoWmUT0tbTq3lIHlq3LlfSFT
	 aaMuXNLTqeRqRXxmDCuEv7qNFYwYDhKLGg/m6R3Ylt82t51rn/j1yo9TZIRky60gr52yf
	 KBHLDsyxCoue2QhZNwxXyQhXqaWKf1OmkxKpYmEQw5bD/K3tfRHJ7UQWYb5QkxeXHNKcf
	 Rn1Z7NFJNOhIVeOWm5DPRj/Q40it22SdT1pm9PZurV3cwPIH9lgTw0NnpQXMhvyhwvWOX
	 0KSXOexyU1h1vE14//coJBpJ7PoKzQ/CxCkzwUdOgSwfw/1foVALH3NuaK9lqfsGZKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SFcAQXjB;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FE20606A332;
	Mon, 21 Dec 2026 04:30:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FE20606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SFcAQXjB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797827461; x=1829363461;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=AJHW2LzSeVThTGNNOknDQ0HmSZTD3xZjhyqbovP4yH0=;
  b=SFcAQXjB9d20hFCMipBMCfMHQie/5SUgcwRuacLZASxLPhZasIA16ogm
   3XAuGRZ+FCPPClvsBLDMZt8Tdvj+uYghBycD/vfR9lGZhidmPnkMJVYnb
   mUDUuYQ9zTb0NAu/ooRMRlHvCBQDm2K6l3SJMKt6UWyIUrIFNNBN7k/ZL
   g4iptZw2OhKtv1G7oVN+kmboYcm8Z28nCqV9OTY41Cw2HKBYRwiBYZTS9
   QkJpeT32ZolQtFar+KSSBc2v9mdCGG/Vw+VwyzearxcVDmyyFbFsG9ywY
   R62wEKLphYW5VKbPc9Cwhzd7i9yg3XZ/ui7kLhNz0C4o5QLN3/1C/GAH7
   g==;
X-CSE-ConnectionGUID: h+D7adgGS0Si+Y9yi99few==
X-CSE-MsgGUID: OsLNcXKZQ3Oqm3D/Ew15Vw==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6765468"
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="6765468"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 20:31:00 -0800
X-CSE-ConnectionGUID: ByeW8wyST9Oevsykg0ZrMQ==
X-CSE-MsgGUID: WW6BANsyQ0iqGDnq8TMyvQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="18641165"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 20 Dec 2026 20:30:56 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfV2z-000000000Jn-3zwN;
	Mon, 21 Dec 2026 04:30:53 +0000
Date: Mon, 21 Dec 2026 05:30:37 +0100
From: kernel test robot <lkp@intel.com>
To: =?iso-8859-1?Q?Cl=E9ment_L=E9ger?= <clement.leger@linux.dev>,
	linux-riscv@lists.infradead.org, kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Anup Patel <anup@brainfault.org>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	=?iso-8859-1?Q?Cl=E9ment_L=E9ger?= <clement.leger@linux.dev>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Atish Patra <atish.patra@linux.dev>,
	Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
Subject: Re: [PATCH 6/7] RISCV: KVM: add SBI SSE extension support
Message-ID: <20261221052721.8BQgEnNE-lkp@intel.com>
References: <20261220140727.1258131-7-clement.leger@linux.dev>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261220140727.1258131-7-clement.leger@linux.dev>

Hi Clément,

kernel test robot noticed the following build errors:

[auto build test ERROR on kvm/next]
[also build test ERROR on linus/master v7.4 next-20261218]
[cannot apply to kvm-riscv/riscv_kvm_next kvm/queue mst-vhost/linux-next kvm/linux-next]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Cl-ment-L-ger/RISCV-KVM-run-vcpu-reset-in-sleepable-process-context/20261220-150719
base:   https://git.kernel.org/pub/scm/virt/kvm/kvm.git next
patch link:    https://lore.kernel.org/r/20261220140727.1258131-7-clement.leger%40linux.dev
patch subject: [PATCH 6/7] RISCV: KVM: add SBI SSE extension support
config: riscv-nommu_k210_defconfig (https://download.01.org/0day-ci/archive/20261221/20261221052721.8BQgEnNE-lkp@intel.com/config)
compiler: clang version 19.1.7 (https://github.com/llvm/llvm-project cd708029e0b2869e80abe31ddb175f7c35361f90)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261221/20261221052721.8BQgEnNE-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261221052721.8BQgEnNE-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from arch/riscv/kernel/asm-offsets.c:11:
   In file included from include/linux/ftrace.h:10:
   In file included from include/linux/trace_recursion.h:5:
   In file included from include/linux/interrupt.h:11:
   In file included from include/linux/hardirq.h:11:
   In file included from ./arch/riscv/include/generated/asm/hardirq.h:1:
   In file included from include/asm-generic/hardirq.h:17:
   In file included from include/linux/irq.h:20:
   In file included from include/linux/io.h:12:
   In file included from arch/riscv/include/asm/io.h:148:
   include/asm-generic/io.h:1209:55: warning: performing pointer arithmetic on a null pointer has undefined behavior [-Wnull-pointer-arithmetic]
    1209 |         return (port > MMIO_UPPER_LIMIT) ? NULL : PCI_IOBASE + port;
         |                                                   ~~~~~~~~~~ ^
   In file included from arch/riscv/kernel/asm-offsets.c:13:
   In file included from arch/riscv/include/asm/kvm_host.h:26:
>> arch/riscv/include/asm/kvm_vcpu_sbi_sse.h:55:9: error: use of undeclared identifier 'SBI_ERR_NOT_SUPPORTED'; did you mean 'DEV_DMA_NOT_SUPPORTED'?
      55 |         return SBI_ERR_NOT_SUPPORTED;
         |                ^~~~~~~~~~~~~~~~~~~~~
         |                DEV_DMA_NOT_SUPPORTED
   include/linux/fwnode.h:24:2: note: 'DEV_DMA_NOT_SUPPORTED' declared here
      24 |         DEV_DMA_NOT_SUPPORTED,
         |         ^
   1 warning and 1 error generated.
   make[3]: *** [scripts/Makefile.build:185: arch/riscv/kernel/asm-offsets.s] Error 1
   make[3]: Target 'prepare' not remade because of errors.
   make[2]: *** [Makefile:1417: prepare0] Error 2
   make[2]: Target 'prepare' not remade because of errors.
   make[1]: *** [Makefile:248: __sub-make] Error 2
   make[1]: Target 'prepare' not remade because of errors.
   make: *** [Makefile:248: __sub-make] Error 2
   make: Target 'prepare' not remade because of errors.


vim +55 arch/riscv/include/asm/kvm_vcpu_sbi_sse.h

    52	
    53	static inline int kvm_sbi_sse_inject_event(struct kvm_vcpu *vcpu, u32 event_id)
    54	{
  > 55		return SBI_ERR_NOT_SUPPORTED;
    56	}
    57	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
