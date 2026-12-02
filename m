Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796187342;
	b=vUIjsiOJGsTJWLEu77RmjIbLH/MS5B4Q28O6QqJgzYK+m5efhb1Tem3Vc0K2BznR9GCy
	 Ep8qQmd1DdZatJ7S6k07isAk2hz/iXV+vBRuppCnEUBHnxyJ9+d8MyZ9zG/hM7xqc4Y7B
	 T51e4RjXR0sA/q/8SD66DBL0RJRiQXZNHzA6I7a6DFmyLDluMegeC+U2dhiKSHOB516IB
	 VvnXWLhphRTEDOtEoQ7Oyq7UWxAG0si5CoFH95o291lAdjkjmbAhzpSkmBx73qKU4Ayn2
	 IOuCihrBcE2vxW2kICee2bsd4ITlkK7Vlcn5hrnyTP3EinM2H8ATl1NsVb0EaYj9xcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796187342;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=W8aQgXa7KsxQJs2h16Eb9LcIx+LpJ3+aw2q5xHsuwfE=;
	b=WSfREJ2m7WvF0EVNpNQJbKxX9ZJP3cTrl6NLNadwnF+EmGViRMOpRX8H35z+jG68BrRa
	 Ir8u31ECg2yA3qMsPQkALOjoBSYHRbSk7gt0ua1OkVy48kIcGmdeKF9QfvJlndB1/h5+b
	 z8rZbLSIo9PQODzlOvGfBwg2luSGwZLqh5VfzNZ5+kKr1237hJV10wBQOAWo8UCcOr+jZ
	 caIkyNFy8M2k2l4L2gmGOPJn3RpQFqdwrF8JwySiyWRGVCwJ8ys8TC1T8If0VVhuoa3Vt
	 eVLSOdNEmz6tETPN23z52zUUnl7oJ4+JL9eyd8xBT+AESYqThjk5eqK7W1Nz3w4e9kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Jwrpwipt;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7842A606A336;
	Wed,  2 Dec 2026 04:55:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7842A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Jwrpwipt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796187342; x=1827723342;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=W8aQgXa7KsxQJs2h16Eb9LcIx+LpJ3+aw2q5xHsuwfE=;
  b=JwrpwiptvMnK1UPFwGTSrZkOrD8jzQzr3HppBj6GWKVRaXvuQRWi7fad
   RD2+RRkTF2w+cS1yToAoAj335/zsHTfCnJKpi30zao/ucg5nslAjzSrTu
   2jOl914MCF9xYbQpsr8ip0ORDvkXNPp/wfWnhMfwV11KZNxLNNo1Qh7hE
   +43A/yNiMZmY8Bic5mZH6WoNmZmCcJ4w5mfdv1mYiP73U7QWa6NUFravj
   zMLvcMths3yaJDlJmDOY9+oW1FDuDcodEom+PlYIRQupW3IHxmzLUqxWf
   6rD0qPlLATK0E9LlnJrjsRWQrPOX4MXbgP0/OocyB9k1EJHHua0cei/pp
   g==;
X-CSE-ConnectionGUID: 1AIRR2mrTu2toBN8LcBfMQ==
X-CSE-MsgGUID: RMSb+kxlTUaOIUL+BRA6zg==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5108512"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5108512"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 20:55:41 -0800
X-CSE-ConnectionGUID: QsSvg36YSCKoDXLw0ASyyA==
X-CSE-MsgGUID: iA7JYvtrSqSMywwYLRxkmA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13411236"
Received: from yilunxu-optiplex-7050.sh.intel.com (HELO [127.0.1.1]) ([10.239.47.46])
  by orviesa002.jf.intel.com with ESMTP; 01 Dec 2026 20:55:37 -0800
From: Xu Yilun <yilun.xu@linux.intel.com>
Date: Wed, 02 Dec 2026 12:43:29 +0800
Subject: [PATCH v6 5/6] x86/virt/tdx: Make TDX module initialize the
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
Message-Id: <20261202-tdx-module-ext-v6-5-f6d8510fe498@linux.intel.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3437;
 i=yilun.xu@linux.intel.com; h=from:subject:message-id;
 bh=IsBQmoVuwDkgo4PRmZ2T6kh15BzERIGg/AA1q0z3aJM=;
 b=owGbwMvMwCH2Zztz45IFPbcYT6slMWTzL1L56sCitzCRj4VnzcHcmYuOcWkWFs/zex+/4Brjn
 Z5PMkWtHZ0sDGIcDIZiiiwLPGY5TWmfxbT1085rMHNYmUCGCMtUZuaU5ulVlDpk5pWk5ugl5+cy
 cHEKwFQV3mX4w/dL6Plfh2mfjzE5V87YIXig6c1zl2UzJ0le1ZrAPu35jhaG/2nsy5smdXzseHT
 obFKghOD+Z8K/OV45rWP5frpEePrnX8wA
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
index 2adc5d31d258..cac0a5abbff1 100644
--- a/arch/x86/virt/vmx/tdx/tdx.h
+++ b/arch/x86/virt/vmx/tdx/tdx.h
@@ -50,6 +50,7 @@
 #define TDH_SYS_UPDATE			53
 #define TDH_PHYMEM_PAMT_ADD		58
 #define TDH_PHYMEM_PAMT_REMOVE		59
+#define TDH_EXT_INIT			60
 #define TDH_EXT_MEM_ADD			61
 #define TDH_SYS_DISABLE			69
 
diff --git a/arch/x86/virt/vmx/tdx/tdx.c b/arch/x86/virt/vmx/tdx/tdx.c
index ac88948966c7..85387c3f606f 100644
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

