Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621227;
	b=tX/3nhUYn+BQFz7ry0ypU8MqEldzSMtZk+yItB5tV2twJX+ziK+9kErfDr3Fr93hxgTH
	 HxTDiG/F5HDirWd7o/GVyNz5+FCf+M39CAFB/9y59ZvdGAFx2XyeX/n+cPrrOrq+ola8h
	 ISBdj6ox5OTAZ/Y9QK/WI6mDsXUFYJ//K+eLVNe6TCXEQ9G29Csl2vs7hFfFwWNLMAn+6
	 vbnise1REBtVmmZwZU5qifJ3Ium6rkIqH49xgrhAVmtPfD234Dh7/NLf2+UiTqrNeI5AA
	 XgkNwjET/rp0e0noJDu2e09TUTxrLgBXJEytf0g1zRnxa9LCmLReIeMFb/mVjCQl3+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621227;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=+qbvpmIXQoaekiPRvppyqU/6TYEZ7QepCvZ7nc/gdA8=;
	b=NXZbxOF4ICd0GZRWhiCJqYqAB5mQaIcWxTEVa7Q5Ab4HH+55KsCIfX80w310laoaMuPF
	 QYSPOuho8cKbnvdFQ6rnrmPXKM2+unVbM+RDR0ESrxUHR1dZVmRaB7D1/ZS6LDQhp038z
	 dXUBbJCzKpt+/EsH0xfdsXX+k8Ckhn4Q7RFr3rJ1Prk5l1ceKelU/c3qZ60uHt063hZK9
	 jdp+XRBC51LvluH0VKaf9eUyijXo5mbix3qb2jqLkNm4yXX42bdXujSZCKb8NYIrVvO5I
	 T81N1jM8Py4yGkfdUNT9/Ga6NaBxH1I2GTMHxOtpyogKmA09vo3JQwUganzNQLFKVQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=jNvbgmyb;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA29C606A32D
	for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 19:13:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA29C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=jNvbgmyb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797621225;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+qbvpmIXQoaekiPRvppyqU/6TYEZ7QepCvZ7nc/gdA8=;
	b=jNvbgmybioc4Kn3JnfQEyQ/m1eyO005Q/rtF1aF5zm/MxvuChSBHa+Py5HNp3dW/cYrPYM
	Bm6FKMy42DFMFr6IcHacFupWoxv+lLpnlX6IfaCLTN5f3eYkx85DOpWZRDGcVKhJ72yqHm
	4Oa88i9vfrNtiiQll12clqDDeHv7/3o=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-240-a4jK8zcwOS2mvYXwwjHPxg-1; Fri,
 18 Dec 2026 19:13:39 +0000
X-MC-Unique: a4jK8zcwOS2mvYXwwjHPxg-1
X-Mimecast-MFC-AGG-ID: a4jK8zcwOS2mvYXwwjHPxg_1797621218
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 735581800361;
	Fri, 18 Dec 2026 19:13:38 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 97C121800257;
	Fri, 18 Dec 2026 19:13:36 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: Maxim Levitsky <mlevitsk@redhat.com>
Cc: kvm@vger.kernel.org,
	x86@kernel.org,
	Sean Christopherson <seanjc@google.com>
Subject: Re: [PATCH v6 0/5] KVM: nVMX: fix nested APICv emulation for windows guests
Date: Fri, 18 Dec 2026 20:13:34 +0100
Message-ID: <20261218191334.369055-1-pbonzini@redhat.com>
In-Reply-To: <20261217024854.400060-1-mlevitsk@redhat.com>
References: <20261217024854.400060-1-mlevitsk@redhat.com>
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

On Wed, 16 Dec 2026 21:48:49 -0500, Maxim Levitsky wrote:
> V6: plug the corner case regarding the VM exit, right after setting nested state.

The only major issue reported is this:

[Severity: Medium]
Can returning -EBUSY on KVM_REQ_GET_NESTED_STATE_PAGES livelock vcpu_run()
for a restored L2 vCPU in Wait-for-SIPI state?

> If vmx_set_nested_state() queues KVM_REQ_GET_NESTED_STATE_PAGES while the
> L2 vCPU has mp_state == KVM_MP_STATE_INIT_RECEIVED and
> vmcs12->posted_intr_nv is pending in LAPIC IRR, vcpu_run() calls
> vcpu_block() instead of vcpu_enter_guest().  In vcpu_block(),
> kvm_arch_vcpu_runnable() sees the pending interrupt (vmx_interrupt_blocked()
> returns false in guest mode when nested_exit_on_intr() is true), skips
> blocking, and calls kvm_check_nested_events().
>
> Because vmx_check_nested_events() returns -EBUSY without clearing IRR,
> vcpu_block() ignores -EBUSY, leaves mp_state as KVM_MP_STATE_INIT_RECEIVED,
> and returns 1.  vcpu_run() then loops back into vcpu_block() indefinitely
> without ever reaching vcpu_enter_guest(), which is the only place
> KVM_REQ_GET_NESTED_STATE_PAGES is serviced.

I think this is generally speaking a preexisting issue with Wait-for-SIPI
in that NMIs, SMIs, etc. are not blocked and cause the vCPU to spin in
vcpu_block().  That does not even need nesting.

I will post a v7 that fixes the small bisection issue (for inclusion in -rc2).

Paolo

