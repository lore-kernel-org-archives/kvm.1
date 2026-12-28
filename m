Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=130.117.225.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455122;
	b=3dZDy8e/Tc91kX8NDrVmzRLpwShHJiGLbCabPz4ERNL82GqAvcTWYdiORfnySH+DC3wd
	 aO/cqTDLIN0mgkSp5EdAXS81/Pvo3eUCU8fINyBHskWMNl2bgtL+KyOSyV07pIlvSzRpU
	 ckFqfYQHm/rvHNrYcanBFWjjvV56z/lGYbkfiiPi4j6957QuxbJ4kvWWJVnVZ9vnIOx5L
	 sr0sE9Cdo6khrnXV9S/zahfUEyyYCgqIXgRT5i+66oJcZnqcrr8r1jiiYUVUyFl8xvKxS
	 fNBQZ0l1yHMvnyg2+0NmT1tYZIMLGiJCb3udNhbcHzLkAVI1ma7wpvuh6YK01REbCUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455122;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=x4rICHy9mn7osc9BddwIEIPYqEmpg3YD3TLY7N/Oqr8=;
	b=ieFHudVOQXrFSm967kImc2ib5Jn/cVqgbFx5ugLKH6qyCzV/XuRmB+b3CbAzlBIRwn9E
	 VF9tsIFK9lT6nvxEIHI8Kuum6HXUBi7ZqKixclG028VxJjp3ptwgrSShrXvQITUSiFKAY
	 LQlDmvF3eCLKSMBuEvj2VuNrNEAymhUYlBPtc9JAABQvqA/DDsGS3L4kCYTlf3xa1U3/l
	 OSMmrXUsucUx38UktRTTJb2EQsODOMKrJDgw5pAXJmliizbynwYX9auhYkor3noAu73VQ
	 UGfRgj/zBMefTcY5UJyuakjE/RvluuBiCoGuaIEhyeo6rKqncPeR/WcjK3kREilM33A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=virtuozzo.com;
	spf=pass smtp.mailfrom=virtuozzo.com;
	dkim=pass header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b="oG/A8vSd";
	arc=none smtp.remote-ip=130.117.225.111
Received: from relay.virtuozzo.com (relay.virtuozzo.com [130.117.225.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55A71606A31F;
	Mon, 28 Dec 2026 10:52:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55A71606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b=oG/A8vSd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=virtuozzo.com; s=relay; h=MIME-Version:Message-ID:Date:Subject:From:
	Content-Type; bh=x4rICHy9mn7osc9BddwIEIPYqEmpg3YD3TLY7N/Oqr8=; b=oG/A8vSdbAJ+
	4FiL8JeD64If1/+eSmGlG65D4wUecKERVYyRdWEEPSwZ0mNOgiGjNdFt/QTBnUdYUKJc8NbLRlyM7
	J5PtHPGmdvZKeA7MZbaYDM2ETw9hXi6MaX1/t0by2r+QZi+vPHyAP3sLw6ALN8XqanVw5VamQ4sHo
	14REi5MSt4OPtmxXgveWPv/v4ZXXWB4zcZCKfLDFDzr5wYqhqKqRAgIhItaJcjhuzS73n8s7qbwGf
	jQid+isSq8fIIOZXsi3AFuK735/7lfqHGaiqvdRkdCOZV4rJuFWWHHflBhamCAwsn7LdBNc+n2TS1
	igrfO7VNdsVvAcfEkNXYrQ==;
Received: from ch-vpn.virtuozzo.com ([130.117.225.6] helo=LekKit-T14)
	by relay.virtuozzo.com with esmtp (Exim 4.96)
	(envelope-from <eva.kurchatova@virtuozzo.com>)
	id 1xi8KH-00CCYv-1J;
	Mon, 28 Dec 2026 11:51:48 +0100
From: Eva Kurchatova <eva.kurchatova@virtuozzo.com>
To: Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Shuah Khan <shuah@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	Eva Kurchatova <eva.kurchatova@virtuozzo.com>,
	x86@kernel.org,
	linux-coco@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH RESEND] selftests/tdx: skip when the TDX guest device is absent
Date: Mon, 28 Dec 2026 12:51:49 +0200
Message-ID: <20261228105152.3799387-1-eva.kurchatova@virtuozzo.com>
X-Mailer: git-send-email 2.56.1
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

verify_report fails outside a TDX guest, where /dev/tdx_guest does not
exist.

Skip only when the device node is missing, so that a real open()
failure, EPERM or EBUSY, still fails the test instead of being
reported as a skip.

Signed-off-by: Eva Kurchatova <eva.kurchatova@virtuozzo.com>
---
 tools/testing/selftests/tdx/tdx_guest_test.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/tools/testing/selftests/tdx/tdx_guest_test.c b/tools/testing/selftests/tdx/tdx_guest_test.c
index dfaefa685519..c31cc77cc7df 100644
--- a/tools/testing/selftests/tdx/tdx_guest_test.c
+++ b/tools/testing/selftests/tdx/tdx_guest_test.c
@@ -135,6 +135,8 @@ TEST(verify_report)
 	int devfd, i;
 
 	devfd = open(TDX_GUEST_DEVNAME, O_RDWR | O_SYNC);
+	if (devfd < 0 && errno == ENOENT)
+		SKIP(return, "TDX guest device is not available");
 	ASSERT_LT(0, devfd);
 
 	/* Generate sample report data */
-- 
2.56.1

