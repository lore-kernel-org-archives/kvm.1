Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797871260;
	b=bYq/syzCEcdjdrMk+q9A54/d+Vb8BaOJ0TKQPImljZC/EZkIzanTZ9Z1hrnb7QbtQ/Uo
	 BoMvshg4FKAWoXFtI7OiJe+kWILwbrDCQTQFHS9aRW3F6jKGZKDMdO+gIhvZN7bpTO4x2
	 f75MIDmB+xvUvCDUYgQFbM2dTVVWhI/cXJ6npIW0JAyCCtoygue9Pti7W5LYaCn1Gnm83
	 +kXVvz+iWzU7LKL7ZSJobVnfw2O07SsLTz/DPXxq5DikKPVOm8t4PhugFd1JJhNZVcxT3
	 TjhCYYzVr7q4VoP1xN1miOYTZCSwXdURogrZ8xGcmGCGasyT3MhkBRTjSnd4ZWvrJlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871260;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=uzJSQPGjPTtB4eZLYRLZFbuytAHWZBvSb/fqQXxkVv0=;
	b=ViPdb592ZAn4JEQCe/CYpWkPOIqgAOH+wQUPxL28+Ff9i3jEXsArF9SYfo6My6Zrlegb
	 SGou4EctLXzY3hUGMgcCUYKQUMeU5+nQEToiuxlSfxuHQO1x4l+fryximJI9M1oCLAPsR
	 q1ID8LJaRKNYNy5/Cib5RSW1Zs+ruAx49U5YAt6wJdCMpAu8B/3bm3FHUIWmjjiL3he+J
	 d9z0waUnXXw2h2ocQoBS7MCnAEGhW0WdWvEsgY7d1mDjsQvGEMBJZ+KCkgWSRW42Kr8gH
	 OkxyjGBOyIKXYbLffloeNMSeKpN2cVduSDTWZcUf6GIyMxTcUGAZ4TSqynSHMcK2kTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="cg74Xe/P";
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7734606A330;
	Mon, 21 Dec 2026 16:40:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7734606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cg74Xe/P
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797871260; x=1829407260;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=uzJSQPGjPTtB4eZLYRLZFbuytAHWZBvSb/fqQXxkVv0=;
  b=cg74Xe/P3OEq146Bc56cbE2N6KBoA7KlkFgC89cm4GFNsKefLy/0w3YD
   OppZyodFD6+d6dccICSCgVRLTcdHByH1RWUhtV6NjETKRU9k2upcTgppM
   5Hy2GSvvvXl589PNeM3tTg6r2OWm3C+ond3smwdapeLtLI+q1klAY/7bT
   tmqLtdOdrC7Eyk8kCULoUCAPTY/+p7vPcNaK2xYSiXqiXQ0pzJJ/lBH+k
   yWWMMKg8wRQvEBoDYD7M+nzIIQMms+r6/W7NL2sMXfZyrFFwUUxhse7KR
   jzk0WOqtsNqNHXjXnn/IY4lojOy1NA42O08h10g4fSX30dSSNSU/zrV6C
   g==;
X-CSE-ConnectionGUID: XqO/lFdCTBGcA1vWjN6x8Q==
X-CSE-MsgGUID: LUj1PqT3QrOQ5bqnOBWHkA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6967032"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6967032"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 08:41:00 -0800
X-CSE-ConnectionGUID: KVcJxs6hSnGmRNB91f5R/g==
X-CSE-MsgGUID: VxxBfuL2SKuWO0pv+xdsCw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="20483126"
Received: from yilunxu-optiplex-7050.sh.intel.com (HELO [127.0.1.1]) ([10.239.47.46])
  by fmviesa011.fm.intel.com with ESMTP; 21 Dec 2026 08:40:55 -0800
From: Xu Yilun <yilun.xu@linux.intel.com>
Date: Tue, 22 Dec 2026 00:26:16 +0800
Subject: [PATCH v7 6/7] x86/virt/tdx: Re-initialize the extensions on
 runtime TDX module update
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
Message-Id: <20261222-tdx-module-ext-v7-6-712075981c3c@linux.intel.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3749;
 i=yilun.xu@linux.intel.com; h=from:subject:message-id;
 bh=pZmpw7p1hU/COrEY/rfgujlGiX5DvW8FhWrtbnArNTI=;
 b=owGbwMvMwCH2Zztz45IFPbcYT6slMWRrBns+yr91Qv0GO2/3Kosq1miRutzlD9r5Fr7VN3yUu
 kh4RcTUjk4WBjEOBkMxRZYFHrOcprTPYtr6aec1mDmsTCBDhGUqM3NK8/QqSh0y80pSc/SS83MZ
 uDgFYKqi9jIybPGIc+x5/IJ7ttbPEGbm65UXD7R+ipks9dNtz+Q9ilHnpjH8rxLpc9t29jxPx9c
 6rtTwiNjJXU8uHzwlmfPv02bp3Xp9TAA=
X-Developer-Key: i=yilun.xu@linux.intel.com; a=openpgp;
 fpr=A612D44FA98BA699FECC642BE2C8D72186AC3949

Runtime TDX module update introduces a mechanism to update the module
firmware while preserving and restoring TDX operations. The extensions
functionalities should also be re-initialized as part of the restoration
process.

The TDX architecture supports an update flow which allows updated
extensions to consume more memory than their original boot-time
requirement. So the arch defines the extensions re-initialization flow
the same as boot-up initialization: the host queries TDX module how much
additional memory needed, allocates it, adds it to the module via
TDH.EXT.MEM.ADD, then re-initializes the extensions via TDH.EXT.INIT.

Linux runs the updates in stop_machine() context, which prevents memory
allocation. So for Linux, a compatible update must not install updated
extensions that require additional memory.

Given that the memory for the extensions must not increase, the
re-initialization skips the memory adding steps. It is simplified as:

  - Check if the extensions are supported via TDX_FEATURES0_EXT. If not,
    skip the extensions re-initialization.

  - Re-initialize the extensions via TDH.EXT.INIT. The SEAMCALL leaf
    will fail if the updated extensions require more memory, which
    indicates the update image is not compatible.

Signed-off-by: Xu Yilun <yilun.xu@linux.intel.com>
Reviewed-by: Tony Lindgren <tony.lindgren@linux.intel.com>
Reviewed-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
Reviewed-by: Rick Edgecombe <rick.p.edgecombe@intel.com>
Reviewed-by: Xiaoyao Li <xiaoyao.li@intel.com>
---
v6:
 - Remove the AI usage in the log (Rick)

v5:
 - Better clarify the AI usage

v4:
 - Collect Reviewed-by tags

v3:
 - Add this patch back because the latest discussion decides the
   re-initialization won't be integrated in TDH.SYS.UPDATE, a dedicated
   TDH.EXT.INIT call is still needed (Dave & Rick)
 - Drop the ext_required check (Rick)
 - Rename the reinit function as reinit_tdx_module_extensions() (Tony)
 - Move the reinit function right under tdh_sys_update() (Rick)

v2:
 - Removed this patch because the TDX module is expected to
   re-initialize the extensions on TDH.SYS.UPDATE

v1:
 - Don't update the extensions metadata any more, only check the
   metadata originated at boot time.
 - Remove memory_pool_required_pages check, let TDH.EXT.INIT fail if
   more memory required.
 - Changelog & code comments
---
 arch/x86/virt/vmx/tdx/tdx.c | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/arch/x86/virt/vmx/tdx/tdx.c b/arch/x86/virt/vmx/tdx/tdx.c
index 5e00a6f8d013..c560dfb1d38d 100644
--- a/arch/x86/virt/vmx/tdx/tdx.c
+++ b/arch/x86/virt/vmx/tdx/tdx.c
@@ -1344,7 +1344,7 @@ static __init int tdx_ext_mem_setup(void)
 	return ret;
 }
 
-static __init int tdx_ext_init(void)
+static int tdx_ext_init(void)
 {
 	struct tdx_module_args args = {};
 	u64 ret;
@@ -1375,6 +1375,19 @@ static __init int init_tdx_module_extensions(void)
 	return tdx_ext_init();
 }
 
+/*
+ * Don't update the memory requirement metadata or try memory allocation in
+ * stop_machine(). If an incompatible update requires more memory, let the
+ * extensions re-initialization fail.
+ */
+static int reinit_tdx_module_extensions(void)
+{
+	if (!(tdx_sysinfo.features.tdx_features0 & TDX_FEATURES0_EXT))
+		return 0;
+
+	return tdx_ext_init();
+}
+
 static __init int init_tdx_module(void)
 {
 	int ret;
@@ -1558,6 +1571,10 @@ int tdx_module_run_update(void)
 	if (ret)
 		return ret;
 
+	ret = reinit_tdx_module_extensions();
+	if (ret)
+		return ret;
+
 	ret = get_tdx_sys_info_version(&tdx_sysinfo.version);
 	/*
 	 * Only fails if there is something unexpected

-- 
2.25.1

