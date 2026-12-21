Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797871251;
	b=vqYfmBwlXSnT1UdT7szLMPBhbc1dyxhD79lhcvCIsAbsoL523Kz9Jl8sbH9OsD2Lf33g
	 KAfNURE4BtdGdj/QTQR3Jrp/q0tLrQeWv03fJloEZizCPP/YptahWykyJH/PeuLiRfkLR
	 mJKZ0VfgF6H3c8Z95v4Lw+o9jh5Fgt5dPK3dw54Loa48pR2bJL/3BtRynI5uv+h0WBOnU
	 UnsMtS+mJLn4grclUS395jt4uuPhdwjY5FMXmOmIaIOMRvu5lQt5xdqyFMdlzOCPu8qXH
	 ADNEUnop4lpvey6FlVGRc0om/x2lcFrNtDxHNmn0FokHjVFWHcErOcBMPOIBkIwjY7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871251;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=qh3b0OjgJLHmxbTesMCs4OIduQZRU7T4YjkkWZureDg=;
	b=LdSWbpoSrc0uctX0By67RfSVAar3R2DgAvg4m33LA6uTD0w0/LnNhYkgs+K1eu0Ncbwu
	 Ck0WuEGhr+xFk7CCF696a4yVyZZR9xGsLfDG+39vKQn7wvPUHEuBNfcKH83jVK16a9HJi
	 /XiaVHXJZcFz+VCVTltIQ6vVMIPhJz13mmsMOUrX9B6mbK8lyYMrk2Ts4bLryq3PxT3Ux
	 nEsHz2UskXxL9JJCOMIeDq4BV6YEZi4ThmEVBf+Yxbcehw0vmMVfoFjf0fTgiv7rrdGuh
	 LFHdAIxD4egJtPUTJU2L3bo5ou1ydQHdVty8NItrfOJcP0NOs2OkTpPZop2cWC7Ps3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Kvn9ffdi;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C17F606A31A;
	Mon, 21 Dec 2026 16:40:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C17F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Kvn9ffdi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797871250; x=1829407250;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=qh3b0OjgJLHmxbTesMCs4OIduQZRU7T4YjkkWZureDg=;
  b=Kvn9ffdijeYb67lbGBaF5gYsQdWwHPCGUsPGgchX+LWYpMGVeFcmrb94
   csV5Pf2dB6g2wx6Ebi6YClUxdyAZiSjso6kwb2ijCDmZ8M2mBao84oU2M
   fuZXl/zRI2wf9Y888gt7WXrDZe5gl9jQ/y39U/YvuVmlUY828xHhLliOW
   Mka7G37t/D3ZOK74eb8k6r026bqhn/P5a0PKg+BdZZZKPINhQHj59DZjO
   1cyunOlLUuAXaYM6UDxhTv678V+vZLqXxj0YdyXL50G1iyUVUtf5SP7Nk
   fJkl4SVdNofsOwH6qiSGm1IWNnvRZ2302ITQ1jvTh82kZf+l4N5qPCa1j
   A==;
X-CSE-ConnectionGUID: J5rFYFGFR0ukghnwezlkhA==
X-CSE-MsgGUID: r6WJ0+UCTc6kG0AVQ+MEgg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6967010"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6967010"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 08:40:50 -0800
X-CSE-ConnectionGUID: wy4ZQ8JvRKe32hny03dQYQ==
X-CSE-MsgGUID: EaBHP42zQ+SvnAAQUJFVjg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="20483099"
Received: from yilunxu-optiplex-7050.sh.intel.com (HELO [127.0.1.1]) ([10.239.47.46])
  by fmviesa011.fm.intel.com with ESMTP; 21 Dec 2026 08:40:45 -0800
From: Xu Yilun <yilun.xu@linux.intel.com>
Date: Tue, 22 Dec 2026 00:26:14 +0800
Subject: [PATCH v7 4/7] x86/virt/tdx: Don't enable any add-on feature when
 DPAMT is on
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-tdx-module-ext-v7-4-712075981c3c@linux.intel.com>
References: <20261222-tdx-module-ext-v7-0-712075981c3c@linux.intel.com>
In-Reply-To: <20261222-tdx-module-ext-v7-0-712075981c3c@linux.intel.com>
To: x86@kernel.org, linux-coco@lists.linux.dev, 
 linux-kernel@vger.kernel.org
Cc: Kiryl Shutsemau <kas@kernel.org>, 
 Rick Edgecombe <rick.p.edgecombe@intel.com>, 
 Dave Hansen <dave.hansen@linux.intel.com>, dave.hansen@intel.com, 
 kvm@vger.kernel.org, yilun.xu@intel.com, yilun.xu@linux.intel.com, 
 xiaoyao.li@intel.com, sohil.mehta@intel.com, adrian.hunter@intel.com, 
 kishen.maloor@intel.com, tony.lindgren@linux.intel.com, 
 peter.fang@intel.com, baolu.lu@linux.intel.com, zhenzhong.duan@intel.com, 
 chao.gao@intel.com, artem.bityutskiy@linux.intel.com, nik.borisov@suse.com
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1891;
 i=yilun.xu@linux.intel.com; h=from:subject:message-id;
 bh=ujW/mClvM83rXe1WgNFG2b+cnokFSDlqxWmvYQiayHw=;
 b=owGbwMvMwCH2Zztz45IFPbcYT6slMWRrBnusZU6+9Mbn0OR5880Wzaq8ws8wzXmawBqbLP67U
 1tdeGaYdnSyMIhxMBiKKbIs8JjlNKV9FtPWTzuvwcxhZQIZIixTmZlTmqdXUeqQmVeSmqOXnJ/L
 wMUpAFM14yLDH27rkKeZ9fZm6rnRWolBkzcdUH6ouzGrzY25/OrcoqBjqxj+WSxV6Mk9K9/I+Pa
 nt7Cwjk534pqf/jcF7gec9pDcX2jBCwA=
X-Developer-Key: i=yilun.xu@linux.intel.com; a=openpgp;
 fpr=A612D44FA98BA699FECC642BE2C8D72186AC3949

Like other memory handed to the TDX module at runtime, the TDX module
tracks extension memory with the PAMT. This means when Dynamic PAMT
(DPAMT) is enabled, the kernel needs to provide DPAMT backing memory to
cover the extension memory it gives to the module.

Simplify the initial implementation of extensions by skipping that DPAMT
maintenance work. When DPAMT is in use, just don't enable any TDX
extensions so that the TDX module will not request any memory of this
type, avoiding DPAMT-missing errors and TDX initialization failure. For
simplicity, force the supported add-on feature list to zero in that
case.

Don't worry about bisectability because the extensions can't be enabled
yet until some subsequent kernel change enables a feature that uses
them.

Signed-off-by: Xu Yilun <yilun.xu@linux.intel.com>
Reviewed-by: Chao Gao <chao.gao@intel.com>
Link: https://lore.kernel.org/all/20261126005417.976523-1-rick.p.edgecombe@intel.com/ # [1]
---
v7:
 - Refine the changelog (Xiaoyao, Chao, Rick)

v6:
 - A new patch that replaces the DPAMT support one (Rick)
---
 arch/x86/virt/vmx/tdx/tdx.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/x86/virt/vmx/tdx/tdx.c b/arch/x86/virt/vmx/tdx/tdx.c
index 4b02b215a4eb..12c4fe66c3a6 100644
--- a/arch/x86/virt/vmx/tdx/tdx.c
+++ b/arch/x86/virt/vmx/tdx/tdx.c
@@ -1038,6 +1038,14 @@ static __init int construct_tdmrs(struct list_head *tmb_list,
 
 static __init u64 get_tdx_usable_addon_features0(void)
 {
+	/*
+	 * The kernel doesn't yet support TDX module extensions with DPAMT.
+	 * Since most add-on features depend on the extensions, for
+	 * simplicity, don't enable any of them when DPAMT is on.
+	 */
+	if (tdx_supports_dynamic_pamt(&tdx_sysinfo))
+		return 0;
+
 	return tdx_sysinfo.features.tdx_features0 &
 		TDX_KERNEL_SUPPORTED_ADDON_FEATURES0;
 }

-- 
2.25.1

