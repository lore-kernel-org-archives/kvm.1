Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.26.1.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795977150;
	b=Ncd10i5H4h9MjSsKXk/DC0Kc4lixaqwMGOvy/IPAHCK2pqKsieVtiK5mSrxDnSnPaNT3
	 Ue67w2KkCw+7t0tSg0O8CoehtpMRlViqOgutRL8Gvg/PvZZWou7ZgGhi55yRZx8T6dLM7
	 yLyxlQ3zoaJUb/mxV6dVVOcNAO3UQpx6w8MgoEZw8VhRpXVh+M+qjsEX81V+rCXPQzI1r
	 MR/jd9XhHTzo6G6ixO+DKgdCUjYL1T3w43x+Gg2aPyIRb3hmO7bVT6N597kLVz8q8wNC/
	 gkjyZOdTjZgCevv1AiNcm6+uiWNAVrpdA9KmCDOMs/P0MgzGEQIpQRDQUrcGLZWvE2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795977150;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=H3jzCwVUR0Vp3ffCDLtoGBEJLuUzzlXOvoN4wq3dnbQ=;
	b=hnFnKl9Spx6HPEkMdQznK2R3su7Hx142rufgrIbZX9Kg3uUROF8OEXwkCjblldjQEp5a
	 LZmyBe9BkfbfW8NYTz5OEoHgEJ3u8rc1fyQrOIcU1nLNgmSd+YhZz+SHiZWXNW8TKa8zQ
	 AUGubv3g36R6G1Et2k43a7SKVbtkXjXBee8U2VksVNTY7YyE4CLkkK/ChgfWRGb5LcuGK
	 F8TcvUPRG4yYhGZJwVSTraMUYH2icpu/0cDGCAE4cC3eSest8bOBqCiUx7oj4jnVoe077
	 gHcuOcqkQAdPMyYFr6vadtIw/cA5xdMIGAJaDaD2PPsxmzHGjKk3crKtchQcxooT2QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b="rB70/AJt";
	arc=none smtp.remote-ip=52.26.1.71
Received: from pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.26.1.71])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD989606A31C;
	Sun, 29 Nov 2026 18:32:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD989606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=rB70/AJt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1795977149; x=1827513149;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=H3jzCwVUR0Vp3ffCDLtoGBEJLuUzzlXOvoN4wq3dnbQ=;
  b=rB70/AJtYB8R3CeegSHc16Q1r9JsIZuUdW7DrsjtzGKvcv8mIk4IDviO
   scx7Q/DH0oMDE418nu9LO++6oSH3F0DBlz92jmtoQP2T4Tug+cAvRC3ii
   3NqSlESeVSLoHmsoJYqHLieBwyIGl+uaWsVpHZdbP4V1K8yxnmOuGv84m
   Mra+J6p0JnUXmjtFAJomiFhmUUDQu6QRm3+wkFngKOPavSioPMQZSDAvN
   j1Ys4D8jIgdq+suFUKHoobLo66nZvUYsVK7msRir2FLSR8tXkS1S5JDuv
   Ge9erNV1mGBZx/pl9DeFWDl7Jz+QEowQ8CfE8ukZfNg2TO8lRGh20c2OW
   w==;
X-CSE-ConnectionGUID: XleY3PTvS0SweX1Y4EVd5Q==
X-CSE-MsgGUID: xiZLFb6bTm6uPwrfANOL1w==
X-IronPort-AV: E=Sophos;i="6.27,241,1787011200"; 
   d="scan'208";a="35472944"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 18:32:29 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:17818]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.9.125:2525] with esmtp (Farcaster)
 id d5acba9c-6047-4ea3-b68f-fd759c9df1dd; Sun, 29 Nov 2026 18:32:29 +0000 (UTC)
X-Farcaster-Flow-ID: d5acba9c-6047-4ea3-b68f-fd759c9df1dd
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sun, 29 Nov 2026 18:32:28 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sun, 29 Nov 2026 18:32:25 +0000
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
Subject: [PATCH v2 18/23] nitro_enclaves: Free the CPU pool that ne_exit() does not see
Date: Sun, 29 Nov 2026 18:21:47 +0000
Message-ID: <123ac5d978ee6892bc0a1e658edaad13159c1565.1795965039.git.graf@amazon.com>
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
X-ClientProxiedBy: EX19D031UWC003.ant.amazon.com (10.13.139.252) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

When the kernel command line carries nitro_enclaves.ne_cpus=, modprobe
passes that value to the module ahead of its own arguments. A
"modprobe nitro_enclaves ne_cpus=banana" then builds the pool from the
command line value and offlines its CPUs. The second value fails to
parse, which keeps that pool and aborts the load. ne_exit() does not run
for a failed load, so the pool stays allocated with its CPUs offline.
Every later modprobe fails with "CPU 2 is offline, has to be online to
get its metadata" until someone onlines the CPUs by hand. Any other load
failure after a pool was built ends the same way.

rmmod can leave a pool behind too. A write to the ne_cpus parameter
takes no reference on the module, so ne_exit() can tear down the pool
while the write is still offlining the CPUs of a new one. The write then
publishes its pool after the module tore down the old one.

The module loader calls the free callback of every parameter when a load
fails at or after the point where it parses the arguments. It also calls
it on unload, after removing the parameter files, which waits for any
write in progress and refuses new ones. Tear down the pool there.

Fixes: ff8a4d3e3a99 ("nitro_enclaves: Add logic for setting an enclave vCPU")
Signed-off-by: Alexander Graf <graf@amazon.com>
---
 drivers/virt/nitro_enclaves/ne_misc_dev.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nitro_enclaves/ne_misc_dev.c
index f5d723cebb348..232bdc651f833 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c
@@ -86,10 +86,12 @@ struct ne_devs ne_devs = {
  * a kernel parameter e.g. if multiple sysfs files needed.
  */
 static int ne_set_kernel_param(const char *val, const struct kernel_param *kp);
+static void ne_free_kernel_param(void *arg);
 
 static const struct kernel_param_ops ne_cpu_pool_ops = {
 	.get	= param_get_string,
 	.set	= ne_set_kernel_param,
+	.free	= ne_free_kernel_param,
 };
 
 static char ne_cpus[NE_CPUS_SIZE];
@@ -591,6 +593,23 @@ static int ne_set_kernel_param(const char *val, const struct kernel_param *kp)
 	return rc;
 }
 
+/**
+ * ne_free_kernel_param() - Tear down the NE CPU pool when the module goes away.
+ * @arg:	The NE kernel parameter argument, unused.
+ *
+ * The module loader calls this when a load fails at or after argument
+ * parsing, and on unload once the parameter files are gone, so no write to
+ * the parameter can still be running. ne_exit() does not run for a failed
+ * load and can run while a write is still building a pool, so tear the pool
+ * down here too.
+ *
+ * Context: Process context. No driver lock may be held.
+ */
+static void ne_free_kernel_param(void *arg)
+{
+	ne_teardown_cpu_pool();
+}
+
 /**
  * ne_donated_cpu() - Check if the provided CPU is already used by the enclave.
  * @ne_enclave :	Private data associated with the current enclave.
-- 
2.47.1

