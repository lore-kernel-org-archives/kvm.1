Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324181;
	b=XLJjgtfZelOQN2dPGcP48bXVRW6wmazuPZm0YzmVeYSHcl0uELJ8oifM6vUT08wAz4CW
	 jX+BnFlpDswJ1N83mZZwHCC5MLAx66bGXtmZ6IQ8EwbDXG/nj8I2gQTKkEHRqZ3Lr0lLj
	 fKWW8pMAhXef+l1LXjei6h9VbsKTRD1EXPbpJ/96jegrX7sh7rvwl3PYPwd4rix4FoyPG
	 Qh+ieLNa4L6V8ntr8YdhFRhBXXxpmajPuZszuxBUSaMJWvfe+6b+S5IB1/zsewZh0UnT4
	 ym+F7vijPCNwXK+yhsPIrhjKXO0sjDoIyelRgUjgTTMyCjZkZVNIzK7lc+dFQmSYJeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324181;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ln3JyUReckn6YEr6NHyP2zpkOSozf3q7aD9lKJSIg6Q=;
	b=Q6XHdTvKWOu8uWvB5tdpXti4a+cXVMNf9/7fowsJfonkewpK2Wp8wWjzzNwWEHkLHfpQ
	 oZ4eThgMN5pwu2vaJBmOApdnRgq0BgMaV+Srh5Yt557u1cMJE/6euo1uuFnnVqV7b190q
	 TbovScvA7FLKSRB4DOTHgonljZSVQKWyqLDmDyR7q8ZmXaCCnCdFiU7IvFL9AOUegN2Nj
	 p4s4uW/Bhp4ZytR8sDVsbUx+u3NJOEI3JS5J1Ugvnl938idJCrzMQuljIask7cYjdee1w
	 Mcp7IM16PFyJI669nJgxoHIOdS3WM+FaMWdzWhoGbhcewZdZho1etWRThLTOsayX13A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VH6wn+fU;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DED7606A31D;
	Tue, 15 Dec 2026 08:43:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DED7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VH6wn+fU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797324181; x=1828860181;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=Ln3JyUReckn6YEr6NHyP2zpkOSozf3q7aD9lKJSIg6Q=;
  b=VH6wn+fULcRqPhMFhrCgZoeD2IWcK7eFG7H0l2UZD6TCXuVrOvttUi2P
   6CG+Iw2wQsWR0B8vEeCTCyvFpYtwuBIFjq6y3ItsuX0jtb5dwjWFBZVAM
   s7YTNPLhT7iBMol/60oQyPbR0dvG6WvRJOqjivEaxQ66XzVxDuUUWl/C3
   SkVmVdbaweVBEKsHGwmHKNTr8wxq+I7IZ3ctA8NcDwneM/I5bfHgigG1D
   BryXnQOKtq2qfY/uzJW94rM8ovhY/CmlcN7728YfbujA0TWaecjaBg5tX
   B3C9s5u0fVfgQCAd9mWZ+NKfIhjuqnXeLKczf0nEpL8sgd8kjO6okR4KS
   g==;
X-CSE-ConnectionGUID: UwMAhYSHStmB2f7T9MLvwQ==
X-CSE-MsgGUID: 9rxB8panQgGXsoo8WfNA9A==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6490797"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6490797"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 00:43:00 -0800
X-CSE-ConnectionGUID: HofBZxq6T1a4FYDQ+FKJng==
X-CSE-MsgGUID: nZrM6hvURzGEAO006rRtAA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="17103662"
Received: from yzhao56-desk.sh.intel.com ([10.239.47.61])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 00:42:55 -0800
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
Subject: [RFC PATCH 5/7] KVM: guest_memfd: Update max_order when allocating huge pages from buddy
Date: Tue, 15 Dec 2026 16:01:05 +0800
Message-ID: <20261215080105.737579-1-yan.y.zhao@intel.com>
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

Update max_order in __kvm_gmem_get_pfn() for gmem inode that allocates huge
pages from buddy.

Enable gmem inode to allocate huge folios from buddy only if
per-guest_memfd attribute is turned on, since the per-VM memory attribute
is deprecate [1].

Since the per-guest_memfd memory attributes approach doesn't update
KVM_LPAGE_MIXED_FLAG as in kvm_arch_post_set_memory_attributes() in the
per-VM memory attributes approach during memory attribute conversions, and
also because the huge folios from buddy does not support mmap() and hence
does split/merge folios, only return max_order as huge folio order when all
the aligned huge range is private memory.

Signed-off-by: Yan Zhao <yan.y.zhao@intel.com>
Link: https://lore.kernel.org/all/aWmEegVP_A613WIr@google.com [1]
---
 virt/kvm/guest_memfd.c | 28 +++++++++++++++++++++++++++-
 1 file changed, 27 insertions(+), 1 deletion(-)

diff --git a/virt/kvm/guest_memfd.c b/virt/kvm/guest_memfd.c
index 6cbc2450b548..577e57cedfe4 100644
--- a/virt/kvm/guest_memfd.c
+++ b/virt/kvm/guest_memfd.c
@@ -1244,9 +1244,31 @@ static struct folio *__kvm_gmem_get_pfn(struct file *file,
 	}
 
 	*pfn = folio_file_pfn(folio, index);
-	if (max_order)
+
+	if (max_order) {
+		struct gmem_inode *gi = GMEM_I(file_inode(file));
+
 		*max_order = 0;
 
+		/*
+		 * When the guest_memfd inode allows huge page allocation from
+		 * buddy for private memory, it does not allow mmap() and thus
+		 * currently does not perform folio splitting/merging during
+		 * memory attribute conversion. Also since the huge page from
+		 * buddy is only enabled with per-gmem memory attributes, return
+		 * huge folio order only if all the aligned huge range is
+		 * private memory.
+		 */
+		if (gmem_huge_private_mem_from_buddy && gi->page_order) {
+			unsigned long npages = 1 << gi->page_order;
+			pgoff_t aligned_index = ALIGN_DOWN(index, npages);
+
+			if (kvm_gmem_range_has_attributes(file_inode(file),
+							  aligned_index, npages,
+							  KVM_MEMORY_ATTRIBUTE_PRIVATE))
+				*max_order = folio_order(folio);
+		}
+	}
 	return folio;
 }
 
@@ -1508,6 +1530,10 @@ int kvm_gmem_init(struct module *module)
 		kmem_cache_destroy(kvm_gmem_inode_cachep);
 		return ret;
 	}
+
+	if (gmem_huge_private_mem_from_buddy && !gmem_in_place_conversion)
+		gmem_huge_private_mem_from_buddy = false;
+
 	return 0;
 }
 
-- 
2.50.1

