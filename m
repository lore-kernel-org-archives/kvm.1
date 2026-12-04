Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407498;
	b=Bpat7WRCLlBuU2RkFbhUolbpHRujGKXvIqmYARmFVCDnkZ803ydw5iJTF6BdVVikNxuQ
	 dDZa6ZFuUkHkNr4ZMCSmhiz+IXaeaHMtqBHmQyOw+8u9TvVtMDcdbdC7WG0pXgMNryZH+
	 C+baC88IJ2cXD0BIQVyhibyvMwacgSXUIVNRqVnkHsh+/KRWMc0s2TJcmrMow89n+v5XR
	 PXIpKKpF6I0JqdaTAR/i7ZUSeBO0AvFCBtoRM5N6ij9PK8kIsTTohTSeXPhjQMkCn/w+H
	 8zR+GiWhfBDn79CZ8pX0vxIEq1z9Hn36NhvMJ5wUJ8p8EdfWwRZR2oxPw12Z0QVOOvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407498;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=8uPlVcF0JJbC6yPx6+eBicgYVu1Zmoz3zy/wrW21qas=;
	b=JYTL7YnMB0NtjiU5kjqIY4Wq5rCXbZZ50M4/owKM5kNkKGoRUZmX9dpbPungeRfkSyAa
	 U3mNet3nHNTAwPcZvq4Ld1Yh6FZ/hbzViGt6v3awSrYt30KxS3Iv9IyX8W4G691Dsgvr9
	 tg3oOf/IrWV4ayq9r2icAFw7Ik6WEjpPu8sPRnuhp+IJXnszevFJmO91uGabxj3y22UH/
	 IqEC1LfRpL58LHFhNza0Qz/2pfPyQJd0QA3U2emja/m0xAGqh5Y9ATWmxnA1iG06zHi7Y
	 dLULMuO/5RSeppui/eJ1ozV0FXpPBD/9NnFA6fliozoG/XTb8zFglQaxC2Zt9I9hJUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=X5Upk7qg;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A10F60A261F
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 18:04:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A10F60A261F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=X5Upk7qg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796407497;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8uPlVcF0JJbC6yPx6+eBicgYVu1Zmoz3zy/wrW21qas=;
	b=X5Upk7qgpB4UKJ7uj3DSKtOu1bXU1hqs39Mp/BS5z7nHb+hJ4dDAb3CFCEHwI4FaLopCu0
	VIZ2u3mLsbuUuHn28YG5qSyqUiQYj0rlfhiGT7hPTIS+/66EEf9RQBEfiJBP7Cui8t9UHf
	DVnUnDR18N5b5jk5Zm8JQ+adcC8VsKE=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-74-VMKdc6qdNLqv9QEF8wiR1Q-1; Fri,
 4 Dec 2026 18:04:54 +0000
X-MC-Unique: VMKdc6qdNLqv9QEF8wiR1Q-1
X-Mimecast-MFC-AGG-ID: VMKdc6qdNLqv9QEF8wiR1Q_1796407493
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 2CB2C18B5F9D;
	Fri,  4 Dec 2026 18:04:53 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id AFA233003EA7;
	Fri,  4 Dec 2026 18:04:51 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org
Cc: Sean Christopherson <seanjc@google.com>,
	stable@vger.kernel.org,
	Sashiko Bot <sashiko-bot@kernel.org>
Subject: [PATCH 6.1.y 14/24] KVM: x86/xen: Pin kvm->mm prior to borrowing mm when setting event channel
Date: Fri,  4 Dec 2026 19:04:13 +0100
Message-ID: <20261204180423.2168641-15-pbonzini@redhat.com>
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

[ Upstream commit d6d94b952ac457d3c34aad172cacf00ef01eef8c ]

When setting a Xen event channel from a kthread, get a reference to the
VM's mm prior to borrowing the mm, and bail with -EFAULT if the mm is dead
or dying.  The VM's irqfds are deactivated only when the VM itself is dying,
i.e. the worker can trigger event channel writes if the VM's process exits
before the VM itself is destroyed.

Note, there's no need to use mmput_async(), as kvm_xen_set_evtchn() borrows
an mm if and only if it's already running in a workqueue.

Fixes: 14243b387137 ("KVM: x86/xen: Add KVM_IRQ_ROUTING_XEN_EVTCHN and event channel delivery")
Cc: stable@vger.kernel.org
Reported-by: Sashiko Bot <sashiko-bot@kernel.org>
Signed-off-by: Sean Christopherson <seanjc@google.com>
Link: https://patch.msgid.link/20261120195742.55768-2-seanjc@google.com
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
---
 arch/x86/kvm/xen.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/arch/x86/kvm/xen.c b/arch/x86/kvm/xen.c
index baa0c6d18096..11ab3bf55852 100644
--- a/arch/x86/kvm/xen.c
+++ b/arch/x86/kvm/xen.c
@@ -1476,6 +1476,9 @@ static int kvm_xen_set_evtchn(struct kvm_xen_evtchn *xe, struct kvm *kvm)
 		if (WARN_ON_ONCE(current->mm))
 			return -EINVAL;
 
+		if (!mmget_not_zero(kvm->mm))
+			return -EFAULT;
+
 		kthread_use_mm(kvm->mm);
 		mm_borrowed = true;
 	}
@@ -1519,8 +1522,10 @@ static int kvm_xen_set_evtchn(struct kvm_xen_evtchn *xe, struct kvm *kvm)
 
 	mutex_unlock(&kvm->lock);
 
-	if (mm_borrowed)
+	if (mm_borrowed) {
 		kthread_unuse_mm(kvm->mm);
+		mmput(kvm->mm);
+	}
 
 	return rc;
 }
-- 
2.56.1


