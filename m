Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324196;
	b=s0jFc+JBMbPaL+8Oo2sU4Lsl3SzIHLorAjVJybACxfpByKLfoa/Ctt2X8A+AAZ9fZrfO
	 97dGBGYV7GYIiFhzk2Ca6gymXHaTNUhBQnItFlM25/zQDqYzz5ccY2af0uRIttB9noztE
	 FpmnkzGbxbMIfeDzNwXdELqoKx063l5wsnWpow4X3BtumgRPg2mMBssXPOmLjBOhzmaeB
	 Bc6oRD5hXfjb/uAia1T7Qc7mJ98SWYp6MMR9zeerYLvKlK9A7cSOTJmuhEuPsDN8H3OGa
	 SjsiU4mZ61OMdgGjHvi6tK2znY9dEmTUH1Q/6FOUNypWuvwjsVYPJCSiUax5Y/Sc9dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324196;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kNC/cmx6AP32hB8HoRAdEWdCBZvas5sduz/3rHkUv1Y=;
	b=OczG1H1ScxuX7vjy3GYpx21CXcqpAeRP9q7Tw2TL5gkvsq7fK4uGKRfdpgGz91tkbb8q
	 tAGAnnFfd40cEty28L5xiHEMC3ET0Ev46o/ULtazCotFviH59xUrHKP6JMHOWAvk2cmWG
	 fDa+qnDpvs3lQn73QpctMI6CQCPAqM9KPAV3jm/W66SeCTHDXUwuAJUPAnIgzpaf4n/v0
	 XdPf0OqY33t2Hi3DYMBxMYqQ0RrEA9CaOEQxUH1HQI43oZ6cQFJnBMmems9ovNFyofxoQ
	 c2paJQBhoUQ5yqGIKGieUpr8PT15QHYrro14cYbjw1OAj6oR0C7f80fq2eXRxuenSjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SwKEbsrY;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8CC6606A31D;
	Tue, 15 Dec 2026 08:43:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8CC6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SwKEbsrY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797324195; x=1828860195;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=kNC/cmx6AP32hB8HoRAdEWdCBZvas5sduz/3rHkUv1Y=;
  b=SwKEbsrYLmbv7TjQ+rRE3wcuEh1eEAZISdr39NWz0tEr/gRDMRx0mXDZ
   hOic79tSwAWgtLjp4H5Xur575opjAff1O6F5IHxcoe43js49hhtsq90mF
   N8Dq6UU+E6ftiAyz71fmWiQZWIoA0BEb8lXXlngdvo/XSDCwneyZdhmt1
   9JfWFPe1LM5KXQycs3/zDPUErxt496dBOFniwOl/3y1Lu1ETkdT/qCR4x
   yDl0HSHE7HPdPCMaXxwG91fPzW3k7izpz3hrV1Skg4xDJ6v9c1b9579VP
   G5tj971vHIwreDCa8e7dcC1VVDWcDCX2AzRafUBdZ9hNrviZkdVPJa722
   w==;
X-CSE-ConnectionGUID: vi0lkW1CTr22jDQ4/1dYKw==
X-CSE-MsgGUID: rp+nGQLES9CCEWloxPzH/A==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6490822"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6490822"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 00:43:15 -0800
X-CSE-ConnectionGUID: UKwwv4HgSCmNj9VR4sz9Aw==
X-CSE-MsgGUID: EUcYDgACT6yJuZ7E4kje/A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="17103928"
Received: from yzhao56-desk.sh.intel.com ([10.239.47.61])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 00:43:10 -0800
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
Subject: [RFC PATCH 6/7] KVM: guest_memfd: Add a module param to turn on 2MB private mem from buddy
Date: Tue, 15 Dec 2026 16:01:20 +0800
Message-ID: <20261215080120.737596-1-yan.y.zhao@intel.com>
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

Add a module parameter to allow userspace to turn on the gmem feature of
"2MB private memory allocation from buddy" on module probing.

The module parameter value is by-default off. Userspace needs to explicitly
turn on the gmem feature of "2MB private memory allocation from buddy".

With the gmem feature on, guest_memfd always allocates 2MB folios from
buddy for memory of private attribute when a gmem inode size is 2MB aligned
and the gmem inode does not support mmap().

Taint the kernel and warn that the feature is for testing purpose only.
Meanwhile, it informs userspace that non-2MB-aligned punch hole ioctls are
rejected on guest_memfd whose inode allocates 2MB private memory from
buddy.

Signed-off-by: Yan Zhao <yan.y.zhao@intel.com>
---
 virt/kvm/guest_memfd.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/virt/kvm/guest_memfd.c b/virt/kvm/guest_memfd.c
index 577e57cedfe4..5cec6cc1544f 100644
--- a/virt/kvm/guest_memfd.c
+++ b/virt/kvm/guest_memfd.c
@@ -18,6 +18,8 @@
  * Testing purpose only for guest private memory's huge page support.
  */
 static bool gmem_huge_private_mem_from_buddy;
+module_param_named(gmem_2MB_private_mem_from_buddy_for_testing,
+		   gmem_huge_private_mem_from_buddy, bool, 0444);
 static struct vfsmount *kvm_gmem_mnt;
 
 /*
@@ -1534,6 +1536,10 @@ int kvm_gmem_init(struct module *module)
 	if (gmem_huge_private_mem_from_buddy && !gmem_in_place_conversion)
 		gmem_huge_private_mem_from_buddy = false;
 
+	if (gmem_huge_private_mem_from_buddy) {
+		add_taint(TAINT_USER, LOCKDEP_STILL_OK);
+		pr_warn("guest_memfd (2MB-aligned size, no mmap) allocates private memory in 2MB granularity, rejecting non-2MB-aligned punch holes. For testing only. Kernel tainted\n");
+	}
 	return 0;
 }
 
-- 
2.50.1

