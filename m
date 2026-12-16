Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797387921;
	b=x9O+BYSTbl6zPpYZTryAVAoHKzLui24JkHVj4pSllxTwyg71PrSftIur5P7H0PmbgdHQ
	 TpBADiy2ayutprUd5XNrgMxnEomt8b68b9AZcBUsqlO8h6C7KrqL1r++JyNoqlAtXRVXS
	 R8073/09WxCxnLZGk0oLi0adk+x5OXCa1Py4GTHnO+Cqrvf/FHXaCcsHHqWyrdrxeNL2j
	 e7GuDeDHzsF6mi9DwV2ugz28013UREIt/IUjx6Dl2eg+CjF63r1mtGFtboZFwZHUdVfWa
	 kGkwNL8hRgDfksZtaBnOKvw9H3DAe7EFLQcJtmKaubNJXqGcsdVG2g9iCxBxwcjKbtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797387921;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=E4HJgiVeBu6GeRY0tffeWpmyHobetb054ixfItOWI2M=;
	b=E6p+mYqMrUhIDjnLVvK8INpqkrjJLS00j52EAB00F6U3ChnfQizlbgQLlBHEGsW5BpZL
	 8hRq+Wr+sidWo4OZDS+zAVLhs5pjhDKHD0fdsPgjPtmwxuyCfIKBnOS8FogyBQqqcNnAu
	 pV58A4jbL5GUy1OhvBD3lU3x0CsOKNPVxQny5r0tv4YX4Qwpi4RboAGH2jQOWdy1Jt76v
	 LxSgt9YFC41FhyH3Z2ZFnywQV4zPEYPa8j08XCfxpcFzvsDMGF387tdQZCywnJq4k37R0
	 vpPdf7+unwG71VP0csmi5VlZcAyZOPNqod2aAMakKwlMUXQ+2MnvZGnDlFFLrYcsOpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fxBh3Yx8;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37F59606A31D;
	Wed, 16 Dec 2026 02:25:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37F59606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fxBh3Yx8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797387921; x=1828923921;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=E4HJgiVeBu6GeRY0tffeWpmyHobetb054ixfItOWI2M=;
  b=fxBh3Yx85Dcf6JhUkhrPlXomP1xhZf90Fmnag2DGPiMCa2LH/rh8TXkI
   uanKboCj0qDxX4/yrsEFsWpcQE1uGLIXqSLg3TtD4CmbTyXLgmIcG8qEa
   ciNG/BbkRU3Egw2M5kzxQ3qNbRRrpRkNrFCdId73AfRLL72Irlug5YVs7
   0Ao5PxoYli5z2lTwF1qjgH4ruHJ4V8Ws5RGEgNHF+7+jrAsodk66h2FZx
   YApxpdjK2QZTUZskFW818RN5eDgKkjpdpYDhDh4EYVBBEBSnOC5N3eCKg
   dLIaX/lLHNM5drRpPb2xGhdbw/IAkVhgm5XAjDLAXqacrCr3mcVodYu95
   w==;
X-CSE-ConnectionGUID: r2MY/STuRZqowqnLN6vLlw==
X-CSE-MsgGUID: 9c15TkNlR8qMutoJUIDr+g==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6592429"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6592429"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 18:25:21 -0800
X-CSE-ConnectionGUID: 1JQGl69QQpaGYTElOrN8dA==
X-CSE-MsgGUID: D7bJsQF9Q2mSURpphFaxSA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="17110456"
Received: from lxy-dev.sh.intel.com ([10.239.48.89])
  by fmviesa008.fm.intel.com with ESMTP; 15 Dec 2026 18:25:15 -0800
From: Xiaoyao Li <xiaoyao.li@intel.com>
To: Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>
Cc: Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	Xiaoyao Li <xiaoyao.li@intel.com>,
	Binbin Wu <binbin.wu@linux.intel.com>,
	Xu Yilun <yilun.xu@linux.intel.com>,
	linux-kernel@vger.kernel.org,
	linux-coco@lists.linux.dev,
	kvm@vger.kernel.org,
	chao.gao@intel.com,
	baolu.lu@linux.intel.com,
	zhenzhong.duan@intel.com,
	kevin.tian@intel.com
Subject: [RFC PATCH 0/3] x86/tdx: Consolidate TDCALL wrappers into a single __tdcall()
Date: Wed, 16 Dec 2026 08:58:54 +0000
Message-ID: <20261216085857.342240-1-xiaoyao.li@intel.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Dave, this is not ready for you to look at. I posted it to collect
feedback on whether it is an acceptable direction for upstream.

This series is motivated by the discussion in [1], which found that the
TDX Connect guest support [2] needs yet another TDCALL wrapper,
__tdcall_saved(). Instead of adding another variant, this series
unifies the TDCALL wrappers into a single one that works for all TDCALL
leafs, so users no longer have to worry about which one to pick.

There are three TDCALL wrappers, __tdcall(), __tdcall_ret() and
__tdcall_saved_ret() in the kernel. They only differ in which registers
in 'struct tdx_module_args' they pass to and copy back from the TDX
module. This puts the burden on every caller to know exactly which
registers its TDCALL leaf uses for input and output, and to pick the
matching wrapper. Picking the wrong one isn't caught at build time, but
silently breaks at runtime: __tdcall() drops all output registers, and
neither __tdcall() nor __tdcall_ret() loads R12-R15, RBX, RDI or RSI
from 'struct tdx_module_args', so the TDX module sees whatever values
happen to be in those registers instead. Every new combination of input
and output registers, like the __tdcall_saved() that TDX Connect needs,
adds yet another assembly stub, declaration and comment, and reviewers
have to check each caller's choice of wrapper against the TDX module
spec.

All this complexity buys very little. Using a narrower wrapper only
saves a few dozen instructions, which is trivial compared to the cost
of the TDCALL instruction itself and the work the TDX module performs
for each TDCALL.

This series tries to consolidate TDCALL wrappers into a single __tdcall()
that does the full save/restore of the registers.

[1] https://lore.kernel.org/all/b87c690b-9be1-475a-a63a-eb0d7825d794@intel.com/
[2] https://lore.kernel.org/all/20260924041032.1096569-14-zhenzhong.duan@intel.com/

Xiaoyao Li (3):
  x86/tdx: Make __tdcall() pass and return all registers
  x86/tdx: Convert all TDCALL users to __tdcall()
  x86/tdx: Remove __tdcall_ret() and __tdcall_saved_ret()

 arch/x86/coco/tdx/tdcall.S        | 45 ++++---------------------------
 arch/x86/coco/tdx/tdx-shared.c    |  8 +++---
 arch/x86/coco/tdx/tdx.c           |  4 +--
 arch/x86/include/asm/shared/tdx.h |  4 +--
 4 files changed, 12 insertions(+), 49 deletions(-)


base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.53.0

