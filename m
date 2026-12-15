Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324140;
	b=AyhIwjBprrtIUVokI2ajKXiA4uA75lWQEX/u1rl0Occ5KPqJrNp3Emvec8+SLN8SSTSJ
	 qEEoG3tBzbW30evBlZUks3ROiX55SShe4SQ84sHrg8KTJwbBEH2F+kqGSTHF+LKoFRFBC
	 uV6E0TepnC8MFSBtJ/SCn1UoE+L+CU7M+AVYdCERGIqaqApImfmV+vIczNzhbJLaRfP1o
	 HN7PmcG0xzlmheuqHdYJzwtjsjorWfj9ASwoZWZEYB3drysW3wMhoKCKOPeuNTra18kfY
	 mi+AZRindfT4eyGaKx9ngE3FecLHtH7f6zA2Rt83lTYCry8lc89wUB2RfEDzIs7r9LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324140;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=B6tCEDBx40TpPSzk4+PZAri3wfAi6SQqwA+zuafglA4=;
	b=re1g2ssN3boXGVXq0EoZ0mMxie0tKbI3WuRiyQk2ZbhYr2bc20pt87D9II3JlFnIE/Hj
	 2amUOKVvoH4VOe0uIPmQZpSXzFlOLMqnevSyH2fUL7Gvs3ACYW1IzWq3gkmykn6g6Wl7M
	 SUo0zyfZtyYWDrIAEj5sVT2KidaEIaK4joptGSVmcjXo+/WpSqMeEctoFuz2UPxF2Ftlg
	 BVC3z2217L80z1skhA+HSJVsa1Zo4KjrdBI8sXlxCiHWap+ChIdmcoNvX4eh2wOKo+ObA
	 afXKq216lWVH5hUNxdTJODDNpEAOuC5bOOtieqtnqmUy6Qz11zjWagyS1rIjN4R/dgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UyPEdPkF;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1525A606A31D;
	Tue, 15 Dec 2026 08:42:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1525A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UyPEdPkF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797324140; x=1828860140;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=B6tCEDBx40TpPSzk4+PZAri3wfAi6SQqwA+zuafglA4=;
  b=UyPEdPkFJhmqY/yW3uNmqTLKpB/JZ4iJ19arRnBgjK0UHXndnjaf0q0O
   VetFTSEUz8nNC6E0oo974VddCFcCd+k7LYAOeYlPgzqNMq31MpMCvyH2E
   zyQz3dZFJ6pJI4GTHdXgdP2CNzpdLpWCxyYw9WRcfRSH9XIdNhFubkEpy
   ijS9OPyCscXUAJQSK3PoxGGdrX/CsL95TD0osP2RWJeNljzX0/XVZeYX6
   XjFym/zBmzGqHWjO9FKA+bFSDSYa0fXz9oJ1IsrYtIQrxj7MeyJ32i4fY
   wT1VcBbVNuk3OKNlT/U1usxOnn7PCZ2E99SdvUlZBq5KWNlpLPWieBzwR
   g==;
X-CSE-ConnectionGUID: LOJWtODGSNip1FfcGGmJSw==
X-CSE-MsgGUID: 1gJk6j41QTi2b/eTwtMs3w==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6365887"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6365887"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 00:42:19 -0800
X-CSE-ConnectionGUID: Pe+4KpsaS0SIdk8h5n0eGg==
X-CSE-MsgGUID: qvGGVIazTeaz4LgoceC41A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="18905198"
Received: from yzhao56-desk.sh.intel.com ([10.239.47.61])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 00:42:14 -0800
From: Yan Zhao <yan.y.zhao@intel.com>
To: seanjc@google.com,
	pbonzini@redhat.com,
	david@kernel.org
Cc: kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	x86@kernel.org,
	rick.p.edgecombe@intel.com,
	dave.hansen@intel.com,
	kas@kernel.org,
	ackerleytng@google.com,
	michael.roth@amd.com,
	tabba@google.com,
	vannapurve@google.com,
	sagis@google.com,
	vbabka@suse.cz,
	thomas.lendacky@amd.com,
	nik.borisov@suse.com,
	pgonda@google.com,
	fan.du@intel.com,
	jun.miao@intel.com,
	francescolavra.fl@gmail.com,
	jgross@suse.com,
	xiaoyao.li@intel.com,
	binbin.wu@linux.intel.com,
	chao.p.peng@intel.com,
	chao.gao@intel.com,
	yan.y.zhao@intel.com
Subject: [RFC PATCH 2/7] KVM: guest_memfd: Alawys allocate folios of gmem inode's page order
Date: Tue, 15 Dec 2026 16:00:24 +0800
Message-ID: <20261215080024.737528-1-yan.y.zhao@intel.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261215075803.737250-1-yan.y.zhao@intel.com>
References: <20261215075803.737250-1-yan.y.zhao@intel.com>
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

Always allocate folios of a gmem inode's page_order (which defaults to 0),
with no fallback to allocating folios of a lower order than the
gmem_inode's page_order.

No functional changes expected.

Signed-off-by: Yan Zhao <yan.y.zhao@intel.com>
---
 virt/kvm/guest_memfd.c | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/virt/kvm/guest_memfd.c b/virt/kvm/guest_memfd.c
index fae4079c1bb5..b855b8d4733f 100644
--- a/virt/kvm/guest_memfd.c
+++ b/virt/kvm/guest_memfd.c
@@ -43,6 +43,9 @@ struct gmem_inode {
 	 * this maple tree.
 	 */
 	struct maple_tree attributes;
+
+	/* The granularity for gmem inode to allocate folios */
+	int page_order;
 };
 
 static __always_inline struct gmem_inode *GMEM_I(struct inode *inode)
@@ -118,14 +121,14 @@ static bool kvm_gmem_range_has_attributes(struct inode *inode,
 }
 
 static struct folio *__kvm_gmem_get_folio(struct address_space *mapping,
-					  pgoff_t index,
+					  pgoff_t index, int order,
 					  struct mempolicy *policy)
 {
 	const gfp_t gfp = mapping_gfp_mask(mapping);
 	struct folio *folio;
 	int err;
 
-	folio = filemap_alloc_folio(gfp, 0, policy);
+	folio = filemap_alloc_folio(gfp, order, policy);
 	if (!folio)
 		return ERR_PTR(-ENOMEM);
 
@@ -148,12 +151,18 @@ static struct folio *__kvm_gmem_get_folio(struct address_space *mapping,
  *
  * Ignore accessed, referenced, and dirty flags.  The memory is
  * unevictable and there is no storage to write back to.
+ *
+ * Always allocates folios of gmem_inode's page_order with no falling back to
+ * allocate folios of order lower than the gmem_inode's page_order.
  */
 static struct folio *kvm_gmem_get_folio(struct inode *inode, pgoff_t index)
 {
 	/* TODO: Support huge pages. */
 	struct address_space *mapping = inode->i_mapping;
+	struct gmem_inode *gi = GMEM_I(inode);
+	int order = gi->page_order;
 	struct mempolicy *policy;
+	pgoff_t aligned_index;
 	struct folio *folio;
 
 	/*
@@ -165,7 +174,9 @@ static struct folio *kvm_gmem_get_folio(struct inode *inode, pgoff_t index)
 		return folio;
 
 	policy = mpol_shared_policy_lookup(&GMEM_I(inode)->policy, index);
-	folio = __kvm_gmem_get_folio(mapping, index, policy);
+
+	aligned_index = ALIGN_DOWN(index, 1 << order);
+	folio = __kvm_gmem_get_folio(mapping, aligned_index, order, policy);
 
 	mpol_cond_put(policy);
 
@@ -936,6 +947,7 @@ static int kvm_gmem_init_inode(struct inode *inode, loff_t size, u64 flags)
 	WARN_ON_ONCE(!mapping_unevictable(inode->i_mapping));
 
 	gi->flags = flags;
+	gi->page_order = 0;
 
 	mt_set_external_lock(&gi->attributes,
 			     &inode->i_mapping->invalidate_lock);
-- 
2.50.1

