Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797863668;
	b=AqsMPMhBuklYH7qFivrhhc364/F74aY01fnn217WJzb5ODmWktKz2AJ8TcH9C510IOdE
	 wd9UVV8SP/aVSdOO181alwQf6vdVmD3B8wnqehPdg/qejTtIOAo/gmqI00eB4GKjlUcw5
	 zRPx0rSXh59Rpir1fVZ31N28aAifyb4D4ege/lGZ8pkLRlAz8keCQ+vr0PtPYgWrtpODL
	 OfP8O3Zo1+osBfr6E7PfsTpK6YIXfXOb5gaoWbuEGc3rXmm6udMerDTkc1rgv3AYMVX2t
	 OWNYegKRwiSJiCSVGPUaDuRCUE9gunb7UF/5jL4o2iFSRLJRJVviddZeyE1vO6q5eBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797863668;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=YXvNu/hCaRoGAY6re9DpBdrgU0CPCUcH1qf+2axAe7E=;
	b=Ige94EQc5x9tapPiuxZeP1SiuzOHpqpIzGMeRCNQkFtNGuhJur5oNFJvYWqzDVpMwJC6
	 tMiCtB0jrMnwm4VxFLEK6ctIuLqLiY/87vOU3xSep1figBf666QfjGBU+G+fgwTF97qTK
	 pV5MgEB8wc/9JQFVNKOfhI1Z8SMWZDlMGjk9FsOQLOsR2OiyJ+RuYZjH27tJWFRJaNvKr
	 GntAOoAUHR676dF8Byi47bTIzll7Jg+oD+FZfV5H70moYV18NDRs2kHlVhOBFUEUW7mEE
	 blVzUGgfGZVZ6fiS6yvIR0xqDXL7zEaw3x3YR1MZqySp5aq5GPWS/RLTRhB70vkdeCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ipFtKbxG;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9B34606A31A;
	Mon, 21 Dec 2026 14:34:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9B34606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ipFtKbxG
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBUGSC174184;
	Mon, 21 Dec 2026 14:34:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=YXvNu/hCaRoGAY6re
	9DpBdrgU0CPCUcH1qf+2axAe7E=; b=ipFtKbxGtHoOGAPITiueQXAbp+KfNZWx+
	SqnvzQf6TJ9GfT+SzEIkt3OcmycCnhoUahj1z0vAV3H/eMPECO2WJJ00h0yHjKBo
	PgPzbSnaColno0z3ng46AejsV0VW7eWyCT+X/ZWtl2nXxuogX0XtryfMcBnjzsCP
	jRSrJvWd+kotaKphr1N/vfNk4Z9i2sL0hUW1R79NdKLroMssrZ8QCByz25kRymkH
	WAnpNtQF37q2R+WijCjDt1VGIamx4ueeuAz0d6nWKtDtxnTCurPYSRnrrTwCnN3g
	sXXdyTW45yEN59RKX7p3POjnOiaZDUn4LK74Pm8x57AMQjJOc/pjA==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2sfpar8-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 14:34:07 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBYEon3326929;
	Mon, 21 Dec 2026 14:34:06 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp6xycwb6-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 14:34:06 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BLEY5WX31719948
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 14:34:05 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5021958064;
	Mon, 21 Dec 2026 14:34:05 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D224258052;
	Mon, 21 Dec 2026 14:33:56 +0000 (GMT)
Received: from Narayanas-MacBook-Pro.ibm.com (unknown [9.39.20.4])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 14:33:56 +0000 (GMT)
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
Subject: [PATCH 15/15] vfio: selftests: Test sPAPR DMA window failures
Date: Mon, 21 Dec 2026 20:01:09 +0530
Message-ID: <20261221143109.90438-16-nnmlinux@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: Nvw0nD8oRBGvjnqAr7au_ypyO6g2HhpP
X-Proofpoint-GUID: 1SwBG7NwhzJ4P7A6sdvtD-KIMjUQ4VZT
X-Authority-Analysis: v=2.4 cv=frBJ914f c=1 sm=1 tr=0 ts=6b2938df cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8 a=KStT5h2BCY5t2cmy8UYA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzNSBTYWx0ZWRfX1Lnr9nBIRsXV
 VUIA46X2ap7q+U/7w3/iN5kw2RdlSGUToYh9g2NB+COB83Qdg1NX2P/WYbyhSzHiD55OrbwGz3N
 egaxhctS0pbSyt6iny1gl0FDbVAMqsU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzNSBTYWx0ZWRfX54y+pGPkSiOW
 hkMpiuK/6bbVwrlFPza9ma+3P5zU+V5O6ejKXrslb6S8YiJVUPwj5+sKxq7QZZffPzimWRihDmc
 yaON43Ems7fzkasptVfuQ6XzFi8wbX8HXpboDCisvhUgDZCYCucGpGU1l+v3vb7c1yosssXYbiL
 kRn5n2L5jru69T42OcpJnzPQOxCqqjc8BKhhh3K28X+b2lnozC8fm6jhJnZN/DY03Vg+Ej3E+ri
 Ed9oqTdpnrkayxi4hblItND0BTI9ryCdH/uO++Kjixxd/kX1Z/7AFqOTFPru3yuiK7JH6xN6ECE
 fe5IJFUFLJN2gu+bzIEZZqpxSy+LFIsCutOT8J4TY+xbTcyD7MWrkOIcsjievNYEdNMx2cz+UdK
 nz6okPDThzj37AsdVfeoc43BmbQoYgC5C/QdZWeBI6cxTP6tDFBB1GzAxBYCEhotsn+QlGVi/pj
 XG2qeudr2NU8cQIM8PQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 impostorscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210035

Exercise failed dynamic DMA window creation and removal.

  remove_failure_keeps_ownership
                   the kernel refuses to remove a window at an
                   address outside of all windows
  failed_create_keeps_active_window
                   a window size that is not a power of two is
                   refused

Verify that the unsuccessful operations preserve window ownership and
the active window, and that the platform default window is untouched.

Signed-off-by: Narayana Murty N <nnmlinux@linux.ibm.com>
---
 .../selftests/vfio/vfio_spapr_ddw_test.c      | 139 ++++++++++++++++++
 1 file changed, 139 insertions(+)

diff --git a/tools/testing/selftests/vfio/vfio_spapr_ddw_test.c b/tools/testing/selftests/vfio/vfio_spapr_ddw_test.c
index 316f37e4c4e0..afdb051ae2b7 100644
--- a/tools/testing/selftests/vfio/vfio_spapr_ddw_test.c
+++ b/tools/testing/selftests/vfio/vfio_spapr_ddw_test.c
@@ -1164,6 +1164,145 @@ TEST_F(vfio_spapr_ddw_test, map_tracked_region_rejected)
 	ASSERT_EQ(0, munmap(vaddr, SZ_64K));
 }
 
+/*
+ * Pick an address that no window of the container contains, for a removal
+ * that the kernel must refuse. The kernel removes the window that contains the
+ * address, whichever it is, so the address must not lie in the default window
+ * either, which the platform may allow to be removed. Address 0 is left out as
+ * well: with a pending default window the kernel takes it for a request for
+ * that window and returns success. Returns false if there is no such address.
+ */
+static bool ddw_outside_address(const struct iommu_spapr *spapr, u64 *addr)
+{
+	const struct iommu_spapr_window *ddw = &spapr->ddw;
+	u64 cand[2];
+	int i;
+
+	/*
+	 * Just above the window, and one window size below its start, unless
+	 * that wraps around.
+	 */
+	if (check_add_overflow(ddw->start, ddw->size, &cand[0]))
+		cand[0] = 0;
+	cand[1] = ddw->start >= ddw->size ? ddw->start - ddw->size : 0;
+
+	for (i = 0; i < ARRAY_SIZE(cand); i++) {
+		if (!cand[i] ||
+		    iommu_spapr_iova_inside_window(&spapr->default_window, cand[i], 1) ||
+		    iommu_spapr_iova_inside_window(ddw, cand[i], 1))
+			continue;
+
+		*addr = cand[i];
+		return true;
+	}
+
+	return false;
+}
+
+TEST_F(vfio_spapr_ddw_test, remove_failure_keeps_ownership)
+{
+	struct iommu_spapr *spapr = self->spapr;
+	struct iommu_spapr_window saved, current;
+	u32 page_shift;
+	u64 bogus;
+	int ret;
+
+	SKIP_IF_NO_DDW(self);
+
+	page_shift = ddw_page_shift(spapr);
+	ASSERT_EQ(0, iommu_spapr_ddw_create(self->iommu, page_shift,
+					    ddw_size(page_shift),
+					    spapr->levels ?: 1));
+	saved = spapr->ddw;
+
+	if (!ddw_outside_address(spapr, &bogus)) {
+		ASSERT_EQ(0, iommu_spapr_ddw_remove(self->iommu));
+		SKIP(return, "No address outside of both windows\n");
+	}
+
+	/*
+	 * Make the library ask the kernel to remove a window that does not
+	 * exist, which fails, by pointing it at the wrong address. Put the
+	 * address back before anything is asserted, so that a failing
+	 * assertion leaves the teardown with the real window. If the kernel
+	 * did remove something, the library has dropped its own bookkeeping
+	 * and there is nothing to put back.
+	 */
+	spapr->ddw.start = bogus;
+	ret = iommu_spapr_ddw_remove(self->iommu);
+	if (ret)
+		spapr->ddw.start = saved.start;
+
+	ASSERT_EQ(-EINVAL, ret);
+
+	/* The window is still live, so it stays owned and active. */
+	ASSERT_TRUE(spapr->ddw.valid);
+	ASSERT_TRUE(spapr->ddw.owned);
+	ASSERT_EQ(saved.start, spapr->ddw.start);
+	ASSERT_EQ(saved.size, spapr->ddw.size);
+	ASSERT_EQ(saved.page_shift, spapr->ddw.page_shift);
+	ASSERT_EQ(spapr->active, &spapr->ddw);
+	ASSERT_TRUE(spapr->default_window.valid);
+	ASSERT_FALSE(spapr->default_window.owned);
+
+	/* The kernel still reports the platform default window unchanged. */
+	ASSERT_EQ(0, vfio_iommu_spapr_tce_get_default(self->iommu, &current));
+	ASSERT_EQ(spapr->default_window.start, current.start);
+	ASSERT_EQ(spapr->default_window.size, current.size);
+
+	/* The removal works with the right address, and only once. */
+	ASSERT_EQ(0, iommu_spapr_ddw_remove(self->iommu));
+	ASSERT_FALSE(spapr->ddw.valid);
+	ASSERT_EQ(spapr->active, &spapr->default_window);
+	ASSERT_EQ(-EINVAL, vfio_iommu_spapr_tce_remove_window(self->iommu, saved.start));
+}
+
+TEST_F(vfio_spapr_ddw_test, failed_create_keeps_active_window)
+{
+	struct iommu_spapr *spapr = self->spapr;
+	struct iommu_spapr_window current;
+	struct iommu_iova_range *ranges;
+	u32 page_shift, nranges;
+	u64 size;
+
+	SKIP_IF_NO_DDW(self);
+
+	page_shift = ddw_page_shift(spapr);
+	size = ddw_size(page_shift);
+
+	/*
+	 * A window size that is not a power of two. The library passes it on,
+	 * and the PowerNV and pseries window code of the kernel both reject it
+	 * with -EINVAL. The request stays small, unlike an unsupported size.
+	 */
+	ASSERT_EQ(-EINVAL, iommu_spapr_ddw_create(self->iommu, page_shift,
+						  size + (1ULL << page_shift),
+						  spapr->levels ?: 1));
+
+	ASSERT_FALSE(spapr->ddw.valid);
+	ASSERT_FALSE(spapr->ddw.owned);
+	ASSERT_EQ(spapr->active, &spapr->default_window);
+
+	/* The kernel still reports the platform default window unchanged. */
+	ASSERT_EQ(0, vfio_iommu_spapr_tce_get_default(self->iommu, &current));
+	ASSERT_EQ(spapr->default_window.start, current.start);
+	ASSERT_EQ(spapr->default_window.size, current.size);
+
+	/* IOVA allocation still comes from the default window. */
+	ranges = iommu_iova_ranges(self->iommu, &nranges);
+	ASSERT_NE(NULL, ranges);
+	ASSERT_EQ(1, nranges);
+	ASSERT_EQ(ranges[0].start, spapr->default_window.start);
+	ASSERT_EQ(ranges[0].last,
+		  spapr->default_window.start + spapr->default_window.size - 1);
+	free(ranges);
+
+	/* The platform is unharmed: a valid request still works. */
+	ASSERT_EQ(0, iommu_spapr_ddw_create(self->iommu, page_shift, size,
+					    spapr->levels ?: 1));
+	ASSERT_EQ(0, iommu_spapr_ddw_remove(self->iommu));
+}
+
 static bool is_bdf_str(const char *str)
 {
 	unsigned int s, b, d, f;
-- 
2.54.0

