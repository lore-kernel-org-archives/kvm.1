Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797947402;
	b=axqmu3/CCzc2oCrrfY+IUAnKHzNO/2lMna5hW2UlwRef914cFiXeqmu2mjGGwJtmMddS
	 RFyTMOpov+so6Qs8Hxh3YJMq7+TDj7ZNLudXiI/69nEqYUllnQDtlKcAlPiPELupNhqTy
	 Gmafo011mr4CE/O4pVott2Ox9sFAm2mAM9TCrqiwGzkfhvvThPscPeh2SZGpOCQINPIbj
	 L60qHpad1R/7nIyvOeYI82vI6L1HB4FnJkPx1NWs5fIg/eKWlOFlrkXkyYD2agnnFoAbH
	 DhdvYygn084STUvUk7XOni3E5Hi8sTrNYqllYKxVkxe0zsmP22Ge+ysMW6Z86BuiEQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797947402;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=RLPFHpbUI74M4VDpiVa2/q+xmQ09TPFFTxuBFEPdXHI=;
	b=xlXvrCpYi9qYtjGuMrOw9p5kwbk8w/pYq0Gv09PsZcHoO7jzx8V/t6+IOgmojN2ASXJm
	 h3vu8jteZFKL5fvCx72dx64MOyt0aIehjuYKC0o2ciuMFtsLYVYZD5n8TBQXrFuBjQEJX
	 YzioTXlBfpD5w72S4+FTAObAjkidW3MW6/fPzVOGyGobLsVvCtI+bZ39PH1m0kDB7sswQ
	 Rku9Pntf/tUXrVhw2az48zaGepFbBo9gl2cYx77bqUKG+mGa8TnnrKqezpDIylLGBny/p
	 mXxW4/0GHEnZhEJpCdRpnZCZreQCfulm//preM352XSaRSX2VRfwEMUWQWvbncaB9iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TOT2Dom4;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E261B606A31A
	for <kvm@vger.kernel.org>; Tue, 22 Dec 2026 13:50:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E261B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TOT2Dom4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797947402; x=1829483402;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=RLPFHpbUI74M4VDpiVa2/q+xmQ09TPFFTxuBFEPdXHI=;
  b=TOT2Dom4mj3e6RO2zcd+aJ7QCksZ9hYbtz3sV9trpXz9VxCGjcO42/0J
   inSTaP4YQ64wZbrMMRsjfSRHDsFyXGmZ6VM1MaMaR78VTO7+vWQPoRalW
   ig2SxGOEtpNkEg1wq3wmZTnQbwIPlemZr+fUoW4Q26odZJGb1OT/uNu3D
   eSy3XgXY4ZAiQ2C1nlXRBfyGPJK+Y00Bkwxru8S7k+0+cFrMee2twnPBn
   st7aLap/iX0R+dkHaaiCweISoaOJeJL9Zq++e870lYtDF1ojKyY7IGTjF
   ++nEDLH+HGCY/i0dhCp2y8EaAn0YWwZwhA7Eny3e6n1K2bGXeZ2paas16
   w==;
X-CSE-ConnectionGUID: PzCFGXcxTlyFeFcqiSyy7w==
X-CSE-MsgGUID: v6HiGE77TdiXl5unujV4xg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7057623"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7057623"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 05:50:02 -0800
X-CSE-ConnectionGUID: MxlIkRCJQ9ikNS4qQtgQ5A==
X-CSE-MsgGUID: bgFojDEXQO6J/qXz1yaOTQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="19134657"
Received: from zhaoliu1-desk.sh.intel.com (HELO localhost) ([10.112.226.173])
  by fmviesa005.fm.intel.com with ESMTP; 22 Dec 2026 05:50:00 -0800
Date: Tue, 22 Dec 2026 21:49:58 +0800
From: Zhao Liu <zhao1.liu@intel.com>
To: Ben Cheatham <Benjamin.Cheatham@amd.com>
Cc: pbonzini@redhat.com, mtosatti@redhat.com, qemu-devel@nongnu.org,
	kvm@vger.kernel.org, shivansh.dhiman@amd.com, babu.moger@amd.com,
	Nikunj A Dadhania <nikunj@amd.com>
Subject: Re: [PATCH 1/6] target/i386: Add AVX512 Bit Matrix Multiply (BMM)
 support
Message-ID: <ayqABmka1YatgEsA@intel.com>
References: <20261029195623.2209-1-Benjamin.Cheatham@amd.com>
 <20261029195623.2209-2-Benjamin.Cheatham@amd.com>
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
In-Reply-To: <20261029195623.2209-2-Benjamin.Cheatham@amd.com>

On Thu, Oct 29, 2026 at 02:56:18PM -0500, Ben Cheatham wrote:
> Date: Thu, 29 Oct 2026 14:56:18 -0500
> From: Ben Cheatham <Benjamin.Cheatham@amd.com>
> Subject: [PATCH 1/6] target/i386: Add AVX512 Bit Matrix Multiply (BMM)
>  support
> X-Mailer: git-send-email 2.53.0
> 
> From: Nikunj A Dadhania <nikunj@amd.com>
> 
> Add the AVX512 Bit Matrix Multiply feature flag at CPUID leaf
> 0x80000021_EAX[23], enabling guests to detect and use BMM instructions
> for accelerated bit matrix multiply operations. Add the "avx512-bmm"
> feature name to allow QEMU to expose this capability when available on
> the host.
> 
> Details for the instructions made available by this bit can be found
> here:
> 
> Link: https://docs.amd.com/v/u/en-US/69192-PUB
> 
> Signed-off-by: Nikunj A Dadhania <nikunj@amd.com>
> Signed-off-by: Ben Cheatham <Benjamin.Cheatham@amd.com>
> ---
>  target/i386/cpu.c | 2 +-
>  target/i386/cpu.h | 2 ++
>  2 files changed, 3 insertions(+), 1 deletion(-)

Reviewed-by: Zhao Liu <zhao1.liu@intel.com>

