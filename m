Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911199;
	b=pijzM8XbU9r6QUs6gEeVRNAaxPWbPRNDldaua+CyWxlS7hc7b4u63yQlUftD76cVj5V/
	 fwGvBP8nSb7TVlvSsfCA1o08KGNhURMezuJ7e7T8uAKCJM5Mlh+N+jCMFNWBKajiR0ie9
	 DQvBuaWgrb2l3Z7mwfOr1+NmORoND7jjm6QPQ1TWuKFv7chcjoK65K/6IwlcLHvgvFC4+
	 E7XHkqmDeZXMXul9tcjCcXFESHkNJ3pcM45M84J37MYdPxi375SYd2yCqN87zfkxzmU1F
	 QoQATmgMWTR6DjfUMQhP9kf+O1fBs33SFRgMnNgBUuc1ASqgQXd/mA3KYSZqSllY3cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911199;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ERmyqQdZcnTEiPlZQ7HnKsbnsy7A841ulQMnV0LDQ3g=;
	b=ZJhmavqGQTvkOUWzHXF3+v/OyAbopHnRnddhtJj37Kzr/94FkycgxBglMncWsCBk9YQw
	 NcuElRuNxHjo9+V86xN/7xDXjkh04UBepeBtLyPwNd68OEVvO9wDUohihVLt4dA/YEOLq
	 76/tCiHSlZ6MQ8l0IRaDds+ozAj15LP6BPV/IjsH3GK54ySX0fmf7Q0JYQxs5vk9GUpS2
	 Zxo3Wok0XbnN6naTZna8BrngKWY8MW+9keI311FQFfQvsQGPJfwZcTVeSHIq4ULVmVBOd
	 FFwZ/+lGRlTKtV16ItXCoepDJAdy10MCcFGbQUpeahJqgTiLt7LNF/IGSgQyPb2i9Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=E4ijioTY;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CCBD60A2617;
	Thu, 10 Dec 2026 13:59:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CCBD60A2617
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=E4ijioTY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796911199; x=1828447199;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=ERmyqQdZcnTEiPlZQ7HnKsbnsy7A841ulQMnV0LDQ3g=;
  b=E4ijioTYhsgDcds44GfHkkL48OJVk0ZRHFwt3NcYmE36Fg35jKfyqGem
   m6nndLkQ0lMkxvNYixGFZgHC2iVjWKY7W9cm3Q6iONqaMgLzy6fksIVef
   Ns0sxIA8/+q9LmtG4ADYd6mmsZH+MI7/ID6rUJvQTy6HIRscVqk1HBHgS
   U5x2NR2fcGNE8n4KXUlrIXFcoP16gHy2D/Cqi8QdfbKwOGQyAYUy6IErn
   SCB+2GHZuN1O/jpeTAwnWhPKkE2/kIYlUinLnmLqec0xWSVUCDHp4Dg61
   4D6BDjS6Wnq3E2BMbvK2uX6E5lFdjUwAeoqZqoCg/XeICkGkgR2mjYjYJ
   Q==;
X-CSE-ConnectionGUID: E5o7fV3IQVKlcZ+NRbkzKw==
X-CSE-MsgGUID: kcciT3OoSBq8GrPQXAIs5g==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5801695"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5801695"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 05:59:58 -0800
X-CSE-ConnectionGUID: cFaoP/0XTOSVR3JATTcuAw==
X-CSE-MsgGUID: V6e+3vXcSNOELt5imSnUeQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15480440"
Received: from 984fee019967.jf.intel.com ([10.23.153.244])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 05:59:59 -0800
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
Subject: [PATCH v6 9/9] x86/tdx/seamldr: Support multiple sigstruct pages
Date: Thu, 10 Dec 2026 05:56:54 -0800
Message-ID: <20261210135704.43196-10-chao.gao@intel.com>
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
v6:
 - Rebase onto Dave's series

v5:
 - Explicitly state that bumping the version for this change is odd [Rick]
 - Collect Rick's tag
 - Reword the version 1 description
---
 arch/x86/virt/vmx/tdx/seamldr.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/arch/x86/virt/vmx/tdx/seamldr.c b/arch/x86/virt/vmx/tdx/seamldr.c
index 7994c1d89422..1d876635c261 100644
--- a/arch/x86/virt/vmx/tdx/seamldr.c
+++ b/arch/x86/virt/vmx/tdx/seamldr.c
@@ -27,7 +27,7 @@
 #define SEAMLDR_NR_PA_ENTRIES_HEAD_PAGE	495
 #define SEAMLDR_NR_PA_ENTRIES_TAIL_PAGE	511
 
-#define SEAMLDR_MAX_NR_SIG_PAGES	1
+#define SEAMLDR_MAX_NR_SIG_PAGES	4
 
 #define SEAMLDR_ALLOC_TAIL_PAGES	15
 
@@ -50,7 +50,7 @@ struct seamldr_params {
 	u32	version;
 	u32	scenario;
 	u64	sigstruct_pages_pa_list[SEAMLDR_MAX_NR_SIG_PAGES];
-	u8	reserved[104];
+	u8	reserved[80];
 	u64	module_nr_pages;
 	u64	module_pages_pa_list[SEAMLDR_NR_PA_ENTRIES_HEAD_PAGE];
 	u64	next_pa; /* Points to the first tail page. */
@@ -240,6 +240,12 @@ static void populate_seamldr_params(struct seamldr_alloc *sl_alloc,
 	struct seamldr_params *head = &sl_alloc->root;
 
 	head->version		= 0;
+	/*
+	 * Use version 1 only for multi-page sigstructs, to stay
+	 * compatible with old P-SEAMLDRs that lack version 1 support.
+	 */
+	if (sig_nr_pages > 1)
+		head->version	= 1;
 	head->scenario		= SEAMLDR_SCENARIO_UPDATE;
 	head->module_nr_pages	= mod_nr_pages;
 
-- 
2.52.0

