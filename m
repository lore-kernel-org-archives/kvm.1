Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911197;
	b=coW7TXl4l3UJcNc03mOhbZVLHIJU+uisJKgU0mZ6Ona2ukp8GqMXtrEaYdabCYTAloQL
	 XEpDHAAP1lL4XeU8NhpkYDEYVHIJm9YRLdJgrGwHdqTPkMOFD86TVYfNqLh0EaniR8HEq
	 XjpT8I5AiE7KkV/WjrETvG4Ex5yk+am1XRpPruwrWLXhNKYN8KYzzfj5rpdVTd1gB7CAa
	 hNpGdgFFRlwQBb6ho3D7j9nkatEpbhe6xQvSgWMRF1i+I8vuTKJFXO1Zy35xMQxu0V3ol
	 D/+L3JQ3C+F8MKIDYZYMhCIgRqZXsfC+Brurc6i1Dr8HbwoirmzWz+xN5EmvD8/xTnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911197;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qDwofsT7VJhuKdMwDByIIm6E+JL0hZEmwttvtWnpiEA=;
	b=34eJWlb9wFPYxRcfwr3TNgkrROzGBAghXQHFIUNOCQa+mEBeBeXO/K32Q5seoYF23mqU
	 u1x3ef/cWxQFcpQVb2JzjMyGASoLO3aPDF++aLuwS+XRv9rJ76nacJJwlg109Ow2Xrzzb
	 DgTkWcIl7Htjv4sNZ6VwmKVocL3RfJYozNf8bOM7+uOwoNsLhf9XfTnDVUJF6AI15v+gr
	 xcQ9tMsAuNm2djFQamjA6DN/eksDT1J3SC3yyWqY15UmktaYBm/8E6wU3JGroycqaW4RR
	 rfiYNeIhw65CIaN5fzvD6ZEm/EtzBVF2Erf8BKE3/msAdfqZPtND44EfaL/4PV43jXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iR+gR5qg;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96620606A6BA;
	Thu, 10 Dec 2026 13:59:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96620606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iR+gR5qg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796911197; x=1828447197;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=qDwofsT7VJhuKdMwDByIIm6E+JL0hZEmwttvtWnpiEA=;
  b=iR+gR5qgZ5OSgzM+kP/S9JITlDVTnHb46tR0GPinFH3KBf2a7XvqWVil
   LAVnU8xDcWQETB3IltoQ3MTF0MyvSFTrSy3vvrQbj9D06SS63HU9EY65A
   1hOUMQPlYvAlA0wjOrI+6i1pNv3rimNqZpD7CBWHcqoFn+IMplwdraZK3
   5wZxNCA/ynhR3YA/58PRmA9jZua6Ffyrc5yKIBSSeFG6y31dPOG+hUk1Z
   kB11VdqH8s7sdMwagSBJongzvAcgi30ijlL3G8AGfCQ0pYIo8z5fV9/4+
   XbtuVPXUnydxL14yPSRvHoGMoXBgSXLfq19WLc1LEPB48RSwWame2QoHt
   Q==;
X-CSE-ConnectionGUID: ZMMPvS1JR5KwJMrnxI+NJQ==
X-CSE-MsgGUID: CAzCHx4lQO+OPBlQH42xAA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5801673"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5801673"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 05:59:56 -0800
X-CSE-ConnectionGUID: on11iOkMT4e05nHDU/Q7mQ==
X-CSE-MsgGUID: p2MUK75USCiPZnZ2Fsu9DQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15480429"
Received: from 984fee019967.jf.intel.com ([10.23.153.244])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 05:59:56 -0800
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
Subject: [PATCH v6 6/9] x86/tdx/seamldr: Comprehend tail pages in module size limit calculation
Date: Thu, 10 Dec 2026 05:56:51 -0800
Message-ID: <20261210135704.43196-7-chao.gao@intel.com>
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

Now that tail pages exist, larger TDX modules can be loaded. Comprehend
this in the module size limit calculation.

Note that SEAMLDR_ALLOC_TAIL_PAGES/nr_tails is still 0 so this has no
functional effect, yet.

Signed-off-by: Dave Hansen <dave.hansen@linux.intel.com>
Signed-off-by: Chao Gao <chao.gao@intel.com>
---
Changes from Dave's bigseamldr branch:
- chao: drop the leftover comment, fix the struct name
---
 arch/x86/virt/vmx/tdx/seamldr.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/arch/x86/virt/vmx/tdx/seamldr.c b/arch/x86/virt/vmx/tdx/seamldr.c
index f82fbae36582..b7907e7f9d1b 100644
--- a/arch/x86/virt/vmx/tdx/seamldr.c
+++ b/arch/x86/virt/vmx/tdx/seamldr.c
@@ -76,13 +76,18 @@ static_assert(sizeof(struct seamldr_tail_page)	== PAGE_SIZE);
 static_assert(PAGE_ALIGNED(sizeof(struct seamldr_alloc)));
 
 /*
- * How many pages can a single 'struct seamldr_alloc' reference?
- * This limits the largest loadable TDX module. It is a hard limit
- * inherent in the P-SEAMLDR ABI.
+ * How many pages can a single 'struct seamldr_alloc' hold? This
+ * software limit constrains the maximum loadable TDX module. It can
+ * be raised by bumping SEAMLDR_ALLOC_TAIL_PAGES.
  */
 static int seamldr_module_pages_limit(void)
 {
-	return SEAMLDR_NR_PA_ENTRIES_HEAD_PAGE;
+	int root_capacity	 = SEAMLDR_NR_PA_ENTRIES_HEAD_PAGE;
+	int single_tail_capacity = SEAMLDR_NR_PA_ENTRIES_TAIL_PAGE;
+	int nr_tails		 = SEAMLDR_ALLOC_TAIL_PAGES;
+	int total_tail_capacity  = single_tail_capacity * nr_tails;
+
+	return root_capacity + total_tail_capacity;
 }
 
 /*
-- 
2.52.0

