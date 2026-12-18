Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583577;
	b=ZuARSRNfRVgbJ1Z5aqlwfZpQxLsl+uPmBKMHhCAPeVUrd7cqRo7jnuQ64Ipbf4XWTB7b
	 PJiFi0UNXlXiJ1AGSZM4nnN4XXN4WSXBerltEY0ntGwVABTZHKmgAdI2PmKAvlA1hkDu7
	 RY4vrI+jV2c9lzhVtKWuFlD2t/3T5ppFge1MbLs/8FaMsNQUNBCb7pTcnVl+cvc8d3P5b
	 5M3R2N7MD+kniPJdFoWeGWFPBUkG334nwDX3Iu4q6GKuiZfzy0pUGaWAuos7qOkuymRsU
	 BkqRNcAvhd2V3rh7Zevn+vRYfFs1bO/U6Ue4vcjjL5XHufPl910kwZza8kJ3zY3hm/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583577;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=19Ys2YJMlgIOwnSMLUi93VUfzz9575SA+U6WvSWz49Y=;
	b=z5cE2msE1Tbr1hm3pnaFCFNI1bqxpVggO3m/eYCBHIK9FRzAoruUzYx1kZ3fSqLfiQA8
	 cFDdvbMrVo32kvdvFrXm5peFqoRofjukFuNMf7kVx1/rV40DZ7tJZmSDtB71BoO9YNWu+
	 G3+IFjGBKLBsMlSNvJdqIJMt19tNrQaiSdCzWSk4vKNLhzelshl0FFShPfEFZdb3My+c1
	 sbJrOEhlvqFmO0RsgohqSOpnWUE8wzwXvR2OdXKWsbRxt3yHhJUWQYzjB6YaxJJtPvwzC
	 aNV9C5lOnyd7ux05f4YUCthXPl6s/4wTxV219vmKKxOlBRaq3nGBkCKYLMm6iyUQkYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=H6iei6XT;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 833E1606A32D;
	Fri, 18 Dec 2026 08:46:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 833E1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=H6iei6XT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797583575; x=1829119575;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=19Ys2YJMlgIOwnSMLUi93VUfzz9575SA+U6WvSWz49Y=;
  b=H6iei6XTjvRjXM4Xwrc7fRZ73bFIi9r7jGZP1kGCTj+9ftEAcg9ti8DU
   V0eFpX/rNKmJW/hplZc8t8RM8An+QmVTU4iGvU/Nc+7BgRoRfH1rCkT44
   8FiWWyJu7HO15hRJnQZujavpHhNiaNnKbV1wdIRg/jq/3kVU9dbkWfkQD
   Cdpm+xEVBu9rYTNLrpLoqJeoqBaAcIpL/DtkfWw4jShBOKyh8bT7J+2I7
   KOiZpUOX1W/pICZcs+n7seSqgssVJH0e1y+QB5rzjvb5aUo1eqJdcWTPE
   aEi2cSHfsHAtvqps66dFIEDGclxLgys9nmXWcqaIH+CN1U2GpY/GZCbqW
   g==;
X-CSE-ConnectionGUID: 0JwvG5g7SsebY3Ou4AwXUw==
X-CSE-MsgGUID: tEA1pnO/QcuuGRxBhK1cog==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6654438"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6654438"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 00:46:15 -0800
X-CSE-ConnectionGUID: 3JsnXlKtTS6Wu/cYpDEUrg==
X-CSE-MsgGUID: 8an1t+WPQFWeGdhjSL37ZA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18103349"
Received: from 984fee019967.jf.intel.com ([10.23.153.244])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 00:46:15 -0800
From: Chao Gao <chao.gao@intel.com>
To: x86@kernel.org,
	linux-coco@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: yilun.xu@linux.intel.com,
	chao.gao@intel.com,
	binbin.wu@linux.intel.com,
	tony.lindgren@linux.intel.com,
	rick.p.edgecombe@intel.com,
	nik.borisov@suse.com,
	kas@kernel.org,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	"H. Peter Anvin" <hpa@zytor.com>
Subject: [PATCH v5 00/11] TDX: Stop auto-generating the global metadata code
Date: Fri, 18 Dec 2026 00:43:04 -0800
Message-ID: <20261218084334.21974-1-chao.gao@intel.com>
X-Mailer: git-send-email 2.52.0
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

This series cleans up the TDX global metadata code. It has two goals:

1. Replace the generated code with a table-driven metadata reader.

2. Make the existing code easier to read and maintain, and simplify
adding new metadata fields.

The feedback on v4 was about style and small nits. Besides addressing
the feedback, I did a self-review to apply what I learnt from recent tip
tree work. In particular, the changelogs are shorter, and v4's patch 7
is split into patches 7 and 8 to make the changelogs easier to write and
the patches easier to review.

Patch 8 could be split further into three patches, which rename the
parameter, make the loops return on the first error and unroll the inner
loop. But all of these changes rewrite the same few lines of one small
function. To me, splitting it further does not have much benefit.

9 of the 11 patches now have Reviewed-by tags. The other two, patches 7
and 8, have no tags after the split. TDX developers, please take a look
at them.

Changes since v4:
=================
- Patch 1: Rename _type to _class in FIELD_MAP() [Binbin]
- Patch 4: Rename dpamt_mappings to tdmr_dpamt_mappings [Binbin]
- Patch 8: Keep the two CPUID loops and their bounds checks separate
- Patch 9: Reword "harmless" to "not fatal" [Yilun]
- Patches 9 and 10: Swap their order. Patch 10 now also moves
  get_tdx_sys_info_td_conf(), which stays in tdx_global_metadata.c
  until then
- Patch 11: Also check the field IDs of the CPUID arrays [Binbin]
- Drop the AI usage line from the changelogs [Dave]
- Collect Reviewed-by tags from Binbin and Yilun
- v4: https://lore.kernel.org/kvm/20261012094754.27702-1-chao.gao@intel.com/

Problem & Solution
==================

The TDX module reports its capabilities and limits through a set of global
metadata fields, each read using a 64-bit field ID via TDH.SYS.RD. The
fields are grouped into classes, and the kernel mirrors each class it
needs in a sub-structure of struct tdx_sys_info.

Both those structures and the code that fills them were generated by an
out-of-tree script from a JSON file.

The script was not the first approach.  Kai's first attempt paired each
field ID with its destination C member in a table and walked the table in a
loop to read every field.  Two pieces of feedback on it drove everything
that followed [1]:

  1. Compile-time type checking. Metadata fields have different sizes (u16
     and u64), so a common helper takes a void * and a size instead of
     a typed destination.

  2. The check that a field ID's encoded size matches its destination
     member ran at runtime, although both sizes are known at build time.

The discussion did not converge after several rounds of review. Dave noted
that, despite the void *, the size check provides the safety that matters:
it catches mismatched field and member widths [2]. That left one problem:
moving the size check from runtime to build time.

Before that was settled, the direction shifted to generating the code with a
script. At the time, the TDX ABI definitions were published as JSON, so
checking a field ID required consulting a machine-readable file by hand.
The script parsed the JSON and generated both the structures and their
readers [3]. Generation also made the size/type check unnecessary. The
field IDs and destination members came from the same input, so a mismatch
could only result from a bug in the script, which is less likely than a
mistake in hand-written code.

Dave concluded that the JSON experiment had failed [4] for two reasons:

  1. The JSON file is not stable. The CPUID config arrays here were once
     sized for a maximum of 32 entries, which has since increased to 128 [5].

  2. The JSON file is not authoritative enough to write code from by itself.

TDX ABI definitions are now available in human-readable PDF specifications
[6]. So, stop relying on the out-of-tree script and maintain the code by
hand.

Yilun later proposed a single table whose entries carry the offset and size
of each mapped member in struct tdx_sys_info [7]. That design does not
cover the new handoff metadata because it is not cached in
struct tdx_sys_info.

This series gives every class its own table: each entry pairs a field ID
with the member that holds it, and a loop walks the table. This also covers
handoff metadata, which is read into a local structure rather than into
struct tdx_sys_info.

The common reader still takes a void *, but each mapping verifies at build
time that the destination member size matches the size encoded in the field
ID. A field/member width mismatch therefore fails the build.

AI usage
========

I used LLM tools to review the patches and refine the wording of the cover
letter and changelogs from my drafts.

Testing
=======
Built each patch individually and successfully launched TDs.

[1]: https://lore.kernel.org/kvm/66b16121c48f4_4fc729424@dwillia2-xfh.jf.intel.com.notmuch/
[2]: https://lore.kernel.org/kvm/c3b1e743-6d34-49ce-8e60-a41038f27c61@intel.com/
[3]: https://lore.kernel.org/kvm/f25673ea-08c5-474b-a841-095656820b67@intel.com/
[4]: https://lore.kernel.org/kvm/1e7bcbad-eb26-44b7-97ca-88ab53467212@intel.com/
[5]: https://lore.kernel.org/lkml/55f97ca1-8f32-4e33-96fb-d82ed2109f9a@intel.com/
[6]: https://www.intel.com/content/www/us/en/content-details/865803/abi-definitions-for-intel-tdx.html
[7]: https://lore.kernel.org/kvm/20251202050844.2520762-4-yilun.xu@linux.intel.com/

Chao Gao (11):
  x86/virt/tdx: Add a helper to read a table of metadata fields
  x86/virt/tdx: Convert the version metadata reader
  x86/virt/tdx: Convert the features metadata reader
  x86/virt/tdx: Convert the tdmr metadata reader
  x86/virt/tdx: Convert the td_ctrl metadata reader
  x86/virt/tdx: Convert the handoff metadata reader
  x86/virt/tdx: Convert the td_conf metadata reader
  x86/virt/tdx: Simplify reading the CPUID arrays
  x86/virt/tdx: Use early returns in get_tdx_sys_info()
  x86/virt/tdx: Remove tdx_global_metadata.c
  x86/virt/tdx: Verify structure member sizes against metadata field IDs

 arch/x86/virt/vmx/tdx/tdx.c                 | 189 +++++++++++++++++++-
 arch/x86/virt/vmx/tdx/tdx.h                 |  52 ++++++
 arch/x86/virt/vmx/tdx/tdx_global_metadata.c | 154 ----------------
 3 files changed, 238 insertions(+), 157 deletions(-)
 delete mode 100644 arch/x86/virt/vmx/tdx/tdx_global_metadata.c


base-commit: 6cde7747bc26c0a2c0597dc81fd64184737e7cd7
-- 
2.52.0

