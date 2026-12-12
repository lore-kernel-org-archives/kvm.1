Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.162.73.231
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797074534;
	b=AS+pQI3rQ8UyK1ksdlFZyM82/UfGOxu4ccDaDNIjiq5Q89qzkKoI7xq0C4vuLu93Gc4s
	 qiVhwBboncQlst3h/Xwy4etSPw32/Eaz84RQsqdBblrcd6xz45avVfQoF9sk25kMne9fN
	 7+VajnjT9vH8usGKzmA9ioOAeUBxsRfkLf/rGMhlImTwHjcFcIun1BJt0godJRt0yVcoP
	 JDzqTn1uZgfbbBkGO6SLr/FOTIOaiYZjGO4pb0SootFthEsrK5EJzaH3lYhSl8Neeq9M5
	 gNEAHLtezyKx/6/kxv1erYfyeFRv59OmfOz/zayfg1thOS0U6uJiccuKDV6szgiN0cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797074534;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=eyw2ErE96bjfO6loMFoZtboUVFT1irBszwYKzrQH7CY=;
	b=VNYtqLDY1/dZHPElsiBLdLrqu20uVZMuu7W28cNKXKiUsJK1pdltQ0rSh9rZ6N5nrtaV
	 iD9cHYlnJOkZsSEQnwEouQQPI2y7+9J0iHCQcecA15xj7EB10i1xgORfrdtTHah+YkSN2
	 WDKSXvAXF1RXjYhb2JJbEcYr7ek5k79m7Uv3nnAEExSm4mhZXMECpG8iANlabpdWBvSxF
	 0maiJIG5s0kGrkQUIzHxF0sUu9UcE7uAZzXph2sfIpy/eUeL+syDdQYuJ8XTDASEoBusJ
	 6+gEwHk2hdcd9gLSqZsXdDRyt9IzKL4EgkHPSIXsR2P0zrYsKkVxJtOD9V5cmCPbKQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=aCC8vzFl;
	arc=none smtp.remote-ip=35.162.73.231
Received: from pdx-out-012.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-012.esa.us-west-2.outbound.mail-perimeter.amazon.com [35.162.73.231])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96EA3606A31A;
	Sat, 12 Dec 2026 11:22:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96EA3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=aCC8vzFl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797074533; x=1828610533;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=eyw2ErE96bjfO6loMFoZtboUVFT1irBszwYKzrQH7CY=;
  b=aCC8vzFlecp5Zqq230biXbmAcJsicsvREibn/y9qCn2q+dGsnFzWg44M
   mSgFtg1sO8nhVGOnTeQqM8pmv+BrZfE4EgREu3Jn30zVGCbK7TBJCiuo7
   WvQLTKhE4T5SE6m18n4O7n0oSVFPft56FjKloyzVpoD4kbEL2uMelm0hG
   so/JOYoSp8mFH3Prp7BQqs8F1hrarjf82GuKwjv/hUf47SNpIQZp4ArIW
   vMHAc6zQ3HxTqfvYVQr4kKFrDPzLo7bBxRArnbAvR0mW9d3Ly//+ScrTU
   vjK/5EegQkNyyZJtfevGHinfPton6OBEiCrIKvW+vIFlA2VqsWz7HhYfY
   A==;
X-CSE-ConnectionGUID: GuJosv2YTv+i0EZhQHkESg==
X-CSE-MsgGUID: fBZSaoi5QsKwYcIw50Brnw==
X-IronPort-AV: E=Sophos;i="6.29,96,1794873600"; 
   d="scan'208";a="36581526"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-012.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 11:22:11 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.53:2838]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.26.220:2525] with esmtp (Farcaster)
 id c1d7214e-fa51-43d3-83fa-0119a1053c80; Sat, 12 Dec 2026 11:22:11 +0000 (UTC)
X-Farcaster-Flow-ID: c1d7214e-fa51-43d3-83fa-0119a1053c80
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:22:10 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:22:07 +0000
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
Subject: [PATCH v3 13/23] nitro_enclaves: Do not report a torn down CPU pool as set
Date: Sat, 12 Dec 2026 11:14:03 +0000
Message-ID: <610f20d7de36d2b9c5aa5502c597e3cfcc7bb612.1797067714.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1797062400.git.graf@amazon.com>
References: <cover.1797062400.git.graf@amazon.com>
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
X-ClientProxiedBy: EX19D031UWA002.ant.amazon.com (10.13.139.96) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

An admin who writes a CPU list to ne_cpus can be told that the write
succeeded while the driver is left with no CPU pool: remove_cpu()
returns 1 for a CPU that went offline after the list was checked, and
ne_set_kernel_param() only tests for a negative value. Return -EINVAL,
as for a list that names an offline CPU.

Fixes: ff8a4d3e3a99 ("nitro_enclaves: Add logic for setting an enclave vCPU")
Signed-off-by: Alexander Graf <graf@amazon.com>
---
 drivers/virt/nitro_enclaves/ne_misc_dev.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nitro_enclaves/ne_misc_dev.c
index f25e69ef3479f..03a1d066e366f 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c
@@ -388,6 +388,9 @@ static int ne_setup_cpu_pool(const char *ne_cpu_list)
 			pr_err("%s: CPU %d is not offlined [rc=%d]\n",
 			       ne_misc_dev.name, cpu, rc);
 
+			if (rc > 0)
+				rc = -EINVAL;
+
 			goto online_cpus;
 		}
 	}
-- 
2.47.1

