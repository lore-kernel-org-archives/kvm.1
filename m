Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797819537;
	b=UanBGURlgaFiktpBd7flO50mwqAA0K72OsxpSFL9brnIhCJOd149rE4PMf2Zn6rlxJg3
	 aXcP0vvZH3JoH/1Ou+6SLhR332RJ8QuFsr4fBPiay+SC440Qd+Txr9O7Q2ES4zrLaL5TE
	 vRzM/POkAbXJCGex1+0qe+YZFWNFXR12dKFMGuvcbfjXBkyHLiqTX7liVKOovZmpSrB3A
	 AIniKcBRh/rwMJf+TkIWI5w8V+fcpfJJTeHxb4Yz2ahGbyJW1AKd6G/viyMBghN7BT4Si
	 B8pkal/ihZCmkoBLQDmPy2pgHnLQvq8ovbbxUsnVUWdptEgbUQI8QEJMltGOmfDuCZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797819537;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=jcJYW6ysS2GyzfEOjQr/PV9J5/i6R09Odcpb5ro5xNE=;
	b=1BuQXs3KZdGGVeNZyXFBj+aT3IHCqHhqarcUWTJyPtt6mMkec0MKNy4k+KveI3EIhyIQ
	 Z8v6nmhWhL0qpTV683Eti4bAM3w+lJyITk4yt2XDy/A9naG1ggqEMRXXa0ShaHWbYj4lT
	 FGt8fFOYqlS+eivFYO9z9T7dAA9N4dgzfi+PHWKukFJjVyIJ8TW6vZhZQ2ffVcqa2M+iL
	 e740sjCvGOxcCt3zk/fCQbF7qWB1j8HF3bpy9ROQQeZqpGaXzIq/SFmtRwz+c8TqIq1Be
	 ZclyFfFiwz6lobO6CVAlq5/y0eXe+YfGBTumjVGfPTAEMF0/wdc3fMJc9rhh//6sgrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R1nLt5cW;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D372606A31A;
	Mon, 21 Dec 2026 02:18:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D372606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R1nLt5cW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797819536; x=1829355536;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=jcJYW6ysS2GyzfEOjQr/PV9J5/i6R09Odcpb5ro5xNE=;
  b=R1nLt5cWLdpA53GmhrPfzOze3vLZ0RWCeu5w1ccVWI5ulG2xkBsVeLa+
   6TY99pfYAvMSWpGdVL0NXtwGml5OujiX2Jwvb+U2HzqjvjsnxQVKiokxc
   tgTTFB5L5c92nT1Uo/M1H5SZ4BTgOtE+rLb2GyNITRa+ahiIOHxid7CVg
   zPno7ZnwodJrYUX9UDRlimvyffW6hgcy6z7VkcN15/ocdAfJIRD8wX/z8
   9RE8v9L2u2EVuhu2k5zI6UKkwqfCblKFVby2VZ+gkK7ydeoQrwLirwqlr
   P0AmlLvKfXz7rF9xPrBGzKHWnWPNBLyb999nEe8aZKjsQ9PYT1HQc0WBI
   g==;
X-CSE-ConnectionGUID: r4kR03OdSO+CNg73c8De6Q==
X-CSE-MsgGUID: gQxAc84tQimoZWSLelztIA==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6859799"
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="6859799"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 18:18:56 -0800
X-CSE-ConnectionGUID: 4M9m3OIUSBKwSBTKb8ub7A==
X-CSE-MsgGUID: UEIAPZ+4RNGMO9vIXguREQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="18649221"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 20 Dec 2026 18:18:53 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfSzD-000000000IR-0BbL;
	Mon, 21 Dec 2026 02:18:51 +0000
Date: Mon, 21 Dec 2026 03:18:10 +0100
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
Subject: Re: [PATCH 7/7] RISCV: KVM: add SBI SSE PMU overflow event support
Message-ID: <20261221030859.YsiqIVo5-lkp@intel.com>
References: <20261220140727.1258131-8-clement.leger@linux.dev>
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
In-Reply-To: <20261220140727.1258131-8-clement.leger@linux.dev>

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
patch link:    https://lore.kernel.org/r/20261220140727.1258131-8-clement.leger%40linux.dev
patch subject: [PATCH 7/7] RISCV: KVM: add SBI SSE PMU overflow event support
config: riscv-defconfig (https://download.01.org/0day-ci/archive/20261221/20261221030859.YsiqIVo5-lkp@intel.com/config)
compiler: clang version 19.1.7 (https://github.com/llvm/llvm-project cd708029e0b2869e80abe31ddb175f7c35361f90)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261221/20261221030859.YsiqIVo5-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261221030859.YsiqIVo5-lkp@intel.com/

All errors (new ones prefixed by >>):

>> arch/riscv/kvm/vcpu_pmu.c:333:46: error: use of undeclared identifier 'SBI_SSE_EVENT_LOCAL_PMU_OVERFLOW'
     333 |         if (!kvm_sbi_sse_inject_event_hardirq(vcpu, SBI_SSE_EVENT_LOCAL_PMU_OVERFLOW))
         |                                                     ^
   arch/riscv/kvm/vcpu_pmu.c:954:31: error: use of undeclared identifier 'SBI_SSE_EVENT_LOCAL_PMU_OVERFLOW'
     954 |         return kvm_sbi_sse_add_event(SBI_SSE_EVENT_LOCAL_PMU_OVERFLOW,
         |                                      ^
   2 errors generated.


vim +/SBI_SSE_EVENT_LOCAL_PMU_OVERFLOW +333 arch/riscv/kvm/vcpu_pmu.c

   296	
   297	static void kvm_riscv_pmu_overflow(struct perf_event *perf_event,
   298					   struct perf_sample_data *data,
   299					   struct pt_regs *regs)
   300	{
   301		struct kvm_pmc *pmc = perf_event->overflow_handler_context;
   302		struct kvm_vcpu *vcpu = pmc->vcpu;
   303		struct kvm_pmu *kvpmu = vcpu_to_pmu(vcpu);
   304		struct riscv_pmu *rpmu = to_riscv_pmu(perf_event->pmu);
   305		u64 period;
   306	
   307		/*
   308		 * Stop the event counting by directly accessing the perf_event.
   309		 * Otherwise, this needs to deferred via a workqueue.
   310		 * That will introduce skew in the counter value because the actual
   311		 * physical counter would start after returning from this function.
   312		 * It will be stopped again once the workqueue is scheduled
   313		 */
   314		rpmu->pmu.stop(perf_event, PERF_EF_UPDATE);
   315	
   316		/*
   317		 * The hw counter would start automatically when this function returns.
   318		 * Thus, the host may continue to interrupt and inject it to the guest
   319		 * even without the guest configuring the next event. Depending on the hardware
   320		 * the host may have some sluggishness only if privilege mode filtering is not
   321		 * available. In an ideal world, where qemu is not the only capable hardware,
   322		 * this can be removed.
   323		 * FYI: ARM64 does this way while x86 doesn't do anything as such.
   324		 * TODO: Should we keep it for RISC-V ?
   325		 */
   326		period = -(local64_read(&perf_event->count));
   327	
   328		local64_set(&perf_event->hw.period_left, 0);
   329		perf_event->attr.sample_period = period;
   330		perf_event->hw.sample_period = period;
   331	
   332		set_bit(pmc->idx, kvpmu->pmc_overflown);
 > 333		if (!kvm_sbi_sse_inject_event_hardirq(vcpu, SBI_SSE_EVENT_LOCAL_PMU_OVERFLOW))
   334			kvm_riscv_vcpu_set_interrupt(vcpu, IRQ_PMU_OVF);
   335	
   336		rpmu->pmu.start(perf_event, PERF_EF_RELOAD);
   337	}
   338	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
