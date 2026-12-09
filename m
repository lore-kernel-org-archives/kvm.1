Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796805342;
	b=5jxPN93P7wL59q9yZjgsmAEZ27IR2lQZAIfnj0HhWtWELaV8FL+kXEMrUKloIW3ifJOP
	 cyWWY7tRdJYrR41QEQkimaIuDAX1McccJGVOcw3tY5YjXoaNIMRn5uQYLDgAYa72o2A6C
	 VRIDSolKN/IMgoWPT/59YS2iBqZOlX+TJQCin+ob0Vqy4+mCrSeP/IPXmtqrDkrfmWjUx
	 6NTrPmSNN2JLGAymST1Ig6yXUggrXYEVOBkMlG935B77l+gv6GIa4bSJmydqisSPb22YI
	 ECvfy3GlUZfD7TqBKCGCGFvwedkP+LpBopou7ttDMNlKUMYstEe8a1KeGn/oepgLY1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805342;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6Rr/h/IqblCxmQkJhduke9M4jvVAe/I8IqdWTYf2nHQ=;
	b=jjOWy3O9ru8XzrUk7cvxqo+cAtrfK9lFNwJNbDMcq9lXhAZCOeLT1KJuRJTfGBdkY1Xe
	 g3Nzdz0Qk+w0J8TsY1JmfNamo041LY3lsMeCPj64Vv2P4QZbX4Dz2/k49QtZazq/3bSQT
	 Yg7S3VDZ1xqJexMhDqxiHo52GrSwPxrr32/MB4+7e5ysjcNMB1wE+JD/3MxftZW4zDxjE
	 r63xbEF/7UZtf3yK6qN0igBSusylA6TTR0+aHFPLZYumX2pQMlgAhctSygy7G6Fs//wAD
	 X2Wtp65rtV/K8qW2dyNa9wIcjwmlRGmfgmo+g2/ItXu/KGEI5DFI/c9r8f8ditPw3Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=b4sW1nDq;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C959B606A33A;
	Wed,  9 Dec 2026 08:35:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C959B606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=b4sW1nDq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796805342; x=1828341342;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=6Rr/h/IqblCxmQkJhduke9M4jvVAe/I8IqdWTYf2nHQ=;
  b=b4sW1nDqSGOP1kXaYDlUCxa37luhG6dcQPBky+t5SA1JBR4Umwf6I8eb
   CYIhBMPUAcPYX8c/gvU0wHDqjHyuvCovMui28cDZRE5Y+nDDLjCjiT1VF
   9TnSAvyuRh7ijalttJ5X7M5Ambjz8ymP6magZHHoUriBYHTxGZKH7VzfX
   g0lp1HNyo9lYh2aCF56jUCA2LJA/effip7iwnhc9xjPxtUyKd1HAPhoUE
   AErXYu6KE8uLypB0U2lnejCoQSrcb5vyDa9BG1ZEkVEcD3SLOs+1U76is
   WMP+kmurjoRpgoJ1Z1AewrKczPj32QCCEulcq+VS2R2ZDJqEFkFCMeBpl
   w==;
X-CSE-ConnectionGUID: sOSjN/caQseyspVGOfBAsg==
X-CSE-MsgGUID: ADGaeb0zQi6h5itp/293ow==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5774388"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5774388"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 00:35:40 -0800
X-CSE-ConnectionGUID: 9zeLO2PGRaWj4XJHH1eVHg==
X-CSE-MsgGUID: 2w3CmIZ9QTCkVbSim8txHw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="6707137"
Received: from 984fee019967.jf.intel.com ([10.23.153.244])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 00:35:40 -0800
From: Chao Gao <chao.gao@intel.com>
To: linux-kernel@vger.kernel.org,
	linux-coco@lists.linux.dev,
	kvm@vger.kernel.org
Cc: yilun.xu@intel.com,
	arjan.van.de.ven@intel.com,
	binbin.wu@linux.intel.com,
	Chao Gao <chao.gao@intel.com>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	Kiryl Shutsemau <kas@kernel.org>
Subject: [PATCH v5 2/2] x86/virt/seamldr: Support multiple sigstruct pages
Date: Wed,  9 Dec 2026 00:33:02 -0800
Message-ID: <20261209083305.15163-3-chao.gao@intel.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261209083305.15163-1-chao.gao@intel.com>
References: <20261209083305.15163-1-chao.gao@intel.com>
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

TDX module sigstructs are limited to 4KB. Each update image carries a
sigstruct, which is handed to P-SEAMLDR in 'struct seamldr_params' along
with the module binary. The structure has room for the physical address of
only one sigstruct page.

TDX modules are moving to a post-quantum signature algorithm. Its
signatures are far larger than the ones in use today, so the sigstruct no
longer fits in 4KB.

The P-SEAMLDR ABI was extended to take up to four sigstruct pages. The
physical addresses of the three added pages go in new fields that follow
the existing one, in space that was reserved. P-SEAMLDR allows these fields
to be non-zero only if the 'version' field of the structure is set to 1.

Grow sigstruct_pages_pa_list[] to four entries to match. In anticipation of
this change, the list is already filled in a loop, so filling the new
entries needs no new code.

Use version 1 only when the sigstruct spans more than one page. Old
P-SEAMLDRs reject version 1, so this keeps today's modules working on them.
P-SEAMLDR enumerates its support for version 1 with a feature bit. Do not
query it. Userspace selects the update image and is responsible for
ensuring the module is compatible with P-SEAMLDR.

Note that in Linux kernel uABI design, reusing a field that was reserved
and had to be zero normally needs no flag or other opt-in. The P-SEAMLDR
ABI is a bit odd in bumping the version for this.

Signed-off-by: Chao Gao <chao.gao@intel.com>
Reviewed-by: Rick Edgecombe <rick.p.edgecombe@intel.com>
---
v5:
 - Explicitly state that bumping the version for this change is odd [Rick]
 - Collect Rick's tag
 - Reword the version 1 description

---
 arch/x86/virt/vmx/tdx/seamldr.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/arch/x86/virt/vmx/tdx/seamldr.c b/arch/x86/virt/vmx/tdx/seamldr.c
index 45ba5f25c29c..647a0a0de85c 100644
--- a/arch/x86/virt/vmx/tdx/seamldr.c
+++ b/arch/x86/virt/vmx/tdx/seamldr.c
@@ -42,7 +42,7 @@
 #define SEAMLDR_MAX_NR_MODULE_PAGES \
 	(SEAMLDR_NR_PA_ENTRIES_FIRST_PAGE + \
 	 SEAMLDR_NR_PA_ENTRIES_TAIL_PAGE * SEAMLDR_PARAMS_TAIL_PAGES)
-#define SEAMLDR_MAX_NR_SIG_PAGES	1
+#define SEAMLDR_MAX_NR_SIG_PAGES	4
 
 /*
  * The seamldr_params "scenario" field specifies the operation mode:
@@ -68,7 +68,7 @@ struct seamldr_params {
 	u32	version;
 	u32	scenario;
 	u64	sigstruct_pages_pa_list[SEAMLDR_MAX_NR_SIG_PAGES];
-	u8	reserved[104];
+	u8	reserved[80];
 	u64	module_nr_pages;
 	u64	module_pages_pa_list[SEAMLDR_NR_PA_ENTRIES_FIRST_PAGE];
 	u64	next_pa; /* Points to tails[0]. */
@@ -209,6 +209,13 @@ static void populate_seamldr_params(struct seamldr_params *params,
 				    const u8 *mod, u32 mod_nr_pages)
 {
 	params->version		= 0;
+	/*
+	 * Use version 1 only for multi-page sigstructs, to stay
+	 * compatible with old P-SEAMLDRs that lack version 1 support.
+	 */
+	if (sig_nr_pages > 1)
+		params->version	= 1;
+
 	params->scenario	= SEAMLDR_SCENARIO_UPDATE;
 	params->module_nr_pages	= mod_nr_pages;
 
-- 
2.52.0

