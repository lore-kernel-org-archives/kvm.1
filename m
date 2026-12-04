Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374114;
	b=op1DR+Ss17NxGHo/uwAjFH2Qid8NBtFJ29Z80UYz+mP3GUHQ0kB5NirylieURcy6BllR
	 Iu8H7lmKlJvC5zqovSZkA/rtCAm5urA0bq+lqL/CpBZbf9ItYAcW9KSJJlD143cxMSCfm
	 ZKOpGTJmCThg4Tv0POwb+mGALfrqKFDZR68utoj0YgEmTgH5kbizsVKainyb2EcrZUPJZ
	 7+gpySVVrsq+6lYGB08vUVLRTvaVTpyF1v7/EWXA8AmF5hKl/oyDiKk9KUCzOsW3jbwjg
	 0v75uRVnc34TNbelvG28r36T3AnNNvV5uTW1lKMYvSpFrhGk45F2y94Axs5JKkQ1H0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=7Yb8cBBFaSiz9En7Z6XhvBshjgPqD3yaVPHN8aR/uDA=;
	b=tDdgCwA+J6GUH66QnAMTuYbtSGXFf0N376Yu0K1IYaCxKg0+Dq8jUo+zBpSSrC5XPad3
	 dbEoasi2Dyy1nIUp6cjaX6VE8hpMjpn74MhEydYBl25w4LOYBuYNnJDSKZ+DS4AYlnDps
	 KgPPNdf6qzLAAyrxR6KYsSQCJIZ1ZijlXIDseQWCAcLbJ0PU1CHJKRSO47toIlX/+1IAp
	 D8yDP8hm7rV1/An2hjeNHQu62KinpOYuQi/Q83UjhtD7dGK9zPdSlU6AipE/U+tGyZmL0
	 +sxlT0N61trgu/MMuGbO1K3GYgDC5CL1Z0mfLtBZigx1sMGg4r/rcxHHLEFNVbQzceA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b="EDIkYTV/";
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11AAB606A336
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 08:48:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11AAB606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=EDIkYTV/
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso3457195e9.0
        for <kvm@vger.kernel.org>; Fri, 04 Dec 2026 00:48:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796374112; x=1796978912; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7Yb8cBBFaSiz9En7Z6XhvBshjgPqD3yaVPHN8aR/uDA=;
        b=EDIkYTV/VBdawSoxUsTcAb37z1hf4+NdVaylygGe+zZroXCsBITg4tjj/pxod+4cXm
         knMAKmmt+zaeEtvGGFr8geBMc6hd4Sim7RP7GXqLP/AZpB572Z+7ltwYDrq7ZRyA6PPC
         aJKBiy5r4MYBeyl5/+LSjUrc57mIF8Dh7yCiKlBoknaBqwlcOaEnPkl3aV7M0e2Je8aM
         H/qHyVQWlr3gBVH8le1yWJjtuWNKpQxpwwS8fdYsjvR0l0An68rcXPD289badGSpL4uS
         Zfwp2MBDvXHLdOHUzGud1HrEjt5m7piHo+MWVtvlHjbE2hWy2AZAK3pma1Cr6wHy7GJW
         bcHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374112; x=1796978912;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7Yb8cBBFaSiz9En7Z6XhvBshjgPqD3yaVPHN8aR/uDA=;
        b=ntcoL15qqI6FbCg5y+/c8Q3MgRxFfs0cbhXJWYGuG1EHEkKlxaJWYHOW983ZIvIOPZ
         MlwZYsaFhUHUVKqDzB8BR8kYUcJpRdfYfKTAwZtmtYjRCL2fJKxP5ae5MeLPOEEPpzs0
         0JH3g/AqNrv+Fp2IaDJKFNgtkEpqZq9ub9XxyigVoyQL9o4SsHuni3mpZspkHOaBVXHv
         X0Ad9j8BzwLXKZAECLB3GoDca1GuJGpRtnoHKlhZ3A1FCQT6EwoEIdW2Yet7o2HdP7/8
         YUX7423dUfIAcUcI9Bnx2Xr4QxjAXZ69zbIGNzCdUStZYYcf0kF6s5XuiWWWzpiAiQq2
         Vp+Q==
X-Forwarded-Encrypted: i=1; AL+hErFIlxDJqVKn2mVncjpzLtU1bk6c/euJyt3ctOHYkKm8OlGfIeUdHZrWbdTMvovZtQT5CBo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8nO8MwMFg1oQmvNbftOXNEUBgiBlNGV5xOGLPwlGj81SHguSNm
	OnRYpeE9UbwTRRPXKKnOAS4jHJ1aIizg9Cv8rT0vFmqdaMjTl5OdGKXeMQ/8/ad1Jpg=
X-Gm-Gg: AZFdTZc20Nk7soaLXvMYMqZkccyYhGUKpkqEwINLMZbZzw0op8GJJLwitcGmn8Otq2Y
	1ODSp8hG08OI+L35sKYLhWz+q3OhBhX57+L8RbfjwsnZQd5lMFbbvM1cMp7/WfokjsZn2STiTO4
	10oaB9fwyOuDAET4vJ/sRNBZHDJqeQ16Wa4I1yUJOOM4mo0S/jj4jYha47Vhd/Jl0YaLCUBTo+P
	0AW79WTi6BbGh3xHlxVdu1jDGoq9KIRkiKzS/suoqJ8P2hTMblJHVcuufGDKB4A/r047zRcFqiK
	utOjt6CWlXeOuJObN0dHUMvXpMtJUe5s9SEiB/1PVgxALoJKlF5FRWs4e2HrSZ3DzfQUEgUEQSA
	WHBYJikFskBg18qhPMinOECRsSJOAhUeWYUf2F66o74ExTPwlflvUT84JQx4LpbCC9PPUNtdZyx
	ykfOn4Mncc8mXjp+mLila/nm3RqKRLXHRjQipVOEI+pUU5W/naDXn0a+J6kIUoLFblSPRnlci/F
	gi1ssKC8muxg1NvpyQh9owlJWRx+bCc9H/BFbVNqqWPKvTFJ+t970VSpOlvM1aaNoqeoU6ARzut
	9Xoo9+jhVnRH1ANclnM=
X-Received: by 2002:a05:600c:1d0d:b0:4bb:5c97:f4b1 with SMTP id 5b1f17b1804b1-4bbeb8e0cb7mr24740755e9.24.1796374112322;
        Fri, 04 Dec 2026 00:48:32 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea285a26sm36324285e9.7.2026.12.04.00.48.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:48:31 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Fri, 04 Dec 2026 11:48:10 +0300
Subject: [PATCH v4 6/9] KVM: arm64: nv: Replace a pending SError when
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
Message-Id: <20261204-double_exception_v4-v4-6-523921511673@pereq.eu>
References: <20261204-double_exception_v4-v4-0-523921511673@pereq.eu>
In-Reply-To: <20261204-double_exception_v4-v4-0-523921511673@pereq.eu>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Marcelo Tosatti <mtosatti@redhat.com>, 
 Rusty Russell <rusty@rustcorp.com.au>, James Morse <james.morse@arm.com>, 
 Eric Auger <eric.auger@redhat.com>, Sebastian Ott <sebott@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Dan Carpenter <dan@pereq.eu>, 
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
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
v4: no change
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

