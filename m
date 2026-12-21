Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797871241;
	b=Z2oMYSfhhdPpWhubuOTNVVosttMltH4P6Vl8/+oZBfJv/L6RcyOd2zxJsjLrjm3t2e+G
	 +vnNOYQbwqv2d7QOQEwGkpfe8bR3Axp2pmGt0yt14zgaDvj16BqkKKA1o2oZSn0mXudKO
	 zMG2C9nranLgHVIWd0KooJCHwUz+NdfbLhm+hrH9JaWI5b2EzzB8ldqibPuhv2CgL9MqU
	 3VtPgEJyI12wZ9WGGU2KgQlYO8AQ1BacU8+ixDl04PU79S9FkmDNsv5bOXP5IaiZPMloz
	 lPetiq1x3e3cuZECGG27ycV2fh4pHUN5gRKFGu4o4LTSQAtuTTYwMVxVSu6NaeFhv9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871241;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=K0ApczKtg+TYqko3dew4n0Q5zkI+BBmNNT6OAe1zFUc=;
	b=b/+6OPQbMFUNFWrZSQZO0wkOFHjU7A2Q64zFIwMlu9B9p9Aa2Fy810vw8PDnBcnSCJlo
	 qbNRdRtBccj2w+wBJvhdxELzJMXwMOBIMbEIgPG+sj1njYWgp9Yx4/A+tWSmirjJYoIGq
	 TGP0nPuqS3Q+QvcvMwQb8D44oRPz/Pz5BjOY+ngLFuW0obWo7a1oa+anYLAQtDSPLXsXL
	 ixB7O5uMwZEuGdTxbEfHpOEbi9ayDtTj0isyPN0enBY/j0xS/ZJAs34Llvfjx5AVOfn67
	 3bQx2D+ZqZae4ANrNZemlh0EHWQgTxiwymRKXqNRtJI4kVAQ6h4AuiATiQRxV+AUFZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PAJGNNZ8;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8BB5606A338;
	Mon, 21 Dec 2026 16:40:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8BB5606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PAJGNNZ8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797871241; x=1829407241;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=K0ApczKtg+TYqko3dew4n0Q5zkI+BBmNNT6OAe1zFUc=;
  b=PAJGNNZ8exGuBc7k7h6sVccGI8IqwCcKh5RlyN5Nedhq3P/InGuFz75s
   oB+cCEbi/FJ5PUgEPKNLx1+r41VInrDvZD2JSyH5pKWh4zZKqXy2tcyN8
   +ErbKIpepvkdiI/DfUqdxWLEChyB3QpsYbOGy9d3cE9vKRPKIuWXxS8If
   7f1VrEhF+Iy0AyawU987EVfN9oKQiuLIjFzxsWXwuvI/ZUhPKZOtV4LXe
   SwXyDjMBCsgLX23MqwFbqUyde4iTbNvMF5ZhiT1oUggP8XrTRsS6GI/ea
   ZTwW1wLsOTgtSQhLRDm5+eNJVhhJfRDX2Tkg2yApAJtgrhSMNuPfgMFz3
   w==;
X-CSE-ConnectionGUID: be+rBcGQQoOSTB0Iotk/5g==
X-CSE-MsgGUID: hC80MB2lQY6nxp4ibwv6DA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6966992"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6966992"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 08:40:41 -0800
X-CSE-ConnectionGUID: M99Ax9eOT+q+t2upeo0EJw==
X-CSE-MsgGUID: bulliv/3RYKX8zo18eHCNQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="20483049"
Received: from yilunxu-optiplex-7050.sh.intel.com (HELO [127.0.1.1]) ([10.239.47.46])
  by fmviesa011.fm.intel.com with ESMTP; 21 Dec 2026 08:40:35 -0800
From: Xu Yilun <yilun.xu@linux.intel.com>
Date: Tue, 22 Dec 2026 00:26:12 +0800
Subject: [PATCH v7 2/7] x86/virt/tdx: Configure add-on features on TDX
 module init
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
Message-Id: <20261222-tdx-module-ext-v7-2-712075981c3c@linux.intel.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4434;
 i=yilun.xu@linux.intel.com; h=from:subject:message-id;
 bh=wXxEQ8vl+GD1ml4UPGbjyUdMN0jrjKNJOoCz9niI9JI=;
 b=owGbwMvMwCH2Zztz45IFPbcYT6slMWRrBrsbGmzc9tWyffbH7ee0t2+48OzFp68F747UXpxRJ
 m/n5XN3TkcnC4MYB4OhmCLLAo9ZTlPaZzFt/bTzGswcViaQIcIylZk5pXl6FaUOmXklqTl6yfm5
 DFycAjBVapcY/ucv3mjl31m+X6vN1eeH6/MWIzZZfZ/YeIZnF4K9PzFXVzP8MymavGz+0/Ltj94
 ueNm66LHRxs/Bh9bmnNgc9npqot/8dm4A
X-Developer-Key: i=yilun.xu@linux.intel.com; a=openpgp;
 fpr=A612D44FA98BA699FECC642BE2C8D72186AC3949

The TDX architecture identifies some features that are off by default.
They are classified as add-on features because enabling them affects
existing TDX systems: they may change existing feature behavior, or
reserve more memory.

The TDX module extends TDH.SYS.CONFIG with a new register argument to
specify which add-on features to enable. This new argument is a bitmap
that uses the same feature bits as TDX_FEATURES0.

Although add-on features can introduce overhead to TDX runtime, the
impact of the first features will be low enough to pursue a simple
approach - just enable them when kernel support lands. Pass the bitmap
of features that are supported by both kernel & TDX module to
TDH.SYS.CONFIG. Initially, the bitmap is 0; it will be updated to
contain specific feature bits as subsequent kernel changes support them.
If a feature with high overhead appears in the future, this can be
revisited.

The TDX module requires leaf version 1 for TDH.SYS.CONFIG when passing
the new bitmap argument. Set the version field to 1 if the argument is
used to enable any add-on feature, otherwise keep the version as 0. This
retains backward compatibility with older modules that don't recognize
version 1.

Signed-off-by: Xu Yilun <yilun.xu@linux.intel.com>
Reviewed-by: Tony Lindgren <tony.lindgren@linux.intel.com>
Reviewed-by: Nikolay Borisov <nik.borisov@suse.com>
Reviewed-by: Rick Edgecombe <rick.p.edgecombe@intel.com>
Reviewed-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
Reviewed-by: Xiaoyao Li <xiaoyao.li@intel.com>
---
v7:
 - Log change, stop calling DPAMT as an add-on feature (Dave)

v6:
 - Rolled back the changelog structure to v4 (Artem)
 - Clarify that we enable add-ons when kernel support lands (Artem)
 - Refactor code comments (Artem)
 - Remove the AI usage in the log (Rick)

v5:
 - Simplify the changelog, saved 5 lines
 - Better clarify the AI usage

v4:
 - Add explanation why kernel enables add-on features solely on
   available support in the 3rd paragraph of the changelog. (Rick)
 - Collect Reviewed-by tags

v3:
 - Update the stale changlog for bitmap arg of the wrapper (Chao)
 - s/get_tdx_addon_features0()/get_tdx_usable_addon_features0() (Tony)
 - Collect Reviewed-by tags

v2:
 - Don't pass addon_features0 parameter around, get it in the wrappers
  (Dave)
 - Remove TDH.SYS.UPDATE wrapper (Dave & Rick)
 - Drop the changelog section explaining why add-on feature enabling is
   needed in this series, as it is a generally understood pattern (Rick)
 - Add a note in the changelog that Dynamic PAMT is not enabled via the
   new bitmap argument (Rick)
 - Add __init tag for get_tdx_addon_features0() (AI nitpicker)

v1:
 - Use tdx_module_args.version to assign SEAMCALL leaf versions (Dave)
 - Remove DICE specific descriptions (Rick)
 - Remove the global var tdx_addon_features0 (Chao)
 - Add a Macro to collect kernel supported add-on feature bits (Rick)
 - Changelog & code comments change
---
 arch/x86/virt/vmx/tdx/tdx.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/arch/x86/virt/vmx/tdx/tdx.c b/arch/x86/virt/vmx/tdx/tdx.c
index c7bd0b01786d..d65ca5af554d 100644
--- a/arch/x86/virt/vmx/tdx/tdx.c
+++ b/arch/x86/virt/vmx/tdx/tdx.c
@@ -1033,9 +1033,19 @@ static __init int construct_tdmrs(struct list_head *tmb_list,
 
 #define TDX_SYS_CONFIG_DYNAMIC_PAMT	BIT(16)
 
+/* List kernel-supported add-on features0 bits here. None supported yet. */
+#define TDX_KERNEL_SUPPORTED_ADDON_FEATURES0	(0)
+
+static __init u64 get_tdx_usable_addon_features0(void)
+{
+	return tdx_sysinfo.features.tdx_features0 &
+		TDX_KERNEL_SUPPORTED_ADDON_FEATURES0;
+}
+
 static __init int tdx_sys_config(u64 *tdmr_pa_array, unsigned int nr_tdmr_pa,
 				 u64 global_keyid)
 {
+	u64 addon_features0 = get_tdx_usable_addon_features0();
 	struct tdx_module_args args = {
 		.rcx = __pa(tdmr_pa_array),
 		.rdx = nr_tdmr_pa,
@@ -1047,6 +1057,15 @@ static __init int tdx_sys_config(u64 *tdmr_pa_array, unsigned int nr_tdmr_pa,
 		args.r8 |= TDX_SYS_CONFIG_DYNAMIC_PAMT;
 	}
 
+	/*
+	 * Avoid unnecessarily using version 1 when no add-ons to request. This
+	 * retains compatibility with older modules that don't recognize v1.
+	 */
+	if (addon_features0) {
+		args.r9 = addon_features0;
+		args.version = 1;
+	}
+
 	return seamcall_prerr(TDH_SYS_CONFIG, &args);
 }
 

-- 
2.25.1

