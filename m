Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407294;
	b=3v2A8W2k5du6nhuwGoA3UVyADqg/3f78e8V+bAjnIfDB56EeFyws53XLZmao1NJxJFMB
	 2LT0s+8SOeSjaeJIB2RrXeR6xx94Bz1o7bU2L6W/izZ5HoMpiaY5CvIpsXvnNkLTT/hJd
	 NjyalBzn1ZUdurtSTLQIC4lHTwqQLQkYpYW+VRFlYeBSX5PUhMaTma/6TTgl/nFxpaNDh
	 XmvOgZN6+mYnS4Oz4uqOD3LUxSKs4JoTfKX9e3g4eDGkBMR6i1Mrxgm9dBe/hzV9z42lT
	 S1NPeAiNjWcZpgoS18Wj9SKrKMvQfNAi5leK+O2Uwp+XFW7Byzx8RCuPti7RYFyKmzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407294;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=ZU8YxsYFp7fQHn+f6CcpoJLhX0D2khBObG0ztD4IDTk=;
	b=4c36KivTbMUhwL8Sx9XQwQWmvowhuBNCH+ABxboUb1jzcYtl1e4/QN8qtRM+iIjQOTwE
	 j13FuWigXdGpWzdwYklIlFWrZ9vEQ1LyI7TCY6z6B6iAHI02WXJvAPR1MOg3nPrx090I7
	 05WUfkk4jCWNw+CrkMuDcCKlwNR6O3U2E2Gu/NHanWymItARJmgUYoQP+fVJB+O5wPu2k
	 5JhpQ6tbQ+PXM+acz/GZgqrxLujQ/rtvAUGsK3/p43nMkA1bnqkC2AtEkfXaqLn201oH1
	 Cp+i4zdVdmMg2l+sTFKXBIFBopKcVWbRD5RJOxQbgmLlnFTvawIx3flzZ0L2wQjl4ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Ss26vTD5;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6F0D60A260E
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 18:01:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6F0D60A260E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Ss26vTD5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796407293;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ZU8YxsYFp7fQHn+f6CcpoJLhX0D2khBObG0ztD4IDTk=;
	b=Ss26vTD5/vibAteEFJCqO2CGAhxFxkcjE3bxsz41atrZ+6ukvRMaE0uJSDuk/rL6NSJVfx
	eUjlAWiiQmjT4Jf5u497YriO+cImZp93B7N21yGKu9qyB3KlumD7/qHeoMjwoaYvp5EFFP
	EziYzTaf1CHIbGlR8jlbMiXE/k9ORi8=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-138-nDvPLdAJNGyaGsi5gZc3Xw-1; Fri,
 4 Dec 2026 18:01:30 +0000
X-MC-Unique: nDvPLdAJNGyaGsi5gZc3Xw-1
X-Mimecast-MFC-AGG-ID: nDvPLdAJNGyaGsi5gZc3Xw_1796407288
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id D029518F52C1;
	Fri,  4 Dec 2026 18:01:28 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 5778F1955E80;
	Fri,  4 Dec 2026 18:01:27 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org
Cc: Sean Christopherson <seanjc@google.com>,
	stable@vger.kernel.org,
	Jim Mattson <jmattson@google.com>
Subject: [PATCH 6.18.y 14/17] x86/fpu: Bail early from guest XFD update if XFD isn't supported
Date: Fri,  4 Dec 2026 19:00:56 +0100
Message-ID: <20261204180059.2165490-15-pbonzini@redhat.com>
In-Reply-To: <20261204180059.2165490-1-pbonzini@redhat.com>
References: <20261204180059.2165490-1-pbonzini@redhat.com>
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
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12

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
index 9badb21e5a5b..023f0f8da527 100644
--- a/arch/x86/kernel/fpu/core.c
+++ b/arch/x86/kernel/fpu/core.c
@@ -320,6 +320,11 @@ void fpu_update_guest_xfd(struct fpu_guest *guest_fpu, u64 xfd)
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


