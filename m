Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911193;
	b=q9HTRSCQKjqpfQ2WKnYuo6ipkKrfWSn/QpVvZcaTdH7TTI0LRhPUHCTUxjOqbJS/HVit
	 2yNKFn6yUPRNIwyfq91oJcmA0AbquN1ses+hswsU/BwW2HlJO37A6c57MyfgzWy5ugWd1
	 Ln5crdiLBWhOIyVuXvswT7ApDCWvv3puRrmYWR+LbZ3MtCb37uzkvaadIJ0nfH6NlpaYX
	 y1HrKDut1B/bw6XB4wCdh4IQFhrr1rLHK5VhO8vQA6wxpLwnz6oEzfnxF7eH0WLp5z2A5
	 ugf0RvSl0fWx3+lpFLFgYZ7VjfTaUtsi+FoIueFNFlyOBiU137LBwuyMNojNfXKAQ4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911193;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=20/I2hGx5DuFUry6T4e2y4C++a/C6VHJNiCd54HW600=;
	b=PJnUAnEcyBWDuZ3Z5dbcTebgiOop+lVVaytl3kRorl/2avJ/KI3ckydszlUKg0dvkCZD
	 Qg7ODOgigKxwz9i3sRcZ4iyFohEf3KWnV55bT3GZdQfoq6xtARono2kut1mREXLjRaSuc
	 MAjYf9hQJ2lkk2V+N5dDg4mudeqyEvQ3As2xrVPVid4LC+Gx7yJGrJ1nGeYEGbmbqCOoO
	 ys/4XwgGyOnse35ZIZGQLI9PKveawG2yq4ERfbbUnI2E5g5IVGNuS4eCB9ag8AOZkd0R2
	 dodVAvJEfalzf0ltH3O1WNotlkP9QxC7yS0tJqFTsO2h+22K5eogpYxuCxxel3c19Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R4BXKl3s;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D9A4606A681;
	Thu, 10 Dec 2026 13:59:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D9A4606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R4BXKl3s
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796911194; x=1828447194;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=20/I2hGx5DuFUry6T4e2y4C++a/C6VHJNiCd54HW600=;
  b=R4BXKl3sNeWs+U/tOUYzf6CJrk1ou6FJxVUDUMGJoH5Bsu6+b7X/gykY
   kHlM3oB9davQM8fm7WUuSpTLoNpdj8yxrbHS87YRYRVrcGixM46BNbVMz
   B9Izegd5sFsc2HwA2SBa9nEBRPUDnfJgRc9M5E4uBTcvPMOGK5sTpxzF0
   Aph5XIAAZB2Vm1WuPC1B6HtAa5rryFNRgnev/PJhpFI5hpLMbZzBAg0IL
   m7+nw8YoMFIaiUvRWZ0uH0BBQpNJ074Y7Sdgrsh6Xi9/QWgutLnL09TJ3
   LB8Ja4v4L00XGNLUDFv0JXoVnaBUQgHaGRORFbpLh9f+7/evtl+PXb5ol
   A==;
X-CSE-ConnectionGUID: 5b+BerbjRvGJcZiaBEpIHA==
X-CSE-MsgGUID: TLh+t6F4QiGnYR4wLirDlQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5801647"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5801647"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 05:59:53 -0800
X-CSE-ConnectionGUID: p1+zNraVQXK7eV8/oP+Txg==
X-CSE-MsgGUID: L02xicB3TheXnAfKLTUjxQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15480417"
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
Subject: [PATCH v6 2/9] x86/tdx/seamldr: Add helper for module limit
Date: Thu, 10 Dec 2026 05:56:47 -0800
Message-ID: <20261210135704.43196-3-chao.gao@intel.com>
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

Right now, the module limit is constant and fixed in the P-SEAMLDR ABI.
It will soon be more dynamic and not defined by the ABI directly.

Create a helper function for the limit. It is dirt simple for now but
will be more complicated later.

Signed-off-by: Dave Hansen <dave.hansen@linux.intel.com>
Signed-off-by: Chao Gao <chao.gao@intel.com>
---
Changes from Dave's bigseamldr branch:
- chao: fix the struct name in the comment
---
 arch/x86/virt/vmx/tdx/seamldr.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/arch/x86/virt/vmx/tdx/seamldr.c b/arch/x86/virt/vmx/tdx/seamldr.c
index 9c04f1bd876e..a7cfdc873e9e 100644
--- a/arch/x86/virt/vmx/tdx/seamldr.c
+++ b/arch/x86/virt/vmx/tdx/seamldr.c
@@ -62,6 +62,16 @@ struct seamldr_alloc {
 	struct seamldr_params	root;
 } __packed;
 
+/*
+ * How many pages can a single 'struct seamldr_alloc' reference?
+ * This limits the largest loadable TDX module. It is a hard limit
+ * inherent in the P-SEAMLDR ABI.
+ */
+static int seamldr_module_pages_limit(void)
+{
+	return SEAMLDR_MAX_NR_MODULE_PAGES;
+}
+
 /*
  * Serialize P-SEAMLDR calls since the hardware only allows a single CPU to
  * interact with P-SEAMLDR simultaneously. Use raw version as the calls can
@@ -197,7 +207,7 @@ static int init_seamldr_params(struct seamldr_alloc *sl_alloc,
 		return -EINVAL;
 
 	if (header->sigstruct_nr_pages > SEAMLDR_MAX_NR_SIG_PAGES ||
-	    header->module_nr_pages    > SEAMLDR_MAX_NR_MODULE_PAGES)
+	    header->module_nr_pages    > seamldr_module_pages_limit())
 		return -EINVAL;
 
 	if (memcmp(header->signature, "TDX-BLOB", sizeof(header->signature)))
-- 
2.52.0

