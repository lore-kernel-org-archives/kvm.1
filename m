Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203157;
	b=OXwCocAY+Z4paikPZXU0JZzTWP+rgJcGwczrgeF0aWsnQ7Nhcrr+7fTGbZO2TpKfTGu1
	 fvRNzUlhXCbrfR4w+T5rfPMy59v2n+M8DnU83HkQrdrzFPBoY5A5l+GJcraG+DVAOUpG2
	 JCe1oCMXpq36J3XBMy/T88siECVpmSSt88izhL+Bp7FaZ9s3P3pnVarGCyoRfrnb9TR/9
	 6rv3Cfwn/gRwnI8H9oJ8k+p7WMhk4LyRz1WbLv+C9BjizpiFuhlOuhRdBrKDgUVFlPK9e
	 ZiJxogUolzUC31jCVBqZCXnZBP0xbhKfNoxToOINTqdxMwnzkLRmpVzZZG5Zt6gPUAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203157;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=QjdLkpjYdDP+9muH9CVXRE385rYTD2lG5ItsIgnmch4=;
	b=XxHsBwCkTlULXFfQJeOGsGGr3rOktKxZMcWqaisjFGFyXyomm9Rg3ctAgoYk2G6e5fhY
	 xZ5dpmlPgEaJ3VyEgbwjwruW32QKsIln4BChdX0KETrfaIFbi3zYrl1YkO5l8bGpVq1N3
	 lL9gmowHKN4dJHuRW1++fPkhaQHxHzWcW1KqwGnlintqF0MSm2QYdxrV/TQdcrSDpAErd
	 XgV0plMCEKa18J+uLfykzMNrLyesatNdi4VWnC3C3/jW6wGPUgUIQlvrXk0E8ku2q6EVp
	 oJu7BosNzR2n2t/wYlJBOl/nDLUg5722n004pENLtkETNA7OnXNsXBxMs5GMmYGdpXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Op6Mdujo;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1BE4606A32D
	for <kvm@vger.kernel.org>; Wed,  2 Dec 2026 09:19:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1BE4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Op6Mdujo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Qj
	dLkpjYdDP+9muH9CVXRE385rYTD2lG5ItsIgnmch4=; b=Op6MdujovbTE2wrjtI
	pgaK58wSAQSu8aaAHYJ9FAhi8FYJYPlOgz9iYABtSvVRAWqC4zMVQO4GQUxDRSZ6
	n2I0Ll2QJk8RiBegvFP2KXPT8WrElq0KVT1Elt+5do9GcUo3XPednvmEYMKkgSkb
	STqabuQ4jdL7QphAdSgoSFY5w=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wCHjyQP4g9rxOGALw--.57686S2;
	Wed, 02 Dec 2026 17:17:05 +0800 (CST)
From: Haoxiang Li <haoxiang_li2024@163.com>
To: maddy@linux.ibm.com,
	npiggin@gmail.com,
	mpe@ellerman.id.au,
	chleroy@kernel.org,
	ritesh.list@gmail.com,
	sshegde@linux.ibm.com,
	hollisb@us.ibm.com,
	avi@redhat.com,
	yu.liu@freescale.com
Cc: kvm@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	Haoxiang Li <haoxiang_li2024@163.com>
Subject: [PATCH] KVM: PPC: Fix a memory leak in kvmppc_e500_init()
Date: Wed,  2 Dec 2026 17:17:01 +0800
Message-Id: <20261202091701.9062-1-haoxiang_li2024@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:_____wCHjyQP4g9rxOGALw--.57686S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrKr47Ar4rJw1kGrW3Zw1DZFb_yoWfuFc_u3
	ZFy3WIgr1rAa1Duwn0yw4DKF1UG3ykJF1Fkrs0q3sxt3s8X3ZxArZrXwnxuw10qrZ8AFsr
	GFW8G3W3Ja4IyjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sRMpnQUUUUUU==
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7RFbyWsP4hHQRgAA3v

kvmppc_booke_init() allocates pages for the Book E exception
handlers. If the kvm_init() call fails, kvmppc_e500_init()
returns without freeing those pages. Free the pages on this
error path.

Fixes: bc8080cbcc88 ("KVM: ppc: E500 core-specific code")
Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
---
 arch/powerpc/kvm/e500.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/arch/powerpc/kvm/e500.c b/arch/powerpc/kvm/e500.c
index c58a5a5fb64c..3df53e55765c 100644
--- a/arch/powerpc/kvm/e500.c
+++ b/arch/powerpc/kvm/e500.c
@@ -532,8 +532,11 @@ static int __init kvmppc_e500_init(void)
 			   ivor[max_ivor] + handler_len);
 
 	r = kvm_init(sizeof(struct kvmppc_vcpu_e500), 0, THIS_MODULE);
-	if (r)
+	if (r) {
+		free_pages(kvmppc_booke_handlers, VCPU_SIZE_ORDER);
 		goto err_out;
+	}
+
 	kvm_ops_e500.owner = THIS_MODULE;
 	kvmppc_pr_ops = &kvm_ops_e500;
 
-- 
2.25.1

