Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583577;
	b=2BygmnsrYWYI61dmj2V4bbTgLzwN8CIgDPU33UbVhG8drTj7L2P5rDBpbF8glAdXSgPc
	 CrLMkUkulxo1msLYAnpfrpOEltdUmcbeSmSPLwW/OmbPJIZ3DNwIURw/tw/Qeao7EbxOQ
	 hEX/gcZdXLhl5AiONWLVFAbyCr0obIcoiuytl3qaEteTc2Dl2vN6JgNDo5MLgfw2mUcxx
	 msp0/pBWes13NydNULLy4yDwxuWtx6Rg634guI5Mc4i8vmUiDH7cIoLSmhWL9UCBeLOaA
	 Uba0DMItE7lGtb35CtZ2jcMgpx2VRWdZu07jH5A/SUDTqGECkzImiGYYLjZQnz3atTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583577;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=S2TneuKKlcg8mij10NXZlOUL4wUgM7D3iztUx2h4T28=;
	b=cicadJ6tREPcxxNxXsZvAFnQm5v6WrZ53Y/pXlk3zIfr2PF1/eVL99/Ki9s1zj3a8T3U
	 oE62bO0SVcQNHs6LW5vsOHll/NV2aB1DLgx4Pezmv7RCNISIjHUx+2uPh7vDdSLDz68nn
	 sAUoDmWrpHBtbkWIpJw2ldvuYH1AO5dvpJ1+ab5/ffzsnaOqL1oARFky6s/7ESjNxtM1H
	 0Gt/Wqo2+JlU2dTFkOdRWt7lBqaiiahmMf441Lkftp/LyaVJQtxxN+KER6K/emKhtGKM9
	 DePZUp8HBMqaAOMACNbLqAASuvQFsPdYsWV9ZW13j2q2r00jzu/7qRVGq4i3IeGfxiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LH+0Wukf;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B25A606A339;
	Fri, 18 Dec 2026 08:46:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B25A606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LH+0Wukf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797583577; x=1829119577;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=S2TneuKKlcg8mij10NXZlOUL4wUgM7D3iztUx2h4T28=;
  b=LH+0WukfVI9EaB4rq4tgGKMffNwuJrSfz/s79EOBUuB6Dp1QG2k5muBA
   18TCAETdYFgMUDjIAcz7awrvZyquovaHuD6Z9UwEP7Uf33AvzAFOeEqHL
   860+tZtMC8qilZhemTRyW42elYL27NH9itpd4fvE9iw2mdWZ/W9l7SC5L
   r0hxd/jKS4gmU3Ye0aTjMdXJAwRhoxbTGY7E6X4GtIQtTDx40GSWfWhXu
   vkhXEz9CFLWw5hWt+wN0q7R3/BY6EJIa03woAPjZedee2/B1infM5U5+Z
   TDSj5o1FfM94mLtUBGesbAFSOreJVLkmLuzJE3e+uDcoFWyVKdjLz+340
   w==;
X-CSE-ConnectionGUID: xoNybMk7TJCb2SFHFoYl1w==
X-CSE-MsgGUID: HaXK3WxyTG+QuqaBafJk3g==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6654459"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6654459"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 00:46:16 -0800
X-CSE-ConnectionGUID: aCFcA3zwS9u3NHXPwzXcig==
X-CSE-MsgGUID: t1TxHsOYT3G2zjDKJuNd7Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18103373"
Received: from 984fee019967.jf.intel.com ([10.23.153.244])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 00:46:17 -0800
From: Chao Gao <chao.gao@intel.com>
To: linux-kernel@vger.kernel.org,
	linux-coco@lists.linux.dev,
	kvm@vger.kernel.org
Cc: yilun.xu@linux.intel.com,
	chao.gao@intel.com,
	binbin.wu@linux.intel.com,
	tony.lindgren@linux.intel.com,
	rick.p.edgecombe@intel.com,
	nik.borisov@suse.com,
	kas@kernel.org,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>
Subject: [PATCH v5 03/11] x86/virt/tdx: Convert the features metadata reader
Date: Fri, 18 Dec 2026 00:43:07 -0800
Message-ID: <20261218084334.21974-4-chao.gao@intel.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261218084334.21974-1-chao.gao@intel.com>
References: <20261218084334.21974-1-chao.gao@intel.com>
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

Continue converting the metadata readers to the table-driven helper.

Add a mapping table for the 'struct tdx_sys_info_features' and walk
the table to read all its fields.

Even though the structure has only one field, add a table anyway for
symmetry with the other classes. Adding a field later then becomes a
one-line change.

Annotate the table as __initconst as it is referenced only during init.

Signed-off-by: Chao Gao <chao.gao@intel.com>
Reviewed-by: Rick Edgecombe <rick.p.edgecombe@intel.com>
Reviewed-by: Binbin Wu <binbin.wu@linux.intel.com>
Reviewed-by: Xu Yilun <yilun.xu@linux.intel.com>
---
v5:
- Collect Reviewed-by tags [Binbin, Yilun]
- Shorten the changelog
---
 arch/x86/virt/vmx/tdx/tdx.c                 |  4 ++++
 arch/x86/virt/vmx/tdx/tdx.h                 |  3 +++
 arch/x86/virt/vmx/tdx/tdx_global_metadata.c | 13 +------------
 3 files changed, 8 insertions(+), 12 deletions(-)

diff --git a/arch/x86/virt/vmx/tdx/tdx.c b/arch/x86/virt/vmx/tdx/tdx.c
index b3b272a08284..2f327a7bef3a 100644
--- a/arch/x86/virt/vmx/tdx/tdx.c
+++ b/arch/x86/virt/vmx/tdx/tdx.c
@@ -443,6 +443,10 @@ static const struct field_mapping version_mappings[] = {
 	FIELD_MAP(TDX_FIELD_UPDATE_VERSION,	version, update_version),
 };
 
+static const struct field_mapping features_mappings[] __initconst = {
+	FIELD_MAP(TDX_FIELD_TDX_FEATURES0, features, tdx_features0),
+};
+
 #include "tdx_global_metadata.c"
 
 static __init int check_features(struct tdx_sys_info *sysinfo)
diff --git a/arch/x86/virt/vmx/tdx/tdx.h b/arch/x86/virt/vmx/tdx/tdx.h
index 10cbc2d77a5a..87e055a2546c 100644
--- a/arch/x86/virt/vmx/tdx/tdx.h
+++ b/arch/x86/virt/vmx/tdx/tdx.h
@@ -62,6 +62,9 @@
 #define TDX_FIELD_MAJOR_VERSION			0x0800000100000004ULL
 #define TDX_FIELD_UPDATE_VERSION		0x0800000100000005ULL
 
+/* Class "TDX Module Info" */
+#define TDX_FIELD_TDX_FEATURES0			0x0A00000300000008ULL
+
 /* TDX page types */
 #define	PT_NDA		0x0
 #define	PT_RSVD		0x1
diff --git a/arch/x86/virt/vmx/tdx/tdx_global_metadata.c b/arch/x86/virt/vmx/tdx/tdx_global_metadata.c
index c55674cd4ce6..62c24dda0ca9 100644
--- a/arch/x86/virt/vmx/tdx/tdx_global_metadata.c
+++ b/arch/x86/virt/vmx/tdx/tdx_global_metadata.c
@@ -7,17 +7,6 @@
  * Include this file to other C file instead.
  */
 
-static __init int get_tdx_sys_info_features(struct tdx_sys_info_features *sysinfo_features)
-{
-	int ret = 0;
-	u64 val;
-
-	if (!ret && !(ret = read_sys_metadata_field(0x0A00000300000008, &val)))
-		sysinfo_features->tdx_features0 = val;
-
-	return ret;
-}
-
 static __init int get_tdx_sys_info_tdmr_dpamt(struct tdx_sys_info_tdmr *sysinfo_tdmr)
 {
 	int ret;
@@ -121,7 +110,7 @@ static __init int get_tdx_sys_info(struct tdx_sys_info *sysinfo)
 		sysinfo->version.minor_version,
 		sysinfo->version.update_version);
 
-	ret = ret ?: get_tdx_sys_info_features(&sysinfo->features);
+	ret = ret ?: read_sys_metadata_table(features_mappings, &sysinfo->features);
 	ret = ret ?: get_tdx_sys_info_tdmr(&sysinfo->tdmr);
 	ret = ret ?: get_tdx_sys_info_td_ctrl(&sysinfo->td_ctrl);
 	ret = ret ?: get_tdx_sys_info_td_conf(&sysinfo->td_conf);
-- 
2.52.0

