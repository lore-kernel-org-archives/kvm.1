Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324221;
	b=ar4se0VdyCT5WBnvDtIUHW0xTT3Akvnhq6NwNpsraOoSEDoLIezDhy+u2RqePP5XpvD6
	 Dno3WLELsrCEc2QMIZ/1gW9XclDa9Mg/2HAFkm5tZeKDGz/BDsxnoGFBnzIqzU4MxvaGg
	 QYzxkN4bZ35vNjW0GUgpQQPFW+Lxz9VYdjt0K/ccDp1DLZANumNPwjkvy53IvGYwZc8mD
	 Y1jKMaNWkYn4XmzWdHdel70V7he3IA1ygyhrk+W9dNIxiVVmDI0T99m9KBZJehVA2jZ5Q
	 /Sejn+oUzjccxTCRegQsGcmbIdwpCaM0x13JTaTW0ZrDiF8rkCZL5hBQJTu7RuicTQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324221;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lDKjOP1PEkTi8HkDnbBjQE8cB40qqnS9vDJWVEFOJM8=;
	b=Vf0r/X9gGdJjh+xJlfn6J7KM56w3GD9NuK2PC847kh5J+TvDpSRASGIu3ze1ryPxTAD4
	 wx77hHhPIOHxN5jGD1SJKjlmZagT7K0PkiH3aHHKpLATAEHOYCiA6DU7w+edk9+3G4x5p
	 kwZa0ceu/lOpFL7EF4A92OsarO3+I2zQ8QglRO4DwGkCebBF5utqjyaaDcqj66ssvU9sw
	 Nx9WAZpHhgav1oAc3hNzWWd3NA3zn9zgYWF3x73VS+UAtJ93ZDEwsxW6FBzb7ReEFrD/c
	 qxJL7Kj8qnINEDU4CC4NrEDjfzbZe4tXZjhmweJkuUiqhVs+12Cz8IP/UyjibVDDrAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BCVAJqYY;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13C5F606A31F;
	Tue, 15 Dec 2026 08:43:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13C5F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BCVAJqYY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797324221; x=1828860221;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=lDKjOP1PEkTi8HkDnbBjQE8cB40qqnS9vDJWVEFOJM8=;
  b=BCVAJqYYuTl96CfoX2YLV2efa/VXMQPhUT+DmwbxPLahF5B5jW+crTQ6
   X0j3uEKgJKRTotyWpI9Dw4GO3IkXl0OqMzNGSFB8V2SPLqilGhcWdeuIW
   p2yroOolnbxPx7h7QBP5UpLIXFNHzvHaUKrMRVoSf6ynno2OmIjKwA4J8
   IEA7/VTKJnfyTgr80Az3t3RLZctApFJntaK9gTiBcphq0hLhio2jkh0x3
   e7VZQzzFG324yrLywbrRvn9Ac3LKLNMInEkZ5IQdqwsf7/osRqt3XX92a
   1xIAS6EstEVQTgShNKoTSFcrcvAhgXZI65LOacm/tyLl7YyYob3BV35IK
   g==;
X-CSE-ConnectionGUID: C33bniXrRLuNEW1wSZROpw==
X-CSE-MsgGUID: 3/1Qdx3ERSanVDjGz80GtQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6383013"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6383013"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 00:43:40 -0800
X-CSE-ConnectionGUID: zwZygAXzQrqhQR2zR08c7A==
X-CSE-MsgGUID: YyEKHE+CTH+OUGGohuFV6A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="16716131"
Received: from yzhao56-desk.sh.intel.com ([10.239.47.61])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 00:43:35 -0800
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
Subject: [RFC PATCH 7/7] [WORKAROUND] KVM: guest_memfd: Allow out-of-place conversion for gmem buddy testing
Date: Tue, 15 Dec 2026 16:01:37 +0800
Message-ID: <20261215080137.737613-1-yan.y.zhao@intel.com>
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

Do not add the flag KVM_MEMSLOT_GMEM_ONLY to a gmem slot when both
gmem_in_place_conversion and gmem_huge_private_mem_from_buddy are true.
This allows the gmem_huge_private_mem_from_buddy mode to allocate shared
memory from a different backend even though gmem_in_place_conversion is
true.

Commit 2e646bcfcf90 ("KVM: guest_memfd: Always fault from guest_memfd if
in-place conversion is enabled") enforces in-place conversion when
gmem_in_place_conversion is true by disallowing allocating shared memory
through the specified HVA in a slot that has gmem.

For testing purposes only, the TDX huge page series uses the
gmem_huge_private_mem_from_buddy mode to serve as the gmem huge page
allocator.

The gmem_huge_private_mem_from_buddy mode is only enabled when
gmem_in_place_conversion is true. For simplicity, this mode does not split
huge folios upon private-to-shared conversions. Instead, huge private
folios are always retained in the gmem inode filemap cache without
splitting, even when parts of them are not mapped as private memory. Shared
memory is allocated through HVA from a different backend. That is, when
gmem_in_place_conversion is true, the gmem_huge_private_mem_from_buddy mode
can be enabled to leverage per-gmem memory attributes while still using
out-of-place conversions.

Signed-off-by: Yan Zhao <yan.y.zhao@intel.com>
---
This workaround can be dropped once the final hugetlb-based gmem is
available, or once the gmem huge buddy testing code supports huge folio
splitting for private-to-shared conversions.
---
 Documentation/virt/kvm/api.rst | 3 ++-
 virt/kvm/guest_memfd.c         | 3 ++-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/Documentation/virt/kvm/api.rst b/Documentation/virt/kvm/api.rst
index 03d5e1241196..f02e043f6c7d 100644
--- a/Documentation/virt/kvm/api.rst
+++ b/Documentation/virt/kvm/api.rst
@@ -6533,7 +6533,8 @@ specified via KVM_CREATE_GUEST_MEMFD.  Currently defined flags:
 When the KVM MMU performs a PFN lookup to service a guest fault, the fault will
 always be consumed from guest_memfd, regardless of whether it is a shared or a
 private fault (unless in-place conversion is disabled and the backing
-guest_memfd does not have the GUEST_MEMFD_FLAG_MMAP flag set).
+guest_memfd does not have the GUEST_MEMFD_FLAG_MMAP flag set or if the
+kvm.gmem_2MB_private_mem_from_buddy_for_testing is on).
 
 See KVM_SET_USER_MEMORY_REGION2 for additional details.
 
diff --git a/virt/kvm/guest_memfd.c b/virt/kvm/guest_memfd.c
index 5cec6cc1544f..c0712070d66f 100644
--- a/virt/kvm/guest_memfd.c
+++ b/virt/kvm/guest_memfd.c
@@ -1127,7 +1127,8 @@ int kvm_gmem_prepare_memory_region(struct kvm *kvm, struct kvm_memory_slot *slot
 	 */
 	slot->gmem.file = file;
 	slot->gmem.pgoff = offset >> PAGE_SHIFT;
-	if (gmem_in_place_conversion || kvm_gmem_supports_mmap(inode))
+	if ((gmem_in_place_conversion && !gmem_huge_private_mem_from_buddy) ||
+	    kvm_gmem_supports_mmap(inode))
 		slot->flags |= KVM_MEMSLOT_GMEM_ONLY;
 
 	/*
-- 
2.50.1

