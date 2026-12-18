Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583581;
	b=HrFuQKQM36seMg5PmTzDR8T8j5KK3uA8S8RvEk4ua7vFqAHkvpr87J72XjCalnSK3BWK
	 FoZ1292DHd0QVO7t3US87+JoWdUpjFHDjbRQIUhTfqnVzylj7VbAUFmhetBaBRtLjzp18
	 NIpad+HckTPMvoaZ1DutNLds62CCR4CPV78Bl6lL1qUTCDq8qhKjACABTiASdCNyhELSR
	 SdMNCOfScrDKXpj4EGrWGbP7FMVK637mxqGXyY/8Y/9WcMzU8JznNsYI4JGVgpFYV8sIM
	 nal1ORySltwWYDubNRV2ZGgj0XrMuhL7cL3ujARJ0O22+TZy6xcd5ypZp3bdJ2ivNKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583581;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3r+DRxedIaDodxOBd76gNAQo7R3ywfeHxWbyqo1sl+8=;
	b=3l7t9pqM/kwAqQnIwEvmcLcflqQqLx2JSZzgcXA0VtJViD6jGpNHWvldGGoqKmmjfdq3
	 j8jvPFF4ls5IUb0dCPsGWbXwFH7iG+tujAbui4TdgXCpNVHa++Vpk3/34L7f8Lgi6dP3m
	 qn3ZGfXRLLVJw7xo6Xc+BGLesqC8VAQcwUM1DxiC5N1by8Ms9OYvcsF789Rw7uWcOblSK
	 Ge0NKCIpi70TZrAsq2KdBUTStyRNwOkcVV4KTiz6MGdEd0B7b/CYXDP+lz5cc5958V89p
	 0nlbrMFWDvKLw2IaohISCg3XFtarbkoRJUNmgYryB3vejd2a+H4J9jK7KgVPP176uLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SzQ+D6ul;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EE5C60A263A;
	Fri, 18 Dec 2026 08:46:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EE5C60A263A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SzQ+D6ul
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797583581; x=1829119581;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=3r+DRxedIaDodxOBd76gNAQo7R3ywfeHxWbyqo1sl+8=;
  b=SzQ+D6ul9/rOtywh2OQzJdyOff84iiJ6OQLmuvNRj1cfQm6dDt6ptum/
   7swAGWAKVlF+NYpdBB8Fi+tmKwtW+eSZ2/qwXCdbd2MtTokvE7nsiyTMQ
   /5G76YiBuNMlD97XVPWVL18A20SDn6HTmklryqMLdG6vD8YnX+yczR8da
   Eq0fg5pVXETOAZbQdXahFK9JgGpNB121tv3KFQEAPHa2DaKiVppWOpfbF
   9xsEIcN5RBah5vI8zOfSOspP3R2sIJsRtLL0XBzf8ysOxiNXUZQrR/wef
   aYOBwz3lTV6NIo0dSNYM0gYO/n1KMD0W71vDAPvPm5uoMcmdGJG2L715w
   g==;
X-CSE-ConnectionGUID: 1Q78vThnSTuVCOZu39j9Ww==
X-CSE-MsgGUID: 1poT1BcCS3qUFqjE5Dq6ow==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6654518"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6654518"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 00:46:21 -0800
X-CSE-ConnectionGUID: LJ/Wo0GCR9m4KDr0MouhmA==
X-CSE-MsgGUID: hcYHIWQfT52apX9ZmC485g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18103399"
Received: from 984fee019967.jf.intel.com ([10.23.153.244])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 00:46:22 -0800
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
Subject: [PATCH v5 10/11] x86/virt/tdx: Remove tdx_global_metadata.c
Date: Fri, 18 Dec 2026 00:43:14 -0800
Message-ID: <20261218084334.21974-11-chao.gao@intel.com>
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

tdx_global_metadata.c holds the metadata readers which were generated
by a script. They were kept in a separate file so that the script output
could replace the file as a whole. The file cannot be compiled on its
own, so tdx.c #includes it.

The readers are maintained by hand now, so there is no reason to keep
them in a separate file, let alone one which is #included into tdx.c.

Move the two remaining functions verbatim into tdx.c and remove the file.

No functional change.

Signed-off-by: Chao Gao <chao.gao@intel.com>
Reviewed-by: Rick Edgecombe <rick.p.edgecombe@intel.com>
Reviewed-by: Binbin Wu <binbin.wu@linux.intel.com>
Reviewed-by: Xu Yilun <yilun.xu@linux.intel.com>
---
v5:
- Also move get_tdx_sys_info_td_conf(), which now stays in the file
until this patch
- Collect Reviewed-by tags [Binbin, Yilun]
---
 arch/x86/virt/vmx/tdx/tdx.c                 | 83 ++++++++++++++++++-
 arch/x86/virt/vmx/tdx/tdx_global_metadata.c | 91 ---------------------
 2 files changed, 82 insertions(+), 92 deletions(-)
 delete mode 100644 arch/x86/virt/vmx/tdx/tdx_global_metadata.c

diff --git a/arch/x86/virt/vmx/tdx/tdx.c b/arch/x86/virt/vmx/tdx/tdx.c
index 4b0181ddc855..587e1e0ba49a 100644
--- a/arch/x86/virt/vmx/tdx/tdx.c
+++ b/arch/x86/virt/vmx/tdx/tdx.c
@@ -480,7 +480,88 @@ static const struct field_mapping td_conf_mappings[] __initconst = {
 	FIELD_MAP(TDX_FIELD_MAX_VCPUS_PER_TD,	td_conf, max_vcpus_per_td),
 };
 
-#include "tdx_global_metadata.c"
+static __init int get_tdx_sys_info_td_conf(struct tdx_sys_info_td_conf *td_conf)
+{
+	int ret;
+	u64 val;
+	int i;
+
+	ret = read_sys_metadata_table(td_conf_mappings, td_conf);
+	if (ret)
+		return ret;
+
+	if (td_conf->num_cpuid_config > ARRAY_SIZE(td_conf->cpuid_config_leaves))
+		return -EINVAL;
+	for (i = 0; i < td_conf->num_cpuid_config; i++) {
+		ret = read_sys_metadata_field(TDX_FIELD_CPUID_CONFIG_LEAVES + i, &val);
+		if (ret)
+			return ret;
+		td_conf->cpuid_config_leaves[i] = val;
+	}
+
+	if (td_conf->num_cpuid_config > ARRAY_SIZE(td_conf->cpuid_config_values))
+		return -EINVAL;
+	for (i = 0; i < td_conf->num_cpuid_config; i++) {
+		/* Each leaf has two values, so leaf i starts at i * 2. */
+		u64 cpuid_config_values_id = TDX_FIELD_CPUID_CONFIG_VALUES + i * 2;
+
+		ret = read_sys_metadata_field(cpuid_config_values_id, &val);
+		if (ret)
+			return ret;
+		td_conf->cpuid_config_values[i][0] = val;
+
+		ret = read_sys_metadata_field(cpuid_config_values_id + 1, &val);
+		if (ret)
+			return ret;
+		td_conf->cpuid_config_values[i][1] = val;
+	}
+
+	return 0;
+}
+
+static __init int get_tdx_sys_info(struct tdx_sys_info *sysinfo)
+{
+	int ret;
+
+	ret = read_sys_metadata_table(version_mappings, &sysinfo->version);
+	if (ret)
+		return ret;
+
+	pr_info("Module version: " TDX_VERSION_FMT "\n",
+		sysinfo->version.major_version,
+		sysinfo->version.minor_version,
+		sysinfo->version.update_version);
+
+	ret = read_sys_metadata_table(features_mappings, &sysinfo->features);
+	if (ret)
+		return ret;
+
+	ret = read_sys_metadata_table(tdmr_mappings, &sysinfo->tdmr);
+	if (ret)
+		return ret;
+
+	ret = read_sys_metadata_table(td_ctrl_mappings, &sysinfo->td_ctrl);
+	if (ret)
+		return ret;
+
+	ret = get_tdx_sys_info_td_conf(&sysinfo->td_conf);
+	if (ret)
+		return ret;
+
+	/*
+	 * The kernel supports using TDX without DPAMT, so
+	 * avoid reporting failure if it's not supported. Don't
+	 * try to support buggy TDX modules that advertise
+	 * DPAMT but don't expose the metadata.
+	 */
+	if (tdx_supports_dynamic_pamt(sysinfo)) {
+		ret = read_sys_metadata_table(tdmr_dpamt_mappings, &sysinfo->tdmr);
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
 
 static __init int check_features(struct tdx_sys_info *sysinfo)
 {
diff --git a/arch/x86/virt/vmx/tdx/tdx_global_metadata.c b/arch/x86/virt/vmx/tdx/tdx_global_metadata.c
deleted file mode 100644
index 1a39d96fe6dc..000000000000
--- a/arch/x86/virt/vmx/tdx/tdx_global_metadata.c
+++ /dev/null
@@ -1,91 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0
-/*
- * Functions to read TDX global metadata.
- *
- * This file doesn't compile on its own as it lacks of inclusion
- * of SEAMCALL wrapper primitive which reads global metadata.
- * Include this file to other C file instead.
- */
-
-static __init int get_tdx_sys_info_td_conf(struct tdx_sys_info_td_conf *td_conf)
-{
-	int ret;
-	u64 val;
-	int i;
-
-	ret = read_sys_metadata_table(td_conf_mappings, td_conf);
-	if (ret)
-		return ret;
-
-	if (td_conf->num_cpuid_config > ARRAY_SIZE(td_conf->cpuid_config_leaves))
-		return -EINVAL;
-	for (i = 0; i < td_conf->num_cpuid_config; i++) {
-		ret = read_sys_metadata_field(TDX_FIELD_CPUID_CONFIG_LEAVES + i, &val);
-		if (ret)
-			return ret;
-		td_conf->cpuid_config_leaves[i] = val;
-	}
-
-	if (td_conf->num_cpuid_config > ARRAY_SIZE(td_conf->cpuid_config_values))
-		return -EINVAL;
-	for (i = 0; i < td_conf->num_cpuid_config; i++) {
-		/* Each leaf has two values, so leaf i starts at i * 2. */
-		u64 cpuid_config_values_id = TDX_FIELD_CPUID_CONFIG_VALUES + i * 2;
-
-		ret = read_sys_metadata_field(cpuid_config_values_id, &val);
-		if (ret)
-			return ret;
-		td_conf->cpuid_config_values[i][0] = val;
-
-		ret = read_sys_metadata_field(cpuid_config_values_id + 1, &val);
-		if (ret)
-			return ret;
-		td_conf->cpuid_config_values[i][1] = val;
-	}
-
-	return 0;
-}
-
-static __init int get_tdx_sys_info(struct tdx_sys_info *sysinfo)
-{
-	int ret;
-
-	ret = read_sys_metadata_table(version_mappings, &sysinfo->version);
-	if (ret)
-		return ret;
-
-	pr_info("Module version: " TDX_VERSION_FMT "\n",
-		sysinfo->version.major_version,
-		sysinfo->version.minor_version,
-		sysinfo->version.update_version);
-
-	ret = read_sys_metadata_table(features_mappings, &sysinfo->features);
-	if (ret)
-		return ret;
-
-	ret = read_sys_metadata_table(tdmr_mappings, &sysinfo->tdmr);
-	if (ret)
-		return ret;
-
-	ret = read_sys_metadata_table(td_ctrl_mappings, &sysinfo->td_ctrl);
-	if (ret)
-		return ret;
-
-	ret = get_tdx_sys_info_td_conf(&sysinfo->td_conf);
-	if (ret)
-		return ret;
-
-	/*
-	 * The kernel supports using TDX without DPAMT, so
-	 * avoid reporting failure if it's not supported. Don't
-	 * try to support buggy TDX modules that advertise
-	 * DPAMT but don't expose the metadata.
-	 */
-	if (tdx_supports_dynamic_pamt(sysinfo)) {
-		ret = read_sys_metadata_table(tdmr_dpamt_mappings, &sysinfo->tdmr);
-		if (ret)
-			return ret;
-	}
-
-	return 0;
-}
-- 
2.52.0

