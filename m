Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583578;
	b=fZM3AaD2xw3g0HzfQONlf0ScHpEc2p+jUYnV0nxrmPRm6IHZNLq4gM6ymJDyBrwOOG4t
	 5lZf+Gz9dj+PWG5xVnUs/+ByLxYXllrcMvv3rp/8xPUYsf+dGzkrvIqSrsdlQo5rGywGO
	 cebxk0RhpvmgelMOUYEWqYMCyc5ZzdSQ7tK6CgflR2+apBdcaO3KCS0CGbZIlQoMknUBl
	 WREjVuuVbUWlxnK8pdbaDrr0fIfaQ0b3R7aRoe80GwYQwpoMjOmmBew9WNp62j/gUwG/N
	 5Vn6u6mBkO4qX4vsvtUgAST6Q6bvt568sYm73TB498txXqIep3dyIzOwrjHV+N2W0DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583578;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mPBDZAxGQhcgoMK9N9nCWG2H4NNgdhB9zL7v5ckOmXo=;
	b=PVoEjp04M2kr2wv8wNoOSmcX4Iu2MTAyckXjGGemUDdmMOsOERmD9oIAxVzEECtkR1Y4
	 9+wja/zpSgeqIi0Yy7AgAoV92Xl9WpI6hC314gliCl1uZGfNPnveDkcTJTiOONEGIK0B/
	 gdmPqusOAfzVK2wiKlbkwLHfvhfyGFpSHwDeojFYmNCzJJM7n9aLWKgZ39/UMJsPWbeWc
	 tG0bFAxXSaiAVB21FXgmw7aeIBZKzoSySG1/3QCGb4hJWFmr9KUXZs/l6++xcBrMqPlhr
	 afxIBPM0h1Z9/WXMK4B9JzLsLtjwsIBTEVadU82I9lFIjpcIGSawxNwKiHN8kjo4gLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=M7gOsl+p;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5DCF606A688;
	Fri, 18 Dec 2026 08:46:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5DCF606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=M7gOsl+p
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797583578; x=1829119578;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=mPBDZAxGQhcgoMK9N9nCWG2H4NNgdhB9zL7v5ckOmXo=;
  b=M7gOsl+pMHNqgIPCFm/E4hxmDT46nRz8TSUOl/r4Nw6bfmezpq2tWfeO
   uBEbLwMVbkLH9bFRXRSo/1rssPeI3O5HZH5fryF+ADDAMAjxRNqq85pXU
   x/Ij59XsZUd+p0gmj7JnSYjC7rYVR+OG8wd0Licozet8bUWRRUdo/VphJ
   PK8kmNnOStGUVisq8biXlwt4pQEo+y6vPtU5nhEsbSufU6FhHNzchZgwn
   cWRF83nvqhqQgV25ai16hKkSt6aP0AT+QFudJQ+mw3ph9tH+J1I1mqEAO
   aQivHEcpwOltAh6pU91TsmXZG/BVKPW3m0rOjGAlByGNQRONEiRpvohTy
   Q==;
X-CSE-ConnectionGUID: WbeCy3tiTMGGxPov7fDQ5g==
X-CSE-MsgGUID: 90ibo2TmQ2OZPC+qoE263Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6654470"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6654470"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 00:46:17 -0800
X-CSE-ConnectionGUID: zi5ZaUMgSJWLwAtbDDbvAg==
X-CSE-MsgGUID: pTgbj/ZGQ2i6qyiqVD0LEA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18103376"
Received: from 984fee019967.jf.intel.com ([10.23.153.244])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 00:46:18 -0800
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
Subject: [PATCH v5 04/11] x86/virt/tdx: Convert the tdmr metadata reader
Date: Fri, 18 Dec 2026 00:43:08 -0800
Message-ID: <20261218084334.21974-5-chao.gao@intel.com>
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

The tdmr metadata has two readers: one for the fields that are always
present, and one for the fields that exist only when the module supports
Dynamic PAMT.

Add a mapping table for each reader and walk the tables in place of the
readers.

Annotate both tables as __initconst since they are referenced only during
init.

Signed-off-by: Chao Gao <chao.gao@intel.com>
Reviewed-by: Rick Edgecombe <rick.p.edgecombe@intel.com>
Reviewed-by: Binbin Wu <binbin.wu@linux.intel.com>
Reviewed-by: Xu Yilun <yilun.xu@linux.intel.com>
---
v5:
- s/dpamt_mappings/tdmr_dpamt_mappings [Binbin]
- Collect Reviewed-by tags [Binbin, Yilun]
- Shorten the changelog
---
 arch/x86/virt/vmx/tdx/tdx.c                 | 14 +++++++++
 arch/x86/virt/vmx/tdx/tdx.h                 |  8 +++++
 arch/x86/virt/vmx/tdx/tdx_global_metadata.c | 35 ++-------------------
 3 files changed, 24 insertions(+), 33 deletions(-)

diff --git a/arch/x86/virt/vmx/tdx/tdx.c b/arch/x86/virt/vmx/tdx/tdx.c
index 2f327a7bef3a..fbfbc9906481 100644
--- a/arch/x86/virt/vmx/tdx/tdx.c
+++ b/arch/x86/virt/vmx/tdx/tdx.c
@@ -447,6 +447,20 @@ static const struct field_mapping features_mappings[] __initconst = {
 	FIELD_MAP(TDX_FIELD_TDX_FEATURES0, features, tdx_features0),
 };
 
+static const struct field_mapping tdmr_mappings[] __initconst = {
+	FIELD_MAP(TDX_FIELD_MAX_TDMRS,		tdmr, max_tdmrs),
+	FIELD_MAP(TDX_FIELD_PAMT_4K_ENTRY_SIZE,	tdmr, pamt_4k_entry_size),
+	FIELD_MAP(TDX_FIELD_PAMT_2M_ENTRY_SIZE,	tdmr, pamt_2m_entry_size),
+	FIELD_MAP(TDX_FIELD_PAMT_1G_ENTRY_SIZE,	tdmr, pamt_1g_entry_size),
+	FIELD_MAP(TDX_FIELD_MAX_RESERVED_PER_TDMR,
+		  tdmr, max_reserved_per_tdmr),
+};
+
+static const struct field_mapping tdmr_dpamt_mappings[] __initconst = {
+	FIELD_MAP(TDX_FIELD_PAMT_PAGE_BITMAP_ENTRY_BITS,
+		  tdmr, pamt_page_bitmap_entry_bits),
+};
+
 #include "tdx_global_metadata.c"
 
 static __init int check_features(struct tdx_sys_info *sysinfo)
diff --git a/arch/x86/virt/vmx/tdx/tdx.h b/arch/x86/virt/vmx/tdx/tdx.h
index 87e055a2546c..4faf07925dc0 100644
--- a/arch/x86/virt/vmx/tdx/tdx.h
+++ b/arch/x86/virt/vmx/tdx/tdx.h
@@ -65,6 +65,14 @@
 /* Class "TDX Module Info" */
 #define TDX_FIELD_TDX_FEATURES0			0x0A00000300000008ULL
 
+/* Class "TDMR Info" */
+#define TDX_FIELD_MAX_TDMRS			0x9100000100000008ULL
+#define TDX_FIELD_MAX_RESERVED_PER_TDMR		0x9100000100000009ULL
+#define TDX_FIELD_PAMT_4K_ENTRY_SIZE		0x9100000100000010ULL
+#define TDX_FIELD_PAMT_2M_ENTRY_SIZE		0x9100000100000011ULL
+#define TDX_FIELD_PAMT_1G_ENTRY_SIZE		0x9100000100000012ULL
+#define TDX_FIELD_PAMT_PAGE_BITMAP_ENTRY_BITS	0x9100000000000013ULL
+
 /* TDX page types */
 #define	PT_NDA		0x0
 #define	PT_RSVD		0x1
diff --git a/arch/x86/virt/vmx/tdx/tdx_global_metadata.c b/arch/x86/virt/vmx/tdx/tdx_global_metadata.c
index 62c24dda0ca9..2401b3f4d271 100644
--- a/arch/x86/virt/vmx/tdx/tdx_global_metadata.c
+++ b/arch/x86/virt/vmx/tdx/tdx_global_metadata.c
@@ -7,37 +7,6 @@
  * Include this file to other C file instead.
  */
 
-static __init int get_tdx_sys_info_tdmr_dpamt(struct tdx_sys_info_tdmr *sysinfo_tdmr)
-{
-	int ret;
-	u64 val;
-
-	ret = read_sys_metadata_field(0x9100000000000013, &val);
-	if (!ret)
-		sysinfo_tdmr->pamt_page_bitmap_entry_bits = val;
-
-	return ret;
-}
-
-static __init int get_tdx_sys_info_tdmr(struct tdx_sys_info_tdmr *sysinfo_tdmr)
-{
-	int ret = 0;
-	u64 val;
-
-	if (!ret && !(ret = read_sys_metadata_field(0x9100000100000008, &val)))
-		sysinfo_tdmr->max_tdmrs = val;
-	if (!ret && !(ret = read_sys_metadata_field(0x9100000100000009, &val)))
-		sysinfo_tdmr->max_reserved_per_tdmr = val;
-	if (!ret && !(ret = read_sys_metadata_field(0x9100000100000010, &val)))
-		sysinfo_tdmr->pamt_4k_entry_size = val;
-	if (!ret && !(ret = read_sys_metadata_field(0x9100000100000011, &val)))
-		sysinfo_tdmr->pamt_2m_entry_size = val;
-	if (!ret && !(ret = read_sys_metadata_field(0x9100000100000012, &val)))
-		sysinfo_tdmr->pamt_1g_entry_size = val;
-
-	return ret;
-}
-
 static __init int get_tdx_sys_info_td_ctrl(struct tdx_sys_info_td_ctrl *sysinfo_td_ctrl)
 {
 	int ret = 0;
@@ -111,7 +80,7 @@ static __init int get_tdx_sys_info(struct tdx_sys_info *sysinfo)
 		sysinfo->version.update_version);
 
 	ret = ret ?: read_sys_metadata_table(features_mappings, &sysinfo->features);
-	ret = ret ?: get_tdx_sys_info_tdmr(&sysinfo->tdmr);
+	ret = ret ?: read_sys_metadata_table(tdmr_mappings, &sysinfo->tdmr);
 	ret = ret ?: get_tdx_sys_info_td_ctrl(&sysinfo->td_ctrl);
 	ret = ret ?: get_tdx_sys_info_td_conf(&sysinfo->td_conf);
 
@@ -122,7 +91,7 @@ static __init int get_tdx_sys_info(struct tdx_sys_info *sysinfo)
 	 * DPAMT but don't expose the metadata.
 	 */
 	if (!ret && tdx_supports_dynamic_pamt(sysinfo))
-		ret = get_tdx_sys_info_tdmr_dpamt(&sysinfo->tdmr);
+		ret = read_sys_metadata_table(tdmr_dpamt_mappings, &sysinfo->tdmr);
 
 	return ret;
 }
-- 
2.52.0

