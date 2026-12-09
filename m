Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796805342;
	b=ZRq5XUU95G5nr4fZewMaw5Q+GtZYME/61h/7grjF+xk0NrB2B836OZ6HJVOwpyOn8FNz
	 Cu88AV4XMgxCbJaClBu24BRwm7E7BWhCQNHu51+PZkvCydrINWUJLDooMSsFvqI7T4bT/
	 hjON4NaAqbooSLqjbe443ez3ze1glDkYkvlR7ujMJvEGhzcH/Rutd6AyrrX5VGyNEzKY7
	 ++Z8sxHJ/dUTrFITSU+ykf8M77aQyZHmAmDtXASa5yIoeq3fEHxkD9yDwNqKd43KBzjaa
	 GA15kOdc3/KOHZLdtkwGvEiUH7Ge3v+Y+Rlm/AK3LuD9AcSnNvovn9+AvBkLTGlEXGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805342;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/VU1NBN+v20a+rxxqzsBIBC4InD/eVecbvdAo0Knkes=;
	b=dIpbjLobh7loRJB+by8lt9u05a25v1MabKMJGYCrK1+MHNtrjqKqpQlDsa3FDlTS/8bf
	 nmqwLlidbt7pS7pblF7eeVX/jTIbsOZzEceEeix/ehNg0UExKjFAO7DUXcj7rPGzFnXE3
	 fFYk/QaECUZEJiBtdDldHKvXPuFqHb8FQLLjKekUaXcBiMLquXgP1zIL8e2UAxXD4tjOT
	 hcoRXo3anLzKticJgw0DXRGzurKVZ+e943jNFQ1pruDhL5y71lttkbFifhdsOxZpsxE3b
	 tmEx/IsOh1Rb0WPG3bRkBOcdkBnK41e754ookMuIKxi5q4C8ZfbL0X01l1ggtIixdog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hDPlZPqx;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85F7A606A334;
	Wed,  9 Dec 2026 08:35:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85F7A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hDPlZPqx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796805342; x=1828341342;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=/VU1NBN+v20a+rxxqzsBIBC4InD/eVecbvdAo0Knkes=;
  b=hDPlZPqx2h+jnabOCWhfHuneKxdCB9l2MuHzWEyNZJWhbTHSNleh5gzp
   0Ly8GorPuwVLPwK4At5wN38FSva3ZGznK/c8Li7V7nx70M2BqnZ9eF9F1
   w+1pD+qf35eZhgOkrymIPLkv5cbGsR6B/tH2B4HPmdcM0SDOGrMWV95cw
   nYQx0tDtciJ49hfnfWzPTNYkp+ajA4G9pVQpNmLbdLY740Jg3SC4kk9IW
   o14NXSP0YETNMnNG4Sy7LFbrwa9T2luDP8rRYLwQr903MHKJRcoCXg/qf
   bfozYdaZQtVASH6W1p0FmpUadXpPn8Kcyc/tr4xg5uB0okz1IEkmZiIP9
   g==;
X-CSE-ConnectionGUID: 7LV7Al9aSU+K/3D2lk3uOg==
X-CSE-MsgGUID: P4aLMwvQSxiRCVjqyL+rUQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5774380"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5774380"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 00:35:40 -0800
X-CSE-ConnectionGUID: 9seVWMUIS3+HcsW31TYYlg==
X-CSE-MsgGUID: YtEJp+TAQbSa9Ue6Vz/Haw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="6707133"
Received: from 984fee019967.jf.intel.com ([10.23.153.244])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 00:35:39 -0800
From: Chao Gao <chao.gao@intel.com>
To: linux-kernel@vger.kernel.org,
	linux-coco@lists.linux.dev,
	kvm@vger.kernel.org
Cc: yilun.xu@intel.com,
	arjan.van.de.ven@intel.com,
	binbin.wu@linux.intel.com,
	Chao Gao <chao.gao@intel.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>
Subject: [PATCH v5 1/2] x86/virt/seamldr: Support large TDX module binaries
Date: Wed,  9 Dec 2026 00:33:01 -0800
Message-ID: <20261209083305.15163-2-chao.gao@intel.com>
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

The kernel hands a TDX module to P-SEAMLDR through a 4KB ABI structure,
mirrored in 'struct seamldr_params'. The structure holds a list of the
physical addresses of all module pages. The list has to fit in the 4KB
structure, which limits modules to just under 2MB.

Upcoming TDX modules will be over that limit. So the P-SEAMLDR ABI was
extended to support them. The last entry of the list is now a pointer
to another 4KB page, which holds more entries and ends with a pointer
to the next page. Pages are added this way until every module page is
listed:

    Old layout:                   New layout:

    +-------- 4KB ---------+      +-------- 4KB ---------+
    | other fields         |      | other fields         |
    | 496 module page PAs  |      | 495 module page PAs  |
    +----------------------+      | pointer to next page |--+
                                  +----------------------+  |
                                                            |
                                  +-------- 4KB ---------+<-+
                                  | 511 module page PAs  |
                                  | pointer to next page |--> ...
                                  +----------------------+

P-SEAMLDR enumerates its support for the new layout with a feature
bit. A P-SEAMLDR with that support always expects the new layout.

Redefine 'struct seamldr_params' as a multi-page structure. Its first
page mirrors the first page of the new layout. The other pages mirror
the pages chained to it. Fill the structure in accordingly and raise the
maximum number of module pages.

To keep the implementation simple:

- Always use the new layout. Do not support the old one.

  The new layout and the old layout are identical for modules of fewer
  than 496 pages, so every existing module works as before. A module
  of more than 496 pages was never accepted by an old P-SEAMLDR. Only
  a module of exactly 496 pages breaks, and only on an old P-SEAMLDR,
  which treats the last entry as a module page address. No such module
  has been released. Checking the feature bit to choose a layout for
  that one size is not worth the extra code.

- Represent all the pages of the new layout in one structure.

  The pages are then allocated together rather than one by one, which
  simplifies the allocation and free paths.

- Cap the module size at a reasonable limit.

  Supporting any module size that the ABI allows adds complexity. It
  means sizing the structure for each module after its image is
  validated. The size also must not exceed what kmalloc() supports, or
  another allocator would be needed.

  Fix the structure at 16 pages to avoid that. 16 pages is an
  arbitrary choice. It fits modules of up to about 32MB. That limit
  will not be reached in the foreseeable future, as upcoming modules
  are a little over 2MB. Small modules leave up to 15 pages unused
  until the structure is freed at the end of the update.

Signed-off-by: Chao Gao <chao.gao@intel.com>
---
v5:
 - Define a separate struct for tail pages [Rick]
 - Rename "chained" pages to "tail" pages [Rick]
 - Simplify the max module page count macro [Rick]
 - Rework populate_module_pa_list() and its comments [Rick]
 - Do not mention "16-page" before the number is explained [Rick]

---
 arch/x86/virt/vmx/tdx/seamldr.c | 69 +++++++++++++++++++++++++++++++--
 1 file changed, 65 insertions(+), 4 deletions(-)

diff --git a/arch/x86/virt/vmx/tdx/seamldr.c b/arch/x86/virt/vmx/tdx/seamldr.c
index b1137ca6150d..45ba5f25c29c 100644
--- a/arch/x86/virt/vmx/tdx/seamldr.c
+++ b/arch/x86/virt/vmx/tdx/seamldr.c
@@ -24,7 +24,24 @@
 #define P_SEAMLDR_INFO			0x8000000000000000
 #define P_SEAMLDR_INSTALL		0x8000000000000001
 
-#define SEAMLDR_MAX_NR_MODULE_PAGES	496
+/*
+ * The number of pages in 'struct seamldr_params'. The value is arbitrary
+ * and can be increased to fit larger modules.
+ */
+#define SEAMLDR_PARAMS_NR_PAGES		16
+#define SEAMLDR_PARAMS_TAIL_PAGES	(SEAMLDR_PARAMS_NR_PAGES - 1)
+
+#define SEAMLDR_NR_PA_ENTRIES_FIRST_PAGE	495
+#define SEAMLDR_NR_PA_ENTRIES_TAIL_PAGE		511
+
+/*
+ * The number of module page addresses that 'struct seamldr_params' can
+ * hold. Its first page holds fewer addresses than each of the tail
+ * pages.
+ */
+#define SEAMLDR_MAX_NR_MODULE_PAGES \
+	(SEAMLDR_NR_PA_ENTRIES_FIRST_PAGE + \
+	 SEAMLDR_NR_PA_ENTRIES_TAIL_PAGE * SEAMLDR_PARAMS_TAIL_PAGES)
 #define SEAMLDR_MAX_NR_SIG_PAGES	1
 
 /*
@@ -34,6 +51,11 @@
  */
 #define SEAMLDR_SCENARIO_UPDATE		1
 
+struct seamldr_tail_page {
+	u64	module_pages_pa_list[SEAMLDR_NR_PA_ENTRIES_TAIL_PAGE];
+	u64	next_pa; /* Points to the next tail page. */
+};
+
 /*
  * This is the "SEAMLDR_PARAMS" data structure defined in the
  * "SEAM Loader (SEAMLDR) Interface Specification".
@@ -48,10 +70,12 @@ struct seamldr_params {
 	u64	sigstruct_pages_pa_list[SEAMLDR_MAX_NR_SIG_PAGES];
 	u8	reserved[104];
 	u64	module_nr_pages;
-	u64	module_pages_pa_list[SEAMLDR_MAX_NR_MODULE_PAGES];
+	u64	module_pages_pa_list[SEAMLDR_NR_PA_ENTRIES_FIRST_PAGE];
+	u64	next_pa; /* Points to tails[0]. */
+	struct seamldr_tail_page tails[SEAMLDR_PARAMS_TAIL_PAGES];
 } __packed;
 
-static_assert(sizeof(struct seamldr_params) == 4096);
+static_assert(sizeof(struct seamldr_params) == SEAMLDR_PARAMS_NR_PAGES * PAGE_SIZE);
 
 /*
  * Serialize P-SEAMLDR calls since the hardware only allows a single CPU to
@@ -143,6 +167,43 @@ static void populate_pa_list(u64 *pa_list, const u8 *vmalloc_addr, u32 vmalloc_l
 	}
 }
 
+/*
+ * Write the physical addresses of all module pages to @params. Caller
+ * guarantees that @params has enough space to hold all module pages.
+ */
+static void populate_module_pa_list(struct seamldr_params *params,
+				    const u8 *mod, u32 mod_nr_pages)
+{
+	u64 *next_pa = &params->next_pa;
+	u32 nr_processed, nr;
+	int i;
+
+	/* Fill in the first page. */
+	nr = min(mod_nr_pages, SEAMLDR_NR_PA_ENTRIES_FIRST_PAGE);
+	populate_pa_list(params->module_pages_pa_list, mod, nr);
+	nr_processed = nr;
+
+	/* Fill in tail pages until all module pages are processed. */
+	for (i = 0; i < SEAMLDR_PARAMS_TAIL_PAGES; i++) {
+		struct seamldr_tail_page *cur = &params->tails[i];
+		const u8 *pos = mod + nr_processed * PAGE_SIZE;
+
+		nr = min(mod_nr_pages - nr_processed,
+			 SEAMLDR_NR_PA_ENTRIES_TAIL_PAGE);
+
+		/* All module pages have been processed. */
+		if (nr == 0)
+			break;
+
+		/* Point the previous page's 'next_pa' to this one. */
+		*next_pa = __pa(cur);
+		next_pa  = &cur->next_pa;
+
+		populate_pa_list(cur->module_pages_pa_list, pos, nr);
+		nr_processed += nr;
+	}
+}
+
 static void populate_seamldr_params(struct seamldr_params *params,
 				    const u8 *sig, u32 sig_nr_pages,
 				    const u8 *mod, u32 mod_nr_pages)
@@ -152,7 +213,7 @@ static void populate_seamldr_params(struct seamldr_params *params,
 	params->module_nr_pages	= mod_nr_pages;
 
 	populate_pa_list(params->sigstruct_pages_pa_list, sig, sig_nr_pages);
-	populate_pa_list(params->module_pages_pa_list,	  mod, mod_nr_pages);
+	populate_module_pa_list(params, mod, mod_nr_pages);
 }
 
 /*
-- 
2.52.0

