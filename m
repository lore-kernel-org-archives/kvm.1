Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797615995;
	b=K1uinqk+BGZGOXUE84WpR/X7u+6Xb637yBLcJUB/STyL5+CDTKic6xvUcHp1AelKRIpF
	 QoAFwG6j7BK0oIRxUmQmAQMOSXsR9OqnhjUAURGedoXGPjNpcKAbJdnHsfoxxaq71ymUp
	 WUErut0iHwIcezvAVB2dF1I8eSI61ypB0qL7u/J8UX9ZIo/hXCekdsW1NXeMyIAROs2zp
	 FUrKIOgq2SKHJ7gapuCp3q6XtmWhLuW0LUIZKRWz1O1eb7SvUmen7V0+RZmLzn7ZMh/BH
	 3nbRzk17UzkA0Ynlp3mRXKZtBrwDhodFcRmsZirMEBqPzY4cldvp1qI/w+o/6X7fsIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797615995;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=eJuNVwxEOLwG9WQ34qU6Upj05uxyc28I7e/9czn1XTI=;
	b=WJXDp0W8tbhu42laN2QInF0GxRwN0TIgf5e0VxcgsxB7gLnqxPFijzKPPoaOmnsCbTzq
	 EExemnD9n90eBFzmRTAbOFGWt+n6nxWuEdi8x2lchXDNSTwvF/Wn2Fk6ZiKxwQWuMv5l9
	 r8gCmV/SnWoV16HfmdHQc+qVqpLw+Wt4g84rJT+T9RW0IZ/0fgPRIuah3j6oPRkKQ+Mqu
	 R0B/wR3tuy8gbe4wXpxqO1VpXJCCAHSeivNp7tLyincH4mJbeD/e6KNzfO8d14Z3Pd8dh
	 7RPBw+Yla5c7dA392EgNIk6601brZfPmjbWoBEK7H2nj0DrTNM7Gb+1qFBr4WPmYDIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D411606A32D
	for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 17:46:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D411606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797615988;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=eJuNVwxEOLwG9WQ34qU6Upj05uxyc28I7e/9czn1XTI=;
	b=FRFX9XcuYzhHezAKE479k5IKfPbwqGrMphiTfSWQSO64+Vw3VruqQ9w7b2kSsRS1tJqyRA
	xh5tV3G1jyS0rhgC9TFPFypRqeg93xqk5/+1j7nQ9hOMCAAp0k791bRhdHU37NPbyBmCUi
	wQZPHk3IF/aWYdBpH/tN95l0/Q4dHVc=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-339-6EcdRUs1Mdmv21G_fnzFlQ-1; Fri,
 18 Dec 2026 17:46:24 +0000
X-MC-Unique: 6EcdRUs1Mdmv21G_fnzFlQ-1
X-Mimecast-MFC-AGG-ID: 6EcdRUs1Mdmv21G_fnzFlQ_1797615983
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id A5F4F1800476;
	Fri, 18 Dec 2026 17:46:23 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 0E2AB1800BFE;
	Fri, 18 Dec 2026 17:46:21 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: Sean Christopherson <seanjc@google.com>
Cc: sashiko-reviews@lists.linux.dev,
	kvm@vger.kernel.org
Subject: Re: [PATCH 5/5] KVM: x86: move asynchronous page fault handling to vcpu_enter_guest()
Date: Fri, 18 Dec 2026 18:46:20 +0100
Message-ID: <20261218174620.317341-1-pbonzini@redhat.com>
In-Reply-To: <avOp-gc3nU35Z7H-@seanjc-mac.roam.internal>
References: <20261105164531.313849-1-pbonzini@redhat.com> <20261105164531.313849-6-pbonzini@redhat.com> <sashiko-outbox-199646@kernel.org> <avOp-gc3nU35Z7H-@seanjc-mac.roam.internal>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111

On Tue, 10 Nov 2026 15:34:18 -0800, Sean Christopherson wrote:
> On Thu, Nov 05, 2026, sashiko-bot@kernel.org wrote:
>> Previously, kvm_handle_host_apf_irqoff() checked the boolean return value of
>> kvm_async_pf_queue_task() directly instead of testing host_apf_node.token != 0.
>
> And on a related topic, can't exit_fastpath be set to HANDLED at this point?
> I.e. why is it not this?  I feel like I'm missing something.
>
> 	if (exit_fastpath == EXIT_FASTPATH_APF) {
> 		kvm_handle_pv_async_pf(&host_apf_node);
> 		exit_fastpath = EXIT_FASTPATH_EXIT_HANDLED;
> 	}

That's possible but I had to avoid reflecting the vmexit.  I think
that can be considered a preexisting latent bug, so I can do

-               if (nested_vmx_reflect_vmexit(vcpu))
+               if (exit_fastpath == EXIT_FASTPATH_NONE && nested_vmx_reflect_vmexit(vcpu))

and

-       if (is_guest_mode(vcpu)) {
+       if (is_guest_mode(vcpu) && exit_fastpath == EXIT_FASTPATH_NONE) {
                int vmexit;
 
                trace_kvm_nested_vmexit(vcpu, KVM_ISA_SVM);
 
Paolo

