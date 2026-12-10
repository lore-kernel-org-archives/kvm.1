Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911192;
	b=0x5WecJe+b/wvhu8nDhiXoLI3ZJRXmHF4QkvFx0JDI6F2zVaja1bIlU83G/picEGX2Mu
	 wFj6s2FskyS8+DkzyiKvqKVohM6OmtNPwghoCakn6X8r6DG4nkR1vShbj5BTrWIdyMWys
	 86uSmQq5mP+RM6gpQf1COx55LHMcfoT+2vAAlA3V58+97UmcUrfW3mcxNc32VM4A9+dwS
	 wPS+yVeSdUShFVkjBy/g105SXls3HwtaWY11eFeLVRqxJF8ABmd0Fl1Y4azijBHRLQYkx
	 e9jWJuA05PX+MKJN1sAb84vabfPhyuv/oVIVYzVS+DiFp2FwgHuCJsQgT2udzezcgWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911192;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=JeH5i6AUU3Ze4wjoq4mPZkYcp/6A62beswy01kS0ubg=;
	b=DWL9eacrwA85tX6iLvK0rS+yTrVfXi+/zqIeY5/Lb+FtG5aLOGwf6TdklvagKQuwhFD6
	 DjLJ4V2Q6z7TizI2Yswr9c/FL1gC8pNerwrL8oM8WW7FtFxRaYekt3kYeNL2ts9bOfrZb
	 t8WaQL7l2NWvecZBQdEvt0oruHa7F6sBYVbl+BPlZEJcRRrd84ynmHOSJnaqJZYUMta4f
	 a0ilDE7A25laCp8OEjmdAkASm0l16Xsn8mJlUwVLkDS9A5GD9naaktJUt1gH7WjafHMTV
	 hV7uulbOfxcLnhNu6Eq88JECmjDeNMfUeuEQaIQoXvHP72DfelnNa38Y0Rk6UGqkdUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SyfAMqa3;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B5E1606A32D;
	Thu, 10 Dec 2026 13:59:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B5E1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SyfAMqa3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796911192; x=1828447192;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=JeH5i6AUU3Ze4wjoq4mPZkYcp/6A62beswy01kS0ubg=;
  b=SyfAMqa3Jo0Byu5twl7Lou1L69QhPhs6nHe3xJG05dXwYEtO6VueCjRf
   T2To8doFV97M0KKcjR42sRZXSXQDvOia4aoROmrru6pNePdc/2IIE0wXp
   K9yVIrXzXwr2v4XaHUccNjDdogSzcCPWqJ8U7bkjNY33VYr4ABy4mZi6d
   ixmKWP8CqAzR3luLAh2Aim896uWsUE8mUhlAbUgNeex3hWBbybmnQLmb1
   rHr1D44nYZ9V916smSiWYvg/9ifKRtXyBOF2clQJpjryPQHifi28bj3tQ
   nWHRiBcA9bGsTyy4cKnFV6e2VGXy9tbuTCDllB58Vhklnai2KQOjjoMpE
   A==;
X-CSE-ConnectionGUID: v1sbObAoQrmWLPii4xTNCQ==
X-CSE-MsgGUID: zvB9UkKITGmWa1TxC4JP3g==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5801636"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5801636"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 05:59:52 -0800
X-CSE-ConnectionGUID: TYIyYHdHTHCjOGdhDKlbQw==
X-CSE-MsgGUID: h/wyePH6Q3GuB1rZH4q2GQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15480410"
Received: from 984fee019967.jf.intel.com ([10.23.153.244])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 05:59:52 -0800
From: Chao Gao <chao.gao@intel.com>
To: x86@kernel.org,
	linux-coco@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: yilun.xu@intel.com,
	arjan.van.de.ven@intel.com,
	binbin.wu@linux.intel.com,
	Chao Gao <chao.gao@intel.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	"H. Peter Anvin" <hpa@zytor.com>
Subject: [PATCH v6 0/9] TDX: P-SEAMLDR: Support large TDX modules and sigstructs
Date: Thu, 10 Dec 2026 05:56:45 -0800
Message-ID: <20261210135704.43196-1-chao.gao@intel.com>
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

This series lets TDX module updates handle large TDX modules and
sigstructs.

Dave, patches 1-8 are taken from your bigseamldr branch [1]. Patch 9
is the sigstruct patch from v5, rebased on top.

On top of your branch, I fixed a few typos in comments and changelogs,
and added some context to the changelogs of patches 4 and 8. Here is
the code diff against your branch:

  diff --git a/arch/x86/virt/vmx/tdx/seamldr.c b/arch/x86/virt/vmx/tdx/seamldr.c
  index 481f0edb3b6c..7994c1d89422 100644
  --- a/arch/x86/virt/vmx/tdx/seamldr.c
  +++ b/arch/x86/virt/vmx/tdx/seamldr.c
  @@ -76,10 +76,7 @@ static_assert(sizeof(struct seamldr_tail_page)	== PAGE_SIZE);
   static_assert(PAGE_ALIGNED(sizeof(struct seamldr_alloc)));

   /*
  - * How many pages can a single 'struct seamldr_allocation' reference?
  - * This limits the largest loadable TDX module. It is a hard limit
  - * inherent in the P-SEAMLDR ABI.
  - * How many pages can a single 'struct seamldr_allocation' hold? This
  + * How many pages can a single 'struct seamldr_alloc' hold? This
    * software limit constrains the maximum loadable TDX module. It can
    * be raised by bumping SEAMLDR_ALLOC_TAIL_PAGES.
    */
  @@ -192,7 +189,7 @@ static void populate_pa_list(u64 *pa_list, const u8 *vmalloc_addr, u32 vmalloc_l
    * @mod: Pointer to module image in vmalloc()'d memory.
    * @mod_nr_pages: Length of the image in pages.
    *
  - * Caller should guarantee that @params has enough space to hold all
  + * Caller should guarantee that @sl_alloc has enough space to hold all
    * module pages. If this runs out of space it will silently truncate
    * the list rooted in @head.
    */

One thing I want to mention is that populate_module_pa_list() takes
both the head page and the whole sl_alloc, even though the head page
is part of sl_alloc. I was tempted to drop the head page argument, but
taking both did not seem wrong, or even that bad, so I left it as is.

I tested on Diamond Rapids with a large TDX module and a large sigstruct.
I also tested on Emerald Rapids to check that updates with small modules
still work.

I also ran an AI review over the series. It found no issues.

== Changes ==
Changes since v5:
- Adopt Dave's broken-out version of v5's first patch [Dave]
- Rebase the sigstruct patch on top of Dave's patches
- Fix a few typos in comments and changelogs
- Add some context to the changelogs of patches 4 and 8

v5: https://lore.kernel.org/all/20261209083305.15163-1-chao.gao@intel.com/
v4: https://lore.kernel.org/all/20261204105951.1811487-1-chao.gao@intel.com/
v3: https://lore.kernel.org/all/20261119074925.3933804-1-chao.gao@intel.com/
v2: https://lore.kernel.org/all/20261106132159.1551365-1-chao.gao@intel.com/
v1: https://lore.kernel.org/kvm/20261030085304.3886520-1-chao.gao@intel.com/

===
This series is a follow-up to the TDX module update series. As thanks
for merging that series, we agreed to take on the TDX metadata cleanup [2].
With the cleanup converging, we are starting on this work and expect it
to be merged after the cleanup.

Today a TDX module binary can be at most 496 pages and its sigstruct at
most one page. Both limits come from the P-SEAMLDR ABI.

TDX modules are outgrowing them. A post-quantum signature algorithm
pushes the sigstruct past 4KB, and new module features push the binary
past 496 pages. The P-SEAMLDR ABI was extended for both.

The kernel rejects any image over these limits. TDX modules for Diamond
Rapids exceed them, so without this series, TDX module updates fail on
Diamond Rapids. This series is all that is needed to make them work.

The image format that userspace uploads ('struct tdx_image') is generic
enough and needs no change.

== AI Usage ==

AI was used under supervision to review code and refine commit messages.

== Testing ==

Tested on a Diamond Rapids system. Updates with a module larger than 2MB
and an 8KB sigstruct work, which exercises both the chained page list
and version 1 of 'struct seamldr_params'. TDs keep running across
updates.

== P-SEAMLDR ABI changes ==

The public P-SEAMLDR specification will be updated to document these
ABI extensions. Until then, here are the changes to
'struct seamldr_params' that this series relies on:

- VERSION (offset 0) may now be 1. Version 1 support is enumerated by
bit 8 of SEAMLDR_FEATURES0.

- SIGSTRUCT_PA_1..3 (offsets 16, 24 and 32) are new. In version 1, they
hold the addresses of the second to fourth sigstruct pages, or 0 if
the sigstruct does not reach that page. In version 0, they must be 0.

- RESERVED shrinks from 104 to 80 bytes and now starts at offset 40.

- MOD_PAGES_PA_LIST (offset 128) can be chained. For a module over 495
pages, its last entry points to a 4KB page holding up to 511 more
addresses. Each such page uses its last entry to point to the next
page, until all module pages are listed. Chaining support is enumerated
by bit 11 of SEAMLDR_FEATURES0.

[1]: https://git.kernel.org/pub/scm/linux/kernel/git/daveh/devel.git/log/?h=bigseamldr
[2]: https://lore.kernel.org/kvm/20261012094754.27702-1-chao.gao@intel.com/

Chao Gao (1):
  x86/tdx/seamldr: Support multiple sigstruct pages

Dave Hansen (8):
  x86/tdx/seamldr: Add a container structure for module images
  x86/tdx/seamldr: Add helper for module limit
  x86/tdx/seamldr: Move to new loading ABI on old P-SEAMLDR
  x86/tdx/seamldr: Introduce SEAMLDR tail pages
  x86/tdx/seamldr: Rework structure assertions
  x86/tdx/seamldr: Comprehend tail pages in module size limit
    calculation
  x86/tdx/seamldr: Add tail page population for larger modules
  x86/tdx/seamldr: Add space for tail pages

 arch/x86/virt/vmx/tdx/seamldr.c | 148 +++++++++++++++++++++++++++-----
 1 file changed, 125 insertions(+), 23 deletions(-)


base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
-- 
2.52.0

