Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796088168;
	b=1U2hBMMPfHdjsobwYTsJAlzgM/WGVVrCmX78IBP6+09aXHb6xCSIvU0od3TTapDaaLmC
	 Wl3LRn75OIcyho6UzmffPlByJ1aU6swOVrjwlGALD433L4gz7QZWDzaQmrdxLGPSZygxB
	 Aq/hDAfHiAILWTDdI69Nune7D1dDo04fky6RVTto5vj/59w3ALyo6frF/x1xngVBsepbz
	 ieMLocy9nsUEGRiUMqQ14D3CLL75GjJ7ZDBc2hohf6RWo8BW+chj9i4WyxkYGyvAqERMR
	 Loys7AbYpnGbB6jyifrhhQ71SIBIwpkgKWurhIrO/TTWCCqAouvmIEou9iVaOGyOmNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796088168;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=3y8bj/yR974Xk1rwfWbWF0xs4pGQ2VTtRNdrQGIvZYc=;
	b=A93to4JQCXkmqy/YvqOCpKh+VviO0A8CDYB68tyPIL+quHyn+/I0jdRgb+P9jGWwzIDq
	 DM7M5R3K+wUXbkctwwU5r7V5k8BG3Juy5XQUkapAQI2rnTLqeaDskeATj/hsNxWeYLahp
	 8dW0f42Rc0p0e5J6/72v3Asa/W5GlmC19Cba9g07r8XsFjdV/5yIOW4+Z83p5JkrFGDUP
	 a/xyWnv0G928wZIdsdim8O7OJmc0VKTpx2jj3mdIHoD3bnpy0NCoG5gxs3B+tPojYnyF1
	 RlE8ukvtLUGXu8T1Fd/OZpTome/Cg5M+cVRCoeYBdXTnyXbD22GbDmUJszLQ1dMVaRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=dbCJgIPZ;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F517606A31A
	for <kvm@vger.kernel.org>; Tue,  1 Dec 2026 01:22:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F517606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=dbCJgIPZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=3y
	8bj/yR974Xk1rwfWbWF0xs4pGQ2VTtRNdrQGIvZYc=; b=dbCJgIPZ3c2HYErQZ2
	UjwT8l19+KqSd2/FRobG8IIXRdp35xGj2P+ORykRKepj3FDya3x2kNfSv/Ei3LFF
	JcO4YUwiD9+z7kqJmag4ndNTDDrfFnH33nGln85FbGvsDG5ZiC6FeiG83S2e5nVn
	wG4bOtFtiC5HVPb2xRViTxIJM=
Received: from neo-TianYi510Pro-15ICK.. (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgD3_4c3IQ5rPkHZIA--.63665S2;
	Tue, 01 Dec 2026 09:22:01 +0800 (CST)
From: liuqiangneo@163.com
To: pbonzini@redhat.com,
	seanjc@google.com,
	liuyun@kylinos.cn
Cc: zengchi@kylinos.cn,
	kvm@vger.kernel.org,
	Qiang Liu <liuqiang@kylinos.cn>
Subject: [PATCH] KVM: Fix kvm_range_has_memory_attributes() for a zero mask
Date: Tue,  1 Dec 2026 09:21:36 +0800
Message-ID: <20261201012137.12592-1-liuqiangneo@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:PCgvCgD3_4c3IQ5rPkHZIA--.63665S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ZrykGryxtw4rXry5CFW7Jwb_yoW8GF17pF
	Z5JryUW3yrCryxAF97Kws7X34rG39Yqws5GFWDWr4Fvry3XFsavrn8Kr1jyr9xAr95Wa4r
	AFWjq347uws8XaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jOL0nUUUUU=
X-CM-SenderInfo: 5olx1xxdqj0vrr6rljoofrz/xtbC4Bm0FmsOITmgUQAA3X

From: Qiang Liu <liuqiang@kylinos.cn>

When asked whether a range has no attributes (attrs == 0), the loop uses
xas_next_entry(), which skips holes and may land past the current index.
Only perform the index check for attrs != 0, where it guards against a
missing entry.

No current caller passes a zero mask: both pass ~0.  This is a latent API
bug; fix it so the helper behaves consistently for all mask values.

Fixes: 277d3623d99a ("KVM: Don't treat reserved xarray entries as having memory attributes")
Signed-off-by: Qiang Liu <liuqiang@kylinos.cn>
---
 virt/kvm/kvm_main.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/virt/kvm/kvm_main.c b/virt/kvm/kvm_main.c
index 3746682b1a72..1d55c4ee4835 100644
--- a/virt/kvm/kvm_main.c
+++ b/virt/kvm/kvm_main.c
@@ -2548,7 +2548,13 @@ bool kvm_range_has_vm_memory_attributes(struct kvm *kvm, gfn_t start, gfn_t end,
 
 		WARN_ON_ONCE(!xa_to_value(entry));
 
-		if (xas.xa_index != index ||
+		/*
+		 * With @attrs == 0, xas_next_entry() can land past @index.
+		 * Skipped holes and reserved entries match; only real entries
+		 * with bits in @mask set are rejected. Checking index wrongly
+		 * rejects holes when @mask is 0.
+		 */
+		if ((attrs && xas.xa_index != index) ||
 		    (xa_to_value(entry) & mask) != attrs)
 			return false;
 	}
-- 
2.43.0


No virus found
		Checked by Hillstone Network AntiVirus

