Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796187327;
	b=VkkiUxpyfNPj0++aPS8PdUG7u8gVSOKkLgGOpTBRBOQwc/09PqVbrIceBTZWU3xt7HUd
	 eH4uZVsNcLdlK/04h8d+alK7Tn46HVbsw22c9J89vC7Od3BONd8Sh0ndmnlx8ieHk+lXE
	 fkWMYCuD8q06CDraYeEqyq29HSDRHu55u2RS0eLmsLi2d/WQxAQZbfFLE0UL9gJNz2xWN
	 O/Od/vCzSA18QoI+68frFjRjT4H2MsAfyYe97kxU9VWNDffExXCmP4xnJ/03zGLZB/Whu
	 MYPF3PiegWSgCIzV/dzHCuwzDEoKuhTBErl9GEGHxR7ZZxGon8C9puB/QT6Fu0R4Thw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796187327;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=bgdUu2yiPuy3jwN3pDBozFzrfn32aif+B3rDt3/emTQ=;
	b=ETntZ9Mzrv4Ji/JcJvu9rMe1e8pdeKWtrimbGYQpP28kf9tAmQktt31EibDV+tkGpJLO
	 8PcK3se9fyaNI36ii225MlOkNGjufNGuyAdCbcwe/whbzgKYxmzTZIn/Tq4ymk2pLW3/3
	 V10F16ti1w9oosJuiDUzQmC+bnH3GukxQdLOF79UOCittPX+FMOV/cgDQT/hH40vgCg81
	 lgfVi20ZEFzO5XRwrHHVOTSZpaguhhn2H7lX6WFx760rKgubwjZh/gqsdQ6c7d1C+iG0Q
	 998yzEM6VBCxOELGOEMb07vcyu780ufbthVc6cxbx27UES963qf9oc7h+a56mGV9BQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dB1O0FzN;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FF24606A338;
	Wed,  2 Dec 2026 04:55:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FF24606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dB1O0FzN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796187327; x=1827723327;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=bgdUu2yiPuy3jwN3pDBozFzrfn32aif+B3rDt3/emTQ=;
  b=dB1O0FzNwwgYQsXSQjLt4ikxb9VDV1+6k9VJL6HPa7SOV2/QbuqnAv2u
   PltaSUeenevQWgZic1ioMHCcXDDNm5ItT1E8uhJVJpNvYstpZAR4OIk4i
   8/ApCFzRnmW5JxXUAzzglYatDHonGrcid5zvtqVpeeW3b5r/BPG6uOLfd
   LwUupXj0CT/3wPxR0qd5jtvP3OeIPjxtJCnh3r/8dLRtyuXco7+jczSy2
   ZABUF4Ay00KnTCOpglLDQVyS9vPCobkk2C7k5EPtfMhq6VeaqkteJIi/c
   B/VXK2s0zf6e9XU9mQiHd25R2CEyYRil8btiAjcDNRYLzWTqRy7WGf81X
   A==;
X-CSE-ConnectionGUID: WIIp/nksSXOqMoF4mdAfTw==
X-CSE-MsgGUID: K4f4obemRVivzKAWQNbUQQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5108482"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5108482"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 20:55:27 -0800
X-CSE-ConnectionGUID: Tb5RlDCgSDyFUNwVhU3Ovw==
X-CSE-MsgGUID: uss2wkKlTVeisX8InDidMA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13411192"
Received: from yilunxu-optiplex-7050.sh.intel.com (HELO [127.0.1.1]) ([10.239.47.46])
  by orviesa002.jf.intel.com with ESMTP; 01 Dec 2026 20:55:23 -0800
From: Xu Yilun <yilun.xu@linux.intel.com>
Date: Wed, 02 Dec 2026 12:43:26 +0800
Subject: [PATCH v6 2/6] x86/virt/tdx: Configure add-on features on TDX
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
Message-Id: <20261202-tdx-module-ext-v6-2-f6d8510fe498@linux.intel.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4529;
 i=yilun.xu@linux.intel.com; h=from:subject:message-id;
 bh=6hG18P8gulfndgJ3kctaTws87ikI4qqlIlVcVx7qmro=;
 b=owGbwMvMwCH2Zztz45IFPbcYT6slMWTzL1K++X3jydOzfk7jrct38T+rfDJcfoqKk8unzKX3x
 d37nFd6d3SyMIhxMBiKKbIs8JjlNKV9FtPWTzuvwcxhZQIZIixTmZlTmqdXUeqQmVeSmqOXnJ/L
 wMUpAFPldpzhf9HEtOAVbgdMtI8KbzlnfsJ2veu1Zt/5r3lqJ7IXeH5JY2dkuNrjdfyVwCk/Nru
 VKrHRu5sCbGwf31db8u3H5T1ugnE7GQA=
X-Developer-Key: i=yilun.xu@linux.intel.com; a=openpgp;
 fpr=A612D44FA98BA699FECC642BE2C8D72186AC3949

The TDX architecture identifies some features that are off by default.
They are classified as add-on features because enabling them affects
existing TDX systems: they may change existing feature behavior, or
reserve more memory.

The TDX module extends TDH.SYS.CONFIG with a new register argument to
specify which add-on features to enable. This new argument is a bitmap
that uses the same feature bits as TDX_FEATURES0. Note that Dynamic PAMT
is an exception: although it is an add-on feature, it is controlled via
a legacy, dedicated register argument [1].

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
Link: https://lore.kernel.org/all/20260904215841.303070-10-rick.p.edgecombe@intel.com/ # [1]
---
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
index c7bd0b01786d..1edcb85a91e8 100644
--- a/arch/x86/virt/vmx/tdx/tdx.c
+++ b/arch/x86/virt/vmx/tdx/tdx.c
@@ -1033,9 +1033,19 @@ static __init int construct_tdmrs(struct list_head *tmb_list,
 
 #define TDX_SYS_CONFIG_DYNAMIC_PAMT	BIT(16)
 
+/* List kernel-supported add-on features0 bits here */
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

