Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797927137;
	b=blK+o2uMAKKLboUa0VjHM8QmNTf8b5nT5+sUpXlfEuD6gCrgTlFodlka2tsZ01FS0Nx6
	 UNJbKRXgLDro6xYwopa/2Btm50kSBrbq9djtUfAn2dIWbgFiw8H9JeuqKQyPewMGOjXmY
	 1WSaVVcAqD3OozCv3mjwC1tPvO4RJlEcf13TiOa0vZ+/27Yrn1baHaQ39YPcBFLJhT6g6
	 Nu6/Nd1uc4mxOtSNl2dJ0I7QmlDRnmKq/QorY5pV7Eyt6Qxos+v0mFrYSKiYAAHsWolf6
	 5LWWhdc+Hk2lXHn+a07XTVvESSvm5/ChpvMgjZ8uWaLBZCuDDHqrrIkcT3vuhCsFxng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797927137;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=0gDHsR8HIsudIZXYF2Oynj1VzO81ghX6VARxlWeD/B0=;
	b=0UhqgQjcUJz0/SPwAZhmnGLSyCmxNKGJnttmVTlQ+bB13K6PzikVUteKP6liX8NvrAkJ
	 4mLKKRDVx65s6DfqokjDaJsU8JMiazf9Du47Ff09xvlOr1VrnQt6/5YRoxvg9mQslLDrp
	 LXIngR3h8E+CmmqA5jZnY4YVBrPAGImKOIPspujRA1TMbXnhh/zoB2VRrYPFSuIKmxB/w
	 ugUJkXEZrgsdT3MDlkHCGhJLOo0YptDhvCJOogj8WaDY9PVgglYkV8jS/99bI9SvfEk+i
	 2HUCIAO+tdhy8mTWIymNWYvBK1RFtydJc4DoOlggMFtj5Rl4E1KsSHHlQlbAAsTaD7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="MO/pcraA";
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7C60606A334
	for <kvm@vger.kernel.org>; Tue, 22 Dec 2026 08:12:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7C60606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MO/pcraA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797927136; x=1829463136;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=zhFiY+7LIZDi0c/JHMHS0Eo+ueSEegNv9sMalQINIg8=;
  b=MO/pcraA+KdsYD/weftKpuDQcRz78S0G2uwSahxOkAa6SiP7nxyEuXgD
   a5yqalt8UWsNEElP6w7W5R5dVjXVn3lxpHi2/qMPGQ/6lv97UCyOeHpev
   voHVoRcsZQtpYx/j8Y6b3hNdeqvEB0lrNoFpY/jHlRm0QYzn3qlRJB8k1
   MdZZZ7qPnRZDmk1Saqa2xAJzFkb1tA5+YhNhFVYhJQtWEIfkWUsac/yct
   mFatrwDl93DV6ImpP6ky771SOJyPnAbMLhclvrERSULqvui7ZzWACpzRc
   bCs1b7+xBV2svX5luAUP4aueRCu1UJm7UKT7lFNTyw22/+N8dKRr5TeDW
   Q==;
X-CSE-ConnectionGUID: aoQKLXgtTr+eJbcmfX+v3A==
X-CSE-MsgGUID: AaVYs313T6OPZc7V9R2mCQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="1003235"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="1003235"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 00:12:15 -0800
X-CSE-ConnectionGUID: CodxOMeQTgq7EhbN1HLUpg==
X-CSE-MsgGUID: G9RZHCmnRLG09m3C56Gyrw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="16111049"
Received: from yilunxu-optiplex-7050.sh.intel.com (HELO localhost) ([10.239.47.46])
  by fmviesa001.fm.intel.com with ESMTP; 22 Dec 2026 00:12:14 -0800
Date: Tue, 22 Dec 2026 15:58:32 +0800
From: Xu Yilun <yilun.xu@linux.intel.com>
To: sashiko-reviews@lists.linux.dev
Cc: kvm@vger.kernel.org
Subject: Re: [PATCH v7 6/7] x86/virt/tdx: Re-initialize the extensions on
 runtime TDX module update
Message-ID: <ayotqA8wBNRzhCA7@yilunxu-OptiPlex-7050>
References: <20261222-tdx-module-ext-v7-0-712075981c3c@linux.intel.com>
 <20261222-tdx-module-ext-v7-6-712075981c3c@linux.intel.com>
 <sashiko-outbox-281968@kernel.org>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-281968@kernel.org>

On Mon, Dec 21, 2026 at 04:54:58PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] x86/virt/tdx: partial update state if
>   reinit_tdx_module_extensions() fails
> - [Medium] x86/virt/tdx: all-CPU IRQ-off stall from tdx_ext_init() in
>   stop_machine()
> --
> 
> commit d05989279d58d2c3a0eb171ed6fa97ea7c468383
> Author: Xu Yilun <yilun.xu@linux.intel.com>
> 
> x86/virt/tdx: Re-initialize the extensions on runtime TDX module update
> 
> This commit drops __init from tdx_ext_init() and adds
> reinit_tdx_module_extensions() to re-initialize TDX module extensions via
> TDH.EXT.INIT during runtime updates in tdx_module_run_update().
> 
> > diff --git a/arch/x86/virt/vmx/tdx/tdx.c b/arch/x86/virt/vmx/tdx/tdx.c
> > index 5e00a6f8d013a..c560dfb1d38d2 100644
> > --- a/arch/x86/virt/vmx/tdx/tdx.c
> > +++ b/arch/x86/virt/vmx/tdx/tdx.c
> 
> [ ... ]
> 
> > @@ -1558,6 +1571,10 @@ int tdx_module_run_update(void)
> >  	if (ret)
> >  		return ret;
> >  
> > +	ret = reinit_tdx_module_extensions();
> > +	if (ret)
> > +		return ret;
> > +
> >  	ret = get_tdx_sys_info_version(&tdx_sysinfo.version);
> >  	/*
> >  	 * Only fails if there is something unexpected
> 
> [Severity: Medium]
> Does returning early here leave the host and the TDX module in a diverged
> state when reinit_tdx_module_extensions() fails?
> 
> By this point TDH_SYS_UPDATE has already succeeded, tdx_module_shutdown()
> has cleared tdx_module_state.initialized, and tdx_fw_write() does no
> rollback.  If an incompatible update image makes TDH.EXT.INIT fail,
> tdx_sysinfo.version stays stale and tdx_module_state.initialized stays false.
> 
> KVM caches the tdx_sysinfo pointer once in tdx_hardware_setup() and keeps
> issuing SEAMCALLs against the new module with uninitialized extensions,
> while tdx_get_sysinfo() returns NULL and /sys/devices/faux/tdx_host/version
> fails with -ENXIO, blocking userspace from checking the active version.

I believe the user must keep in mind that TDX runtime update is not
all-or-nothing. If failed, no guarantee the TDX can still work as
expected. A potential improvement would be to find some ways to ensure
the host sees deterministic failure behavior when something goes wrong.
That could be a separate series.

> 
> [Severity: Medium]
> Can running TDH.EXT.INIT inside stop_machine_cpuslocked() stall all online
> CPUs with hard IRQs disabled for hundreds of milliseconds?
> 
> Commit "x86/virt/tdx: Make TDX module initialize the extensions" notes that
> TDH.EXT.INIT takes on the order of 100s of milliseconds, and

When an extension is on, the current available measurement is 100ms
blackout time. Not soft lockup is seen for now.

> reinit_tdx_module_extensions() runs it on every runtime update whenever
> TDX_FEATURES0_EXT is set.
> 
> While CPU 0 loops on TDX_INTERRUPTED_RESUMABLE in tdx_ext_init(), all other
> online CPUs busy-spin in do_seamldr_install_module() with hard IRQs disabled
> and without touch_nmi_watchdog() or rcu_momentary_eqs().
> 
> This freezes running TDs and host interrupt handling, conflicting with the
> no-visible-impact requirement in Documentation/arch/x86/tdx.rst, and risks
> NMI hardlockup or RCU stall warnings when those thresholds are tight.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261222-tdx-module-ext-v7-0-712075981c3c@linux.intel.com?part=6
