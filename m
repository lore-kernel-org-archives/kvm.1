Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.191.123.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797403287;
	b=0y5FtwEh7PokEk+YbFHW+vr/JZhJDwpprt9k2x00PbOR2SzwR0QKFu+qUZtKIlwvGzw/
	 P17Wigtf+h1LJMpKaA6xEUvI24s1FN4zleUDiHQyFApI+aEP41opVIm236xB0cya060aL
	 aPs7v7R7s9Zr1YYJTbDlxiaaprZCXY38xwJPMlZsKeFOHlivs4Mg1beoU2XbUDkZqwhjl
	 fCs+uVG97RuowSpQFIPEaGUfsmgZgb/glDIRh6zPhzQsZNwevXepYcZDrpArm3l7ZcubT
	 s1E3rMcZvAy0D/qjXGPWo79pOJxYRAUlgr24ZqCul7GPZALNx5FFv/8Spza55K6qbpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797403287;
	h=DMARC-Filter:Received:Received:Received:Received:From:To:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-originating-ip:x-sender-location:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-DNSRBL:X-SPAM-SOURCE-CHECK:
	 X-MAIL;
	bh=9+lRRFcAD/A5Qqiqwno1cFfH5c5yWnz/y+XoRNWVOU4=;
	b=2Jrl2sy/2qvhg8AT7eH9YSsR2P6imR+c2X5rKmGIvnLsOHWSs7fIjYmCzklWzMU4jIyX
	 lI62+5/ycKMOovc9fzg0f6TbUCmMGO5UtZHPrm+JK9FldAptSCi7FWb8KFZJ1IuNUZacX
	 OCR4sGEaJoXaWlHxgfLpiTq6wT1tIC+62vJqej52RtF4oLyLLAbGq3jcWB8PXngfQbV7A
	 /XAuWJRwI/bk2gbgs4wJHjOSKBoP/rfIJYOHIohyhkcpMgTjZvOFvmQhQhlMV0qtzAr1C
	 vw+WV5Y0V740VpuBpFQyQzsTO7VKdp1kQP62mOwmWh+PGK4k+tI9swuZ7zbGwYKpQkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=h3c.com;
	spf=pass smtp.mailfrom=h3c.com;
	arc=none smtp.remote-ip=60.191.123.56
Received: from h3cspam01-ex.h3c.com (smtp.h3c.com [60.191.123.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50674606A336
	for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 06:41:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50674606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=h3c.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=h3c.com
Received: from mail.maildlp.com ([172.25.15.155])
	by h3cspam01-ex.h3c.com with ESMTP id 6BG6fFQt007428
	for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 14:41:15 +0800 (+08)
	(envelope-from yu.chen@h3c.com)
Received: from DAG6EX12-BJD.srv.huawei-3com.com (unknown [10.153.34.14])
	by mail.maildlp.com (Postfix) with ESMTP id B621A2284EA3
	for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 14:46:16 +0800 (CST)
Received: from DAG6EX10-BJD.srv.huawei-3com.com (10.153.34.12) by
 DAG6EX12-BJD.srv.huawei-3com.com (10.153.34.14) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.1258.27; Wed, 16 Dec 2026 14:41:07 +0800
Received: from DAG6EX10-BJD.srv.huawei-3com.com ([fe80::ade6:b219:16f8:9aa8])
 by DAG6EX10-BJD.srv.huawei-3com.com ([fe80::ade6:b219:16f8:9aa8%6]) with mapi
 id 15.02.1258.027; Wed, 16 Dec 2026 14:41:07 +0800
From: Yuchen <yu.chen@h3c.com>
To: "kvm@vger.kernel.org" <kvm@vger.kernel.org>
Subject: unsubscribe
Thread-Topic: unsubscribe
Thread-Index: Ad2MjXSUoF7jvQ1HTqmxzAFnBg5SLAAmulVg
Date: Wed, 16 Dec 2026 06:41:07 +0000
Message-ID: <86b64acff1dd465c886955d7e831febd@h3c.com>
References: <8864e1738dad4260a65f7c8d14971e81@h3c.com>
In-Reply-To: <8864e1738dad4260a65f7c8d14971e81@h3c.com>
Accept-Language: zh-CN, en-UM, en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-sender-location: DAG2
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-DNSRBL: 
X-SPAM-SOURCE-CHECK: pass
X-MAIL:h3cspam01-ex.h3c.com 6BG6fFQt007428

dW5zdWJzY3JpYmUNCi0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0NCuacrOmCruS7tuWPiuWFtumZhOS7tuWQ
q+acieaWsOWNjuS4iembhuWboueahOS/neWvhuS/oeaBr++8jOS7hemZkOS6juWPkemAgee7meS4
iumdouWcsOWdgOS4reWIl+WHuueahOS4quS6uuaIlue+pOe7hOOAgg0K56aB5q2i5Lu75L2V5YW2
5LuW5Lq65Lul5Lu75L2V5b2i5byP5L2/55So77yI5YyF5ous5L2G5LiN6ZmQ5LqO5YWo6YOo5oiW
6YOo5YiG5Zyw5rOE6Zyy44CB5aSN5Yi244CB5oiW5pWj5Y+R77yJ5pys6YKu5Lu25Lit55qE5L+h
5oGv44CCDQrlpoLmnpzmgqjplJnmlLbkuobmnKzpgq7ku7bvvIzor7fmgqjnq4vljbPnlLXor53m
iJbpgq7ku7bpgJrnn6Xlj5Hku7bkurrlubbliKDpmaTmnKzpgq7ku7bvvIENClRoaXMgZS1tYWls
IGFuZCBpdHMgYXR0YWNobWVudHMgY29udGFpbiBjb25maWRlbnRpYWwgaW5mb3JtYXRpb24gZnJv
bSBOZXcgSDNDLCB3aGljaCBpcyBpbnRlbmRlZCBvbmx5IGZvciB0aGUgcGVyc29uIG9yIGVudGl0
eSB3aG9zZSBhZGRyZXNzIGlzIGxpc3RlZCBhYm92ZS4NCkFueSB1c2Ugb2YgdGhlIGluZm9ybWF0
aW9uIGNvbnRhaW5lZCBoZXJlaW4gaW4gYW55IHdheSAoaW5jbHVkaW5nLCBidXQgbm90IGxpbWl0
ZWQgdG8sIHRvdGFsIG9yIHBhcnRpYWwgZGlzY2xvc3VyZSwgcmVwcm9kdWN0aW9uLCBvciBkaXNz
ZW1pbmF0aW9uKSBieSBwZXJzb25zIG90aGVyIHRoYW4gdGhlIGludGVuZGVkIHJlY2lwaWVudChz
KSBpcyBwcm9oaWJpdGVkLg0KSWYgeW91IHJlY2VpdmUgdGhpcyBlLW1haWwgaW4gZXJyb3IsIHBs
ZWFzZSBub3RpZnkgdGhlIHNlbmRlciBieSBwaG9uZSBvciBlbWFpbCBpbW1lZGlhdGVseSBhbmQg
ZGVsZXRlIGl0IQ0K
