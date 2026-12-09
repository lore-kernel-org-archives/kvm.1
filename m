Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796805341;
	b=jpDUVm0V0dQ+/QD0VjBlcplaiK8u1Ocl1c25VmmDsHoIomft9ZxOzFz1sB7kvAzmJrNV
	 3zbhAuNX/Py/NO/KtGxsWPZdDzBid24hseGPdtKo6XBmWe/xKZYqIvA6gBypLmenGqf1m
	 xUYcZyWnPNHmz+aN0DIytV5NgKH5KeG7CYSkHdHoeMyjpd80HB6MrKiKDzR6s0LNqIBw5
	 esN+6EgdHnEBt31lCE5zzaRo1XCknI7GnUO8JGAdTQgy3NyBPWqe4b6CeOorn/BnDJIdP
	 mJT0nQkh9ILAgmbWqj4AqWONYtZZAnXbm0Qt+4IiwKKmiuyzF30L3FtRPfcfmuJMjmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805341;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=6tOTaWO8jSYtSAnnK397bJHeZgty5rrAMdJzhdKUXvg=;
	b=Wb+WWimqeTRZekLRiUErVOq52tJZFzG5wp8bQYj8yDjCvvm+PCyq8u/SB7FijsaYyOVP
	 jhC71W+4n8BO0CooVN3YbagbIuoS5+dLpVvQB3iylqAOvf56R5BuvsCuO+35IcjroNT+j
	 RtQtjBqnhagvZByfGN1AMQ1nUztCiASweWdrsJcZqN4cIPeywyASDX3nHwS3nopXLL8aa
	 Dys8h1iwaC7zPAYexgLk9+ddhyc6jSEENjm+fjKunxUYNqifXmKteTEesknUyO+2mMUS7
	 lj/0eZ66thRch86GOP4efWIqyJxDZDyUGy2sl7heyKm9jUfKVe+EPynJzt5NJAZU2Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ERiuD5tU;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2081B606A32D;
	Wed,  9 Dec 2026 08:35:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2081B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ERiuD5tU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796805341; x=1828341341;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=6tOTaWO8jSYtSAnnK397bJHeZgty5rrAMdJzhdKUXvg=;
  b=ERiuD5tUykQD3UCi83RlH34Nv6RHkuTqgDxZsdVJCNk75gyNCF+Y0+cV
   c1t28Yg+0p9zg3asAho2ctdYROb0feU4+g9VuyClvvBOZyf1/oDN5lzsb
   bEmaBMh+ninIx6L1PC80MTZ4cWjgL3TlyLZzHOyYSjg716BpEiGHaGAC4
   XwsGS3HnmRmnYAwNz7wSgf9gL1dqHfCaWYSvPmNwAIs2Ly2bkMZTxdPX7
   TgNs11cPKSdjVQZQNWNkisT6EfGHpRiIpPfH6BVfI5cPyzM4vsjXuPa/C
   I+lRcvwJAjWUEX6yYXore99zfGCoFH9LRXGXSKuIxOrPLyPWHc4J7zb0h
   w==;
X-CSE-ConnectionGUID: Qg2qNiQDQBWSbP+SkXRn+g==
X-CSE-MsgGUID: o3RtSl7CRhKdvaFRzpeo3w==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5774372"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5774372"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 00:35:40 -0800
X-CSE-ConnectionGUID: ia1ssnoIQI2da5v8GTJeHQ==
X-CSE-MsgGUID: 8+HRcza0TvWSDy7NdZvWsw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="6707120"
Received: from 984fee019967.jf.intel.com ([10.23.153.244])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 00:35:39 -0800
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
Subject: [PATCH v5 0/2] TDX: P-SEAMLDR: Support large TDX modules and sigstructs
Date: Wed,  9 Dec 2026 00:33:00 -0800
Message-ID: <20261209083305.15163-1-chao.gao@intel.com>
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

Dave, feel free to ignore this series for now. TDX developers, please
take a look. I would like to collect Reviewed-by tags on this version.

== Changes ==
Changes since v4:

No functional changes, only renames, comment updates and a small rework
of the fill loop.

- Define a separate struct for tail pages and rename "chained" to
  "tail" [Rick]
- Simplify the max module page count macro [Rick]
- Rework populate_module_pa_list() and its comments [Rick]
- State in the changelog that bumping the version for this change is
  odd [Rick]
- Add Rick's Reviewed-by

v4: https://lore.kernel.org/all/20261204105951.1811487-1-chao.gao@intel.com/
v3: https://lore.kernel.org/all/20261119074925.3933804-1-chao.gao@intel.com/
v2: https://lore.kernel.org/all/20261106132159.1551365-1-chao.gao@intel.com/
v1: https://lore.kernel.org/kvm/20261030085304.3886520-1-chao.gao@intel.com/

===

This series is a follow-up to the TDX module update series. As thanks
for merging that series, we agreed to take on the TDX metadata cleanup [1].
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

[1]: https://lore.kernel.org/kvm/20261012094754.27702-1-chao.gao@intel.com/


Chao Gao (2):
  x86/virt/seamldr: Support large TDX module binaries
  x86/virt/seamldr: Support multiple sigstruct pages

 arch/x86/virt/vmx/tdx/seamldr.c | 80 ++++++++++++++++++++++++++++++---
 1 file changed, 74 insertions(+), 6 deletions(-)


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.52.0

