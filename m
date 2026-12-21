Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797871232;
	b=Z76XyMR+RNeoBUH6FynZ0m5lZxoLDmy854GKrvbOSuXL2j5nHbM03kkAJUk7dN9zeo/r
	 tj76AkVg081+fqpddbIPvy3bV84HIdS5VGKXnPKuU+3xc6iMzqk24HtFDwjsIiaj/d6hc
	 /dTpwAbaBymFfSP/X6aqWrQU9bxU+k3HuGNNHnh3u0wobyPSEysSgwsAq9LbPlxq4Wlos
	 e3HtkKWG3oy/KakWcogapwM3/QUWYLebensEnnzFxRoTdq/CmbdgAvExrDZBnub0FTb37
	 w9lGm6AlMlXdFiiTUuDmHzYeRE105VazHiYKFw8k72RKPwLI5pnM/Seb042cOK+eBjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871232;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=NBzMiDHIbXR7gfI+7lKxAIXCrksF3qJJS31eHacrjOU=;
	b=DctGIMDxNq3qvdAYpz2J5hlMOAIjogCPg6mt9CdkTfw6FYjYsW7p0BvHtMKmNUsTaLGI
	 AYB1KQqvIxEaWGIKIYrm+2g4X/5Vz/wOiBrW07OLCK2Vhd17aCDs8e5eV6qhWgvjzR8gq
	 9ytCLFKIynTiJcZWLF8UFg0Fc1fW18xq4QizKdCaSNvB54HA1Ddl2jqvqxfy7T6ltwMI1
	 X+2Cs/j7P37EjdH10QEOfrOgine6km4eFYnIySEqktiFspiLIJAPQM1weAZ00kfpM//QH
	 a7B0gzIYXjXEqegPN12g7+iNDsftFn2bHHnyOnsyg4zCTdlqS7fDcmjNCELEKsWXlBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XXyEE8cM;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B99E4606A31A;
	Mon, 21 Dec 2026 16:40:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B99E4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XXyEE8cM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797871232; x=1829407232;
  h=from:subject:date:message-id:mime-version:
   content-transfer-encoding:to:cc;
  bh=NBzMiDHIbXR7gfI+7lKxAIXCrksF3qJJS31eHacrjOU=;
  b=XXyEE8cMmmEkhuN2APEwefdavA5Q8ZhTySXwLvXqYTnDKEGYCaDRzZyn
   PI7wsqDhlYx50v7Qay2FDikitTX7Va5vJVny0ObvMmNnAm9iQt8L/ICZS
   cSa+qSEpIOKCPohoCG5W3euGzFRJRVOvIRuh8h6ejc/YwguvWPl+bgV5y
   VTQG/XjmTJiAvzRVQckeeGgGbBdEYKA5/6udmiMil5puJqhqZLbxZtPLK
   /lss6s3OtPZg8aPTobh4F/7XZ8RkjlgN14m3SOoA7eGhgVBvGVG6PrPU9
   XmOBjL4GU15T1aSGiEyPvMphiIzsiGKt3uT+4pk063cH8/MDP1nlmY4pL
   g==;
X-CSE-ConnectionGUID: rZTKwqvPTKmsR3kyHxqFtA==
X-CSE-MsgGUID: rWwub6gjSuCOwoGATdX9IA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6966972"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6966972"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 08:40:31 -0800
X-CSE-ConnectionGUID: dJzeMoVERMOKZobfjhNLmg==
X-CSE-MsgGUID: Un+5UOP0SgeBURNmKuXUYQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="20482981"
Received: from yilunxu-optiplex-7050.sh.intel.com (HELO [127.0.1.1]) ([10.239.47.46])
  by fmviesa011.fm.intel.com with ESMTP; 21 Dec 2026 08:40:26 -0800
From: Xu Yilun <yilun.xu@linux.intel.com>
Subject: [PATCH v7 0/7] Enable TDX module extensions
Date: Tue, 22 Dec 2026 00:26:10 +0800
Message-Id: <20261222-tdx-module-ext-v7-0-712075981c3c@linux.intel.com>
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
X-B4-Tracking: v=1; b=H4sIACJTKWsC/23Qy2rEIBQG4FcJrmvwrplV36N0YfTYEXJpjQkZh
 rx7TVqYgYwL5Uf8+I93NEGKMKFLdUcJljjFcShBv1XIXe3wBTj6khEjTJGGKpz9ivvRzx1gWDP
 2ljacBM4dEag8+k4Q4nqAH58lhzT2OF8T2GdG0nJKU2vKiW4wxbfYzUO9zu9dHOa1jkOGrnZj/
 08m+JlLtfznotZOgMttH/OlUooZ0F441TLpjKcmUC4kcMuIZ9SwxlrQINBe5xqnPKbbMe7CD2y
 vRAk5TbZwTLBvJXMtkW1DzanbDi7iCaH8hIgdARmCdUoKTV4j8oGUdUJkQZwWQSthW8f9a0Q9k
 LKdEFWQoLwpfx9ANC/G2bbtF+0SsvUQAgAA
X-Change-ID: 20260916-tdx-module-ext-da1930f33c04
To: x86@kernel.org, linux-coco@lists.linux.dev, 
 linux-kernel@vger.kernel.org
Cc: Kiryl Shutsemau <kas@kernel.org>, 
 Rick Edgecombe <rick.p.edgecombe@intel.com>, 
 Dave Hansen <dave.hansen@linux.intel.com>, dave.hansen@intel.com, 
 kvm@vger.kernel.org, yilun.xu@intel.com, yilun.xu@linux.intel.com, 
 xiaoyao.li@intel.com, sohil.mehta@intel.com, adrian.hunter@intel.com, 
 kishen.maloor@intel.com, tony.lindgren@linux.intel.com, 
 peter.fang@intel.com, baolu.lu@linux.intel.com, zhenzhong.duan@intel.com, 
 chao.gao@intel.com, artem.bityutskiy@linux.intel.com, nik.borisov@suse.com, 
 Binbin Wu <binbin.wu@linux.intel.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=5955;
 i=yilun.xu@linux.intel.com; h=from:subject:message-id;
 bh=HoUYJpQX39FUqxUSkWnizN+7EQrqZewevdSyrTSywe8=;
 b=owGbwMvMwCH2Zztz45IFPbcYT6slMWRrBrsv2f2PScOo0fs7K49BDL+D/odFC+VDkxkuMy5dd
 pDbl8mmo5OFQYyDwVBMkWWBxyynKe2zmLZ+2nkNZg4rE8gQYZnKzJzSPL2KUofMvJLUHL3k/FwG
 Lk4BmKqFixj+p1lJ5O3Jnyjzxv3nQckj2156fb1z/Fp1u8dStf1b7DR6pzMy9L71MXdTCJwqe0O
 nOyNi5w3Vf6bfrCumTRXuKCuT/1rOAgA=
X-Developer-Key: i=yilun.xu@linux.intel.com; a=openpgp;
 fpr=A612D44FA98BA699FECC642BE2C8D72186AC3949

Hi,

v6 got reviewed by multiple TDX developers/reviewers. Most changes are
small nits and minor tweaks to the changelog. Patch 4 has only 1 RB but
I think it already gets good reviews, all others have 2+ RBs. A new
documentation patch (Patch 7) is added according to Dave's comment.

So Dave, please help take a look.

== Changes ==

The latest TDX module ABI spec renamed the SEAMCALL leaf TDX.EXT.MEM.ADD
to TDX.SYS.MEM.ADD. The extensions initialization flow remains
unchanged. This is part of the effort to use the leaf as a generic
interface for the host to add memory to the TDX module. To date, the
extensions are still the only users, no other usage is revealed in spec.
So no functional change in this version, only renaming.

Dave points out that this series introduces new "add-on features" which
is used to refer to DPAMT. But DPAMT is very different from these new
features. Exclude DPAMT from the "add-on" terminology to make it easier
to refer to both. Another point from Dave is that the DPAMT also helps
save PAMT memory if extension memory is not allocated. The DPAMT
documentation needs update to reflect that. Gather these documentation
changes in a new patch.

Recent tip tree work aims for smaller patches and shorter changelogs.
Most of the review comments follow this direction. We've made good
progress to shorten changelog. The Patch 3 is still large given the
complexity of the memory adding flow. Maybe we could split it into 2,
one allocates memory and populates the HPA_LIST_INFO, another uses
SEAMCALL to add the memory. But the population & adding are in the same
loop so the split doesn't seem clear. To me, it is not beneficial enough
to make the splitting and ask all reviewers to start over again.

v6: https://lore.kernel.org/r/20261202-tdx-module-ext-v6-0-f6d8510fe498@linux.intel.com

v5: https://lore.kernel.org/all/20261111-tdx-module-ext-v5-0-c74f764abc3d@linux.intel.com/

v4: https://lore.kernel.org/r/20261013-tdx-module-ext-v4-0-de5ffac65470@linux.intel.com

v3: https://lore.kernel.org/r/20261006-tdx-module-ext-v3-0-db52cb05b918@linux.intel.com

v2: https://lore.kernel.org/all/20260915102658.713079-1-yilun.xu@linux.intel.com/

v1: https://lore.kernel.org/all/20260821032920.256225-1-yilun.xu@linux.intel.com/

Quoting v2: https://lore.kernel.org/lkml/20260618081355.3253581-1-yilun.xu@linux.intel.com/

Quoting v1: https://lore.kernel.org/all/20260522034128.3144354-1-yilun.xu@linux.intel.com/

== Overview ==

To date, SEAMCALL execution must either complete quickly to avoid
stalling the host, or yield quickly at pre-defined interrupt
checkpoints. This is acceptable for the existing SEAMCALL leafs,
which perform simple, bounded operations.

However, some new features such as attestation and TD migration require
higher level security protocols inside the TDX module, which cannot fit
within that constraint. TDX solves this by making those operations
inherently preemptible and resumable like OS tasks. TDX provides a
separate SEAMCALL execution environment - the TDX module extensions -
for those operations.

This capability allows for higher-level SEAMCALL ABI design - like
"create a DICE-based attestation quote". Several new features, such as
DICE-based attestation, TDISP and TD migration, use SEAMCALL leafs
backed by the TDX module extensions.

The TDX module extensions need memory for their execution environment
to serve these SEAMCALL leafs, so they need extra setup steps during TDX
module initialization. The bulk of this series implements these setup
steps.

At runtime, the host invokes these SEAMCALL leafs just as normal ones -
if interrupted, simply re-invoke the leaf to resume.

For more information on TDX module extensions, please refer to [1].

[1] https://lore.kernel.org/lkml/20260618081355.3253581-1-yilun.xu@linux.intel.com/

== Branch stack ==

This is based on v7.4-rc1. You can find the full branch stack at [2].
The DICE part is in the full branch as an example for extensions. But it
does not include the other DICE feedbacks.

The full branch contains:

  This series: Patch 1~7: This series, including this cover-letter.
  Use case:    Patch 8~N: The old DICE part as an example.

[2] https://github.com/intel-staging/tdx/tree/tdx-module-ext

== Test ==

We made agreement with TDX module team about some ABI changes, it
involves TDH.EXT.INIT, TDH.SYS.UPDATE.

This series is written against these unreleased changes. So we did 2
kinds of tests.

 1. Add some workaround patches in kernel then test on existing TDX
    module & real HW. See the full branch listed in "Branch stack"
    section.

 2. Customize the TDX module, mock the ABI change, run with the module
    in a simulated environment with virtual SEAM support, no real
    security in this environment.

---
Xu Yilun (7):
      x86/virt/tdx: Move TDH.SYS.CONFIG operations into a wrapper
      x86/virt/tdx: Configure add-on features on TDX module init
      x86/virt/tdx: Add extra memory to TDX module for the extensions
      x86/virt/tdx: Don't enable any add-on feature when DPAMT is on
      x86/virt/tdx: Make TDX module initialize the extensions
      x86/virt/tdx: Re-initialize the extensions on runtime TDX module update
      Documentation/x86: Align DPAMT docs with TDX module extensions

 Documentation/arch/x86/tdx.rst              |   5 +-
 arch/x86/include/asm/tdx.h                  |   1 +
 arch/x86/include/asm/tdx_global_metadata.h  |   4 +
 arch/x86/virt/vmx/tdx/tdx.h                 |   2 +
 arch/x86/virt/vmx/tdx/tdx.c                 | 235 ++++++++++++++++++++++++++--
 arch/x86/virt/vmx/tdx/tdx_global_metadata.c |  14 ++
 6 files changed, 248 insertions(+), 13 deletions(-)
---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20260916-tdx-module-ext-da1930f33c04

Best regards,
-- 
Xu Yilun <yilun.xu@linux.intel.com>

