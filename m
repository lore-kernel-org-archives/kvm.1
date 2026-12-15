Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324159;
	b=MeGsvgEWQboTrPJeq9GsHTVpDGMKNysiESKL1MsqAtGzfIcZIC5LJAAXR1P3ukxMOyUj
	 9ZQsHDx9ASDdRovuRv5QTKR276UUdb0mDkF7lmQtQjDHO0X7njrvGF/pk05mXmt/5+S/f
	 cNX/h+d8bIafCp57SlumhdvhqmdmX96YXijCBUiEKAynaolSDGNQVbI8dnk1Eaa9t7MRy
	 4oMV3FRusq6FV1XpCDbvFqY4sbS3k1pFPHzLOnZkhd6zYLxW1zXQHGgH9g/G6Napb5R6b
	 ORtatdo7JnRj0qqPCE+HBT26J6lIkGnT+URiZuTBajJ+yYGLFMfoQGN+PTFYseGOcXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324159;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xc0Q0JCWj2BdCLXimqu/+QIZnFU5qyJdtAcGO5LrJ50=;
	b=zZ2LiDPW3bbUq44Y36UIibl6ioPtQCFtavgvC6jA6OF/iB/mFG/6hiXvel7HJy+GFXOI
	 en0kQ0i9PQaDcEFqbVeHlmqENjdkxaMrn1BY8+lY+qzm+T2IC4KFTRVayFsGMoW7VADBu
	 Rnwhghdnjga5zZ3cGIQPgWm+ASYcNHUn5PvdaZAmii6CBjIXiOUj/n+P5cyN0Jy/bY+dT
	 DuZnVyMgSdVBb/yHgoXhvIiJuNjc8DFN6o60MUyYuIkEf/58YcX33gr5RREgvO2YD+9Wj
	 ED5KVRBk8D1vIOU91LMu1mynrWC+lMzgv6jpqQfhg45SeejCTgdMDre2XSWSHcqDMYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ExINEq0A;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87F32606A69F;
	Tue, 15 Dec 2026 08:42:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87F32606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ExINEq0A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797324158; x=1828860158;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=xc0Q0JCWj2BdCLXimqu/+QIZnFU5qyJdtAcGO5LrJ50=;
  b=ExINEq0Awy8Kbwq/OF2y4BlBZbEQmwp0uS+TJXF7nfc8bQhn+vA0jkZg
   8qG9BD2htKECUjm4mgGFM4gt0OGZuf0KXy9M9jYKe1VITu4AVAb6XMheL
   m1EG3rLay0zm//sQY0TXHrHmysHX1agbg7udFDdrdICSzE79o1yVYopPX
   eRal2VQAywyrQnyWj0fkMvSm+nBa2YkLY+SnPnMpjrO14xgI4p7mnnqdx
   RcDcAF1irPDm5RAByDd+0Jz1ysxHPAu5I9Jfqm8JUetjm8pLG2GvNxWFe
   6+q6wNGMdJ4a5ugx7gwtEF9ptp+IVaI5fl9rGs9vox6xxZqMtFSuMSh1w
   g==;
X-CSE-ConnectionGUID: kvHYqlmdQ7+uLKS3YP026w==
X-CSE-MsgGUID: 02Y4QidyQbCgbmlPkqVhhA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6402650"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6402650"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 00:42:33 -0800
X-CSE-ConnectionGUID: aNUyoW6xRkeicPkXnZ3N3Q==
X-CSE-MsgGUID: 3BJfgk2/Tzeu+iRF6hQIBA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="17088218"
Received: from yzhao56-desk.sh.intel.com ([10.239.47.61])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 00:42:28 -0800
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
Subject: [RFC PATCH 3/7] KVM: guest_memfd: Reject non-folio-size aligned punch hole
Date: Tue, 15 Dec 2026 16:00:39 +0800
Message-ID: <20261215080039.737545-1-yan.y.zhao@intel.com>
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

guest_memfd always allocates folios of the gmem_inode's page_order (which
defaults to 0).

Disallow punch hole operations that are misaligned with the gmem_inode's
page_order to avoid folio splitting or over-truncation when the folio is
not dirty.

No functional changes expected.
Signed-off-by: Yan Zhao <yan.y.zhao@intel.com>
---
 virt/kvm/guest_memfd.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/virt/kvm/guest_memfd.c b/virt/kvm/guest_memfd.c
index b855b8d4733f..dc674e2d82c3 100644
--- a/virt/kvm/guest_memfd.c
+++ b/virt/kvm/guest_memfd.c
@@ -278,9 +278,16 @@ static void kvm_gmem_invalidate_end(struct inode *inode, pgoff_t start,
 static long kvm_gmem_punch_hole(struct inode *inode, loff_t offset, loff_t len)
 {
 	enum kvm_gfn_range_filter filter = kvm_gmem_get_all_gfns_filter(inode);
+	struct gmem_inode *gi = GMEM_I(inode);
 	pgoff_t start = offset >> PAGE_SHIFT;
 	pgoff_t end = (offset + len) >> PAGE_SHIFT;
 
+	/*
+	 * Disallow misaligned requests to avoid splitting folios.
+	 */
+	if (!IS_ALIGNED(offset, PAGE_SIZE << gi->page_order) ||
+	    !IS_ALIGNED(len, PAGE_SIZE << gi->page_order))
+		return -EOPNOTSUPP;
 	/*
 	 * Bindings must be stable across invalidation to ensure the start+end
 	 * are balanced.
-- 
2.50.1

