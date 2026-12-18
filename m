Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583581;
	b=gcFb8aWX+vGjeBhU9ZfUQ+2AAnO+ym4/CW70e+VUoI1EpyU352+6V27aaWqAJvgaQl7B
	 z8YiOTRc8lnrJTEf+Jo4PzNr63tcBA5PHMCflIiOhDvlzsoip73wADAi9SvXTOt1FjR2S
	 KP5QMzT6zWuC3A+G89YT8FZGahWstwfgD+USgS3LTl1T9uJoDZkadDMLQuJa+VPnxjWmD
	 aw+PF3m7KmudOEWzBdn9avwpAffP4PN8y9kHCsXHS0UhVfxVAGU6agZLbHVRWNLe9QfWm
	 FGHbz40QgjI/DlwNekS4a0W4obioZeLYW5mTqSiPkGqWjbjOgOXdr1La+xSqAIte+SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583581;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2iSN555KSH4+Q0bZeP/x7fJ0WoxPeqB4/7PyyOoI37Q=;
	b=gcCrMfFkTkDTwya7rwa5DVXrqg0cj6FpQRWdIMpLH2D5x2oBMguQY6TTNtBJmLmnW+Ya
	 Kx2qYQ2dZtgk3l29x2QBPyieH1sQC3N4me3QEkfftNriGUekzJrMb5PRI+TJz0igkW1N7
	 f8paMRm8eGl7RotoQRDzbCfm4G8mqELQHHR+1ONSPvIIQGhTP3H4I39BVgLXvUITiUUMk
	 1Woss1COJRo+W0aHtYG29hU9JmdblLKgLxOe88ynNA1NpTjNvCSLckliiyzt0de2bsudu
	 RCnIReXu9jrFEa7rrYhvGVDkFlpUYrM4CdtIDfMG2trYaMeglYkllLA4lVvRFtHklbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aBK1Z8ay;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E106D606A686;
	Fri, 18 Dec 2026 08:46:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E106D606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aBK1Z8ay
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797583581; x=1829119581;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=2iSN555KSH4+Q0bZeP/x7fJ0WoxPeqB4/7PyyOoI37Q=;
  b=aBK1Z8ayIJTG8xpIw4upCg4tR//e3NdtKd/uLM+SSUr1YEuBhpbNroFZ
   xXJrowZcz9SlemmsVg86tHssJI+8Dc2R9Q1iLJWUsLdCUFkJ1rO6aQYrl
   zWAedcB8PqCUdnkX6yh2VE5SnIcKD+9iQiWWI+cuxuu3bzEmVnf2BeOrl
   9vP7R1JYdyzD9GYwj5hIjthZMBvE6i4Q6XTZPG/FhraUYoImp7xQ8iCMe
   ETbyd4b7Gt4hAYtvjojbYYX0KEc/BYQm8NsU3xStSpBhmcdfqNvd9v+kB
   TG5OYREanlQpdq4D3DAChZrKV5bZRCd97blkFJatrJScv4ZDqVy8ka/aM
   w==;
X-CSE-ConnectionGUID: s/wCyIXIRY+IBVvZ0+SPJg==
X-CSE-MsgGUID: 1XT4JtxKSoKOhdqY8I58Yw==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6654509"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6654509"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 00:46:20 -0800
X-CSE-ConnectionGUID: Lnr3GYhuT+qY4svBqMyizQ==
X-CSE-MsgGUID: dGlrJEwpSzmaXjf5Z+dbBA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18103395"
Received: from 984fee019967.jf.intel.com ([10.23.153.244])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 00:46:21 -0800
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
Subject: [PATCH v5 09/11] x86/virt/tdx: Use early returns in get_tdx_sys_info()
Date: Fri, 18 Dec 2026 00:43:13 -0800
Message-ID: <20261218084334.21974-10-chao.gao@intel.com>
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

get_tdx_sys_info() chains the metadata reads with:

	ret = ret ?: read_sys_metadata_table(...);

That's an artifact of the script which generated the function. The
function is maintained by hand now, so convert it to plain early
returns.

Print the module version only after its metadata has been read
successfully. Previously, pr_info() printed a partially read or all-zero
version when the version read fails. That was not fatal, but once every
other read returns on error, a print after a failed read would look like
a bug.

Signed-off-by: Chao Gao <chao.gao@intel.com>
Reviewed-by: Rick Edgecombe <rick.p.edgecombe@intel.com>
Reviewed-by: Binbin Wu <binbin.wu@linux.intel.com>
Reviewed-by: Xu Yilun <yilun.xu@linux.intel.com>
---
v5:
- Move this patch before removing tdx_global_metadata.c
- Collect Reviewed-by tags [Binbin, Yilun]
- Shorten the changelog
---
 arch/x86/virt/vmx/tdx/tdx_global_metadata.c | 32 +++++++++++++++------
 1 file changed, 24 insertions(+), 8 deletions(-)

diff --git a/arch/x86/virt/vmx/tdx/tdx_global_metadata.c b/arch/x86/virt/vmx/tdx/tdx_global_metadata.c
index 05d99a9cdea4..1a39d96fe6dc 100644
--- a/arch/x86/virt/vmx/tdx/tdx_global_metadata.c
+++ b/arch/x86/virt/vmx/tdx/tdx_global_metadata.c
@@ -48,19 +48,32 @@ static __init int get_tdx_sys_info_td_conf(struct tdx_sys_info_td_conf *td_conf)
 
 static __init int get_tdx_sys_info(struct tdx_sys_info *sysinfo)
 {
-	int ret = 0;
+	int ret;
 
-	ret = ret ?: read_sys_metadata_table(version_mappings, &sysinfo->version);
+	ret = read_sys_metadata_table(version_mappings, &sysinfo->version);
+	if (ret)
+		return ret;
 
 	pr_info("Module version: " TDX_VERSION_FMT "\n",
 		sysinfo->version.major_version,
 		sysinfo->version.minor_version,
 		sysinfo->version.update_version);
 
-	ret = ret ?: read_sys_metadata_table(features_mappings, &sysinfo->features);
-	ret = ret ?: read_sys_metadata_table(tdmr_mappings, &sysinfo->tdmr);
-	ret = ret ?: read_sys_metadata_table(td_ctrl_mappings, &sysinfo->td_ctrl);
-	ret = ret ?: get_tdx_sys_info_td_conf(&sysinfo->td_conf);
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
 
 	/*
 	 * The kernel supports using TDX without DPAMT, so
@@ -68,8 +81,11 @@ static __init int get_tdx_sys_info(struct tdx_sys_info *sysinfo)
 	 * try to support buggy TDX modules that advertise
 	 * DPAMT but don't expose the metadata.
 	 */
-	if (!ret && tdx_supports_dynamic_pamt(sysinfo))
+	if (tdx_supports_dynamic_pamt(sysinfo)) {
 		ret = read_sys_metadata_table(tdmr_dpamt_mappings, &sysinfo->tdmr);
+		if (ret)
+			return ret;
+	}
 
-	return ret;
+	return 0;
 }
-- 
2.52.0

