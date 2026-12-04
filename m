Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407511;
	b=svtSyZCbMvziNFergnmHGe6K+uFMVYE7mV2eTF2WNoUmvtu3Fx5RR8Ro8bqTlD6+8wBu
	 V0U2DEKgRrN+m7JeqB97GxjX8xBTu8TUnlMnRwrfaF5wOKkad+Ywg3WN9nKS1Oj8b083X
	 YeR+Fhga5Ce2yHzoOZOubFozQFTPRp0X4EBGWQ8Ijy+zEcDt3X4z3UKVthKhmBOxduskq
	 kr3kC74QAFJsaTdxMtCt79k3LqtIJLEaVvg9dc8vH71SdR5qdhF+M9hS96C28ufxTVkGr
	 YFMb+oQusuyrxBjHbqcXoMLJiapSl1RMdsRXRkNaRg7bS/eS9tQaXOnJMHbtKG33zdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407511;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=eirynamGGN3NYtjuXZnzk/pEecn1BBKOFAg3IYiryyA=;
	b=OvN7HZqXeyTBRJs0+JALlJ5JXKKKNOtRz1rG61unPjkMQ13kMUOFw2LpGedCY4pDf0Ph
	 byoN9Sd8ivrjuT0iWa0a+s0pKoly5rb25We5btZSErkee9VF4yJGMszX9+B5cEZ8V3Q/C
	 fhvV1paULYVEHjvEdlTBqUKCF1PBpr9CpWvBac+pSTBwK+U/mONNwcx+nrYyqW5cl6tT4
	 crlsiPceYKLPq0PWvcSsuybscBDM9GjP81r3SmNDgjaBHFQuSXafuEGvrJUT1uEJntNdB
	 /fAgmKgYFYP5jCLO/pBAZ3t2RJ3z7+ZZtf2RPBg3PcVj3bpI7ppg1/uK5R8ZjRHZclQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=L4Xoh+yC;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D58936074804
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 18:05:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D58936074804
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=L4Xoh+yC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796407510;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=eirynamGGN3NYtjuXZnzk/pEecn1BBKOFAg3IYiryyA=;
	b=L4Xoh+yCROGF87DfEiWkq0lOUpD34Fq+KW7ior8tKWY/C36xRlTng0Q4Gk8+fuOWkGKNYt
	VUQSguz18H1P5s6mRUSKy1q/xcpbq3CHPIE3vyFnEP+GhHaL3rDor8ZDrIHumRDSBxGpnr
	0TJuYvjnb5EX5rynvqWBCaeE07kNeV4=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-104-8cXSCWygPOSCiaXkJpeM1g-1; Fri,
 4 Dec 2026 18:05:06 +0000
X-MC-Unique: 8cXSCWygPOSCiaXkJpeM1g-1
X-Mimecast-MFC-AGG-ID: 8cXSCWygPOSCiaXkJpeM1g_1796407505
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 67CD6196B7B0;
	Fri,  4 Dec 2026 18:05:05 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id E86863003EA7;
	Fri,  4 Dec 2026 18:05:03 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org
Cc: Sean Christopherson <seanjc@google.com>,
	stable@vger.kernel.org,
	Jim Mattson <jmattson@google.com>
Subject: [PATCH 6.1.y 21/24] x86/fpu: Bail early from guest XFD update if XFD isn't supported
Date: Fri,  4 Dec 2026 19:04:20 +0100
Message-ID: <20261204180423.2168641-22-pbonzini@redhat.com>
In-Reply-To: <20261204180423.2168641-1-pbonzini@redhat.com>
References: <20261204180423.2168641-1-pbonzini@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4

From: Sean Christopherson <seanjc@google.com>

[ Upstream commit 389bafa29e91827ee95127c40893e64295e4499f ]

As is, KVM allows userspace to set guest XFD to 0 even if XFD isn't
supported; KVM unarguably shouldn't try to update guest XFD when the
kernel doesn't support XFD/XSAVE, but fixing that flaw could potentially
impact KVM's uABI.  Thus, ignore KVM-requested guest XFD updates if the
kernel doesn't support XFD.

The current code is subtly fine and does not corrupt guest_fpu->fpstate
by interpreting it as an xstate structure; xsave.header.xfeatures is
modified if and only if xfd != 0, which KVM does reject.  Still, it's
more defensive to return early and WARN if XFD is not set to 0.

Cc: stable@vger.kernel.org
Reported-by: Jim Mattson <jmattson@google.com>
Signed-off-by: Sean Christopherson <seanjc@google.com>
Link: https://patch.msgid.link/20261119001506.64568-2-seanjc@google.com
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
---
 arch/x86/kernel/fpu/core.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/x86/kernel/fpu/core.c b/arch/x86/kernel/fpu/core.c
index 2805ce8f0259..17cb1f5e7c3c 100644
--- a/arch/x86/kernel/fpu/core.c
+++ b/arch/x86/kernel/fpu/core.c
@@ -296,6 +296,11 @@ void fpu_update_guest_xfd(struct fpu_guest *guest_fpu, u64 xfd)
 {
 	struct fpstate *fpstate = guest_fpu->fpstate;
 
+	if (!cpu_feature_enabled(X86_FEATURE_XFD)) {
+		WARN_ON_ONCE(xfd);
+		return;
+	}
+
 	fpregs_lock();
 
 	/*
-- 
2.56.1


