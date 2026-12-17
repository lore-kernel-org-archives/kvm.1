Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797475742;
	b=tn7bwdBSk9ilRX4IAtgxHmhXy+SbmfH8wV63qReCBqC3WzlU7UsHCIoY3hADnnD56sgH
	 f5M5L1nPyGlcXXp4BoqmggNg9h91n+kVy1YS52zDpkV7nGg1L7MSp/PBU1hyzwi/01p2M
	 p3r8j3nUuGLB4BCdr0dbWe1r86AKadJMU/E4SZeWst9HQci9ZRf544JSJQgkD3O2Mt1WR
	 JpiregASQjDRaucvpQSwJ3GqyViahSp6baSprXLcWkcUOaKv4tH0HWJgve1OwTnrEf8sR
	 1iL6fzkw9ktFbyriitsysj9DtRG89gdg0splJhUZVRg53t9DBnmX46LnlqNNOiNjZOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797475742;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=GJXU4o3CJN3uEqoKBj5rclf5uQOXTe8lY0d72CZ88sM=;
	b=MsiwXAxC/j6daeZEoS3PcsTNKjcD5IETXb66JI4esQL/LBDuLPQ+m7GwyiTC13ladger
	 h9D0oG3j0xpcXQRg48aTygjLs9tS+E7Ntvi+Bwp1VZDOIBcTy58PstzJcUQZMK38xm707
	 5swKFMsvJUOa+k7hRHUaP1Vkokw1FWZjOdw5/IOyxpVW9Z1wnBSqyCShPQ29I0jDMAEpD
	 1U6jJnIiFCjgq8YE5knZf0KjvPmP1ZF+oDOKgWaEiPWYSrbOUviu2oEYWImhSR0Xwo2cy
	 vGUzKLRwdFKTlDrcm7KG2qZmBie7ccEEoICqEML1RcYOHnCO+SNxjxLgrn1vp82y7iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=T9258wNI;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAF92606A321
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 02:49:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAF92606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=T9258wNI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797475741;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GJXU4o3CJN3uEqoKBj5rclf5uQOXTe8lY0d72CZ88sM=;
	b=T9258wNIDQntxUUMqscuq36Pvdq+u9uYcUHnCDEhzeMnuv3IjmkBnIuEpwnQS3IePu4yiV
	gDDfJSIggP2aT+/D8n1VqOsEjayKLcMM56Y3Pn0mX8sq4jvEG6ZeeiwbR52TMUrPo9gi6a
	LAyaHGmvGPj8BLiL8VVWvM/msHyl5+g=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-332-fRpDLJ2EOoWidPCiOxwzGA-1; Thu,
 17 Dec 2026 02:48:58 +0000
X-MC-Unique: fRpDLJ2EOoWidPCiOxwzGA-1
X-Mimecast-MFC-AGG-ID: fRpDLJ2EOoWidPCiOxwzGA_1797475737
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 356791956088;
	Thu, 17 Dec 2026 02:48:57 +0000 (UTC)
Received: from mlevitsk-thinkpadt14gen3.ibmmarkh.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 46AB8180047A;
	Thu, 17 Dec 2026 02:48:56 +0000 (UTC)
From: Maxim Levitsky <mlevitsk@redhat.com>
To: kvm@vger.kernel.org
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	x86@kernel.org,
	Sean Christopherson <seanjc@google.com>,
	Maxim Levitsky <mlevitsk@redhat.com>
Subject: [PATCH v6 1/5] KVM: x86: nVMX: don't check PID.ON when processing nested posted interrupts
Date: Wed, 16 Dec 2026 21:48:50 -0500
Message-ID: <20261217024854.400060-2-mlevitsk@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93

Despite the suggestion to test and set the PID.ON and avoid sending
a posted interrupt if it is already set, there is no requirement
for this bit to be set for posted interrupt processing to happen
when the target CPU receives the posted notification vector.

See section 30.6 POSTED-INTERRUPT PROCESSING:

   "The processor clears the outstanding-notification bit in
    the posted-interrupt descriptor. This is done atomically so as to leave
    the remainder of the descriptor unmodified
    (e.g., with a locked AND operation)."

Apparently Windows' implementation of APICv does exactly this:
it sets bits in PIR, without bothering to also set the PID.ON.

Fixes: 705699a13994 ("KVM: nVMX: Enable nested posted interrupt processing")

Signed-off-by: Maxim Levitsky <mlevitsk@redhat.com>
---
 arch/x86/kvm/vmx/nested.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/arch/x86/kvm/vmx/nested.c b/arch/x86/kvm/vmx/nested.c
index f0d75f5a968c..1e60a3be0f30 100644
--- a/arch/x86/kvm/vmx/nested.c
+++ b/arch/x86/kvm/vmx/nested.c
@@ -4042,8 +4042,16 @@ static int vmx_complete_nested_posted_interrupt(struct kvm_vcpu *vcpu)
 
 	vmx->nested.pi_pending = false;
 
-	if (!pi_test_and_clear_on(vmx->nested.pi_desc))
-		return 0;
+	/*
+	 * Don't test the value of PID.ON.
+	 * It is valid to trigger a posted interrupt without setting this bit
+	 */
+	pi_clear_on(vmx->nested.pi_desc);
+
+	/* Ensure that guest sees the change to PID.ON before KVM harvest
+	 * the PIR
+	 */
+	smp_mb__after_atomic();
 
 	max_irr = pi_find_highest_vector(vmx->nested.pi_desc);
 	if (max_irr > 0) {
@@ -4210,8 +4218,7 @@ static bool vmx_has_nested_events(struct kvm_vcpu *vcpu, bool for_injection)
 	if ((max_irr & 0xf0) > (vppr & 0xf0))
 		return true;
 
-	if (vmx->nested.pi_pending && vmx->nested.pi_desc &&
-	    pi_test_on(vmx->nested.pi_desc)) {
+	if (vmx->nested.pi_pending && vmx->nested.pi_desc) {
 		max_irr = pi_find_highest_vector(vmx->nested.pi_desc);
 		if (max_irr > 0 && (max_irr & 0xf0) > (vppr & 0xf0))
 			return true;
-- 
2.56.1

