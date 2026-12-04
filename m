Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407076;
	b=pZdFEUA0GSWIQx7HIUoIT5Qsqs7D8PRc7e2KuyrrbSRg9BxcbTXmd1LPnzkrGM+WwDpa
	 PLCLB5DdEod9qX68e3hzlPn6wdhtDdO1GLA2AuSUoXfgFUS8CPcg2OzHGSmgqUP0W+MKI
	 Dr9k4BkTja+Qd1CJDFh1tXkAvDq4d7xwKzy8JoEHBbet4RxcLUB9/H3QsjTWdUkVxRZiF
	 PWPo6UdF0oolAop/XHiMQgD7WH0cb3g60z6bxMWEThwMxidBif5anozE+VyX/kR/ZhbCt
	 CU2vUolT5fCb19IzoTywsIumpBpXADs0fhdZlWvwAHDwC68a29AtkfjrjwFxY218DBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407076;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=hWD6ozejMibxBp6fs5duUwgjd+jklAi06bO0er+/82c=;
	b=bBDRWDo6I4fQ3KZfZncHA9aW/SQIpPz58IwkyZeTa5G9elly1eEx4CaBG7hR8+mh6tgO
	 TZCWp6Q+GZNY9LsO7T6G/eE9oSAOSaFBW05/BLUbUlAtCpDDgLwcuawE4MFdFqTZl8cl3
	 ksiE9Z6zNGNVrdlmxNRNe3HF1iwIo9xXsxq0zSH6JCTrb6U/rsBuQ3z5C//4oGPcx91Zx
	 aEWanOBKVF4FhMa67UpgPJNd6BnrGboeF4P2Pp1WQiIKqSnq5koQxf6pESsvlDS6nVKOK
	 2nFKy+yYWOWTc7HDtllUjp+VNVva9FUu30Wk4S0D7DkivEqzxJFF6U+t5r3fu0m62YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=X3GQ9ifk;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43978606A335
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 17:57:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43978606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=X3GQ9ifk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796407076;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=hWD6ozejMibxBp6fs5duUwgjd+jklAi06bO0er+/82c=;
	b=X3GQ9ifkI2fis/J49wBUdD2ZxgN9SMX19yDd1wAKTpzMOGGhpATsuEoigtzvRD2c6RhEeM
	aCEpKOTVUxiElnTlCgxzKWZV9CU0LpUhe6XxzDDzUmfuCqTHpC6cANylp1E4mEXf90tK8O
	cd8b+HFnGsbbOZn4h0q2alU5M1wbSO8=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-171-AdaQwniaNCaiiCBb6YUs2Q-1; Fri,
 4 Dec 2026 17:57:50 +0000
X-MC-Unique: AdaQwniaNCaiiCBb6YUs2Q-1
X-Mimecast-MFC-AGG-ID: AdaQwniaNCaiiCBb6YUs2Q_1796407068
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 7903D196B7B0;
	Fri,  4 Dec 2026 17:57:48 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 545FE18019F4;
	Fri,  4 Dec 2026 17:57:46 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org
Cc: maz@kernel.org,
	oupton@kernel.org,
	kvmarm@lists.linux.dev,
	Stefan Teodorescu <fane@google.com>,
	stable@vger.kernel.org,
	Damiano Melotti <melotti@google.com>
Subject: [PATCH 2/4] irqchip/gic-v4: Contain VMAPTI vINTID to the expected boundaries
Date: Fri,  4 Dec 2026 18:57:38 +0100
Message-ID: <20261204175740.2153746-3-pbonzini@redhat.com>
In-Reply-To: <20261204175740.2153746-1-pbonzini@redhat.com>
References: <20261204175740.2153746-1-pbonzini@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93

From: Marc Zyngier <maz@kernel.org>

Do not blindly trust the vINTID field coming from KVM, and reject
anything that is out of the boundaries that the hardware ITS is
configured to support. These LPIs can still be injected as purely
virtual interrupt.

Fixes: d011e4e654d7f ("irqchip/gic-v3-its: Add VLPI map/unmap operations")
Reported-by: Stefan Teodorescu <fane@google.com>
Cc: stable@vger.kernel.org
Signed-off-by: Marc Zyngier <maz@kernel.org>
Signed-off-by: Damiano Melotti <melotti@google.com>
Signed-off-by: Marc Zyngier <maz@kernel.org>
---
 drivers/irqchip/irq-gic-v3-its.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/irqchip/irq-gic-v3-its.c b/drivers/irqchip/irq-gic-v3-its.c
index 282e4bafb084..0bb7a37f2b83 100644
--- a/drivers/irqchip/irq-gic-v3-its.c
+++ b/drivers/irqchip/irq-gic-v3-its.c
@@ -1922,7 +1922,8 @@ static int its_vlpi_map(struct irq_data *d, struct its_cmd_info *info)
 	struct its_device *its_dev = irq_data_get_irq_chip_data(d);
 	u32 event = its_get_event_id(d);
 
-	if (!info->map)
+	if (!info->map || info->map->vintid < 8192 ||
+	    info->map->vintid >= BIT_ULL(LPI_NRBITS))
 		return -EINVAL;
 
 	if (!its_dev->event_map.vm) {
-- 
2.56.1


