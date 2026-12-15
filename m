Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324124;
	b=aWXjnfcPyn6/CHBYW3XIqMwssBMYO2YuXOl7kesW0YlClhqDoh9s9zYbf1x5vooVCtBD
	 BvM9SqCwN/Thg2JWTgdd2LJEWruxSdm3wC6CJYeYpa4Y8/xE+gJ6qcf3S0Q4CA6tgrK61
	 tLk8dh0QhLNmBGAL/J/M3uS4/uvjkgkn38m9QVlNNLYQC+d8ct5y1E4rhBA4W/D8RudGN
	 NqrkgPj9JkPccio4xNjZl30EfX3QanrJn3kzP9jtafTkvqShB90rQEzyPo6Rp4i3jceBp
	 RJenqDLlPVExrm4WATfpttjfmRseQpP+yFO6euxJVarlWKRcn7EzGiwJtRMOEhlcoxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324124;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XZ84wJpxZ2D5g4oazdwu4YUaKwyeMZuHM/DjQhxseZE=;
	b=lhApgIb+/A7AwkSUSX8YHpBFt8SrBQnofQVEqBnLo/dWvHrtG84DDai+IWevjo4Ke+NI
	 NgEY6RJdhH9UU7EIfSMnAg9kXPPTCAlyPLQEuZHQvxHSuf7fGoyQ0nCxlyh4n4Jh4jD8k
	 t14FdKYmN9qZcx4+Qh8xo7Q1LeSDkprlYokAJ9zA1Dqx/k2F4T2EV0wVq1cXcJVlWJDYo
	 bM09q4FDocavA1jok0CvQtBz0+Ozb6l4aYRwFd5FYRBudoyF69kXMK/qKoxND+w0f+gDz
	 mPc/Ofd+uNczYN86YOG7EzXx3YA+WF+fc1pR52E5l1hNqvZgVmctgIP9w9esyHkhyag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=joxCiXr8;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27A94606A31D;
	Tue, 15 Dec 2026 08:42:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27A94606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=joxCiXr8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797324124; x=1828860124;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=XZ84wJpxZ2D5g4oazdwu4YUaKwyeMZuHM/DjQhxseZE=;
  b=joxCiXr89wuXjQFFQfF5k8MXOY8BcCIIT9pIkNUZnHo/qiJz9YcJYDgb
   5B0zWAeeTlcmeS02ovhqwDGmkclLhd3Gvr0JGFFolmxe69JHSsA3x9Bg+
   v2alUJK6UQA1hOuMe7+vtjLjYEMjimnH7XnK4YT+CoA7rfeb5K3qeW6/0
   PEvpu6mv2uAbr+3mi/5RULqRwE/60HAe3lgDY9VGfTxT8Bprb61dNlGuL
   0spyZbwAJNqPVaUeABiX4uKdXb2iD6L2hp1CfY9tNBI1pxFyKDJy1RDRs
   KyrX/P0YaVIIW1dyo8YZM4efLqjgkYT8p2PfSOJzWW7s9qQV4iE2PavLD
   w==;
X-CSE-ConnectionGUID: j5F9rGU6RWm+gqW5X8bH4w==
X-CSE-MsgGUID: J0zribcjSUWu9kHjHFJsxg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6390980"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6390980"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 00:42:03 -0800
X-CSE-ConnectionGUID: U32ElhCNQFGwIwHmH11NWw==
X-CSE-MsgGUID: 1eqWgDSRTSOFzFr9EmQ72Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="16724386"
Received: from yzhao56-desk.sh.intel.com ([10.239.47.61])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 00:41:58 -0800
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
Subject: [RFC PATCH 1/7] KVM: guest_memfd: Get folios with explicit orders
Date: Tue, 15 Dec 2026 15:59:56 +0800
Message-ID: <20261215075957.737491-1-yan.y.zhao@intel.com>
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

Instead of invoking __filemap_get_folio_mpol() which implicitly specifies
the order of folio allocation, invoke filemap_alloc_folio() to specify the
order explicitly.

This is a preparation of later huge page allocation from buddy. So that,
when a 2MB folio allocation failure, don't fall back to allocate 4KB folios
as what's done in __filemap_get_folio_mpol().

Signed-off-by: Yan Zhao <yan.y.zhao@intel.com>
---
---
 virt/kvm/guest_memfd.c | 29 ++++++++++++++++++++++++++---
 1 file changed, 26 insertions(+), 3 deletions(-)

diff --git a/virt/kvm/guest_memfd.c b/virt/kvm/guest_memfd.c
index 3e02acf88939..fae4079c1bb5 100644
--- a/virt/kvm/guest_memfd.c
+++ b/virt/kvm/guest_memfd.c
@@ -117,6 +117,29 @@ static bool kvm_gmem_range_has_attributes(struct inode *inode,
 	return true;
 }
 
+static struct folio *__kvm_gmem_get_folio(struct address_space *mapping,
+					  pgoff_t index,
+					  struct mempolicy *policy)
+{
+	const gfp_t gfp = mapping_gfp_mask(mapping);
+	struct folio *folio;
+	int err;
+
+	folio = filemap_alloc_folio(gfp, 0, policy);
+	if (!folio)
+		return ERR_PTR(-ENOMEM);
+
+	err = filemap_add_folio(mapping, folio, index, gfp);
+	if (err)
+		goto err_put;
+
+	return folio;
+
+err_put:
+	folio_put(folio);
+	return ERR_PTR(err);
+}
+
 /*
  * Returns a locked folio on success.  The caller is responsible for
  * setting the up-to-date flag before the memory is mapped into the guest.
@@ -129,6 +152,7 @@ static bool kvm_gmem_range_has_attributes(struct inode *inode,
 static struct folio *kvm_gmem_get_folio(struct inode *inode, pgoff_t index)
 {
 	/* TODO: Support huge pages. */
+	struct address_space *mapping = inode->i_mapping;
 	struct mempolicy *policy;
 	struct folio *folio;
 
@@ -141,9 +165,8 @@ static struct folio *kvm_gmem_get_folio(struct inode *inode, pgoff_t index)
 		return folio;
 
 	policy = mpol_shared_policy_lookup(&GMEM_I(inode)->policy, index);
-	folio = __filemap_get_folio_mpol(inode->i_mapping, index,
-					 FGP_LOCK | FGP_CREAT,
-					 mapping_gfp_mask(inode->i_mapping), policy);
+	folio = __kvm_gmem_get_folio(mapping, index, policy);
+
 	mpol_cond_put(policy);
 
 	/*
-- 
2.50.1

