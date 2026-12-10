Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911193;
	b=pWTMZjcrtwr5T9qZ/FEYrd4NQ+j+eQx5fADFrHWUsvw7Z/M0becHnSgFaw0I6kL6Elh6
	 wjtQWF82XtJRC+Lpsu3NMf2/tQfpY56xqbuvuicv1xEGsqlc543q6nC6t2GimPertu0mR
	 KPdWDt0oO8KQUfGvuPoHUDKOLjlxRdCmrZ42nE91dBEm1ppAWaGLbyuczc102X3u/T5R5
	 qTeQhQY+jFOEMENvz5j2PrywEe0APf00jKljJICCAQdNwU4i0bUPWqG6xSwI3mhHmEMkk
	 TgSuQJS/Cg9PVrDyPFD6wKMP1CxAiIZAzNzsfvl7ZAaBqHcUD4Tw7VuYe9FZ/2eJ00g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911193;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Lk3v6xW6AaK4DsatUUN5BdV38iQV6WL3TFvUaNrLx60=;
	b=U0KmsD0icfjQuw8MlXsnMhv/tLwmNX/W9xzGW0XAWgKFam80941RH3LQeyEQb2PwbEDU
	 plmkmu0Y1bsJG61lDlxFoM2rik1LMicXQoYaWkIIbvQHCH/8lxVF4UG+EqqKMPf4+Wl2u
	 lGo15NZVTZmQSB7QSO0hkv5EhfySMrGX7RGoj97/35gTFU0HGD6YcVIpVyxURWtjrMKvA
	 nFbetmOXr7CkXVqzBmVIBMgbzGc6zecmwV1w+EXyFEbg9rq5YmGWQUv1GJtLKkeh0hVFE
	 HwhRFJ7BzMFLFouMzXPZ4Gsvk2vYaVDlitgHoM/Cf5pBGrrs9ZgLtWlKMfBekP6o7DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="LXm0/z4z";
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4420606A32E;
	Thu, 10 Dec 2026 13:59:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4420606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LXm0/z4z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796911193; x=1828447193;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=Lk3v6xW6AaK4DsatUUN5BdV38iQV6WL3TFvUaNrLx60=;
  b=LXm0/z4zBiQCUkIGuv/sngAT+IstKkPo3tJpuAWoV7s2Nb7eGaDluu9+
   RlMpeh6qXOtPD3nLYX49GuT2+NAfQ4DgZ8wnXW+yCaxwTtLozmDsLumZ/
   mYK9p9psGWH8EPUMwur87Ac9fFBkvF5OfD6LqG/Fn+xb7wPenmTRPXdgP
   TUMZYkq3jiBOfxmFfHVIM+k0qlCIl+9Z1V7ltN/o+VOj27iinL/+6545+
   yx7sGfth38oGbmLzSREMVn5pGj2y94P3YGIFNk0kENuYWvarSvH2KEjBl
   TgGSzVtU0Ukf1Oga288ZGCX9ky5tqUJgn2krOfOeiUJ9nBHm1AhyDKdef
   A==;
X-CSE-ConnectionGUID: siHVU1UgQHumroR3zd428g==
X-CSE-MsgGUID: A7MczkHjRCevWn28cQg7fQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5801641"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5801641"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 05:59:53 -0800
X-CSE-ConnectionGUID: MOTcmeC4Rk+JG3pefORfpA==
X-CSE-MsgGUID: ZiuooJ/RTXKqvJd2tm8xXQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15480413"
Received: from 984fee019967.jf.intel.com ([10.23.153.244])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 05:59:53 -0800
From: Chao Gao <chao.gao@intel.com>
To: linux-kernel@vger.kernel.org,
	linux-coco@lists.linux.dev,
	kvm@vger.kernel.org
Cc: yilun.xu@intel.com,
	arjan.van.de.ven@intel.com,
	binbin.wu@linux.intel.com,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Chao Gao <chao.gao@intel.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>
Subject: [PATCH v6 1/9] x86/tdx/seamldr: Add a container structure for module images
Date: Thu, 10 Dec 2026 05:56:46 -0800
Message-ID: <20261210135704.43196-2-chao.gao@intel.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261210135704.43196-1-chao.gao@intel.com>
References: <20261210135704.43196-1-chao.gao@intel.com>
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

From: Dave Hansen <dave.hansen@linux.intel.com>

The current TDX module ABI only supports modules which are ~2M in
size.  New modules will be bigger and do not fit in the existing ABI
structure.

Prepare for this by adding a container structure. This currently only
contains the old ABI structure, but will be expanded later.

Signed-off-by: Dave Hansen <dave.hansen@linux.intel.com>
Signed-off-by: Chao Gao <chao.gao@intel.com>
---
 arch/x86/virt/vmx/tdx/seamldr.c | 48 +++++++++++++++++++++------------
 1 file changed, 31 insertions(+), 17 deletions(-)

diff --git a/arch/x86/virt/vmx/tdx/seamldr.c b/arch/x86/virt/vmx/tdx/seamldr.c
index b1137ca6150d..9c04f1bd876e 100644
--- a/arch/x86/virt/vmx/tdx/seamldr.c
+++ b/arch/x86/virt/vmx/tdx/seamldr.c
@@ -53,6 +53,15 @@ struct seamldr_params {
 
 static_assert(sizeof(struct seamldr_params) == 4096);
 
+/*
+ * Linux-defined container for SEAMLDR ABI structures. One of these
+ * structures holds all of the metadata for the P-SEAMLDR to load a
+ * TDX Module. Simplifies allocation during module loading.
+ */
+struct seamldr_alloc {
+	struct seamldr_params	root;
+} __packed;
+
 /*
  * Serialize P-SEAMLDR calls since the hardware only allows a single CPU to
  * interact with P-SEAMLDR simultaneously. Use raw version as the calls can
@@ -143,23 +152,26 @@ static void populate_pa_list(u64 *pa_list, const u8 *vmalloc_addr, u32 vmalloc_l
 	}
 }
 
-static void populate_seamldr_params(struct seamldr_params *params,
+static void populate_seamldr_params(struct seamldr_alloc *sl_alloc,
 				    const u8 *sig, u32 sig_nr_pages,
 				    const u8 *mod, u32 mod_nr_pages)
 {
-	params->version		= 0;
-	params->scenario	= SEAMLDR_SCENARIO_UPDATE;
-	params->module_nr_pages	= mod_nr_pages;
+	struct seamldr_params *head = &sl_alloc->root;
+
+	head->version		= 0;
+	head->scenario		= SEAMLDR_SCENARIO_UPDATE;
+	head->module_nr_pages	= mod_nr_pages;
 
-	populate_pa_list(params->sigstruct_pages_pa_list, sig, sig_nr_pages);
-	populate_pa_list(params->module_pages_pa_list,	  mod, mod_nr_pages);
+	populate_pa_list(head->sigstruct_pages_pa_list, sig, sig_nr_pages);
+	populate_pa_list(head->module_pages_pa_list,	mod, mod_nr_pages);
 }
 
 /*
  * @image points to a vmalloc()'d 'struct tdx_image'. Transform
- * it into @params which is the P-SEAMLDR ABI format.
+ * it into @sl_alloc which contains the ->root of the P-SEAMLDR ABI
+ * format.
  */
-static int init_seamldr_params(struct seamldr_params *params,
+static int init_seamldr_params(struct seamldr_alloc *sl_alloc,
 			       const struct tdx_image *image,
 			       u32 image_len)
 {
@@ -194,8 +206,9 @@ static int init_seamldr_params(struct seamldr_params *params,
 	if (memchr_inv(header->reserved, 0, sizeof(header->reserved)))
 		return -EINVAL;
 
-	populate_seamldr_params(params, sigstruct_start, header->sigstruct_nr_pages,
-					module_start,    header->module_nr_pages);
+	populate_seamldr_params(sl_alloc,
+				sigstruct_start, header->sigstruct_nr_pages,
+				module_start,    header->module_nr_pages);
 	return 0;
 }
 
@@ -316,7 +329,7 @@ static int do_seamldr_install_module(void *seamldr_params)
  */
 int seamldr_install_module(const u8 *data, u32 data_len)
 {
-	struct seamldr_params *params;
+	struct seamldr_alloc *sl_alloc;
 	const struct tdx_image *image;
 	int ret;
 
@@ -329,24 +342,25 @@ int seamldr_install_module(const u8 *data, u32 data_len)
 
 	image = (const struct tdx_image *)data;
 
-	params = kzalloc_obj(*params);
-	if (!params)
+	sl_alloc = kzalloc_obj(*sl_alloc);
+	if (!sl_alloc)
 		return -ENOMEM;
 
-	/* Populate 'params' from 'image'. */
-	ret = init_seamldr_params(params, image, data_len);
+	/* Populate the fresh allocation from 'image': */
+	ret = init_seamldr_params(sl_alloc, image, data_len);
 	if (ret)
 		goto out;
 
 	/* Ensure a stable set of online CPUs for the update process. */
 	cpus_read_lock();
 	init_state(&update_ctrl);
-	ret = stop_machine_cpuslocked(do_seamldr_install_module, params,
+	ret = stop_machine_cpuslocked(do_seamldr_install_module,
+				      &sl_alloc->root,
 				      cpu_online_mask);
 	cpus_read_unlock();
 
 out:
-	kfree(params);
+	kfree(sl_alloc);
 	return ret;
 }
 EXPORT_SYMBOL_FOR_MODULES(seamldr_install_module, "tdx-host");
-- 
2.52.0

