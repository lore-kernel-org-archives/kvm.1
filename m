Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797863596;
	b=ULWy5YsB4N6i5So7F68v283YsNKKdi1DFHijf5AJt8CAYAUcjOeFOe5d9Bu3gNqY3WFA
	 w9YHm04GkQf628NnX0GRqXqAEchb4y1aNhUk678OgSGZmUNzGpPSKkAe0a+y8PXaczK96
	 vWIwiaUlTsXO+9rltKRQtj6vxre/HqayOVVNWq6qwniqlTiuIqAGV34Bi+FPfZxdc93UG
	 gemOpOGkcvTXIcdPLLNe7aqoiJUyUzhL14IT5lfLnlld7KRNCivKitMsVsEDEPLgl9QY5
	 Sb4u8QpbDOahs4h00k+tXrxMmbF7yH3JzUc4gO7cr2hlfmhDeNYY6TSAJmyBmBr6iaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797863596;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+ZDucQYylcdcNhNLCDk1QFRjJJXzBOPPwAUQjjRTYHk=;
	b=jVnPlG7Yy0U2DB1uXaldxD26sgarQBpirUtd1izKaT4dKWI3UE3qbGSlHtIfgAhr9UKB
	 0ZLT/P/cL9Wi58SCzxm8/7UyiJZLkRtBaEEXsbI8lBaqsbBD0qOUAK7kyfLswpzudIUZe
	 sST/ICMOEH3gMdagqcezI28Cg5J6i4LddqB8G3owOwfSxc8pGKNYd8NW2i8XPAIZL9hv6
	 h9PAau3b9EfFd6EYDL5hAcY8g1FyhPmGH7Ij0oWAiC2wzYOOC6AUgyz4y6t6EtckDw/sj
	 nrys+ummmT+B56X7KZj66EPGbwjIuVVB36kwuxq5sE21VP3PjPwH9KrxxDnogy5imLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ctX01DNz;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E25EF606A681;
	Mon, 21 Dec 2026 14:33:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E25EF606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ctX01DNz
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBUM4K1561548;
	Mon, 21 Dec 2026 14:32:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=+ZDucQYylcdcNhNLC
	Dk1QFRjJJXzBOPPwAUQjjRTYHk=; b=ctX01DNzeUTzYK02b7DH19rdpvFTfw35b
	WV1ObumVwAyrBZwT3uqDO0DFifOUjToNo5oRO3yTZBvaL0H0JxztHZQePeJSA3sZ
	ljphZ/sgBriL8gvPsr4oHdsht/kfEkqAyIJHlMPibql7pH4tWHhCmVuipaDzBcZE
	g+W7vhDpCYwU0ZvtpoNS5oEnWE8fn5LmOGiERn4pZ6XjCHSPGji8i+G9p4w1vmDg
	f1DqtMZAjvfQLjYVgUpIgjIzzh8vo2+mhHl3l0Zrkr9jX88o8CY6l4w5iAJaAkGe
	Rl6mwlkzaWt6XK6byhsFMmxicPi9sdLlNfrgmJoUz9IizoaTlRlLA==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkp5154x-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 14:32:54 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBYGqQ2602264;
	Mon, 21 Dec 2026 14:32:53 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp4mvd89b-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 14:32:53 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BLEWqIf56295752
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 14:32:52 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B13665805E;
	Mon, 21 Dec 2026 14:32:51 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 31E3B58052;
	Mon, 21 Dec 2026 14:32:43 +0000 (GMT)
Received: from Narayanas-MacBook-Pro.ibm.com (unknown [9.39.20.4])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 14:32:42 +0000 (GMT)
From: Narayana Murty N <nnmlinux@linux.ibm.com>
To: David Matlack <dmatlack@google.com>, Alex Williamson <alex@shazbot.org>
Cc: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>,
        Nathan Chancellor <nathan@kernel.org>,
        Nick Desaulniers <ndesaulniers@google.com>,
        Bill Wendling <morbo@google.com>,
        Justin Stitt <justinstitt@google.com>,
        Vipin Sharma <vipinsh@google.com>,
        Raghavendra Rao Ananta <rananta@google.com>,
        Alex Mastro <amastro@fb.com>, Sean Christopherson <seanjc@google.com>,
        Jason Gunthorpe <jgg@ziepe.ca>, Rubin Du <rubind@nvidia.com>,
        Josh Hilke <jrhilke@google.com>,
        Shivaprasad G Bhat <sbhat@linux.ibm.com>,
        Harsh Prateek Bora <harshpb@linux.ibm.com>, kvm@vger.kernel.org,
        linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-kselftest@vger.kernel.org, llvm@lists.linux.dev,
        linuxppc-dev@lists.ozlabs.org
Subject: [PATCH 07/15] vfio: selftests: Test sPAPR DMA window boundaries
Date: Mon, 21 Dec 2026 20:01:01 +0530
Message-ID: <20261221143109.90438-8-nnmlinux@linux.ibm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261221143109.90438-1-nnmlinux@linux.ibm.com>
References: <20261221143109.90438-1-nnmlinux@linux.ibm.com>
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
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzNSBTYWx0ZWRfXznRQnLSf6fxS
 FSVohIdISfap0QHZRvW5P0z6IwFBi0/WpCF8ztqlleXnvhLxElOpcWj0UN0zE5w75HSkvhW5f9Q
 nx7CGbJ559y1hSs1htqhzbIbotGoN0k=
X-Proofpoint-GUID: cr24cgEbP4cP3ktUPQpfRDpvQvtkIQBN
X-Proofpoint-ORIG-GUID: 12h_GtC1fC3JHmcLrI7r50NidXjAmED4
X-Authority-Analysis: v=2.4 cv=ccZHPXDM c=1 sm=1 tr=0 ts=6b293896 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8 a=vcwCD0fZoVfODAIRQR4A:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzNSBTYWx0ZWRfXy8GC59ysk/rK
 GWM/isaAJFJMsCn9xzzLV3rgedD48vKsGNHiq8q0h+TfkrS8gOM3d384UMRE4UtOdD+qtgSPfkJ
 nO/jUmYxUmvwRMGGYRp3LbDhSyb51jT/1O5+E8ecnUmxb8HrcSarI4NdMQOZnBSi9lRmVH7VZ7P
 BLAxJ/267WUgDDx/ivyy6k4xFM/gJhSB84S26AbSgMJllViQOSzNGGTcT1WBOWtWQHv9qeBIRMR
 jbsc24VkpEWw4PChC6hn24YGpspkFevKfeWIG9nubeZt9BQOFISLsB5W58gcGFCNOGMbwsM9b4/
 /SmvD2c/Hhz1EckiqviB2aQL0IQWWX8x3DTRTEUzb3pvomsJhWGmQtv9smnhQy8x89N1wPWsCGr
 wYxfAgFXkTyREIveSkWJM4m4uoTXlk9PU28s1eYW6eBXhT68Hts2mo1eOJiMW3cSd+mFe6xhKdm
 Q9d+ki4uZyQj0TB/l1w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 adultscore=0 impostorscore=0 priorityscore=1501
 phishscore=0 clxscore=1015 malwarescore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210035

Add vfio_spapr_ddw_test with a test for the range checks on DMA
windows: first and last address, straddling ranges, empty ranges and
invalid windows, and arithmetic overflow up to the highest IOVA.

The test only uses the header helpers, so it runs without a VFIO
device and on every architecture the VFIO selftests support.

Signed-off-by: Narayana Murty N <nnmlinux@linux.ibm.com>
---
 tools/testing/selftests/vfio/Makefile         |  1 +
 .../selftests/vfio/vfio_spapr_ddw_test.c      | 81 +++++++++++++++++++
 2 files changed, 82 insertions(+)
 create mode 100644 tools/testing/selftests/vfio/vfio_spapr_ddw_test.c

diff --git a/tools/testing/selftests/vfio/Makefile b/tools/testing/selftests/vfio/Makefile
index 0dbaed5eaa91..2eee87de1051 100644
--- a/tools/testing/selftests/vfio/Makefile
+++ b/tools/testing/selftests/vfio/Makefile
@@ -52,6 +52,7 @@ TEST_GEN_PROGS += vfio_pci_device_test
 TEST_GEN_PROGS += vfio_pci_device_init_perf_test
 TEST_GEN_PROGS += vfio_pci_driver_test
 TEST_GEN_PROGS += vfio_pci_sriov_uapi_test
+TEST_GEN_PROGS += vfio_spapr_ddw_test
 
 TEST_FILES += scripts/cleanup.sh
 TEST_FILES += scripts/lib.sh
diff --git a/tools/testing/selftests/vfio/vfio_spapr_ddw_test.c b/tools/testing/selftests/vfio/vfio_spapr_ddw_test.c
new file mode 100644
index 000000000000..f114922420ec
--- /dev/null
+++ b/tools/testing/selftests/vfio/vfio_spapr_ddw_test.c
@@ -0,0 +1,81 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Tests for the sPAPR TCE v2 IOMMU. The iova_bounds test needs neither a
+ * device nor PowerPC.
+ */
+#include <libvfio.h>
+
+#include "../kselftest_harness.h"
+
+TEST(iova_bounds)
+{
+	struct iommu_spapr_window window = {
+		.start = 0x1000,
+		.size = 0x10000,
+		.page_shift = 12,
+		.valid = true,
+	};
+	const u64 last = window.start + window.size - 1;
+
+	/* First and last bytes, and the whole window. */
+	ASSERT_TRUE(iommu_spapr_iova_inside_window(&window, window.start, 1));
+	ASSERT_TRUE(iommu_spapr_iova_inside_window(&window, last, 1));
+	ASSERT_TRUE(iommu_spapr_iova_inside_window(&window, window.start, window.size));
+
+	/* A region smaller than the window ending at the last valid address. */
+	ASSERT_TRUE(iommu_spapr_iova_inside_window(&window, last - 0xfff, 0x1000));
+
+	/* A region below the window, and one that straddles its start. */
+	ASSERT_FALSE(iommu_spapr_iova_inside_window(&window, 0, 0x1000));
+	ASSERT_FALSE(iommu_spapr_iova_inside_window(&window, window.start - 1, 2));
+
+	/* A region beyond the window, and one that straddles its end. */
+	ASSERT_FALSE(iommu_spapr_iova_inside_window(&window, last + 1, 1));
+	ASSERT_FALSE(iommu_spapr_iova_inside_window(&window, last, 2));
+
+	/* A region larger than the window. */
+	ASSERT_FALSE(iommu_spapr_iova_inside_window(&window, window.start,
+						    window.size + 1));
+
+	/* Empty regions (zero-size) are never inside. */
+	ASSERT_FALSE(iommu_spapr_iova_inside_window(&window, window.start, 0));
+	ASSERT_FALSE(iommu_spapr_iova_inside_window(&window, 0, 0));
+
+	/* Arithmetic wraparound must not make a region look valid. */
+	ASSERT_FALSE(iommu_spapr_iova_inside_window(&window, ~0ULL, 2));
+	ASSERT_FALSE(iommu_spapr_iova_inside_window(&window, ~0ULL - 0xfff, 0x2000));
+	ASSERT_FALSE(iommu_spapr_iova_inside_window(&window, 0x2000, ~0ULL));
+
+	/* Boundary at maximum representable IOVA. */
+	window.start = ~0ULL - 0xfff;
+	window.size = 0x1000;
+	ASSERT_TRUE(iommu_spapr_iova_inside_window(&window, window.start, window.size));
+	ASSERT_TRUE(iommu_spapr_iova_inside_window(&window, ~0ULL, 1));
+	ASSERT_FALSE(iommu_spapr_iova_inside_window(&window, window.start, 0x1001));
+
+	/* A window that wraps the address space is invalid, not everything. */
+	window.start = ~0ULL - 0xfff;
+	window.size = 0x2000;
+	ASSERT_FALSE(iommu_spapr_iova_inside_window(&window, window.start, 1));
+
+	/* An invalid or empty window contains nothing. */
+	window.start = 0;
+	window.size = 0x10000;
+	window.valid = false;
+	ASSERT_FALSE(iommu_spapr_iova_inside_window(&window, 0, 1));
+	window.valid = true;
+	window.size = 0;
+	ASSERT_FALSE(iommu_spapr_iova_inside_window(&window, 0, 1));
+
+	/* Range boundary validation on larger window regions. */
+	window.start = 0x10000;
+	window.size = 0x100000;
+	window.page_shift = 16;
+	window.valid = true;
+	ASSERT_TRUE(iommu_spapr_iova_inside_window(&window, 0x10000, 0x10000));
+	ASSERT_TRUE(iommu_spapr_iova_inside_window(&window, 0x100000, 0x10000));
+	ASSERT_FALSE(iommu_spapr_iova_inside_window(&window, 0, 0x10000));
+	ASSERT_FALSE(iommu_spapr_iova_inside_window(&window, 0x110000, 0x10000));
+}
+
+TEST_HARNESS_MAIN
-- 
2.54.0

