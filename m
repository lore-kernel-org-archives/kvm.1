Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797871265;
	b=qWgeLkyDSCYCgGqdUwItwMM4+ZyMXmT0mZpWp2sACjP1iI9JeTyZJvVLGa2dtyJ7q+mw
	 Wf3j+4rfiV83rXJEz9uG5CFiJfsZ0motgM7eHvNuw6FmrrTKOnP8zL6kW5ohZouoZPLH4
	 xnEHVHOXPYJ2RhnF5FkSPOWmkPYy866NqpG4/yG+yegy4JmDubUyR4wvIGY7/kFMQEgtC
	 K/ChfjyyLz9FZVfvuwGt4Ykl4DbCMKLt6fPomv1NKZFsmdv5SHNeX41askXCsHP0yWvty
	 Yysz9ysszhbLiOPNlIih+zyYdA+tYILtWZ9uY3fVNPwjbyQaY8d36XC7vpI8vWTSbmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871265;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=f9G8oOo6iL71DK4TbjYbZFxfeanItVpMv8s9K52X+U4=;
	b=oN1JcostpEVcykrhdZpZt+UUl6qSH6lV/s6wNkeBdxZW6obKrD8d0xbeNRrS+4LmrCXw
	 C5ZQeJi6ePdoTRLuxm4ErmzYifH/pzm/fAEUU7qUUEFsBanUfIzo0TUb11TaLKlnCUHCF
	 kAqi8/wEos1EgQjWo2Wif6mvimmuQ3ltQ0nx33SMAn7b3RxDihl8vbqjgLFXKICt0AGm3
	 nKxNPA8I8i1cBqqdbglkHINQQUak9pJ8SfMIiOQJn5CZdORtPHVbrGKPDQw/gLb2X6527
	 ozLZN13Op8S4X+mX25NVR4o5iqyELBmER4wkK8CWRRYmtWxBJjq4oBDUOky8ebGJU8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=e2r96jy+;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8861606A337;
	Mon, 21 Dec 2026 16:41:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8861606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=e2r96jy+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797871265; x=1829407265;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=f9G8oOo6iL71DK4TbjYbZFxfeanItVpMv8s9K52X+U4=;
  b=e2r96jy+V2UBYWbxphtSe4lqhgQkUjBLRiDVoBaxYy1274q6oSMoYVT1
   Uat/idzDi56DjIoXU18CAm+ly07MoXQiwfUNU0sZsPDUqaT8fDeELKVno
   H+d6DJca1AxVDV3OYNP51WP9XpIzenVeqzptFa+qJUDaEFFjkAtx6HL8i
   5HlAV1ud3ZHEQ5vEW7wiD51XwgiMhNm8m09z+jzHX3t5C6fBw4rGxWJIw
   1KQPg0o8XSDNCgELrjdIohBOdfNc9yIn9/zXpmZ0EtkVKnaa6MBcxiI8v
   Ccub+TXUL1G7UuSaBpmICMjcHqkGsoHrQJCaIJIyD8TsoHTCxVzvM4Y94
   w==;
X-CSE-ConnectionGUID: 3/UXjAH3TRu6yjvkF8RMXw==
X-CSE-MsgGUID: KMf1NemxR2in5rN9JHeh2w==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6967041"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6967041"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 08:41:05 -0800
X-CSE-ConnectionGUID: lRGZBRNUReKnM5oJr6rXjg==
X-CSE-MsgGUID: Hs9CFOFKSpKRDjJ6GNZdpA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="20483176"
Received: from yilunxu-optiplex-7050.sh.intel.com (HELO [127.0.1.1]) ([10.239.47.46])
  by fmviesa011.fm.intel.com with ESMTP; 21 Dec 2026 08:41:00 -0800
From: Xu Yilun <yilun.xu@linux.intel.com>
Date: Tue, 22 Dec 2026 00:26:17 +0800
Subject: [PATCH v7 7/7] Documentation/x86: Align DPAMT docs with TDX module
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
Message-Id: <20261222-tdx-module-ext-v7-7-712075981c3c@linux.intel.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1960;
 i=yilun.xu@linux.intel.com; h=from:subject:message-id;
 bh=aFcO3RwyfXpM8vgpoxStmC2cwgziB9ONoC34WtN8KaU=;
 b=owGbwMvMwCH2Zztz45IFPbcYT6slMWRrBnsmJ6TOSNwQ829ewJZ/O9Uak8X6P2lq3NbtTG8tX
 TPrzXrRjk4WBjEOBkMxRZYFHrOcprTPYtr6aec1mDmsTCBDhGUqM3NK8/QqSh0y80pSc/SS83MZ
 uDgFYKr6WhkZFp1/tUfuGct2YS7TxUxx08w3vPU6Pv3KXa2XtRatu1f/T2b4Z1aYMe9f1pJJPAJ
 boy5tlzepK89o3CX25Z9FNltykUEEGwA=
X-Developer-Key: i=yilun.xu@linux.intel.com; a=openpgp;
 fpr=A612D44FA98BA699FECC642BE2C8D72186AC3949

The changes for TDX module extensions indicate more "add-on features" to
come. This makes some DPAMT docs no longer accurate:

- The docs currently identify DPAMT as an add-on feature, but it is
  configured differently from other new add-ons. To easily refer to
  both, exclude DPAMT from the "add-on" terminology.

- Some add-on features consume extension memory or metadata pages that
  require PAMT backing. DPAMT also saves memory when these features are
  not in use. Since add-ons can't be configured by users yet, don't list
  them in docs, just make the current description more accurate.

Signed-off-by: Xu Yilun <yilun.xu@linux.intel.com>
---
One of my local versions is:

 ... This reduces the amount of memory that TDX consumes while TDs or
 some add-on features are not in use.

It explicitly states we can switch off add-ons to save memory. But this
doesn't help users on how to do it. In fact, they can't, so I dropped
this version.

v7:
 - A new patch (Dave)
---
 Documentation/arch/x86/tdx.rst | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/Documentation/arch/x86/tdx.rst b/Documentation/arch/x86/tdx.rst
index a36ea2bd4301..0f9f25aa978f 100644
--- a/Documentation/arch/x86/tdx.rst
+++ b/Documentation/arch/x86/tdx.rst
@@ -209,9 +209,10 @@ for it is allocated by the VMM, consumes up to about 0.4% of system
 memory and needs to be supplied to the TDX module when the TDX module is
 first loaded.
 
-Dynamic PAMT is an add-on feature that allows a VMM to dynamically
+Dynamic PAMT is a TDX module feature that allows a VMM to dynamically
 allocate the part of the PAMT which tracks 4KB pages. This reduces the
-amount of memory that TDX consumes while TDs are not in use.
+amount of memory that TDX consumes when fewer pages are actually tracked
+by the TDX module, such as when TDs are not in use.
 
 When Dynamic PAMT is in use, dmesg shows it like::
 

-- 
2.25.1

