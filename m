Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583577;
	b=UpP/tQmzwYQIjUCRCDNGyUdlCrja4kqM4qK7GLIRBz17w/OJMWPQFR0+GFZz7h54f4J8
	 TrT6siUg3K89WeJKEYz0KsFcpm0qZsaZV1BkCOdgvG+Uol/wwk33wS8/0x/4Nf434KBfn
	 WV5KzZawP4hI4OClGmorXdm+GUfluBdwdVTjagE8n1kNPfYtHt/0jIb+PWXhCchyQN8rl
	 8aHC2PiZQ6wHNMeHywui+/mVACsOtIegH+WjpmEPMJBCotfsqYLQPadjEFvKFiFFi+e+k
	 Uj3DPQyW3WRs5aQrIUINaWwgXQH4W+ooHe5EtIYZJYUGxW/fx9RNsuf8FaoecTcGijA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583577;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XOaISXEitoED+wEKNQiMI2sFfXMdveDNZ0DSoupjka8=;
	b=iCLHv+dWnuWgWcWjPiH0nATLhij6AgxYOOLnA/DVraDJTA8ghBTw3sIFio5e1K6P9ui8
	 ZFAGyoSH8pUVzzBwzZ0AUH7tgX+S4xBVK7e1OFDB3LXOsBzbxII9ve3DFMf9uITrayoFX
	 6GHX4LQaMd9W6+PrHBKqPUZL78W/uwt9X5yzjNQCRFI86uZHDrrhw4NJ98/hg7IePfmsQ
	 RzeDALzpge7vpGxNI6REOAnuRzuxCbol8vallJqV+JyR1LFK7iYtVk7VwV+CukLn89+z+
	 UHKxD/o1LBQVJwKmQ8y7hhRBLhgMt7sjEHwSGc7HvS3rsM5aq6+UOAVIxBJJ0Kc6QfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mSNvre04;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B1D2606A338;
	Fri, 18 Dec 2026 08:46:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B1D2606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mSNvre04
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797583577; x=1829119577;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=XOaISXEitoED+wEKNQiMI2sFfXMdveDNZ0DSoupjka8=;
  b=mSNvre04f/vp2QRQvm5uFq4uGlmhluClnuC3mO8foVQcFF4BIYNKyXJW
   Ga+8cwTP6Tf09GgOJIxuILuezB7pBGgxvN8Ckz/h0mf1WZ19O9iWKGN10
   cLhMSxk/THQZjkeW/tbMksEuAawCgy0qZCQYbfrhZkfTlM1AL6o8oo0UA
   JxoGAVLlmH1tItpJbBP2MjCmw4tvWvnj5PMR89R4nSgnvnyjIiTR+s6sN
   cxz/7W/h/Zf4Rwgii6WEcmqBYzp+f2RlPAk+HYnOKSE4fdRiz0CPUQXCb
   9Cd/l5Xvd3Yay0wHdwzhlY5DfRmNXnk62Z22ixuy5SswGTc+aLwQxMa/J
   g==;
X-CSE-ConnectionGUID: rH6A2lq7TWaJ4KnHYYsBJQ==
X-CSE-MsgGUID: hvYIoGhdTrmf7fgfkZnpvQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6654454"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6654454"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 00:46:16 -0800
X-CSE-ConnectionGUID: fxiNaM1sSCqPDr47dXka9w==
X-CSE-MsgGUID: leL3og9ARMiLOeBctJSu7A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18103368"
Received: from 984fee019967.jf.intel.com ([10.23.153.244])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 00:46:16 -0800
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
Subject: [PATCH v5 02/11] x86/virt/tdx: Convert the version metadata reader
Date: Fri, 18 Dec 2026 00:43:06 -0800
Message-ID: <20261218084334.21974-3-chao.gao@intel.com>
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

Start converting the metadata readers to the table-driven helper.

Add a mapping table for the 'struct tdx_sys_info_version' and walk
the table to read all fields.

Use named constants for the field IDs instead of magic numbers.

Drop __maybe_unused now that the helper has its first user.

Signed-off-by: Chao Gao <chao.gao@intel.com>
Reviewed-by: Rick Edgecombe <rick.p.edgecombe@intel.com>
Reviewed-by: Binbin Wu <binbin.wu@linux.intel.com>
Reviewed-by: Xu Yilun <yilun.xu@linux.intel.com>
---
v5:
   - Collect Reviewed-by tags [Binbin, Yilun]
   - Rework the changelog
---
 arch/x86/virt/vmx/tdx/tdx.c                 | 12 +++++++++---
 arch/x86/virt/vmx/tdx/tdx.h                 | 10 ++++++++++
 arch/x86/virt/vmx/tdx/tdx_global_metadata.c | 17 +----------------
 3 files changed, 20 insertions(+), 19 deletions(-)

diff --git a/arch/x86/virt/vmx/tdx/tdx.c b/arch/x86/virt/vmx/tdx/tdx.c
index fff3ba578fa7..b3b272a08284 100644
--- a/arch/x86/virt/vmx/tdx/tdx.c
+++ b/arch/x86/virt/vmx/tdx/tdx.c
@@ -408,8 +408,8 @@ struct field_mapping {
 };
 
 /* Read each field in @mappings[] into the structure at @data. */
-static int __maybe_unused __read_sys_metadata_table(const struct field_mapping *mappings,
-						    int num_mappings, void *data)
+static int __read_sys_metadata_table(const struct field_mapping *mappings,
+				     int num_mappings, void *data)
 {
 	int i, ret;
 	u64 val;
@@ -437,6 +437,12 @@ static int __maybe_unused __read_sys_metadata_table(const struct field_mapping *
 #define FIELD_MAP(_field, _class, _member)	\
 	__FIELD_MAP(_field, struct tdx_sys_info_##_class, _member)
 
+static const struct field_mapping version_mappings[] = {
+	FIELD_MAP(TDX_FIELD_MINOR_VERSION,	version, minor_version),
+	FIELD_MAP(TDX_FIELD_MAJOR_VERSION,	version, major_version),
+	FIELD_MAP(TDX_FIELD_UPDATE_VERSION,	version, update_version),
+};
+
 #include "tdx_global_metadata.c"
 
 static __init int check_features(struct tdx_sys_info *sysinfo)
@@ -1404,7 +1410,7 @@ int tdx_module_run_update(void)
 	if (ret)
 		return ret;
 
-	ret = get_tdx_sys_info_version(&tdx_sysinfo.version);
+	ret = read_sys_metadata_table(version_mappings, &tdx_sysinfo.version);
 	/*
 	 * Only fails if there is something unexpected
 	 * and severely wrong with the module.
diff --git a/arch/x86/virt/vmx/tdx/tdx.h b/arch/x86/virt/vmx/tdx/tdx.h
index db209541d3cd..10cbc2d77a5a 100644
--- a/arch/x86/virt/vmx/tdx/tdx.h
+++ b/arch/x86/virt/vmx/tdx/tdx.h
@@ -52,6 +52,16 @@
 #define TDH_PHYMEM_PAMT_REMOVE		59
 #define TDH_SYS_DISABLE			69
 
+/*
+ * TDX global metadata field IDs.
+ *
+ * See "global_metadata.pdf" in Intel TDX Module ABI Definitions.
+ */
+/* Class "TDX Module Version" */
+#define TDX_FIELD_MINOR_VERSION			0x0800000100000003ULL
+#define TDX_FIELD_MAJOR_VERSION			0x0800000100000004ULL
+#define TDX_FIELD_UPDATE_VERSION		0x0800000100000005ULL
+
 /* TDX page types */
 #define	PT_NDA		0x0
 #define	PT_RSVD		0x1
diff --git a/arch/x86/virt/vmx/tdx/tdx_global_metadata.c b/arch/x86/virt/vmx/tdx/tdx_global_metadata.c
index 98ebf17aab1c..c55674cd4ce6 100644
--- a/arch/x86/virt/vmx/tdx/tdx_global_metadata.c
+++ b/arch/x86/virt/vmx/tdx/tdx_global_metadata.c
@@ -7,21 +7,6 @@
  * Include this file to other C file instead.
  */
 
-static int get_tdx_sys_info_version(struct tdx_sys_info_version *sysinfo_version)
-{
-	int ret = 0;
-	u64 val;
-
-	if (!ret && !(ret = read_sys_metadata_field(0x0800000100000003, &val)))
-		sysinfo_version->minor_version = val;
-	if (!ret && !(ret = read_sys_metadata_field(0x0800000100000004, &val)))
-		sysinfo_version->major_version = val;
-	if (!ret && !(ret = read_sys_metadata_field(0x0800000100000005, &val)))
-		sysinfo_version->update_version = val;
-
-	return ret;
-}
-
 static __init int get_tdx_sys_info_features(struct tdx_sys_info_features *sysinfo_features)
 {
 	int ret = 0;
@@ -129,7 +114,7 @@ static __init int get_tdx_sys_info(struct tdx_sys_info *sysinfo)
 {
 	int ret = 0;
 
-	ret = ret ?: get_tdx_sys_info_version(&sysinfo->version);
+	ret = ret ?: read_sys_metadata_table(version_mappings, &sysinfo->version);
 
 	pr_info("Module version: " TDX_VERSION_FMT "\n",
 		sysinfo->version.major_version,
-- 
2.52.0

