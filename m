Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796187324;
	b=ZkYQ81Tdh0gx0WRkgcG7FykscEVgQf4gQLNDBzaq7gtuE1AmDKMvOZZP6ZVP28UrfmXv
	 2e/IHk8Tvvhl8BvhXRmMow+LFncxCTFxxXD+0oXZUcMtbetosqPV4n3y/vjEhxhNuHV/N
	 wvQniZ2fx7ztRUHSHCfNNBBT+PhvNqK08/UMWflS/fjaOmUZg+raijcOOVPl3uY5Kl+Rg
	 DICzC6Z/T2oHfvEmY39y2bKQE4g3SEHLpfqEBTsBQVHyUlZMlA0aVl/lYPIQWHR3h1Rc8
	 EglVLSo13fnXi7B25pDDKuZ4CHh0NzUN/XD3iW6Nq65egMszp5qRtydH8KXXZDHOK+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796187324;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=cFmCvUsF25S88nb9pJxvvpMyVpXysvT8Dj4WOJ6sBHI=;
	b=pD0ob0eJHFtN+NdE27IqdoMTYKJr0w5zCD+4hazzPjJUYopNZZtUAT8rJnLovYwA6gsF
	 fFFgSOfmXfw5Z1wO7zFFkLaeQRznKrU6dmNTn0F2MtMHa/gnK5h1VZpM3DNUljvaM2Lfk
	 N50UWrJvXlhZGRzC/E5RpFsqjB9WSzFpIvir2bcnBJUdjxmjseqb67AGnq8PMUI2Gv/dW
	 yOtCSFWhMceGGA9KKQWvdFtUpahZSXDVMTjWt3SWC6iYv/3rL+ju24dzprvwSufZMqr26
	 GxvUbWsog3qlAF5GTpjDogx4NHcUTPKIk9WvfNlec82WaBV0ZvUvUmoWLZWKq3lvoRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NU93gZdk;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4A9C606A685;
	Wed,  2 Dec 2026 04:55:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4A9C606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NU93gZdk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796187323; x=1827723323;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=cFmCvUsF25S88nb9pJxvvpMyVpXysvT8Dj4WOJ6sBHI=;
  b=NU93gZdkndcvOQ014BdNuXMhYqho823i/zM6sBCWyDNjxgUM3tfGFKk1
   1hW786S4cNaQ/1Or+XS9XJakVAeKP2G6+Hbl0Wex7KxkEp/gDcXMWu5wq
   n8ao2tJ+yZAjInNEBFthcZehnLkW41yzPFeWKgdSTQKccZkaCwMF96H2r
   6pKHDSplIe7e/X0F5iXgbA5dghNKoRk9W/Rfd/qx0wAVdBo+zMbHjMRrv
   o7OPePfNgMvNidIzRRvvxhxjBiqyDh9N/x17CptjewZc2Pr6u0S5ZqQO5
   akBZgP5la9EtNuRLq/jo2p4mo6QnNMRb8rIMHkjhLhZ+NJuw2qCkE3Vdu
   A==;
X-CSE-ConnectionGUID: 9Y4/biL2Qg2+eOG7qC+POQ==
X-CSE-MsgGUID: DpMsWJIHQu+p0XRWbcOLpA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5108474"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5108474"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 20:55:23 -0800
X-CSE-ConnectionGUID: L1Mze3U5Qoeh5CXqvb5uzg==
X-CSE-MsgGUID: 40ZGZMMLRoq4PLWu94I+dw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13411185"
Received: from yilunxu-optiplex-7050.sh.intel.com (HELO [127.0.1.1]) ([10.239.47.46])
  by orviesa002.jf.intel.com with ESMTP; 01 Dec 2026 20:55:19 -0800
From: Xu Yilun <yilun.xu@linux.intel.com>
Date: Wed, 02 Dec 2026 12:43:25 +0800
Subject: [PATCH v6 1/6] x86/virt/tdx: Move TDH.SYS.CONFIG operations into a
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
Message-Id: <20261202-tdx-module-ext-v6-1-f6d8510fe498@linux.intel.com>
References: <20261202-tdx-module-ext-v6-0-f6d8510fe498@linux.intel.com>
In-Reply-To: <20261202-tdx-module-ext-v6-0-f6d8510fe498@linux.intel.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3902;
 i=yilun.xu@linux.intel.com; h=from:subject:message-id;
 bh=MCe8R++sdzW4Jsv7Ue+gnWQb31elQJQJ5RPNZecwBtY=;
 b=owGbwMvMwCH2Zztz45IFPbcYT6slMWTzL1Iuujaz92cyV8iWQs1XD4sn7f4bYXB7msuvO68d7
 WYrWr4/0NHJwiDGwWAopsiywGOW05T2WUxbP+28BjOHlQlkiLBMZWZOaZ5eRalDZl5Jao5ecn4u
 AxenAEyVWDLD/6CWGqGPP5UPbWCaOUeyyz7qS/2FRaV3Nz3deOfPJgGPh/cZ/tf/LNNTfq04xcY
 lc81Jky8pHL7ntqb2Lola4nHiu499PgcA
X-Developer-Key: i=yilun.xu@linux.intel.com; a=openpgp;
 fpr=A612D44FA98BA699FECC642BE2C8D72186AC3949

TDH.SYS.CONFIG is currently not wrapped in a SEAMCALL wrapper because it
is not exposed to external callers (such as KVM), also because the
level of TDX ABI details needed to perform the call is low enough to
flow well with the calling code.

But as more configurations are being added to this SEAMCALL leaf, more
ABI details are leaked into the surrounding caller code, which decreases
the readability of the caller logic. The first case is that the Dynamic
PAMT (DPAMT) change [1] tweaks the R8 argument based on whether DPAMT is
supported by the loaded TDX module.

A follow-up case comes as the TDX architecture has introduced a new
variant of TDH.SYS.CONFIG by adding a new leaf version for it. The host
must select the version to call based on what new features are supported
by the loaded TDX module.

Before the version selection makes the caller logic even messier, move
the register ABI operations into a wrapper.

Signed-off-by: Xu Yilun <yilun.xu@linux.intel.com>
Reviewed-by: Nikolay Borisov <nik.borisov@suse.com>
Link: https://lore.kernel.org/all/20260904215841.303070-10-rick.p.edgecombe@intel.com/ # [1]
---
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

