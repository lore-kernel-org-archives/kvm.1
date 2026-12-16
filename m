Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.245.243.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415453;
	b=p/s9bJZe+kjApbKtIzZw/JMZsywq+cJUSjfHNPyMLM/sqjqM/BCLOMqoX/UPbAz66Ovu
	 j/kZw+guyaJdCH+/iMeHxqLdqeDzJOoCkpIwxHFANfqEG26I0ve2Qg1WSE2nuAPXubWeZ
	 ZoGejInTmjSsZCIfSaWMjsXBfuP9FVTN1ginOPVbosomAKuPWI9PcMrO3ielSp+Kk3fpU
	 wIR1594fnleIKnYwtBwDvwh6RBA3nzlMYLFw1pdNIxhfSRmGfq3K1QVNjYqKCCkgzVbmW
	 nA4cuDUPvlbfck+sBmJ0rLzJYVKeHMx0UkV6Mq1FoxYhQZKAL3Z8sVWiCJaVTiQP10w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415453;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=1YZoCqMD/E/41IgnIjnZgVQIDEi1J4nzEWytP3xMCeU=;
	b=4/d6I5zLlzOkRGxCmrR3NX6WKISGR5sIkeGIwW2YaurLYynBEKrZFGGJlals21ZLg6sy
	 yHkhIk+lcjaSBOxWrvJApG2bY3LpceYJwVrYurD+NU1ZsNy4XMsOOXAk8fxEnEB6VdkT4
	 6bFQmRRfALrYJq/wnDbCLiVAGjrqCji2OAtZGOe14NIp0mnYoL3/kz9g0s98cp497zXF1
	 VmRlWmxEZiXzglyUJqKghkkH2FEEVNItjswOYJWtCjLdSinn67pey6Dn8KdX/nv6/SII4
	 uNC8VX9QVaLKIlONkeCc6ALoGF+NXB0L0rPV4wfk6XRAdpdCSzmvyAwDJemh3JJFeBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=lqLNRweQ;
	arc=none smtp.remote-ip=44.245.243.92
Received: from pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.245.243.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5AF7606A326;
	Wed, 16 Dec 2026 10:04:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5AF7606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=lqLNRweQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797415452; x=1828951452;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=1YZoCqMD/E/41IgnIjnZgVQIDEi1J4nzEWytP3xMCeU=;
  b=lqLNRweQ98PSMJbguqcWi1Wk4g4qfMl52ev4UGMoG/U4+A3apfaHjD3g
   4s7wCNZd1n31lJ0WdkFsoESyes4u+7HugdBTCVkkAAr1vH6crLqYvFT26
   Ws04IsT6FK6A1YmB89yrbUQGTTvWZCFS2E692omBOV9V2+Ev5dGxrwDwd
   NNXK8EXmMXreJzZp8/4ywf7wPK17xrrHAATUmt61hAGVNMSuKRE3gAOEl
   gHwexG3/n1xdgdrYXW1fxKcNU7/YFdLsXrndhHevqKxW2exVMBE5rrery
   Sc/ljrpf5STJloDhFU8bUTe5hGMWUEbA1gnYCUL1ga2iR+riby26p0xal
   A==;
X-CSE-ConnectionGUID: ti7fMc32T+yM5w8bpVnp9w==
X-CSE-MsgGUID: lRBgHGAUTSKPbsbVNhBF/Q==
X-IronPort-AV: E=Sophos;i="6.29,106,1794873600"; 
   d="scan'208";a="36649453"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 10:04:10 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:27803]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.26.220:2525] with esmtp (Farcaster)
 id d6f33db7-bda0-47d6-a62e-4c22ea32a395; Wed, 16 Dec 2026 10:04:10 +0000 (UTC)
X-Farcaster-Flow-ID: d6f33db7-bda0-47d6-a62e-4c22ea32a395
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 10:03:13 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 10:03:10 +0000
From: Alexander Graf <graf@amazon.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Arnd Bergmann
	<arnd@arndb.de>
CC: The AWS Nitro Enclaves Team <aws-nitro-enclaves-devel@amazon.com>,
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, Marek Szyprowski
	<m.szyprowski@samsung.com>, Robin Murphy <robin.murphy@arm.com>,
	<linux-kernel@vger.kernel.org>, <linux-doc@vger.kernel.org>,
	<iommu@lists.linux.dev>, Paolo Bonzini <pbonzini@redhat.com>, "Stefano
 Garzarella" <sgarzare@redhat.com>, Stefan Hajnoczi <stefanha@redhat.com>,
	Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand
	<david@kernel.org>, Mike Rapoport <rppt@kernel.org>, <diapop@amazon.com>,
	<mancio@amazon.com>, <mknaust@amazon.com>, <nh-open-source@amazon.com>,
	<kvm@vger.kernel.org>, <virtualization@lists.linux.dev>, <linux-mm@kvack.org>
Subject: [PATCH v2 13/40] nitro_enclaves: Log a reached device limit at info level
Date: Wed, 16 Dec 2026 09:54:49 +0000
Message-ID: <83846b60150d7e7b98242301eaadc017098185f8.1797067767.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1797062402.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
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
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA004.ant.amazon.com (10.13.139.19) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

When a parent asks for more enclave slots than the device has room for,
or for more enclaves than its quota allows, the device answers -ENOSPC
or NE_ERR_TOO_MANY_ENCLAVES and the driver logs an error for each
refused command, although user space gets the code back. Log the two at
info level.

Signed-off-by: Alexander Graf <graf@amazon.com>
---
 drivers/virt/nitro_enclaves/ne_pci_dev.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/virt/nitro_enclaves/ne_pci_dev.c b/drivers/virt/nitro_enclaves/ne_pci_dev.c
index a43807fb87aec..1e3dd31885231 100644
--- a/drivers/virt/nitro_enclaves/ne_pci_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_pci_dev.c
@@ -261,8 +261,18 @@ int ne_do_request(struct pci_dev *pdev, enum ne_pci_dev_cmd_type cmd_type,
 	if (cmd_reply->rc < 0) {
 		rc = cmd_reply->rc;
 
-		dev_err_ratelimited(&pdev->dev, "Error in cmd process logic, cmd type=%u [rc=%d]\n",
-				    cmd_type, rc);
+		if (rc == -ENOSPC) {
+			dev_info_ratelimited(&pdev->dev,
+					     "No room for cmd type=%u [rc=%d]\n",
+					     cmd_type, rc);
+		} else if (rc == -NE_ERR_TOO_MANY_ENCLAVES) {
+			dev_info_ratelimited(&pdev->dev,
+					     "Enclave quota reached for cmd type=%u [rc=%d]\n",
+					     cmd_type, rc);
+		} else {
+			dev_err_ratelimited(&pdev->dev, "Error in cmd process logic, cmd type=%u [rc=%d]\n",
+					    cmd_type, rc);
+		}
 
 		goto unlock_mutex;
 	}
-- 
2.47.1

