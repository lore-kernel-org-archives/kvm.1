Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324169;
	b=qhHBNOms2rbKd/fzLyPOEkPVrf8SRhw7o0IqSxSXcbN3FOOkyn6y7qG3zJ/x7n2bfsGh
	 HgOb4sgOPXiBLiOiyKDkEzLbQXXKUgAZKptlCdNr3Yt7mlh8uliBj9+ytYEQE1FXr+HFI
	 Wsa8iaDbVqcdmfVnwffh9TAZRkB63vThsNuP/1Tzcc20XFUkrSEACVwfHUvpUbSsKKr/3
	 oVP73/6je4QOPUtTknB+3vmZ9SeJ0o96fXeVMM2g0/oIIO1HO+wg5xlToa9efg+3KU2X8
	 DdfgScgogCcToVCtrGBgUH09saZRuRlmkW2YfEt7A9p7FxZAtBeWEipGyARProcbUpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324169;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=N/qJrEAu6xPV4J93Pvimis/XGR8Enf3VrjjLMC20IN4=;
	b=SI8gyU+wW8EER7Bv2BBQ/TwatLc0+4rQ+4W2IhEU7i5qBb/i3t6XA/22Y/c1+DG0P1zO
	 sb/zgH7gt5Tw7hGV4U+Du8am5G4ODKlNyqBjJANh/Aq12OgEIYAW3J4OTK0NTB0uIXCsQ
	 7DGS6zicI1vg04DmlVG1PxpQBKOdg1zu80GXZAlREPOnTFkCCn9lAEmdfuLYNIkI5AtQZ
	 hrfmFHNhNfzRJXv7el01RfuBckAI/p5EwoMLFNtdGMwQh/uvz25ni6ztAnjqkSKB8hGfR
	 TvQ5DYOZcqaNLvZhXrCnxxCdX5yqZ/RIju797fwZwYWawdhjKjbCKVbMGJdSL0OxnbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FnlUHX1w;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8FEE606A32C;
	Tue, 15 Dec 2026 08:42:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8FEE606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FnlUHX1w
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797324169; x=1828860169;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=N/qJrEAu6xPV4J93Pvimis/XGR8Enf3VrjjLMC20IN4=;
  b=FnlUHX1w0HJpxYqOLI000yNS1YRTVHo6nn1DcJ/Qs9WuvH49/und8OrM
   Av07M3QaKKTafNR////tpxpy8kJbLW/1T/9fOTNBEF44L17ZslOamwwVc
   3+EX26hnjesWZreeIn+yDD/OARTmjtHVFU1PoNFwY8oGKqoOqd7Z/U0ff
   kXgn6+CWm7BXnMRSYaVA/SY5FiStmJwq/iMD1m+VFNveT+WmzKsVru225
   iGzpRcdDWsr38O6eoaQZuGyVWBeK0rRtNvx/6KnLWfzSBwHforEAFI+nt
   6Egv4sPB9M0f4c9bREk2yETa/Wy4t6dOm13egZfrS7GvbGcX0HPrTQydX
   w==;
X-CSE-ConnectionGUID: uFiDw9V6Qnu6Y94/c/DyDA==
X-CSE-MsgGUID: r6d7qk3JQ0eI0TREawbMZQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6402685"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6402685"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 00:42:46 -0800
X-CSE-ConnectionGUID: qzvDAyp+Q5GWH/2g+yPN0Q==
X-CSE-MsgGUID: KLMkXtGPQjKivGlqxC0dSA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="17088236"
Received: from yzhao56-desk.sh.intel.com ([10.239.47.61])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 00:42:42 -0800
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
Subject: [RFC PATCH 4/7] KVM: guest_memfd: Add feature "2MB private memory allocation from buddy"
Date: Tue, 15 Dec 2026 16:00:52 +0800
Message-ID: <20261215080052.737562-1-yan.y.zhao@intel.com>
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

Introduce a gmem feature "2MB private memory allocation from buddy", which
allows guest_memfd to allocate memory from the buddy for private memory in
2MB granularity. The feature is disabled by default and currently does not
support the gmem flag GUEST_MEMFD_FLAG_MMAP. This is for testing huge page
support for guest private memory.

When a gmem inode does not support mmap() and its size is 2MB-aligned, set
the gmem inode's page_order to PMD order. So, kvm_gmem_get_folio() can
always allocate folios of the gmem_inode's page_order, purposely disabling
fallback to 4KB allocations.

Currently, mmap() is not supported by this feature, so shared memory will
be allocated from a different backend. Therefore, folio splitting/merging
is not necessary upon memory attribute conversions.

Memory fragmentation is avoided by:
1. Always allocating 2MB folios with no fallback to 4KB.

2. Private-to-shared conversions just zap KVM private mappings without
   splitting the backend huge folios. i.e., private-to-shared conversions
   do not split or remove the backend huge folios from the page cache after
   converting all or part of the memory range to shared. For example, after
   converting 4KB memory from private to shared, the 2MB folio remains in
   the page cache. The 4KB range is just unmapped from KVM private mapping,
   and its shared memory is allocated from another backend. Then after the
   4KB range is later converted back to private, private memory can still
   use the original 2MB folio. The drawback is that there is double memory
   consumption.

3. Disallow punch hole operations which are misaligned with the
   gmem_inode's page_order to avoid folio splitting or over-truncation when
   a huge folio is not dirty (e.g., read-only slots do not mark the backend
   folio dirty).

Signed-off-by: Yan Zhao <yan.y.zhao@intel.com>
---
 virt/kvm/guest_memfd.c | 54 +++++++++++++++++++++++++++++++++---------
 1 file changed, 43 insertions(+), 11 deletions(-)

diff --git a/virt/kvm/guest_memfd.c b/virt/kvm/guest_memfd.c
index dc674e2d82c3..6cbc2450b548 100644
--- a/virt/kvm/guest_memfd.c
+++ b/virt/kvm/guest_memfd.c
@@ -13,6 +13,11 @@
 #include "kvm_mm.h"
 #include "guest_memfd.h"
 
+/*
+ * Allow guest_memfd to allocate 2MB folios from buddy for private memory.
+ * Testing purpose only for guest private memory's huge page support.
+ */
+static bool gmem_huge_private_mem_from_buddy;
 static struct vfsmount *kvm_gmem_mnt;
 
 /*
@@ -154,10 +159,12 @@ static struct folio *__kvm_gmem_get_folio(struct address_space *mapping,
  *
  * Always allocates folios of gmem_inode's page_order with no falling back to
  * allocate folios of order lower than the gmem_inode's page_order.
+ *
+ * gi->page_order is 0 by default and is set to PMD order only when the gmem
+ * inode allows huge page allocation from buddy for private memory.
  */
 static struct folio *kvm_gmem_get_folio(struct inode *inode, pgoff_t index)
 {
-	/* TODO: Support huge pages. */
 	struct address_space *mapping = inode->i_mapping;
 	struct gmem_inode *gi = GMEM_I(inode);
 	int order = gi->page_order;
@@ -179,16 +186,6 @@ static struct folio *kvm_gmem_get_folio(struct inode *inode, pgoff_t index)
 	folio = __kvm_gmem_get_folio(mapping, aligned_index, order, policy);
 
 	mpol_cond_put(policy);
-
-	/*
-	 * External interfaces like kvm_gmem_get_pfn() support dealing
-	 * with hugepages to a degree, but internally, guest_memfd currently
-	 * assumes that all folios are order-0 and handling would need
-	 * to be updated for anything otherwise (e.g. page-clearing
-	 * operations).
-	 */
-	WARN_ON_ONCE(!IS_ERR(folio) && folio_order(folio));
-
 	return folio;
 }
 
@@ -283,6 +280,8 @@ static long kvm_gmem_punch_hole(struct inode *inode, loff_t offset, loff_t len)
 	pgoff_t end = (offset + len) >> PAGE_SHIFT;
 
 	/*
+	 * gi->page_order is 0 by default and is set to PMD order only when the
+	 * gmem inode allows huge page allocation from buddy for private memory.
 	 * Disallow misaligned requests to avoid splitting folios.
 	 */
 	if (!IS_ALIGNED(offset, PAGE_SIZE << gi->page_order) ||
@@ -933,6 +932,38 @@ bool __weak kvm_arch_supports_gmem_init_shared(struct kvm *kvm)
 	return true;
 }
 
+/*
+ * Enable a gmem inode to allocate 2MB folios from buddy for private memory.
+ * It currently does not support mmap() to avoid folio splitting/merging.
+ *
+ * It requires the gmem inode size to be 2MB-aligned, so by setting the gmem
+ * inode's page_order to PMD order, later kvm_gmem_get_folio() can always
+ * allocate folios of the gmem_inode's page_order with no fallback to 4KB folios.
+ *
+ * After private-to-shared conversions, 2MB folios from buddy in the gmem inode
+ * remain in filemap. No splitting occurs on the 2MB folios after they are
+ * partially unmapped from the private page table.
+ *
+ * Punch hole operations with non-2MB-aligned offset/len will be rejected to
+ * avoid folio splitting.
+ */
+static void kvm_gmem_inode_huge_page_from_buddy(struct inode *inode)
+{
+	struct gmem_inode *gi = GMEM_I(inode);
+
+	if (!gmem_huge_private_mem_from_buddy)
+		return;
+
+	if (kvm_gmem_supports_mmap(inode))
+		return;
+
+	if (!IS_ALIGNED(inode->i_size, PAGE_SIZE << PMD_ORDER))
+		return;
+
+	gi->page_order = PMD_ORDER;
+	mapping_set_large_folios(inode->i_mapping);
+}
+
 static int kvm_gmem_init_inode(struct inode *inode, loff_t size, u64 flags)
 {
 	struct gmem_inode *gi = GMEM_I(inode);
@@ -976,6 +1007,7 @@ static int kvm_gmem_init_inode(struct inode *inode, loff_t size, u64 flags)
 	r = mas_store_gfp(&mas, xa_mk_value(attrs), GFP_KERNEL);
 	filemap_invalidate_unlock(inode->i_mapping);
 
+	kvm_gmem_inode_huge_page_from_buddy(inode);
 	return r;
 }
 
-- 
2.50.1

