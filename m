Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592894;
	b=WfX4wNW9McVdWC6eSWIqrAT8gHT+8m5Pd3tPPktoj3IrdrJjrPH2SHGPVAxDN5kJnekQ
	 PjcIiOs6eCivf8FhhLKHvKjRvRFWR6zpYut2A8zrZmzNQH24UJG8/q2E4Abla+EiH1BQz
	 WfjVzAmS3mdF+fXMvVdpRfLwk2gDv+VRSivc+uy8LF2p9LynmArBiKGnyI2eORh/PBZ5K
	 7kA6FwPtL1DWLSynOQh5yECAoBRuc5gzgb9ndMhYpx0OBIOj3SbExZuGd0b1lFL0QPVPS
	 LaSfIUf+ogPZA4B4ECLxbFmAbTqA+ehZiI/UszkJRIgrjBi1+htlKhJ1N2QUaRxXV1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592894;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Omdsuo1R5XSyAIraimZ6AdB2lZ8KGNlAqTetF2RD8Pc=;
	b=smP4n3QsKEyKhZjOj7pNyEMb370Z97Xt6E94kRo3ALjm6pyvcu5FLroPn8GRGhZ8KwEN
	 SgQo4nPxc2hmqUvRAjIOeIKfMJeub5JnaqGniV9MIMoaAGS8Oj3bA8CXh1srThmkBMjmL
	 M72gAex8iU4DpSRVnj0oePn9tMhET9vf6RNURQpe+jwAKlsuuUvJfHEiVBdnHz54S5Q1q
	 ayVxyiQsjEq2k1UnsIzvzoP9Urjqs11vRpRWGSRSo9RqcvK5eoXNebHKedllb40g6f+Lg
	 2aC7H7zwNafjwx+/SvG2nleAC5HMyunXrVs/ukw1mWEOMHwxupFdvpiNAmqN85C145Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=Z6oH60Xl;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84AC0606A331
	for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 11:21:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84AC0606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=Z6oH60Xl
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so1339214f8f.0
        for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 03:21:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797592893; x=1798197693; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Omdsuo1R5XSyAIraimZ6AdB2lZ8KGNlAqTetF2RD8Pc=;
        b=Z6oH60XlMBdEAuZSIGkyv2fGWPEh35CO8Pa9pr+fw1L3Zn2b67SOi4ukwbiqOpIXob
         QL4ReLwmkNXHjfmzdsQtYJGXfx15NDZ9KIQwaj7u9bplUWP4kPsW8odKjwXfit1kFfT3
         4Dtly/Rwe4A5VoIMxluZGXRMoETfwx6m5IVSgSACT6/cZXA4T6KcakxgHH59OojolysY
         2XJxrYos8+pU1WULJKundqB3020Zea5c26M8Patd6/XoLnOkMamlRoSlZOJ7dG+QaKLJ
         QyagkgnDRCEAo5lmEraJv6qESwC3mwIYd298Wjupi0xseQPTaafJhg8MaTOMIOIBRZCE
         LJ9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797592893; x=1798197693;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Omdsuo1R5XSyAIraimZ6AdB2lZ8KGNlAqTetF2RD8Pc=;
        b=LQLMSP8M49z5Bsv9L0vJVbEWJgSl+U6TW7TLS10J0Gb1uGOWKVl9BpkseZZX4PLtpp
         SOsJFgT2+mT8/ksw0HFN/9lbSKdcTpXMZV4VPpVhJqFOWtWld7FvkaqhcuTLhsHpGYKu
         VtAF9xznZU/XlrM6TAgK5AjUiL+AUBWAe77r0G+hpfebjTwTl5R6RSRHN/20ampWsnms
         QXJ3M9DHzro2xHykE83LiADrLuBvPNSzSRdzi99VmKksn6uTTEiii0KpvpyMsMCegvh3
         ji5887HDZKaKmPlX2kCnALQJU1iWRK7X33QnYskbCR0iquLWzf+a7+RCPtYGEWv6W7HO
         IRCw==
X-Forwarded-Encrypted: i=1; AL+hErED58Fbc4ibb2CU2Z6bWPCe6k2Uh42SlXRf4/qfYbMcVpW6fO1dBzTQ0dcxM+znQ2v4NPk=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/tDZKx7YlU1o7QjAzzIxwKmFVAP30I8e1qPfK9WudWpyz8K7+
	7C7IIXa00Ac4VdsUZhV/Kr0AS22X6exv3RcqxhdKHJ8XiYEHB12xfe7Qd/KlPwoSV7Q=
X-Gm-Gg: AZFdTZewz22PpLzjq/+uG7kVllrICuaU4KDlSbqxi9xRcws2Qwm4djDr6w8wcftLo7Y
	RefXOBWE6b8jilMC2RohQJf42F4Q7h77h+S5HKXz7Yte/m3WpVGo0v7kzOtG65krAmnsaITxzwD
	I7BcoAH9uTI5cSq0yNgItvLxo6ePvNAfZMVcTKUYdmzEdoHlvHJ9kbg95/L+e5nnRQX3I+LFCw9
	sUhCWmuqbOcWp1RG8wR61QByS5Qgex/kj4/ywemB6GinLmr6cRfOYI9q43sNSW5eRT0G0dF/ux7
	1N45j8XwaiZuZFG2YqDrAorvbYryKX3MpMzH/WcRjjiL92Ql1XYwA5Fp6wpirmlfwBJEoLYNv4F
	UR9/IQAUnDj6BaleZiEyW6uNdEWkNz07gMJuMy+O5/eMJ5c4QUhrBkTL67h3Z5o6HIK3VXnw9Tx
	Fc7v8wAsqzJIIjJZyLXcxDJngdxZhfhkK8iEp2rgq4mdC4JDK5Bav66hQ4lG4CYWD1u/1KNEApn
	K+TRrLIQirgLuMSJEIgZJefBhcXVOAGDEFFD55+aXR+Vo+UiDiY0YFwqKzj4Mw6UOBr/IXXNjjd
	neBtgz8BPUQ9tGgzE5kUAu9eT8pvpM4pwYvJSD213Q==
X-Received: by 2002:a05:6000:2307:b0:4ed:b3d4:4b4c with SMTP id ffacd0b85a97d-4edb3d44bdbmr1980497f8f.5.1797592892799;
        Fri, 18 Dec 2026 03:21:32 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb6d1e21fbsm14758960f8f.47.2026.12.18.03.21.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:21:32 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Fri, 18 Dec 2026 14:21:04 +0300
Subject: [PATCH 2/5] KVM: arm64: vgic: Don't lower max_vcpus when
 kvm_vgic_create() fails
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
Message-Id: <20261218-vgic-setup-v1-2-b4fac7ab895f@pereq.eu>
References: <20261218-vgic-setup-v1-0-b4fac7ab895f@pereq.eu>
In-Reply-To: <20261218-vgic-setup-v1-0-b4fac7ab895f@pereq.eu>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Eric Auger <eric.auger@redhat.com>, 
 Andre Przywara <andre.przywara@arm.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>, 
 Sascha Bischoff <Sascha.Bischoff@arm.com>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 kvm@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Dan Carpenter <dan@pereq.eu>
X-Mailer: b4 0.16.0

The kvm_vgic_create() function updates kvm->max_vcpus at the start
of the function but doesn't reset it back to the original value on
any error paths.

I'm going to go out on a limb here and say that I suspect most VMMs
will give up if KVM_CREATE_DEVICE fails instead of continuing to try
use the bogus VM.  Thus, this has very limited impact on real life.
However our internal model is a special kind of stupid and will keep
doing stuff.  ;)

Delay setting the ->max_vcpus until the end of the function.

Fixes: 3caa2d8c3b2d ("arm/arm64: KVM: make the maximum number of vCPUs a per-VM value")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 arch/arm64/kvm/vgic/vgic-init.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/arch/arm64/kvm/vgic/vgic-init.c b/arch/arm64/kvm/vgic/vgic-init.c
index 7050e274b742..4af558a20751 100644
--- a/arch/arm64/kvm/vgic/vgic-init.c
+++ b/arch/arm64/kvm/vgic/vgic-init.c
@@ -72,6 +72,7 @@ int kvm_vgic_create(struct kvm *kvm, u32 type)
 {
 	struct kvm_vcpu *vcpu;
 	unsigned long i;
+	int max_vcpus;
 	int ret;
 
 	/*
@@ -130,15 +131,16 @@ int kvm_vgic_create(struct kvm *kvm, u32 type)
 		goto out_unlock;
 	ret = 0;
 
+	max_vcpus = kvm->max_vcpus;
 	switch (type) {
 	case KVM_DEV_TYPE_ARM_VGIC_V2:
-		kvm->max_vcpus = VGIC_V2_MAX_CPUS;
+		max_vcpus = VGIC_V2_MAX_CPUS;
 		break;
 	case KVM_DEV_TYPE_ARM_VGIC_V3:
-		kvm->max_vcpus = VGIC_V3_MAX_CPUS;
+		max_vcpus = VGIC_V3_MAX_CPUS;
 		break;
 	case KVM_DEV_TYPE_ARM_VGIC_V5:
-		kvm->max_vcpus = kvm_vgic_global_state.max_gicv5_vcpus;
+		max_vcpus = kvm_vgic_global_state.max_gicv5_vcpus;
 		break;
 	}
 
@@ -149,13 +151,13 @@ int kvm_vgic_create(struct kvm *kvm, u32 type)
 	 * creates them.
 	 */
 	kvm_for_each_vcpu(i, vcpu, kvm) {
-		if (vcpu->vcpu_id >= kvm->max_vcpus) {
+		if (vcpu->vcpu_id >= max_vcpus) {
 			ret = -E2BIG;
 			goto out_unlock;
 		}
 	}
 
-	if (atomic_read(&kvm->online_vcpus) > kvm->max_vcpus) {
+	if (atomic_read(&kvm->online_vcpus) > max_vcpus) {
 		ret = -E2BIG;
 		goto out_unlock;
 	}
@@ -219,6 +221,7 @@ int kvm_vgic_create(struct kvm *kvm, u32 type)
 		kvm_timer_init_vm(kvm);
 	}
 
+	kvm->max_vcpus = max_vcpus;
 	goto out_unlock;
 
 out_free_private_irqs:

-- 
2.53.0

