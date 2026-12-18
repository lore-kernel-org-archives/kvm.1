Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583578;
	b=UbrkyVa5JTKj9/8t4tnkxviLuNuTSD89fJ5PKMkylv796eIiW0cKceRBl/nTXDTlTe+e
	 t7IMtkZxUwUlMNYv2PlIyuDHbIJm4Mc8Ol+JYhVA9nRnoJueotkC66/BduzvS3RGcsWXW
	 9+NC//5ZD11x8F2O8BEVIKE+Xn/2DUjvmqvfTF+ch6TNkp9zoQ4DOTFGdsyqkMExK5yhh
	 ygbUTu90KqKpzfi28JxHnmwv9r8PvhIgKd19WM3BMEnFgVmCUjNkSrfo28c0aUSpDt6X9
	 3HiOsRWoHqaaqgv1Tgi+JnQkagFO1HodhHWAGb56E8ESfRyOVEgpVjAqy8O1ZD9RI0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583578;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QqnD8IJ9oV9/6fLt2QI9JSIgYGgkd1n4iVO0iqkvRe0=;
	b=hJeH3ygn4osbHKGSq220xWvZ3bBmbGdCxGvtGnUMpW8HztKR6NAKEGkmaR8niuocx2Cc
	 Rt4zVXPPdaaIiv6jq5x7bKDxYU/ev7dzQ+u/Fqz8zLUwTlDlv2zCexGlThVh+/WHiPg0B
	 yip3Vzp/hzu6oVwoe3I3mw5qial7+Pu3sgNPBPfcOP3YdiceWwB0I+ZicWNSaVB6s4bBB
	 janrSsdpVGaFB0vN9itswxPbYJY6Ar6owIL54mhsvaRQV6RJLfoy2hUxDoqxHkNFPqd+w
	 /b2nSJu+/DiHPXhK/CTX+9L0ksU24Whuh7Nrstm9EhSOvG2H2ntd/x9ooTxipNU7m0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kkQcyf3k;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45309606A6A5;
	Fri, 18 Dec 2026 08:46:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45309606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kkQcyf3k
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797583578; x=1829119578;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=QqnD8IJ9oV9/6fLt2QI9JSIgYGgkd1n4iVO0iqkvRe0=;
  b=kkQcyf3kGiLixNq5QpgLI4hIPy2jzqciY+UuBv6ldM0ziC+cDQ+GXSuW
   GOq8TL7Maw1Plufgrxtt6s9eaLD/Xhh+wscg0dQDTWJCXroUaHMmhsNOq
   PxqL/xCfhJD8cq+g4TtVs67RsGo7GhLMm4i60YU2gXUkASDuK/OCpSJYY
   M11jh9fUlnhgVa2N64m3ahx+m11Q8uHEOcbBw8u0B/vlCcUutkUL4DD+b
   RntdsPvDWjfvNS7+ATrcbOqWjTKuUYMTjnz6kcgW0reCW3EJW6xaeoQZ3
   C5dHgkaYR9JG4wT1uo9zmDOHmHi/nU5A83lIqCMaAHaIjOfuJF14bMMbP
   g==;
X-CSE-ConnectionGUID: 8IzsiEE6Qt2ZVx0bGBgYVQ==
X-CSE-MsgGUID: uaxcYEvLQEW/eeX92eoC5g==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6654478"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6654478"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 00:46:18 -0800
X-CSE-ConnectionGUID: pce0zbPBQcWXz5QsxnsM8Q==
X-CSE-MsgGUID: RYavR/ltSreXn07ps4XVLA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18103379"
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
Subject: [PATCH v5 05/11] x86/virt/tdx: Convert the td_ctrl metadata reader
Date: Fri, 18 Dec 2026 00:43:09 -0800
Message-ID: <20261218084334.21974-6-chao.gao@intel.com>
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

Add a mapping table for the 'struct tdx_sys_info_td_ctrl' and walk
the table to read all its fields.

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
 arch/x86/virt/vmx/tdx/tdx.c                 |  6 ++++++
 arch/x86/virt/vmx/tdx/tdx.h                 |  5 +++++
 arch/x86/virt/vmx/tdx/tdx_global_metadata.c | 17 +----------------
 3 files changed, 12 insertions(+), 16 deletions(-)

diff --git a/arch/x86/virt/vmx/tdx/tdx.c b/arch/x86/virt/vmx/tdx/tdx.c
index fbfbc9906481..8dac851699e7 100644
--- a/arch/x86/virt/vmx/tdx/tdx.c
+++ b/arch/x86/virt/vmx/tdx/tdx.c
@@ -461,6 +461,12 @@ static const struct field_mapping tdmr_dpamt_mappings[] __initconst = {
 		  tdmr, pamt_page_bitmap_entry_bits),
 };
 
+static const struct field_mapping td_ctrl_mappings[] __initconst = {
+	FIELD_MAP(TDX_FIELD_TDR_BASE_SIZE,	td_ctrl, tdr_base_size),
+	FIELD_MAP(TDX_FIELD_TDCS_BASE_SIZE,	td_ctrl, tdcs_base_size),
+	FIELD_MAP(TDX_FIELD_TDVPS_BASE_SIZE,	td_ctrl, tdvps_base_size),
+};
+
 #include "tdx_global_metadata.c"
 
 static __init int check_features(struct tdx_sys_info *sysinfo)
diff --git a/arch/x86/virt/vmx/tdx/tdx.h b/arch/x86/virt/vmx/tdx/tdx.h
index 4faf07925dc0..8bd8928c1802 100644
--- a/arch/x86/virt/vmx/tdx/tdx.h
+++ b/arch/x86/virt/vmx/tdx/tdx.h
@@ -73,6 +73,11 @@
 #define TDX_FIELD_PAMT_1G_ENTRY_SIZE		0x9100000100000012ULL
 #define TDX_FIELD_PAMT_PAGE_BITMAP_ENTRY_BITS	0x9100000000000013ULL
 
+/* Class "TD Control Structures" */
+#define TDX_FIELD_TDR_BASE_SIZE			0x9800000100000000ULL
+#define TDX_FIELD_TDCS_BASE_SIZE		0x9800000100000100ULL
+#define TDX_FIELD_TDVPS_BASE_SIZE		0x9800000100000200ULL
+
 /* TDX page types */
 #define	PT_NDA		0x0
 #define	PT_RSVD		0x1
diff --git a/arch/x86/virt/vmx/tdx/tdx_global_metadata.c b/arch/x86/virt/vmx/tdx/tdx_global_metadata.c
index 2401b3f4d271..cdf0c648e5b6 100644
--- a/arch/x86/virt/vmx/tdx/tdx_global_metadata.c
+++ b/arch/x86/virt/vmx/tdx/tdx_global_metadata.c
@@ -7,21 +7,6 @@
  * Include this file to other C file instead.
  */
 
-static __init int get_tdx_sys_info_td_ctrl(struct tdx_sys_info_td_ctrl *sysinfo_td_ctrl)
-{
-	int ret = 0;
-	u64 val;
-
-	if (!ret && !(ret = read_sys_metadata_field(0x9800000100000000, &val)))
-		sysinfo_td_ctrl->tdr_base_size = val;
-	if (!ret && !(ret = read_sys_metadata_field(0x9800000100000100, &val)))
-		sysinfo_td_ctrl->tdcs_base_size = val;
-	if (!ret && !(ret = read_sys_metadata_field(0x9800000100000200, &val)))
-		sysinfo_td_ctrl->tdvps_base_size = val;
-
-	return ret;
-}
-
 static __init int get_tdx_sys_info_td_conf(struct tdx_sys_info_td_conf *sysinfo_td_conf)
 {
 	int ret = 0;
@@ -81,7 +66,7 @@ static __init int get_tdx_sys_info(struct tdx_sys_info *sysinfo)
 
 	ret = ret ?: read_sys_metadata_table(features_mappings, &sysinfo->features);
 	ret = ret ?: read_sys_metadata_table(tdmr_mappings, &sysinfo->tdmr);
-	ret = ret ?: get_tdx_sys_info_td_ctrl(&sysinfo->td_ctrl);
+	ret = ret ?: read_sys_metadata_table(td_ctrl_mappings, &sysinfo->td_ctrl);
 	ret = ret ?: get_tdx_sys_info_td_conf(&sysinfo->td_conf);
 
 	/*
-- 
2.52.0

