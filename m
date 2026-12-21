Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797871236;
	b=QUKgyroSBf9xZZJeDgIpNDNeS9dD9CiLThPEKAIIRwYNqu/yNJpRGqSb1v4HOZvLDVx5
	 vCtCDfMFP+l4baJzESljncICI0IIxJJX/nyoXDqI16hNpD9AEfDePZ+QjbeUEDwiyyo4d
	 bIfTcGqBdu6lRActggzlljQA+gKw/bIV0o5uxtHIB6Rfq3I6RSPNwSILFmp25F7fKNnrk
	 2pHQbCRPjU7CNcDk7WJwXR5g0RX66rl3I8fuAYaepnH+GE44ny6U04n1fDCP71cSPGWVD
	 SNpFY3J77rfjsbeheCwL5QZMcKj6jt5frTvMsK459rjn1gPei/NBA+bcdPkyImbAKYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871236;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=Jr1rERnG8VfSkIaOrjg1KtZ6SiT9j9OQMxq7r1uT/NE=;
	b=aKwTZV2eRqUDzuiTcoYQMxhBHbzzgjQbr0MLt/MgDahzz08XL3F0Gbz4sd+7VRg6T0EN
	 LJ2Bg+5vJAvt/j0brFwLBMRSbPgCHmcWgANco4ywYtW1NdUQ7v4GcOzNDWwJx3NnSkDVv
	 1lLDXIvcKLjJQpCBwJQhtLWtYzkhSnZP+UtoI77ojBAe1L35O6ddH1ROq6luxGwuy5f1a
	 b/pMtYwfoGnqq6DoY/P9DA6mYglqCe9vr8oacanUC1GeSaXk0VccumXr2+CGZj3yRz8tJ
	 eB326iJ4KfASvHg6qzWl4+XMnKmXoVU6iIBv4xfG6RDXYJPzxA/xmrfEPPrUK6bSTFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AWRrXjeJ;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDCC1606A337;
	Mon, 21 Dec 2026 16:40:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDCC1606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AWRrXjeJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797871236; x=1829407236;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=Jr1rERnG8VfSkIaOrjg1KtZ6SiT9j9OQMxq7r1uT/NE=;
  b=AWRrXjeJAhzwRuOlHAYPS1rEovxRgy8IFwEZ2tuW0GBhtAI4gEgbFVLK
   Es0bFniYu3mNr8TxHC8JixeV/hQWhZIxiG33oTgax7WkQ4gG7fpg1qCbI
   +4lJyBGe5Wq/vsOAmy53wBKdfS5foEKtoVmKLkPa525ed8+uvEPBDFqlG
   QWwAffZ7eM/LaBJOFfx3eGktuR8FjQFN28DJdLrLSndIyrIK71DOBmYIy
   Wvh3VxFuv+FgXVNaKUlozBeXHXL4jV0jVT+oT32t0BjPeyZxZXa1GLrB8
   y4OfCR8zahrKKKqQ5DcWtomZ7PJG23RbLLtXDRmQqn11it4eUgM+ftVY7
   Q==;
X-CSE-ConnectionGUID: LGfQMgUwRSScZxph45XosQ==
X-CSE-MsgGUID: S8Ypzx5IQkuOePrkf+g0QA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6966981"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6966981"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 08:40:36 -0800
X-CSE-ConnectionGUID: NXZyo17BRmSrsU45/pnJoA==
X-CSE-MsgGUID: 2KlxyVoKR5aLBgc/4A1zLA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="20483009"
Received: from yilunxu-optiplex-7050.sh.intel.com (HELO [127.0.1.1]) ([10.239.47.46])
  by fmviesa011.fm.intel.com with ESMTP; 21 Dec 2026 08:40:31 -0800
From: Xu Yilun <yilun.xu@linux.intel.com>
Date: Tue, 22 Dec 2026 00:26:11 +0800
Subject: [PATCH v7 1/7] x86/virt/tdx: Move TDH.SYS.CONFIG operations into a
 wrapper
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
Message-Id: <20261222-tdx-module-ext-v7-1-712075981c3c@linux.intel.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4080;
 i=yilun.xu@linux.intel.com; h=from:subject:message-id;
 bh=cI4tcLurMwqJ38sorfZcOZqanZtahxaRDk5G1OXEoz4=;
 b=owGbwMvMwCH2Zztz45IFPbcYT6slMWRrBrs/Ydyvy/4qlU3q6jTTWQfi1836dGn+coXPhUdv7
 N/HaZy1s6OThUGMg8FQTJFlgccspynts5i2ftp5DWYOKxPIEGGZysyc0jy9ilKHzLyS1By95Pxc
 Bi5OAZiqhWmMDH25+5OZfxwv0/q3ZoaDaNaCggM/XM/sFk2bs25DyOPM9eyMDAf/1+yXeH3jse6
 JDasNtxS+uOzqdve2YzDjdOVYLdl1USwA
X-Developer-Key: i=yilun.xu@linux.intel.com; a=openpgp;
 fpr=A612D44FA98BA699FECC642BE2C8D72186AC3949

TDH.SYS.CONFIG is currently not wrapped in a SEAMCALL wrapper because it
is not exposed to external callers (such as KVM), and also because the
level of TDX ABI details needed to perform the call is low enough to
flow well with the calling code.

But as more configurations are being added to this SEAMCALL leaf, more
ABI details are leaked into the surrounding caller code, which decreases
the readability of the caller logic. The first case is that the Dynamic
PAMT (DPAMT) change [1] tweaks the R8 argument based on whether DPAMT is
supported by the loaded TDX module.

A follow-up case comes as the TDX architecture has introduced a new
variant of TDH.SYS.CONFIG by adding a new leaf version for it. Selecting
the version will add another branch, similar to how DPAMT is handled.

Before the version selection makes the caller logic even messier, move
the register ABI operations into a wrapper.

Signed-off-by: Xu Yilun <yilun.xu@linux.intel.com>
Reviewed-by: Nikolay Borisov <nik.borisov@suse.com>
Reviewed-by: Xiaoyao Li <xiaoyao.li@intel.com>
Reviewed-by: Chao Gao <chao.gao@intel.com>
Reviewed-by: Rick Edgecombe <rick.p.edgecombe@intel.com>
Link: https://lore.kernel.org/all/20260904215841.303070-10-rick.p.edgecombe@intel.com/ # [1]
---
v7:
 - Tweak the changelog (Xiaoyao, Chao, Rick)

v6:
 - Clarify that a new leaf version is a varient, not a new leaf (Rick)
 - Remove the AI usage in the log (Rick)

v5:
 - Drop the tdmr_info_pa_array stuff (Dave)
 - Simplify the changelog (Dave)
 - Remove all Reviewed-by tags due to code change
 - Better clarify the AI usage

v4:
 - Cut the redundant opening words in the 1st paragraph (Rick)
 - Collect Reviewed-by tags

v3:
 - sizeof(tdmr_pa_array->phys[0]) instead of sizeof(u64) (Rick)
 - Re-phrase the code comments for struct tdmr_info_pa_array (Tony)
 - Refactor the changelog
 - Collect Reviewed-by tags

v2:
 - Remove TDH.SYS.UPDATE wrapper (Dave & Rick)
 - Talk about the handling of in-memory ABIs for SEAMCALL wrappers
   (Rick)
 - Refactor the entire changelog according to Rick's suggestion (Rick)
 - Add code comment for struct tdmr_info_pa_array (AI nitpicker)
 - Use kernel data type for nr_tdmr_pa parameter (AI nitpicker)

v1:
 - This patch is split out from the last series (Rick)
---
 arch/x86/virt/vmx/tdx/tdx.c | 30 +++++++++++++++++++-----------
 1 file changed, 19 insertions(+), 11 deletions(-)

diff --git a/arch/x86/virt/vmx/tdx/tdx.c b/arch/x86/virt/vmx/tdx/tdx.c
index 96ced0494b68..c7bd0b01786d 100644
--- a/arch/x86/virt/vmx/tdx/tdx.c
+++ b/arch/x86/virt/vmx/tdx/tdx.c
@@ -1033,10 +1033,26 @@ static __init int construct_tdmrs(struct list_head *tmb_list,
 
 #define TDX_SYS_CONFIG_DYNAMIC_PAMT	BIT(16)
 
+static __init int tdx_sys_config(u64 *tdmr_pa_array, unsigned int nr_tdmr_pa,
+				 u64 global_keyid)
+{
+	struct tdx_module_args args = {
+		.rcx = __pa(tdmr_pa_array),
+		.rdx = nr_tdmr_pa,
+		.r8 = global_keyid,
+	};
+
+	if (tdx_supports_dynamic_pamt(&tdx_sysinfo)) {
+		pr_info("Enable Dynamic PAMT\n");
+		args.r8 |= TDX_SYS_CONFIG_DYNAMIC_PAMT;
+	}
+
+	return seamcall_prerr(TDH_SYS_CONFIG, &args);
+}
+
 static __init int config_tdx_module(struct tdmr_info_list *tdmr_list,
 				    u64 global_keyid)
 {
-	struct tdx_module_args args = {};
 	u64 *tdmr_pa_array;
 	size_t array_sz;
 	int i, ret;
@@ -1058,16 +1074,8 @@ static __init int config_tdx_module(struct tdmr_info_list *tdmr_list,
 	for (i = 0; i < tdmr_list->nr_consumed_tdmrs; i++)
 		tdmr_pa_array[i] = __pa(tdmr_entry(tdmr_list, i));
 
-	args.rcx = __pa(tdmr_pa_array);
-	args.rdx = tdmr_list->nr_consumed_tdmrs;
-	args.r8 = global_keyid;
-
-	if (tdx_supports_dynamic_pamt(&tdx_sysinfo)) {
-		pr_info("Enable Dynamic PAMT\n");
-		args.r8 |= TDX_SYS_CONFIG_DYNAMIC_PAMT;
-	}
-
-	ret = seamcall_prerr(TDH_SYS_CONFIG, &args);
+	ret = tdx_sys_config(tdmr_pa_array, tdmr_list->nr_consumed_tdmrs,
+			     global_keyid);
 
 	/* Free the array as it is not required anymore. */
 	kfree(tdmr_pa_array);

-- 
2.25.1

