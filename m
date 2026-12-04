Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407444;
	b=RMxrkuHKWcIUaceZIb6cXInoDWVt1AVHaGyilEetNF6KOFtSj1LzI0oimCeb/kMAqzYJ
	 PrF01tv6B9XVEGkFZBoDWXfSr3aWX0BNAeD2L9BeriWASj6/ogSqLqPED5Y4UcDeYEptr
	 ttCZ50+pt8i2Brd3RWahKHKeDnAtD64laEvvIcWTtWnNUvb7sjFOR1WmYXm2f6rBay0Wd
	 F2myD/dS9boP8Gqk3z5SkQ+aMC5PWGbCKotocvhtqV8oVE1zh5S3tUttvzSsrwgj6keHN
	 kOi+bFIPKwuw/UjU3GMJ6vLtIapwdN0wlOM70UUJhB8R4FLUiN3c9FPreHfCcqUzgpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407444;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=d3f7fyozSBmBDOA1ap0snW+QtbF4a5wzwAQ6AFnBMb8=;
	b=yVQ0CbKtkySA8svYIw/gFlm91glnSVmt5N81pzgcj949fHleCEjPL/VNIf9lMo04fv/M
	 SoZ0Hc2inpeIVobZNp5Ng6GNXij6C9M1H79Pz8kqJFsHLfXD5blJES59kQTtdE06p9KD6
	 9foCuLyelY0Doi6CBW+m7mwP+MHvpCes5/s8N3FW3GwO9ITOGyPwdkKbZUl8MX6J8TAMw
	 JDWbwyxcIuu4m7n3nJzwMW3tSEKBbK1EJOk+KcNd9K5oI3iz5m2DFu9TvcfnimdNln8NT
	 C1CKI1sQEaN34Ccol3CJUyYKdic7ob8W1xQN20kykxCBxrxFTlC6cjU+kdEJxxr7DDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=M5IfVgym;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2569606A6BE
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 18:04:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2569606A6BE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=M5IfVgym
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796407444;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=d3f7fyozSBmBDOA1ap0snW+QtbF4a5wzwAQ6AFnBMb8=;
	b=M5IfVgym8oXpaogmHpA/3P7HEPA1zvn3BWHBXd5+3EmVJK9blMRP5yYLeHM4msklth0Gdr
	aO9IY0WnHA3Y4HYThneSPZdK59Qfl8L/8FCj1Qyaq2LlyqxhKiQQ76vYNCPyFV/UoIPyAB
	1RW19NXtbfhwfGn7+bB25pshEjqjIHQ=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-256-6Vbc2qf9NEKdn3MMkRooLQ-1; Fri,
 4 Dec 2026 18:03:58 +0000
X-MC-Unique: 6Vbc2qf9NEKdn3MMkRooLQ-1
X-Mimecast-MFC-AGG-ID: 6Vbc2qf9NEKdn3MMkRooLQ_1796407436
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id EEA3718B95C8;
	Fri,  4 Dec 2026 18:03:55 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 7A2A818019CB;
	Fri,  4 Dec 2026 18:03:54 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org
Cc: Sean Christopherson <seanjc@google.com>,
	stable@vger.kernel.org,
	Sashiko Bot <sashiko-bot@kernel.org>
Subject: [PATCH 6.6.y 08/17] KVM: x86/xen: Pin kvm->mm prior to borrowing mm when setting event channel
Date: Fri,  4 Dec 2026 19:03:28 +0100
Message-ID: <20261204180337.2168031-9-pbonzini@redhat.com>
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
index 335e046c6836..97cb4261d781 100644
--- a/arch/x86/kvm/xen.c
+++ b/arch/x86/kvm/xen.c
@@ -1685,6 +1685,9 @@ static int kvm_xen_set_evtchn(struct kvm_xen_evtchn *xe, struct kvm *kvm)
 		if (WARN_ON_ONCE(current->mm))
 			return -EINVAL;
 
+		if (!mmget_not_zero(kvm->mm))
+			return -EFAULT;
+
 		kthread_use_mm(kvm->mm);
 		mm_borrowed = true;
 	}
@@ -1720,8 +1723,10 @@ static int kvm_xen_set_evtchn(struct kvm_xen_evtchn *xe, struct kvm *kvm)
 
 	mutex_unlock(&kvm->arch.xen.xen_lock);
 
-	if (mm_borrowed)
+	if (mm_borrowed) {
 		kthread_unuse_mm(kvm->mm);
+		mmput(kvm->mm);
+	}
 
 	return rc;
 }
-- 
2.56.1


