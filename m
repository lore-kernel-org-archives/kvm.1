Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797387934;
	b=3NFQAUb2aqSRCQI4lllfu23Uisw5dhHISS/CFXit/omEOskWpFna2Lxj9w2rung0Kvdk
	 YVe8v0mbxWSNtvaEkTxbk/di4TZ0LS0kZTZTjW9v5DaxjtuDTY1avVoYaZASCS2aMefom
	 JXERfFp0C73z7HVzZFokSjUYIvAVBlvzl0uatitcesluAc8Pssa5NiBf55w273MZ3EEIW
	 1BSfnCiGqsICABcBdV+0cKM1AiTCOAKlKNMVe0r01fpoGecFucFC14hAYWWrZNQ+ZPWv7
	 Tzy02Odnj35p59h68O82lLlnHUsauNscUzXU3xf+KnZWsN14aV4uKItWuM21EqV1wpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797387934;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dAFkhWDVWxbBRV3MwJS9LaSQVxquKpKmX3unb+RAJhI=;
	b=FcWP1lcm6Mnr+PxZmHKco6lEaB4vwCTi3PCmJhr/dKVwRtyq4I75F81zeaikaIZNtstF
	 4y6GWGK+KbIcekSegqTvFmwysEhTz4fXY30NdGLYVOSHtIitDavgOFAz0ZpnuGjfki5BK
	 1J6x+P/Tsb7nBTZXq0NPS+PB2vs7MAQvrulVUBdJeH3eOow6EFE/50+QJxBYSgyfJ35gm
	 LljDC0A6AfSTK4Qq55RcypI4MjxsEtb4Ch1UKcjmhPCbpz7gRITonTwInxRzy+M5BWnek
	 4mNbhFVHebQf9a6Igo79GLPqhEPBSCfd29TsNyvlGbSZcR3CPOsHo8vNLeOf1F1r4og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UB9dRbQ5;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C488606A6A6;
	Wed, 16 Dec 2026 02:25:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C488606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UB9dRbQ5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797387933; x=1828923933;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=dAFkhWDVWxbBRV3MwJS9LaSQVxquKpKmX3unb+RAJhI=;
  b=UB9dRbQ53/rPP1wz/A4Gp4SngSHnDR9zfoYR7xG1HNmJ2nZmUX8PwiQf
   CJMKvCDVPbwKdkh51twI5umxecNkEzoXdYhiMrpIpZRgtUhgyfkap/2nY
   2yP/KTNs0Qj8VYatZ89O0m1ksz6kb3OfQ3bcfFyOTc5L0mZLkWETkVrUN
   BFzSWQY/6qhoblFLXkX7d0r4lCfB4GZbWvjiD6g5jCPT/fupTaMAWKg4Z
   PS8uZy4rKPbX3zbqwHs9+HSlI57db6vB482fpixCwzbVwf+uG/v6j0VX9
   hxcWwHWsJyui+xaIJxc8b0vycaSgivlWx772yMv1jKFapuTcKxCh3CwTH
   w==;
X-CSE-ConnectionGUID: IUeThtc0TK6pTxEr2Ih5mg==
X-CSE-MsgGUID: f/EmjqY8SzG226tKQo2Qfw==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6592450"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6592450"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 18:25:33 -0800
X-CSE-ConnectionGUID: hQfBlqNwTIq19aqKR04K7g==
X-CSE-MsgGUID: f1ktTknOSwuiQmBHq3Wacg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="17110500"
Received: from lxy-dev.sh.intel.com ([10.239.48.89])
  by fmviesa008.fm.intel.com with ESMTP; 15 Dec 2026 18:25:28 -0800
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
Subject: [RFC PATCH 3/3] x86/tdx: Remove __tdcall_ret() and __tdcall_saved_ret()
Date: Wed, 16 Dec 2026 08:58:57 +0000
Message-ID: <20261216085857.342240-4-xiaoyao.li@intel.com>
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

All TDCALL users have been converted to __tdcall(), which passes and
returns all registers in 'struct tdx_module_args'.  Remove the now
unused __tdcall_ret() and __tdcall_saved_ret().

Leave the 'ret' and 'saved' parameters of the TDX_MODULE_CALL assembly
macro alone.  They are still needed by the host side SEAMCALL wrappers
__seamcall() and __seamcall_ret().  The same consolidation can be done
on the host side as a follow-up, after which the macro can be
simplified to always save and restore all registers.

Signed-off-by: Xiaoyao Li <xiaoyao.li@intel.com>
---
The comment above 'struct tdx_module_args' only talks about TDCALL and
its helper. However, the struct is also used by SEAMCALL and its
helpers. I didn't fix it in this series and leave it for future cleanup,
because it's irrelevant to the theme of this series.
---
 arch/x86/coco/tdx/tdcall.S        | 36 -------------------------------
 arch/x86/include/asm/shared/tdx.h |  4 +---
 2 files changed, 1 insertion(+), 39 deletions(-)

diff --git a/arch/x86/coco/tdx/tdcall.S b/arch/x86/coco/tdx/tdcall.S
index bc5b039b0e9e..0176cd2c2fdb 100644
--- a/arch/x86/coco/tdx/tdcall.S
+++ b/arch/x86/coco/tdx/tdcall.S
@@ -26,39 +26,3 @@
 SYM_FUNC_START(__tdcall)
 	TDX_MODULE_CALL host=0 ret=1 saved=1
 SYM_FUNC_END(__tdcall)
-
-/*
- * __tdcall_ret() - Used by TDX guests to request services from the TDX
- * module (does not include VMM services) using TDCALL instruction, with
- * saving output registers to the 'struct tdx_module_args' used as input.
- *
- * __tdcall_ret() function ABI:
- *
- * @fn   (RDI)	- TDCALL Leaf ID, moved to RAX
- * @args (RSI)	- struct tdx_module_args for input and output
- *
- * Only RCX/RDX/R8-R11 are used as input/output registers.
- *
- * Return status of TDCALL via RAX.
- */
-SYM_FUNC_START(__tdcall_ret)
-	TDX_MODULE_CALL host=0 ret=1
-SYM_FUNC_END(__tdcall_ret)
-
-/*
- * __tdcall_saved_ret() - Used by TDX guests to request services from the
- * TDX module (including VMM services) using TDCALL instruction, with
- * saving output registers to the 'struct tdx_module_args' used as input.
- *
- * __tdcall_saved_ret() function ABI:
- *
- * @fn   (RDI)	- TDCALL leaf ID, moved to RAX
- * @args (RSI)	- struct tdx_module_args for input/output
- *
- * All registers in @args are used as input/output registers.
- *
- * On successful completion, return the hypercall error code.
- */
-SYM_FUNC_START(__tdcall_saved_ret)
-	TDX_MODULE_CALL host=0 ret=1 saved=1
-SYM_FUNC_END(__tdcall_saved_ret)
diff --git a/arch/x86/include/asm/shared/tdx.h b/arch/x86/include/asm/shared/tdx.h
index 56d741065783..235a6376395a 100644
--- a/arch/x86/include/asm/shared/tdx.h
+++ b/arch/x86/include/asm/shared/tdx.h
@@ -123,7 +123,7 @@
 #include <linux/compiler_attributes.h>
 
 /*
- * Used in __tdcall*() to gather the input/output registers' values of the
+ * Used in __tdcall() to gather the input/output registers' values of the
  * TDCALL instruction when requesting services from the TDX module. This is a
  * software only structure and not part of the TDX module/VMM ABI
  */
@@ -153,8 +153,6 @@ struct tdx_module_args {
 
 /* Used to communicate with the TDX module */
 u64 __tdcall(u64 fn, struct tdx_module_args *args);
-u64 __tdcall_ret(u64 fn, struct tdx_module_args *args);
-u64 __tdcall_saved_ret(u64 fn, struct tdx_module_args *args);
 
 /* Used to request services from the VMM */
 u64 __tdx_hypercall(struct tdx_module_args *args);
-- 
2.53.0

