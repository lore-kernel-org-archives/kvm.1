Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407198;
	b=UmuL463jBBEqQs3GMxbONsHiz15Q84rpEEGQR0DvSwBPWPitcGdkx8OkqdM56fHDMFBx
	 WyWGtKJciiDqevUbjiElDsmmDOsEILmRaWkhDVrjZpfCmWxQJAeSEf24tjMfTBO8kDD4E
	 n0s9Tp8BOE0vmtqN6/UuVb+lVnrD029fUNGOknVU/5CkicS1vrlUIf8bI3BlnZBRMl3mN
	 qUE6q0ezsCgO44FnOP0yKyxCjx6lY+0MO0caMdOebbkejByqOgZKsUvap6X9+nw1eXHtH
	 9itkVgA03moDW8nuVjRgSOa6me5nEOGwUVgJ80t3KO+78KP4T2BMaXBhGj3I3M3m1mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407198;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=SKMaMvyjE22tds+MGR+f7h/E0JerFpDIvf6u5sCk3wY=;
	b=EmBRlMJXeuz2gksaaUZcu8WFP21SYe4KyYVIce31zxFKjz9k7iBpoqr2CqS4hgepxEjE
	 0Xd/c34k3jrAJOpXQcDAj1o1v1CL1+CLYbsLytrPQORYdMBoA/UpSAeUf5WBfiGOpfpre
	 NRGmBxFZ9mKFJXihKKMtCfiq0JOXJ7wKD/lHm+QybFdQVJ5bj5O4e77HNXGKTGNAE+JoO
	 B1GTbzSq0otVITY9JhEMtDxBv72M4r1yEJ7eRgqLPMgWtwz/qOUR2RLqzeF9ah90nF2LY
	 biz0wwMbnCtX6cxegSr238pqxJISDLGGVdUALnGLoty26n6Jsc3xZH0LYmkIAoJgCPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dd8QoL8F;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3411606A688
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 17:59:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3411606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dd8QoL8F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796407198;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SKMaMvyjE22tds+MGR+f7h/E0JerFpDIvf6u5sCk3wY=;
	b=dd8QoL8FIo841qM/7YQavew3tGRtdKQft9R3Rq3zISiDr2VKIDGgs8FtWyXz1okymRaGvd
	k8sMQ7jn2+avH8BHEnPG9js7jQwLf6fvWWMGRJVjh2L7NyjcFH0UeovFp3sl3cQ4AeDSCn
	FuINXE7ZAjIft+RNvTreR9Dn9OD7hrs=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-516-eNBQ2PIxMLWtjc5IDen8pQ-1; Fri,
 4 Dec 2026 17:59:53 +0000
X-MC-Unique: eNBQ2PIxMLWtjc5IDen8pQ-1
X-Mimecast-MFC-AGG-ID: eNBQ2PIxMLWtjc5IDen8pQ_1796407191
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id C8E5418A9C79;
	Fri,  4 Dec 2026 17:59:51 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 548E3BB9;
	Fri,  4 Dec 2026 17:59:50 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org
Cc: Sean Christopherson <seanjc@google.com>,
	stable@vger.kernel.org,
	Sashiko Bot <sashiko-bot@kernel.org>
Subject: [PATCH 09/17] KVM: x86/xen: Pin kvm->mm prior to borrowing mm when setting event channel
Date: Fri,  4 Dec 2026 18:59:22 +0100
Message-ID: <20261204175930.2154542-10-pbonzini@redhat.com>
In-Reply-To: <20261204175930.2154542-1-pbonzini@redhat.com>
References: <20261204175930.2154542-1-pbonzini@redhat.com>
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
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95

From: Sean Christopherson <seanjc@google.com>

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
---
 arch/x86/kvm/xen.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/arch/x86/kvm/xen.c b/arch/x86/kvm/xen.c
index 6aa00f746cba..0e8ca3e4681c 100644
--- a/arch/x86/kvm/xen.c
+++ b/arch/x86/kvm/xen.c
@@ -1984,6 +1984,9 @@ static int kvm_xen_set_evtchn(struct kvm_xen_evtchn *xe, struct kvm *kvm)
 		if (WARN_ON_ONCE(current->mm))
 			return -EINVAL;
 
+		if (!mmget_not_zero(kvm->mm))
+			return -EFAULT;
+
 		kthread_use_mm(kvm->mm);
 		mm_borrowed = true;
 	}
@@ -2015,8 +2018,10 @@ static int kvm_xen_set_evtchn(struct kvm_xen_evtchn *xe, struct kvm *kvm)
 		srcu_read_unlock(&kvm->srcu, idx);
 	} while(!rc);
 
-	if (mm_borrowed)
+	if (mm_borrowed) {
 		kthread_unuse_mm(kvm->mm);
+		mmput(kvm->mm);
+	}
 
 	return rc;
 }
-- 
2.56.1


