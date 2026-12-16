Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797387932;
	b=RFfjRP2OaAvZCSdiH9QmRFln0CInCpnkX4XfS2yyLom5iCCQo5wXp2Ygvq95+lUkMDO+
	 +uehjPOD3iLsNGk/UlKsf53yg3BdnnIKAy7R1IBCNOpV/MNsEA9+jchw29tbaY1wbB99B
	 v5KP4ybRFQFQavxi/4dOBRtLjMfMKUpk3Zfbptq3W/7VrDyBFBOb1xzIijKv3ewXR7rHB
	 3XMjXmoy9JEyC+VqITzAX9fZQKrTQxJM9+5K95c0ogjQZWwJvQ8/qS22w9sa4tYDkuQEO
	 hYei70yE/a426UmQyzG4pwnGv/6Lowcax+UcZr3jJTyHFY5QmzmwXoQ2Y+r9G/DgcVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797387932;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KyRXYzCf5G0UEGfkBksUh5qsjp1UBNfCX+kYVmHWsNo=;
	b=U0r9W89E4HkawG3NJ7TO/2fmP4oWwnCQJXy1hAWLxwdO9IvOO2YXk7JqC8p/G/UZ8bGF
	 129I5nW6hiNhpF+J07WSpfu+GSOdrmaAP59ulDQHDnn488p8mkdwFZ7PReAPiiDH/AFcP
	 7WGV4CTc5CHvGZPwuJl3rUQ/7yVNc229ltj7xB7trqH/J4CTWQPThSfTG+lbdnJkgxZft
	 EkjDZ84S6m0d4MyFmVdYunxirOQkpkm/HQVkD0KCRXbUR8VeFvZowA2fG9eb87HqatLZY
	 WBUQQcqv7Pfuwe8Ih8OUbPOgKgdzQpJMBKPC5xqvDmIvGaE4vDLLjUhioL5QaHoK0Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nLc51wUB;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D779606A68D;
	Wed, 16 Dec 2026 02:25:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D779606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nLc51wUB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797387929; x=1828923929;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=KyRXYzCf5G0UEGfkBksUh5qsjp1UBNfCX+kYVmHWsNo=;
  b=nLc51wUBunomI9CxDWg2VUW00xmyklUhM8I/X+DD3FjLLbdgBLR+LAoJ
   gc7TZkBEoVRJoAmm2KkPCbf5/MtRMftsC9AK9W2pUZMrZJPhctKBCl2lH
   kU0oafaoJkLIyaHyeaKjhUiG1IlMMyzCosBj07FiB5T3oJdsgZyR1X1R9
   xwScX5LgIE5vhHqA2GGI/KX2HdO6jONjs2roZwO3kGaleuXeJcaU2/lCY
   Yk13tlHVPH4ctsi6+RmIyy8mUTy4Jiv2zlZfhZX/J/RWxuzs9KcXr7Z9+
   IAjft1rIgdWkcjIa46doNXz3sm7YzhWcUCCEKLXB4wtF8dOw7x5dSCoiO
   w==;
X-CSE-ConnectionGUID: FYwxcATUR764cJtDYbFS+g==
X-CSE-MsgGUID: lY1hH9iuQWyM86T5nEFjQQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6592443"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6592443"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 18:25:29 -0800
X-CSE-ConnectionGUID: wPhxwnLaTV+xEvHEo5grAQ==
X-CSE-MsgGUID: SmLfOkvtTW25YOKKFOVmCw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="17110495"
Received: from lxy-dev.sh.intel.com ([10.239.48.89])
  by fmviesa008.fm.intel.com with ESMTP; 15 Dec 2026 18:25:24 -0800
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
Subject: [RFC PATCH 2/3] x86/tdx: Convert all TDCALL users to __tdcall()
Date: Wed, 16 Dec 2026 08:58:56 +0000
Message-ID: <20261216085857.342240-3-xiaoyao.li@intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216085857.342240-1-xiaoyao.li@intel.com>
References: <20261216085857.342240-1-xiaoyao.li@intel.com>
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

__tdcall() now uses all registers in 'struct tdx_module_args' as both
input and output, which makes it functionally identical to
__tdcall_saved_ret() and a superset of __tdcall_ret().

Convert the sole __tdcall_saved_ret() user, __tdx_hypercall(), to
__tdcall().  It sees no change at all since the two functions are now
identical.  Update the __tdcall() comment accordingly, as it is now
also used to request services from the VMM.

Convert the __tdcall_ret() users (TDG.VM.RD and the tdcall() helper
used for TDG.VP.INFO and TDG.VP.VEINFO.GET) to __tdcall() as well.  The
only difference for them is that R12-R15, RBX, RDI and RSI are now also
passed to and copied back from the TDX module.  Those registers are
passed as zero since all users zero-initialize 'struct tdx_module_args',
the TDX module doesn't consume them for these leafs, and the users don't
look at them after the TDCALL.

No functional change intended.

Signed-off-by: Xiaoyao Li <xiaoyao.li@intel.com>
---
 arch/x86/coco/tdx/tdcall.S     | 2 +-
 arch/x86/coco/tdx/tdx-shared.c | 8 ++++----
 arch/x86/coco/tdx/tdx.c        | 4 ++--
 3 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/arch/x86/coco/tdx/tdcall.S b/arch/x86/coco/tdx/tdcall.S
index ecf8917a3445..bc5b039b0e9e 100644
--- a/arch/x86/coco/tdx/tdcall.S
+++ b/arch/x86/coco/tdx/tdcall.S
@@ -11,7 +11,7 @@
 
 /*
  * __tdcall()  - Used by TDX guests to request services from the TDX
- * module (does not include VMM services) using TDCALL instruction, with
+ * module (including VMM services) using TDCALL instruction, with
  * saving output registers to the 'struct tdx_module_args' used as input.
  *
  * __tdcall() function ABI:
diff --git a/arch/x86/coco/tdx/tdx-shared.c b/arch/x86/coco/tdx/tdx-shared.c
index 29661d8dfe8e..071de402b750 100644
--- a/arch/x86/coco/tdx/tdx-shared.c
+++ b/arch/x86/coco/tdx/tdx-shared.c
@@ -79,11 +79,11 @@ noinstr u64 __tdx_hypercall(struct tdx_module_args *args)
 	args->rcx = TDVMCALL_EXPOSE_REGS_MASK;
 
 	/*
-	 * Failure of __tdcall_saved_ret() indicates a failure of the TDVMCALL
-	 * mechanism itself and that something has gone horribly wrong with
-	 * the TDX module.  __tdx_hypercall_failed() never returns.
+	 * Failure of __tdcall() indicates a failure of the TDVMCALL mechanism
+	 * itself and that something has gone horribly wrong with the TDX
+	 * module.  __tdx_hypercall_failed() never returns.
 	 */
-	if (__tdcall_saved_ret(TDG_VP_VMCALL, args))
+	if (__tdcall(TDG_VP_VMCALL, args))
 		__tdx_hypercall_failed();
 
 	/* TDVMCALL leaf return code is in R10 */
diff --git a/arch/x86/coco/tdx/tdx.c b/arch/x86/coco/tdx/tdx.c
index 8bacbef62891..8e6c5a7a2695 100644
--- a/arch/x86/coco/tdx/tdx.c
+++ b/arch/x86/coco/tdx/tdx.c
@@ -74,7 +74,7 @@ EXPORT_SYMBOL_GPL(tdx_kvm_hypercall);
  */
 static inline void tdcall(u64 fn, struct tdx_module_args *args)
 {
-	if (__tdcall_ret(fn, args))
+	if (__tdcall(fn, args))
 		panic("TDCALL %lld failed (Buggy TDX module!)\n", fn);
 }
 
@@ -86,7 +86,7 @@ static inline u64 tdg_vm_rd(u64 field, u64 *value)
 	};
 	u64 ret;
 
-	ret = __tdcall_ret(TDG_VM_RD, &args);
+	ret = __tdcall(TDG_VM_RD, &args);
 	*value = args.r8;
 
 	return ret;
-- 
2.53.0

