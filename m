Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797823800;
	b=3ZwaXGVD3+7FGlBZEWvBLdFZ4R2XWRgE6/A2yaOPZmBrv7EG50H2InTXLRSQ0miR1Txc
	 SIWEjU52K8vwgrMzV9UodLFHlcx23NAc6xT0fV2gAnWCy/Lqv/x43UhAytHXqlX8RRgxn
	 fq5KxCXtwwpdhtVBKvkhXV3ZmNRKC0FWIpQNCJn0MSylIcvsSzy83RGG1hA5KCGEBv1Ip
	 QvVRk36A9SXbkmrK2dEQCxVw5SHC4e6hRcn6as6NfLfjWZwF4j007WhJ08kfDsPJOptVz
	 t5xYyX2OzqrXo06N4S6/72TgMXyw9tnVry0CdF1h/5NG8bbIMgP9r0E3o/RWFPNqpog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797823800;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=/SYJwazIjQYS3FNmT7CWzuJDaoyoaiMWUllBtmy8Xso=;
	b=Ad2H338xeVUB1VoeFHdMcT9pg/1JsD9BZzXn154aQSwZ2Ore8aYyX2ITjXO/pecFAw/S
	 XG8+Z/umlPvJsLQmCa3LB1T+KemfuQHeTsUj0eGWtS979rZJd42+UixB7QIkZ/rsVXrBW
	 AVEeZvkXp9ghIRYF9EKu5MJS9OGlKbUV4ICWMvOMXDpmGqDe0WQ91o/wd5PzEWH90HAw0
	 M8dbe9Vvk6yy+4GQCZa0jLhxpoNX7JyxOvLnbM4AosC3HDAf5gf09cvuq4Uh0QqwLPecK
	 CkIu3TriG2WHoGLUbDtUmIrESb5z4cIPjx63VUhL/Io2/1zrhWXdURvGawOF64Djt3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=n+a8KB8Z;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3201C606A332;
	Mon, 21 Dec 2026 03:29:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3201C606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=n+a8KB8Z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797823799; x=1829359799;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=/SYJwazIjQYS3FNmT7CWzuJDaoyoaiMWUllBtmy8Xso=;
  b=n+a8KB8Zy5s3Y/hR7s1HnOs/BRNzcEHrTy+HBAUywyPOT0cJzvy/tL96
   OkgqtiM4IWozz4mPppnzoFLgI0wYdy27rGPigjC6AT37RUpR7lYEgqgVa
   kMRgniI7UzmAqSW3cM4SXNyyFsUksFDOfb+F14PtmYiHeJp0QVsaPI7Av
   2L8j9hqx8vd22zcIy9Sqvf1wMMU1qSZPDpMCnnAP4KrPMe51srgAYTm+R
   3Nts6N3FDMTMfrMrxX9bZBcMMLDFhtYANf9saU71ofBSuHb6W2X6bi4Bd
   +z3xmI2gK54BD0n2YZJ2EAjq+0RXeIxk2vIDqaLrpLZgvpYML1bmHYDtQ
   w==;
X-CSE-ConnectionGUID: T8xQ1z4bSn+iz6KMMnmabg==
X-CSE-MsgGUID: 3Twm9c7uShOldHvfIpgDFg==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6781401"
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="6781401"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 19:29:58 -0800
X-CSE-ConnectionGUID: OqzbZzTxR+2T5V9hcbvRTg==
X-CSE-MsgGUID: CbyDSq5CSsWjL2n1v9g98A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="18473668"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 20 Dec 2026 19:29:55 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfU5w-000000000JP-2W3j;
	Mon, 21 Dec 2026 03:29:52 +0000
Date: Mon, 21 Dec 2026 04:29:38 +0100
From: kernel test robot <lkp@intel.com>
To: =?iso-8859-1?Q?Cl=E9ment_L=E9ger?= <clement.leger@linux.dev>,
	linux-riscv@lists.infradead.org, kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Anup Patel <anup@brainfault.org>
Cc: oe-kbuild-all@lists.linux.dev,
	=?iso-8859-1?Q?Cl=E9ment_L=E9ger?= <clement.leger@linux.dev>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Atish Patra <atish.patra@linux.dev>,
	Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
Subject: Re: [PATCH 7/7] RISCV: KVM: add SBI SSE PMU overflow event support
Message-ID: <20261221042227.pI3Gf3B0-lkp@intel.com>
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
config: riscv-randconfig-2007-20261221 (https://download.01.org/0day-ci/archive/20261221/20261221042227.pI3Gf3B0-lkp@intel.com/config)
compiler: riscv64-linux-gcc (GCC) 10.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261221/20261221042227.pI3Gf3B0-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261221042227.pI3Gf3B0-lkp@intel.com/

All error/warnings (new ones prefixed by >>):

   arch/riscv/kvm/vcpu_pmu.c: In function 'kvm_riscv_pmu_overflow':
>> arch/riscv/kvm/vcpu_pmu.c:333:46: error: 'SBI_SSE_EVENT_LOCAL_PMU_OVERFLOW' undeclared (first use in this function)
     333 |  if (!kvm_sbi_sse_inject_event_hardirq(vcpu, SBI_SSE_EVENT_LOCAL_PMU_OVERFLOW))
         |                                              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   arch/riscv/kvm/vcpu_pmu.c:333:46: note: each undeclared identifier is reported only once for each function it appears in
   arch/riscv/kvm/vcpu_pmu.c: In function 'kvm_riscv_pmu_sse_register_overflow_event':
   arch/riscv/kvm/vcpu_pmu.c:954:31: error: 'SBI_SSE_EVENT_LOCAL_PMU_OVERFLOW' undeclared (first use in this function)
     954 |  return kvm_sbi_sse_add_event(SBI_SSE_EVENT_LOCAL_PMU_OVERFLOW,
         |                               ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>> arch/riscv/kvm/vcpu_pmu.c:956:1: warning: control reaches end of non-void function [-Wreturn-type]
     956 | }
         | ^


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
