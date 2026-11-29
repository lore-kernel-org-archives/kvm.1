Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.12.53.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795976556;
	b=yX3/RqjIEUtco1dBAyGaJkSNiW6EeCTp7iXWTzkq3skFgisy5NNg+WFtRQzBCQSzdwcW
	 aUV1Fv0wxX3VCG7vwCheWhnyFR+BaSVkhNbyOroINWu4hbeviZQ+LLKvzwqI3Uma/oC9n
	 cdxzKndRAPKGzblA/1WdJuhd2Dl4h8XdidPdNQMWvfMZHEZhY+HciK020lAAKEzYLIhiI
	 uYzLXcUe2kz+iozLJYE528SR1JrVwszEnI5siWyYzP84CkckKTP2bPBLN+7uwRiY1uarh
	 tDyzeXqs94OGGVg+/rZfERstkQ8xc4CHNHsVYjshML/q3M7QG2R/UecldMZxse8r0iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795976556;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=wCocX7Uw+d2q6mvGr4iXmRmTmgPenXW8tiOZfCPUflY=;
	b=dLEEPfv5bLD5/RGSPwlpjMpXMCN5u6HFNDUmIGfdiqpRZr9sE6aIKBX2lzKV3lsp3+L8
	 dbNkFBOoG3Z0N4SoBXrI4s9Os3LCLNzAVBjBnzhHEhJTln7VoHMBnjNMUxhGgKpXHZ5RM
	 Z8k12nLYl2ikX2QlLhhKKOg9/W6i7g6qd2G+6yGKTb/thEPQOt7G/iuzhGW3GdEXuPGWA
	 cKCSPswMSlF2FAy8rJu8Ieh1e9M7GFUiFqg4+1txaQqgk9HWhm/LWm2mrToB+NYv7Hj1S
	 6cjRG6ojq7nMUGsI9+02BcIUTLRc5Vc5wbFuh3aF3XCJHNLIDkKJ5U/2n8lcLfoIKeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=R8Cz6QCw;
	arc=none smtp.remote-ip=52.12.53.23
Received: from pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.12.53.23])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AAE5606A31C;
	Sun, 29 Nov 2026 18:22:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AAE5606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=R8Cz6QCw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1795976556; x=1827512556;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=wCocX7Uw+d2q6mvGr4iXmRmTmgPenXW8tiOZfCPUflY=;
  b=R8Cz6QCw+IX6n747MG6q/488CZ9LvTFmBmhnJSdckU0BBQO99WtPdIpU
   Sg9rYbM2mEWz1EIgZKYmMvspwl/9iQdnmBjj50IkEd4dJ6IhJwe2rYgav
   ichP4y965kYnGFyfKCvJFAlYDTzPLYrYcafpmYs18CJVvpFwp1XRuvWr4
   rLnhlRfewhf24cH3qsRRBrI/7mhXWDRPHZYgmceLxtbuo1CWpW0Kr9lxA
   NxdKzb2hYkFrpcijWgaSeONKRI24pUnfU5CGm7oFfGlmgfhK+mn+2L5Of
   rduMjJ4ZDM5M3NxrCQH7Ngo4QGb4XWuxXy+u4NODzBa1wbSmI3IfJvwU/
   A==;
X-CSE-ConnectionGUID: N8krSd0KTayoLiAUPpgMgA==
X-CSE-MsgGUID: Ujpe4kbDT0iewDzbGhbw3w==
X-IronPort-AV: E=Sophos;i="6.27,241,1787011200"; 
   d="scan'208";a="35242502"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 18:22:33 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:18729]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.42.230:2525] with esmtp (Farcaster)
 id c17edc9b-d14a-4941-b2da-9f9490636ae7; Sun, 29 Nov 2026 18:22:33 +0000 (UTC)
X-Farcaster-Flow-ID: c17edc9b-d14a-4941-b2da-9f9490636ae7
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sun, 29 Nov 2026 18:22:33 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sun, 29 Nov 2026 18:22:29 +0000
From: Alexander Graf <graf@amazon.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Arnd Bergmann
	<arnd@arndb.de>
CC: The AWS Nitro Enclaves Team <aws-nitro-enclaves-devel@amazon.com>,
	<linux-kernel@vger.kernel.org>, Paolo Bonzini <pbonzini@redhat.com>, "Stefano
 Garzarella" <sgarzare@redhat.com>, Stefan Hajnoczi <stefanha@redhat.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>, Robin Murphy
	<robin.murphy@arm.com>, Andrew Morton <akpm@linux-foundation.org>, "David
 Hildenbrand" <david@kernel.org>, Mike Rapoport <rppt@kernel.org>, "Jonathan
 Corbet" <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, <diapop@amazon.com>, <mancio@amazon.com>,
	<mknaust@amazon.com>, <nh-open-source@amazon.com>, <kvm@vger.kernel.org>,
	<virtualization@lists.linux.dev>, <iommu@lists.linux.dev>,
	<linux-mm@kvack.org>, <linux-doc@vger.kernel.org>
Subject: [PATCH v2 01/23] MAINTAINERS: Take over the Nitro Enclaves driver
Date: Sun, 29 Nov 2026 18:21:30 +0000
Message-ID: <3906f3dba8a36200352e732f07a5472d9c690083.1795965038.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1794820000.git.graf@amazon.com>
References: <cover.1794820000.git.graf@amazon.com>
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
X-ClientProxiedBy: EX19D031UWC001.ant.amazon.com (10.13.139.241) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

Alexandru Ciobotaru has moved on from Nitro Enclaves, so the driver needs
a new maintainer. I take it over.

Signed-off-by: Alexander Graf <graf@amazon.com>
---
 MAINTAINERS | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 84cb98ef4c498..4bff7018dfbd7 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -19896,7 +19896,7 @@ T:	git git://git.kernel.org/pub/scm/linux/kernel/git/dinguyen/linux.git
 F:	arch/nios2/
 
 NITRO ENCLAVES (NE)
-M:	Alexandru Ciobotaru <alcioa@amazon.com>
+M:	Alexander Graf <graf@amazon.com>
 R:	The AWS Nitro Enclaves Team <aws-nitro-enclaves-devel@amazon.com>
 L:	linux-kernel@vger.kernel.org
 S:	Supported
-- 
2.47.1

