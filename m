Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416623;
	b=nyVRFxhL8Sk/RbRK0G4EBtjmNpTrkmuQAaPR6SCfm2CTbm93x62CFcUZE9momLodmX48
	 ZJfq6e6biptdW+Q/+QsJfuV2CXsdrapAgaHZF0GLCa+Hao+ujvUXHgxUH99/qX1TE/F5V
	 8ExgXFLXWq898hGPUSPMQHRcG0DFOhXhPqK/AplHTQEfyerGfj4oPaH6wRhpRFvOmmGd2
	 1KxoIiKRW01ye5q/P5Lhw1akOfrUHeAOp3H+tnpJ30Mt8Wg0RczatQDTRfUhyyyhmN8Tc
	 sY/s2NccCcu8wu8nQ8ILywckzEvPKqnDvvwYSeA18Cx1aPOYnkUYO32BVV+/QTlgdoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416623;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=1I5kLEN1kJHt6OrW7CfwxZ8Myo1sVoW2kG6j2PMiFYM=;
	b=Wuq4bObRoK7jF7CEpz7AI0GDsoXwg69xzNvdKCC46Cxis+6TyjFXmol91RISjGO4I2H3
	 O+mDZX3nE2sKX5vFgERBPYHpb/ebogyhAPPdiJw+qrf4j1Gr8Ldw3vd3/PkweVkY2xGJr
	 Esp4ixfTJ+Dg0PeY/j2ncBleaxJqo0qjT4BLiorS3u8D9kevbS/LpKw8nlDsoUqQ+70Te
	 3wMs8jLkS1sDzjio/A5Chi1oqBfy3zXG6284AWCUMeHOjyY5cj2ShenukhtA66KOR42Cp
	 oEsPOfg5EuB9Yv4A5SEEYcWr2KCOzIutmrh/s4cBKiC/53/GoXmFmbDFsITv9u3g3MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IbQU6nxa;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CB74606A6B2;
	Wed, 16 Dec 2026 10:23:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CB74606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IbQU6nxa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797416624; x=1828952624;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=1I5kLEN1kJHt6OrW7CfwxZ8Myo1sVoW2kG6j2PMiFYM=;
  b=IbQU6nxauDjcZg4Tm2mtpHL11HcXF8JvhTElgzO6F71YWP3MI8puHORw
   ZD85bPHkhVoKPunX0uMOrlD1WWj98MWuRNQ9OVNLY9mQAvr6Uz8F5F4ad
   Mv2VPf3160/K/EhBHGw1e3lcbt7OG7vj7IbTHC3QuWG3foCPOU3Y3CWeE
   ws/p8e35WHEUScS+G0cBaE6r3XwtQJUC95qjWc8Dhr6lt7MR5rK4CuaLq
   SY+hz0F8wxulAkKh4EiFwWcTW3hBTBxNQaHshy8XZvYU+aMDUtzWOXc4z
   q8GgGQD2momRT0rN/U/Xl5nl/AC4rRqASUG/zYFDn4ZNaLdavs2lidKqj
   w==;
X-CSE-ConnectionGUID: 52O+ErgNRJKqoXl7QPw1vQ==
X-CSE-MsgGUID: ZGf5e77oSh+G7RA+UkS5bw==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6501116"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6501116"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 02:23:43 -0800
X-CSE-ConnectionGUID: jwqmVV+7RY6XYnX1sEUPbQ==
X-CSE-MsgGUID: OFxYUQESStifNTSyYTB7Fw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="17801835"
Received: from yilunxu-optiplex-7050.sh.intel.com (HELO localhost) ([10.239.47.46])
  by fmviesa006.fm.intel.com with ESMTP; 16 Dec 2026 02:23:39 -0800
Date: Wed, 16 Dec 2026 18:10:46 +0800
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
Subject: Re: [RFC PATCH 3/3] x86/tdx: Remove __tdcall_ret() and
 __tdcall_saved_ret()
Message-ID: <ayJjprTUQDG27mxa@yilunxu-OptiPlex-7050>
References: <20261216085857.342240-1-xiaoyao.li@intel.com>
 <20261216085857.342240-4-xiaoyao.li@intel.com>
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
In-Reply-To: <20261216085857.342240-4-xiaoyao.li@intel.com>

On Wed, Dec 16, 2026 at 08:58:57AM +0000, Xiaoyao Li wrote:
> All TDCALL users have been converted to __tdcall(), which passes and
> returns all registers in 'struct tdx_module_args'.  Remove the now
> unused __tdcall_ret() and __tdcall_saved_ret().
> 
> Leave the 'ret' and 'saved' parameters of the TDX_MODULE_CALL assembly
> macro alone.  They are still needed by the host side SEAMCALL wrappers
> __seamcall() and __seamcall_ret().  The same consolidation can be done
> on the host side as a follow-up, after which the macro can be
> simplified to always save and restore all registers.

Ah, this solves my comment in Patch 1.
