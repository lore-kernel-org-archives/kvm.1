Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028524;
	b=dDNSDxAhKysu9g7gx/G8n0s4/zGaiAr2A8VrfH9ynFmQy8Fd6YkOgkCzobrEPflr6nwW
	 bFqWiebuLVEevu8ADwSak3g39Nk+eaV4/spQ9jQHB0TAea2x4nWohkzceiMRgdY90wCY/
	 0sUbPnwqYKDiaAmV9yZiiEjJxrb3M9dECz/qpSpwdtGgf0TRySIBbGJN1iW7ZN0ak08+O
	 +6sq2FyHM2LA5S30/VOxXCfywOah8DYL+HHJbIyRHaihWRty5klpiVrs+zdY+wlLEVQe7
	 /pkhMrb25R78MFH4GYnzRHxkJqaUYT2S68myA35vU4JDHceSqfORK43SyJyLo4O25tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028524;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=9Uu7SJVciUVRBD54igsENm5KVha62oQwpgXU1M0a59Q=;
	b=TBBdh667Ds8w3CgHUH5aLTcgb0xqwr8F9uV1lGIcMXBSlYzVk52qrNJUv1ZL57R4FR+t
	 GAM7M8wJ2cH9jzZqm5+/AbKeU8dkD5wYfD/j+nSj+OWObVICmW6Fb6/EFX8zznUtQCHZJ
	 DTOj847gH50xf6f2lK0CwyqEYwtQjgnlaHqQSMy35cv0SLeS7+shLDZdBuqNEIW//yoCY
	 ObIqh/9RDsigGP9mmjMChs03dfbtuS+bBh74YGNTjmA3Z361f9uIyn7tjJF0sW+g3LrdQ
	 jQO2ONHhNlQSmT2sjKP8YPNDvpp0tOwxZmgjfOHp9DTLGUcWZBmdXX6Nr/WTklqLrzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=BAkVKAyL;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9068F606A6AC
	for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 08:48:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9068F606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=BAkVKAyL
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so104616985e9.2
        for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 00:48:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796028521; x=1796633321; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9Uu7SJVciUVRBD54igsENm5KVha62oQwpgXU1M0a59Q=;
        b=BAkVKAyL1micY4z5jZII/Pk9VRIeZ3k7/gZNLi7P+VO2Z7fFdhts772Z0nLtihPKK6
         zyya0xLZQwfv7C+Cetca2xIG1TAtFF5GTDyeYf47MsLbkehkklxGBLVFXBoLADzuWKa7
         ARnah+Wg5n5BClWitaFAZftdpsvHSW1g7omotyxJKELGqWx6XlcFMwU1/A1mwfodolWv
         YkkwYjmHRxOmhkUFTRq0XF+IxPUubep0e1h225BOcOlZZPrcDxlUCpqNZKlrLo8kuHH7
         lwE7oXjyVH44J9/d2iDaPX565LPGyupnkcbPI12HxXQNurB/Y8IkO655yhlofAvGKyCP
         PnFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028521; x=1796633321;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Uu7SJVciUVRBD54igsENm5KVha62oQwpgXU1M0a59Q=;
        b=GVor0okKL+K4tb84tCNkUaI6lF6t7Ogs1eD4g0eAsYdq8zPnv4wEVrun+Bu3t6TFzb
         dnS1VKiYw5+wm+2AtpC16Knh5VwYBe9+BkXEU3PDcNZy4Ad7S1thcqKVAFvQCT1fWhRr
         hQeJRTktxzgAaABSWE2d8lpgV3BeGn846gwJAuor/wkoZsqT6nt79G8UW5DvAv4f7OCA
         8WFdybGzc2WP6UxjCEqARe62lZMnBBKOYuny49G/DypfO3zJqcVPxAtgFqcQrMX2Yoon
         1Gwu7YIfc0+z1u5mJV+N7m+4uM1qYXAv1UhIRTJx+mSqEZpGEVSXvkX0yBlQY+1DJEXh
         a1pA==
X-Forwarded-Encrypted: i=1; AL+hErFW2jDQRXi+zNp2+bc7jfWgQWIQoyOd4eRuIlRKglevaJCoVMzXkeJ4wg+I0RkXf4TQfzs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8RsDx7k2nwmFet7NyI4TKe2wo3p0uANlkL3JCiNG7BZ8qqrQbq
	Obihfk05FzN7m5HQgiJWbVRKYGZY/AykpCwtg18X40dEcxD0Oa+EKWtNmvlbTsQs+ds=
X-Gm-Gg: AZFdTZddxEfZdEiVQM4DA+Pw+MbzjcT5lhZEL50dbrdlcFr6g6lWUggnCz85kjB2I5C
	WhiQtQWjwAbSZk45MwgrE3eZpMJnpzgfV6Oq0bE+Oj5OJbuql8MBOh/SdEcQBspZhW95Abe6nN2
	J2J+CjVorTZvZVP3gTMfyGARUzfKe5tVxdXJMhF8yXF9mdbYRv9zJcwvqH5ccGW/OdOKLRnjsH0
	li79dRAErRri0ITS8U3IyiqPWrtM+z/SjKJon7jUgNHSXizTYuzludph188PMUOhLE8qAaHbn2D
	DYORplUkMtLOZMlN8QtzPLzoX88BgSYjS7Y6d2RgWmQeHaW3EZ3TSdCLhvf3jMEieMkkQhioaBK
	VCYkZvsq2xt4jF20tYZd0nT96GrEiU/g+vnqz3wahCZ/Otw9k43Es+ZJW0ROUaaD2sx7XV44lGV
	icBYDIc+wHmfWHj2Cw8o1D8ecb1eB7GxajLDUfzGTuYipJSjscY2/uwZbymbnzS0j/eNp/qAE2V
	PcW67gqAUDTd8p9lTZiNwfwfDX2QBWVDykpmCY/VXxFAtHqIhM2cuIc71p78gjyH1uWTzy2iJiA
	zKZo/cPK+3XQzLvun07N1pv/262idYd5AL/h3yLy
X-Received: by 2002:a05:600c:e558:10b0:4bb:c9f8:aeb with SMTP id 5b1f17b1804b1-4bbc9f80cb1mr3657735e9.1.1796028520907;
        Mon, 30 Nov 2026 00:48:40 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b3a7sm1019819865e9.3.2026.11.30.00.48.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:48:40 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Mon, 30 Nov 2026 11:48:18 +0300
Subject: [PATCH v3 6/9] KVM: arm64: nv: Replace a pending SError when
 injecting a new one
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-double_exception_v3-v3-6-864856664b26@pereq.eu>
References: <20261130-double_exception_v3-v3-0-864856664b26@pereq.eu>
In-Reply-To: <20261130-double_exception_v3-v3-0-864856664b26@pereq.eu>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Rusty Russell <rusty@rustcorp.com.au>, 
 Marcelo Tosatti <mtosatti@redhat.com>, James Morse <james.morse@arm.com>, 
 Sebastian Ott <sebott@redhat.com>, Eric Auger <eric.auger@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>
Cc: Dan Carpenter <dan@pereq.eu>, Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0

The kvm_inject_serror_esr() function injects SErrors as the name
implies.  The bug is that it doesn't handle already pending errors
correctly in nested virtualization.

In vanilla KVM the kvm_inject_serror_esr() function always sets
the SError to pending.  However with nested KVM, it might set it
to pending or it might deliver the SError directly.  We can only
have one pending error at a time.  Imagine we enter the function
with an SError pending already.  In the current code if we decide
to pend the new error that's fine, everything works.  However if
we decide to deliver it directly then the pend flags should be
cleared but they are not.  So we deliver the SError directly and
then deliver the SError that was pending on the next exit or entry.

This bug can be triggered in the current code, however in a later patch
in this series "KVM: arm64: nv: Re-inject a stored SError after the exit
is handled" the bug will become much easier to trigger.

In the current code this can only happen when userspace changes where
the SError goes between two KVM_RUN calls.  For example, userspace
injects an SError with the KVM_SET_VCPU_EVENTS ioctl while the vcpu is
at vEL2 with SErrors masked, so KVM sets HCR_EL2.VSE.  Then userspace
uses KVM_SET_ONE_REG to move the vcpu to L2 and injects a second SError.
L1 takes SErrors from L2, so KVM delivers the second SError to L1
straight away, but HCR_EL2.VSE is still set.  When L1 unmasks SErrors,
it takes the first SError as well.

After the "KVM: arm64: nv: Re-inject a stored SError after the exit
is handled" commit then kvm_nested_sync_hwstate() only stores a pending
SError when the guest exits.  Then kvm_nested_flush_hwstate() re-injects
the SError before the next entry.  In between, KVM handles the exit and
may return to userspace.  If userspace injects an SError during that
time, for example on an MMIO exit, the stored SError is still pending,
without any change to the routing or masking.  So this patch has to come
first before the re-inject path.

Clear the pend flags unconditionally at the start of the function.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-229065@kernel.org/
Fixes: ce66109cec86 ("KVM: arm64: nv: Take "masked" aborts to EL2 when HCRX_EL2.TMEA is set")
Fixes: 77ee70a07357 ("KVM: arm64: nv: Honor SError exception routing / masking")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
v3: Add how the bug is triggered to the commit message
v2: New patch
---
 arch/arm64/kvm/inject_fault.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/kvm/inject_fault.c b/arch/arm64/kvm/inject_fault.c
index aa2011cc0d5a..0f6a89b65074 100644
--- a/arch/arm64/kvm/inject_fault.c
+++ b/arch/arm64/kvm/inject_fault.c
@@ -361,6 +361,10 @@ int kvm_inject_serror_esr(struct kvm_vcpu *vcpu, u64 esr)
 {
 	lockdep_assert_held(&vcpu->mutex);
 
+	/* A new SError replaces any that is already pending. */
+	vcpu_clear_flag(vcpu, NESTED_SERROR_PENDING);
+	*vcpu_hcr(vcpu) &= ~HCR_EL2_VSE;
+
 	if (is_nested_ctxt(vcpu) && kvm_serror_target_is_el2(vcpu))
 		return kvm_inject_nested_serror(vcpu, esr);
 

-- 
2.53.0

