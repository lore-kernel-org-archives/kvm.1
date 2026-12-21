Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797871255;
	b=z9swiqMgAuyvZDMc+suXzWwpA5pSgv0K1uR3W93YZeyeOc82hsLZVPzhBF/gPRjj5GDy
	 X3l0jI46CK/jgdkPso9maUXoxXM3N18RWCdWWH381NXGt8F4XqlFcE8aUxLqK6ygWYoSO
	 TiiDh8ZACN3VPha+omnyVpzF5I91LBCXjbOWtsgMzfxu/pEYdn6G3SVlW0WVM4HGt6QlH
	 mkICXeiHku8tIrGlIBFktTvVyJA4PymdbxDDqowbTYOr+iB6prposgp8IGvn1PZ6zUaml
	 h4O01bd81ivX4KukZ3aGLWDqF0VRTw8dDbXN7zEjp7SjjAOrmQV7AgF63hJnBcmgzuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871255;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=SDiPK+FHPYwqrHYhT/G7cxUKvhkqQOkfbrB2RcClqHk=;
	b=Lxhlwzbot4aeU11O+WLP6++6Dr79hZNOaMez17bQsh31vZ1Xe9qu+FgFgHZFBOjUxjBg
	 U3G49N7ocEWxcexut/PS9vNgNVfGnGdstAReTwOxFpo2ldifkbeBBW7mRNoA6m/aKcP5q
	 rNxPeM1FiC+1qAUkfWhnoEmB16jhG4oMPT8Hi747GOuKdS2Rn/y6QXvkGubQ/kxalDqEd
	 bkEufAA/rTlQKFUQLsNoAv92WjFnE1AkhiWINnXO/apvHfs1Ro+4xbFYzc7buEeCNIY/V
	 MmLZjiVb87JCNPOV0WKTPNXpHLIGv6t+i8qWw0LgfnyPVd+hKSbdh/4Y5X5oFQxKBIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S4mLzHVB;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 227A8606A33B;
	Mon, 21 Dec 2026 16:40:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 227A8606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S4mLzHVB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797871255; x=1829407255;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=SDiPK+FHPYwqrHYhT/G7cxUKvhkqQOkfbrB2RcClqHk=;
  b=S4mLzHVBzE7W+vH/mGYRd6Za4F8IJosl5jUGqmczxsCGMSJbR6rSl0Eh
   jcUjj0C6P/k5kfDLes0hE1p9QcfbNBf4luPjG4UgKAqlL5kAwOHyibAcg
   1KOjy2VDf5RTleIo8miPfmZ0+0kZgJHAbbpY/xBFmWr6Fr16xA7CWrffw
   8MA3jvHOrbta8SDuGMVu7WrBtzzdc2C3UDQ0FPMxCwBIg/e1NtMvdwWe4
   DDuH3+lvsuW1q9X1FCQofl1G4Q2i8aWcEJR211ScKhDBw4HnEUD43ii1b
   seExacgTAztEQpIuvCODzRA+dweEJQuSL9BF358McpYoyW3jN4O6hgLkG
   A==;
X-CSE-ConnectionGUID: UxKF24kPRzeQh5Y6Ws8H2A==
X-CSE-MsgGUID: mAlW4SD3QfagrYnXYiyw2A==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6967021"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6967021"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 08:40:55 -0800
X-CSE-ConnectionGUID: QFOlcysVRtyA5aMPQXVjoA==
X-CSE-MsgGUID: fUr2mmyzSI+GJc+Np8+pyQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="20483111"
Received: from yilunxu-optiplex-7050.sh.intel.com (HELO [127.0.1.1]) ([10.239.47.46])
  by fmviesa011.fm.intel.com with ESMTP; 21 Dec 2026 08:40:50 -0800
From: Xu Yilun <yilun.xu@linux.intel.com>
Date: Tue, 22 Dec 2026 00:26:15 +0800
Subject: [PATCH v7 5/7] x86/virt/tdx: Make TDX module initialize the
 extensions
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
Message-Id: <20261222-tdx-module-ext-v7-5-712075981c3c@linux.intel.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3437;
 i=yilun.xu@linux.intel.com; h=from:subject:message-id;
 bh=sIL7WYRrygkspju+TnHxCDjYcdxKWYgA1LlsPmDDpas=;
 b=owGbwMvMwCH2Zztz45IFPbcYT6slMWRrBnu8OLxL5sGnRlf13qDj/axmQUvn1c0XVgpm2XaN1
 UDI6KRQRycLgxgHg6GYIssCj1lOU9pnMW39tPMazBxWJpAhwjKVmTmleXoVpQ6ZeSWpOXrJ+bkM
 XJwCMFWTgxn+2bYccPszhf8dV4TiRT9Nl4WhcdH7mELWbpboyJ7waeGE5wz/LKe/CGu98/GHQOF
 vlYjpzOft1zZ/XRwW/pNNkuPb7sCzvAA=
X-Developer-Key: i=yilun.xu@linux.intel.com; a=openpgp;
 fpr=A612D44FA98BA699FECC642BE2C8D72186AC3949

Continue fleshing out the extension initialization process. At this
point the kernel has provided all memory and the TDX module is ready to
initialize the extensions on the memory.

Initialize TDX module extensions via TDH.EXT.INIT. This process takes on
the order of 100's of milliseconds, during which the TDX module loads
its internal extension image into this memory and builds the execution
environment. Once initialized, those add-on features can use their
SEAMCALL leafs normally.

Note that TDH.EXT.INIT builds all configured extensions. The SEAMCALL
leaf fails if any extension fails to initialize. The kernel does simple
error handling: just fails the whole TDX initialization on any error.
This aligns with the kernel's expectation that all configured extensions
are essential to TDX runtime. If a nice-to-have extension appears in the
future, this can be revisited. A potential solution is to have a new
metadata field indicating which extensions get enabled/failed, then the
kernel decides whether to continue or abort.

Signed-off-by: Xu Yilun <yilun.xu@linux.intel.com>
Reviewed-by: Xiaoyao Li <xiaoyao.li@intel.com>
Reviewed-by: Tony Lindgren <tony.lindgren@linux.intel.com>
Reviewed-by: Adrian Hunter <adrian.hunter@intel.com>
Reviewed-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
Reviewed-by: Rick Edgecombe <rick.p.edgecombe@intel.com>
Reviewed-by: Nikolay Borisov <nik.borisov@suse.com>
---
v6:
 - s/cause/because (Rick)
 - Refactor the log explaining the simple error handling. (Elena)
 - Remove the AI usage in the log (Rick)

v5:
 - A new paragraph to describe the error handling.
 - Refactor the existing changelog.
 - Better clarify the AI usage.

v4:
 - Specify what TDH.EXT.INIT is doing in the changelog (Rick)
 - Collect Reviewed-by tags

v1:
 - Fix return value for SEAMCALL wrappers (Chao)
 - Print SEAMCALL error code for SEAMCALL wrappers (Xiaoyao)
 - Changelog & code comments
---
 arch/x86/virt/vmx/tdx/tdx.h |  1 +
 arch/x86/virt/vmx/tdx/tdx.c | 25 ++++++++++++++++++++++++-
 2 files changed, 25 insertions(+), 1 deletion(-)

diff --git a/arch/x86/virt/vmx/tdx/tdx.h b/arch/x86/virt/vmx/tdx/tdx.h
index 57aaea606ed6..2e9c26375db1 100644
--- a/arch/x86/virt/vmx/tdx/tdx.h
+++ b/arch/x86/virt/vmx/tdx/tdx.h
@@ -50,6 +50,7 @@
 #define TDH_SYS_UPDATE			53
 #define TDH_PHYMEM_PAMT_ADD		58
 #define TDH_PHYMEM_PAMT_REMOVE		59
+#define TDH_EXT_INIT			60
 #define TDH_SYS_MEM_ADD			61
 #define TDH_SYS_DISABLE			69
 
diff --git a/arch/x86/virt/vmx/tdx/tdx.c b/arch/x86/virt/vmx/tdx/tdx.c
index 12c4fe66c3a6..5e00a6f8d013 100644
--- a/arch/x86/virt/vmx/tdx/tdx.c
+++ b/arch/x86/virt/vmx/tdx/tdx.c
@@ -1344,12 +1344,35 @@ static __init int tdx_ext_mem_setup(void)
 	return ret;
 }
 
+static __init int tdx_ext_init(void)
+{
+	struct tdx_module_args args = {};
+	u64 ret;
+
+	do {
+		ret = seamcall(TDH_EXT_INIT, &args);
+	} while (ret == TDX_INTERRUPTED_RESUMABLE);
+
+	if (ret != TDX_SUCCESS) {
+		pr_err("TDH.EXT.INIT failed: 0x%016llx\n", ret);
+		return -EIO;
+	}
+
+	return 0;
+}
+
 static __init int init_tdx_module_extensions(void)
 {
+	int ret;
+
 	if (!(tdx_sysinfo.features.tdx_features0 & TDX_FEATURES0_EXT))
 		return 0;
 
-	return tdx_ext_mem_setup();
+	ret = tdx_ext_mem_setup();
+	if (ret)
+		return ret;
+
+	return tdx_ext_init();
 }
 
 static __init int init_tdx_module(void)

-- 
2.25.1

