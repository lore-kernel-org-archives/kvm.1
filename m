Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324000;
	b=WrOw40zgWzlwIjUzIOF0PRHHpSYDKFasBrr65W+tJu34NMKAmU6RYUO15FqtyxYNZ9dV
	 T6/NQ3enqQ4wyzcpm9j8vrAlVxn/F3jHZQogq7TQbvkapnuIG2c4Va0YTnJAJ7G8fk2/2
	 OxYTGxERlwKS4/EylCT0A1F/LVuollj6GPTkUUihk/15Ni0LvcvKdhxTlA5gthPHjhVn2
	 quIYWcA2MM8hwd6oe+CvhgQt1LFgsvSrwzd/tVuyWC+hPPklVB+8ioaROHeanRzXoT2Io
	 NIZI46gcBPUqXMJOB8xeZxXrO+krFNA/KAXTEADqqFNhqP015rMXECLs1+cuEI5708g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324000;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=0uoDLqFdTHavGQrONMRqMmdZdzRZwoAmsfFbfhReQEw=;
	b=utXGDxlX8NlShRCrBqM3BiqtDwc+yakVkHJgnLrzacJrh2ELa+4VyA0uYZ5PkaKtLELm
	 9eFqfbR9Hb1rDL072l559wrQZ3mx1y0mThA8fw57y/y6jBQT4OXsJiEwJDnzm6lDbeGXk
	 OobjMqLr9ZklUXa6j4oe5tcVV/MnuxF0ohCK+XiaxLq77X2rv12EixLFD7h8CEWV4aWP/
	 dUGmN3eNtLnhil6kggYHtDmdu1MEFt0LwedLz8Q2ztjAfx7lRtwXg3lXqpbTVko5f0lDw
	 z5+VWTP6hvF32fxhhYh6+7FT+4bje9TCgSmeyOUdAuxRCvwLPf4qn++CZe8ARlnmXuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Rb6cNxT8;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADD75606A31D;
	Tue, 15 Dec 2026 08:39:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADD75606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Rb6cNxT8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797323999; x=1828859999;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=0uoDLqFdTHavGQrONMRqMmdZdzRZwoAmsfFbfhReQEw=;
  b=Rb6cNxT8H9VnnnWtdC2lBBB16G6j3V83XvH4ENpt2upfF9GqAHPrVtG1
   4dlY05IWhQSwsyZtlFvtBbaOyT0kFT1jZpxEcqPh1X16dzJjvQxIImptO
   x+klnZSY1jLBUFrNBlSSWf3wh4F9Ht7X2VvCH9UjERQFAs/jQKzbIAsCr
   RR+WhoVGjl4ZJyFnpOGT/HagNSVjVC/N6pyYR2DrI9Ahgx+wp6iKlV1CC
   msFyWqGjcvPl75A+Stru6UT67nmcBUNVy8bYAu5+TrYjq2NhYWysw0rl/
   VglhqCdYi9gMsdwR/seRFsvRHSLjJTV1iTwlTiac4qT12ozM76d41P5n6
   w==;
X-CSE-ConnectionGUID: 3MinR+J+RXu8OBTRJmk6jw==
X-CSE-MsgGUID: apOHp5otQPCPwWs489aq/w==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6244220"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6244220"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 00:39:58 -0800
X-CSE-ConnectionGUID: HiUE9BNqTUKbx5hOjWiQjA==
X-CSE-MsgGUID: bQSjMcNQSYO/r0ZLzWJnlw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="17004289"
Received: from yzhao56-desk.sh.intel.com ([10.239.47.61])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 00:39:53 -0800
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
Subject: [RFC PATCH 0/7] KVM: guest_memfd: Add buddy-based 2MB private memory allocator for TDX testing
Date: Tue, 15 Dec 2026 15:58:03 +0800
Message-ID: <20261215075803.737250-1-yan.y.zhao@intel.com>
X-Mailer: git-send-email 2.50.1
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

This is a "show and tell" series, sharing the hacked-up code we use for
testing. It is a followup to the discussion we had in the guest_memfd call
around adding a testing only huge buddy mode to gmem to help development
while we wait for the HugeTLB mode. I know Michael Roth has worked on a
huge buddy implementation in the past. This is shared just to inform the
community direction and continue the conversation.

The series introduces a "2MB private memory allocation from buddy" mode to
gmem (patch 4 provides the main implementation). This mode is for testing
purposes only. By serving as a gmem huge page allocator, it allows gmem to
allocate 2MB folios, and consequently enables testing of the TDX huge page
series.

In this mode, gmem always allocates private memory at 2MB granularity when
the gmem inode size is 2MB-aligned. To keep the implementation simple,
besides disallowing non-2MB-aligned punch hole requests, this mode
leverages out-of-place conversions. With out-of-place conversions, there is
no need for private folio split/merge logic. Upon a private-to-shared
conversion, a 2MB folio is not split and is instead retained in the gmem
inode filemap cache, even though parts of it have been unmapped from the
private page table. After a subsequent shared-to-private conversion,
merging back is also not required, and the same 2MB folio can be reused as
private memory. In this way, fragmentation can still be avoided.

Due to the use of out-of-place conversions, this mode is not enabled when a
gmem inode supports mmap.

This mode is enabled only when gmem_in_place_conversion is true, though it
currently only supports out-of-place conversions. This is because the TDX
huge page series depends on the enabling of per-gmem memory attributes.
Therefore, patch 7 provides a workaround to still allow out-of-place
conversions when both gmem_in_place_conversion and
gmem_huge_private_mem_from_buddy are true.

In summary, this "2MB private memory allocation from buddy" mode is enabled
when all of the following conditions are met:

- Userspace selects the following module parameters:
  kvm.gmem_in_place_conversion=on
  kvm.gmem_2MB_private_mem_from_buddy_for_testing=on.

- The gmem inode does not support mmap .

- The gmem inode size is 2MB-aligned.

=== Patches layout===
Patches 1-3 are preparation patches.
- Patch 1 allows explicitly specifying the folio allocation order.
- Patch 2 introduces a page_order field to gmem_inode (which defaults to 0)
  and always allocates folios of the gmem_inode's page_order.
- Patch 3 disallows punch hole operations that are misaligned with the
  gmem_inode's page_order.

Patch 4 is the main patch introducing the "2MB private memory allocation
from buddy" mode. When this mode is enabled, gmem_inode's page_order is set
to PMD_ORDER.

Patch 5 sets gmem_in_place_conversion as the prerequisite for the "2MB
private memory allocation from buddy" mode, and uses the per-gmem memory
attributes to determine the max_order returned from __kvm_gmem_get_pfn().

Patch 6 adds a module parameter to allow userspace to enable the
"2MB private memory allocation from buddy" mode, taints the kernel, and
warns that this feature is for testing purposes only.

Patch 7 is a workaround patch that allows the "2MB private memory
allocation from buddy" mode to use out-of-place conversions even when
gmem_in_place_conversion is true. To remove this workaround, the "2MB
private memory allocation from buddy" mode would need to support huge page
splitting/merging upon memory attribute conversions.

    Note for the workaround:
    This testing code has been in use for approximately one year. When it
    was originally written, there was no gmem_in_place_conversion and
    per-gmem memory attributes were selected by disabling
    vm_memory_attributes. At that time, per-gmem memory attributes and
    out-of-place conversions could coexist. The workaround to enable
    out-of-place conversions was added much later, around v13 of the gmem
    in-place conversion series, and initially simply reverted commit
    2e646bcfcf90 ("KVM: guest_memfd: Always fault from guest_memfd if
    in-place conversion is enabled"). I reworked it after the gmem call so
    it still looks like a workaround but has less impact to other in-place
    conversion users.


Yan Zhao (7):
  KVM: guest_memfd: Get folios with explicit orders
  KVM: guest_memfd: Alawys allocate folios of gmem inode's page order
  KVM: guest_memfd: Reject non-folio-size aligned punch hole
  KVM: guest_memfd: Add feature "2MB private memory allocation from
    buddy"
  KVM: guest_memfd: Update max_order when allocating huge pages from
    buddy
  KVM: guest_memfd: Add a module param to turn on 2MB private mem from
    buddy
  [WORKAROUND] KVM: guest_memfd: Allow out-of-place conversion for gmem
    buddy testing

 Documentation/virt/kvm/api.rst |   3 +-
 virt/kvm/guest_memfd.c         | 137 +++++++++++++++++++++++++++++----
 2 files changed, 124 insertions(+), 16 deletions(-)


base-commit: f03e9a4f0579f53cb258933107a4788bc67c98b5
-- 
2.50.1

