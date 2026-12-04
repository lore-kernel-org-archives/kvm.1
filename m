Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407452;
	b=s/GCqboNTUe1tnUdTqtxN1ycnWaW1eKt2ThLr2F+kxd2gwVCV6gSaDa75EEPPtHcDhHs
	 Nskqk+y32DL1NYk4JWqOmVLZn0GK0EOidZsqnPGpC3qsAldjq6YtxYnMggEDQGzGy7Dgt
	 9UdCvGt+qg6CfaZj6mIliFJmBphU6ZFxJhqUZ2FabFTFNO3nJroPOrf23BDpth3s0KjgJ
	 YiOe2rScQRbcfUFkZuLfojI6CZ9FntK4WKbOF53aohtDXJdEqCOunfSN7aIdGEEyEtDa/
	 axhAZxcX9tXzpGWNXmw6IHiSSArc8wD4b8xnVgzR+hg7UOlD4R1VakRKnqa9gIAn4HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407452;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=8WN309CSLJWx+Ns+o1UDKBHWyAP2aAuumTfYdBO5oCE=;
	b=3mfqfavMHXNU6mr097ZQz0tYuWq9p6gAibN46TrT3BZNwRnynBFgYxyxwqcC9whdbP80
	 S4VIKBBCJLofyV3zO4ChjdvviqbIdl6yarYYjWNd1L/8BHfaLGaGO4jHzlmPU9zDgk4WV
	 ZAX/kLPnyAMUXFjZ9SltJNFYILjT2utWAELNrA5gyJHgbvjvuo0Ll+PW7fzc+93wzpyTZ
	 AUNdklnwXSZIaJz1gthVh9LHLWKBRp8I8BwBgTSbq+c7WM0hORRnZqBBpKAWLLyk28zVR
	 3ja4tMcl1LzzIM9ftycIGoL3B5tjJ1OFrJpAo9/TmGKymMa5JCLAYEAM465ZbriuNmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LWAMpchv;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6AE4606D81B
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 18:04:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6AE4606D81B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LWAMpchv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796407451;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8WN309CSLJWx+Ns+o1UDKBHWyAP2aAuumTfYdBO5oCE=;
	b=LWAMpchvhj5NEoY6qQVTADCHT30lFTKDQeASWmQJf0ZgOodeRZzryQzLo+HF9/Sl0Cj1He
	Mbgw3pi70Z3Ww8fblvQZ3brWyemz4baMLE73BEDL7/C7qbxl7t2GLOvnIr26p+aIVKLsRp
	AuKX6T50aCyg+dLY5dHRepkfeRz0DFY=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-125-UrkKQbm4M1-hskuF4RrTiA-1; Fri,
 4 Dec 2026 18:04:08 +0000
X-MC-Unique: UrkKQbm4M1-hskuF4RrTiA-1
X-Mimecast-MFC-AGG-ID: UrkKQbm4M1-hskuF4RrTiA_1796407446
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id B775F193A3EA;
	Fri,  4 Dec 2026 18:04:06 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 44F4018019CC;
	Fri,  4 Dec 2026 18:04:05 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org
Cc: Sean Christopherson <seanjc@google.com>,
	stable@vger.kernel.org,
	Jim Mattson <jmattson@google.com>
Subject: [PATCH 6.6.y 14/17] x86/fpu: Bail early from guest XFD update if XFD isn't supported
Date: Fri,  4 Dec 2026 19:03:34 +0100
Message-ID: <20261204180337.2168031-15-pbonzini@redhat.com>
In-Reply-To: <20261204180337.2168031-1-pbonzini@redhat.com>
References: <20261204180337.2168031-1-pbonzini@redhat.com>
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
index 75dad6e3c984..96d0b4dbe78c 100644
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


