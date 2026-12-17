Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515334;
	b=vozbVtQLZ1wWRqoZs7dlBNstncvpq4+rv3jgLi34WHls0nRsHi2e/iPMgM6Y+yPL5dmR
	 niwXoMZ1zpEo9St2dO4eD9cITdZq6Gvm5wg/eceKUgS00fJTeubVMXUUGjHWYe8hQQ73s
	 JI3q2lRXkyWGQURpgeK0ip1+Y0qGr70n3/i3LmsS3MxvTYljWQpYTt/mXSD8LonJykW55
	 sQzFFZ8YAm8D67hA3bjz5ZkEbS3z1YgPgD0YdtHGj1En+l6cpjKgDT07EIjLWjnr93mCL
	 vvRJBboBVf8eWsEwNL53jUiZ2wVvV9bKDCzGdtF5Ubxg/IS3rmpe95jgcMj3rBjoBPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515334;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=OfRDRmVKOUkELL2QVPB0o0rm2TlEGMWYl2Rt0JHRVXM=;
	b=oR9fOPZok1eXLFBysKvJ7qhgywOKaa5XjYUq+gaiSfieyW/5ezkjy4Lh9NGcDfog+R2U
	 0kk87F+9jUD9ewf2wYceXjHsHK5J/ChpGLD/IY40FHmpYeiZv+xVuo4P7nu50HFZfAnUU
	 oS2Ig6pN3tTJDQeLkMXzm76qKa+5x4+pRBpBnYY+cdbRx4J0pwVHZv86t3TfDfM1Z2fcl
	 DGpUzSMPd9iuIJIjkTojzu7BB7jJqSwFNG2A3WlvqIm88U1qq7axA5Fw46oQLz4BcuIwm
	 36hZB3ds13+7ISQlYICP2MDdtqcD4+uky+Xxjy5kFs/ez17cv4+KYr812TnAOw4hsxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QkHhfFS2;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31188606A31D
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 13:48:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31188606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QkHhfFS2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797515333;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OfRDRmVKOUkELL2QVPB0o0rm2TlEGMWYl2Rt0JHRVXM=;
	b=QkHhfFS2FKGAFJCQn1OYZvOerqfSQOy3ldyLCzX9LGNXWQ0BhaqBCPe98X7Giw2FBo4YwF
	O1VA26Qz2TPxAT01K9d/zmamCDnIhiOf9T1qSzj+7e3q0Zj1L6rk4Cq6kK9F/MURvv14wp
	MAqidgVYLe4J9TpbQZmSfACW/VvQNUU=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-653-wbS3ao5YMseqIz1R6-i0lQ-1; Thu,
 17 Dec 2026 13:48:49 +0000
X-MC-Unique: wbS3ao5YMseqIz1R6-i0lQ-1
X-Mimecast-MFC-AGG-ID: wbS3ao5YMseqIz1R6-i0lQ_1797515327
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 974D4180047B;
	Thu, 17 Dec 2026 13:48:47 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 236CF1800BFE;
	Thu, 17 Dec 2026 13:48:44 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: David Sauerwein <dssauerw@amazon.de>
Cc: Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Woodhouse <dwmw@amazon.co.uk>,
	nh-open-source@amazon.com,
	Darshit Shah <darnshah@amazon.de>,
	Mina Petrovic <petmin@amazon.de>
Subject: Re: [RFC PATCH] KVM: Let userspace lock down KVM_ENABLE_CAP
Date: Thu, 17 Dec 2026 14:48:43 +0100
Message-ID: <20261217134843.129053-1-pbonzini@redhat.com>
In-Reply-To: <20261217132631.62269-1-dssauerw@amazon.de>
References: <20261217132631.62269-1-dssauerw@amazon.de>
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

On Thu, 17 Dec 2026 13:26:31 +0000, David Sauerwein wrote:
> Once a VM is set up and running, typically only a few KVM capabilities
> need to be toggled on and off. A VMM that sandboxes itself would like to
> refuse the rest from that point on, so that a VMM compromised later
> cannot grant itself capabilities the VM was never configured with.
>
> A seccomp filter cannot express this. KVM_ENABLE_CAP is one ioctl number
> for every capability, and which capability is being enabled sits in
> struct kvm_enable_cap behind the ioctl's pointer argument, where a
> filter cannot reach. Denying the ioctl outright would also deny the
> capabilities a VMM legitimately toggles while the VM runs, such as
> KVM_CAP_MANUAL_DIRTY_LOG_PROTECT2.

What is the usecase for toggling it?  That said, if there's one
I would make it an in-kernel, unmodifiable list of capabilities,
triggered by KVM_CAP_LOCK_ENABLE_CAP itself (and of course including
KVM_CAP_LOCK_ENABLE_CAP itself).

Paolo

> KVM_CAP_LOCK_ENABLE_CAP only locks down KVM_ENABLE_CAP. Capabilities
> enabled beforehand stay enabled. Behaviour is unchanged for a VM that
> never installs an allowlist.
>
> The allowlist bitmap is KVM_ENABLE_CAP_ALLOWLIST_BITS (512) wide. That
> also caps the KVM_CAP_* numbers it can express; the highest capability
> today is 253.

