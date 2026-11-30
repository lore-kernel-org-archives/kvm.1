Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028511;
	b=BWilCisDL4HeQ72FJRiEMm4z8EhaLjqyMXyiTa/oCdqoeqxDGOCRMsqAAewInpY4rzNV
	 gQDaY9Rfwd/NSillMOsXqw5xCpwIZP0ZpVV8uOewB0TJNy47Srns/LUvI/70WywgoIPTq
	 6B622DWJ7NgnhsR2QS54GmgTxAtg3/Vl4sWV+RMpay+SE1AxafHEfjLgm2aFxCXXcrrji
	 H6ZV+HUNR5pcpcoseTXC2U8lmSFz2LXn6PYOvzLu79jqTaM4QtD/8AZtexjz7galy/Zd+
	 ZxBmH6XT9CFMyPtcOV1imNecY1+r0dtrg9Jo4yQgYNFKfeDAj6EC14oaXKGpKD8XMkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028511;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=WMH2o6WHNJQohLi1xycZEhuYENjvNoY0tcGLOiOzuOA=;
	b=vARbesp4hgGMXo1UDRlIyN0uXadhuP75rdT/xFWAm7jmSePHSF981NjhbAaJ9nYBWcaR
	 bkFU11DqqEecSstMnMorfxAxqeQFrBW3s0pXTrPnWMnUL9ILv5lr8RI40WOUlD6l/MPU0
	 c8ybHZ1xLGeCqOEr8+RbqBgxlhe9KgLG702N6jat6Ao4Rm3VTx7yC1VCeey3rS9zhEulh
	 vP0qm2xXhBblq0PPmRGGnbrIuVISZU3DcqGrkPipuR2+gOD6t5bj5kEgbWenXJhn1Verz
	 Yl1gSx1J+bsv51fCJbISHBRWehignEX2q12WYcGdOxIuCeOts8NbzySrE0/YZ7uUpow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=GtMxqxEE;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ABD4606A687
	for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 08:48:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2ABD4606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=GtMxqxEE
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-48e3b22e971so5209798f8f.0
        for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 00:48:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796028509; x=1796633309; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WMH2o6WHNJQohLi1xycZEhuYENjvNoY0tcGLOiOzuOA=;
        b=GtMxqxEEvZ7EhQxHIq/NB0xF+NaE/xr9nKnsFVeDsDB7j8EqyeNLyI3Qg87QyjP1wl
         fySt7FME8JfeUu1CJwfCVT20CW+JfwqQmESKsCiS2n0aW6PrkFldf01M94u9ZXLFVPZl
         QEhYNBg0o3BImD0OhBU+o5TTjwNErz1ZMxAERes0lz5oUO0+f8xBmh4ouZy1tWaAw3BC
         oO2tFsfAfDsE4glHjvoj0+1vHtiY2WCEU+5jNCnS1q2uXSYJ86qeayAOx5XIq8oIkvxb
         1UEjZxV3nwIkT4Jo269DKl9PeKIVI4LzjX68NnMche5iJ4KeKjnEWJ/r/jc3rM7LbUui
         bbcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028509; x=1796633309;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WMH2o6WHNJQohLi1xycZEhuYENjvNoY0tcGLOiOzuOA=;
        b=RbwOLvD1bmC8YL7kPJlzPxMphKXYVMN3rXjuxU888mg2anegWKey2ktheoACc/6SqY
         g4GbhetAnjvZ1Zl1uZBoegHidkmI1JmceLiEQmAcZPM4Iej9LnITuwzC8xabGhNknaAb
         f0KN1pkEg1TIAVmdr/WY9MgSJHhZrm40tAnn4fb+P1VpisIUuo7uFvhsBKkdg7oiu2mA
         dW2qamtD7lnK1bnsaorsqP+/kEmVVX3UIW4/trrsnp2wMJSniwIHSXq4rJykj47VENQb
         DaZ8BAWYShYYfLBcehI7zZ/+NXaRY8HnfUj9Hi4cyVC8dAuU6yIgDNtsH5hiiZGktfuF
         jJtw==
X-Forwarded-Encrypted: i=1; AL+hErGUKSDyFZup4hT9r4OewmwWlCruyIiJhc11zCxNlvYDmsAwMl2sbCiQyIWblo2AUrvJRLE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8o0cfYYnVver89hzlZKT9Ex+WqRUsFC177vDMoY5vvADFOMdOi
	bI/KEvgvLxeUR4VnM2HDJTibdMhB3GANHIZEl6Tm8uEb+gE1lK+2FmvPl7WCsO5uQcg=
X-Gm-Gg: AZFdTZcnkPDWygymLV0WCx70ClXcHYF8h28lSewJAkRFsquB0Lm0yGm5LtcD4a0RolJ
	1Vki7SQT7Xtya3yrsgZqGo2swHuXsDqICiwyUq+T7u2AZ9m0HhLk/452zi5A6YEDrBPMkiunLJ9
	gBu3vWaPG7EojRICYeHa6c2BToTA8hsZCARuMtj5VvlGUOcg7OuaCANMh84tmPvP3T5E/xWYOOK
	YqcbVf2J+fOxSsMWCAvv1hlatcf1p19QVgbxHM61ulJbMAYiBLCb0TVjzKyDxbealzfsM218r7E
	5KlJuPUOTx8wonnUfCqrUTaXUttF7Ks5UQ3pXq4gpjs2wspRhFlxuYHcvfEPRiJzvBUWG6vHdby
	xj5+O3rnOeHmUqljQZOmT3iG7VF2E6MpjHqKQzLujYrtFQGlmgMHNipo2bbSiR9s2R8Xx7Fj9fd
	Up3AK+Ha1L56A7Y09eQJlK7MpSX4gwGu3/WIjVp/disit9176YYyEDE1zIAwaMkS+TsfM0+Cejr
	mFmgW/P3Tk2cyM4vC6+Go6CsPmUcK24ZLC1eW2g+x8a2xUs/HIbH2AePS7y5/gIHg1GOT3lvaux
	j+V+8oX/bRTrQMJhyI4=
X-Received: by 2002:a05:600c:c84:b0:4a8:9a2f:d27 with SMTP id 5b1f17b1804b1-4bb8881f47emr677721945e9.25.1796028509513;
        Mon, 30 Nov 2026 00:48:29 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb9065744esm518663165e9.1.2026.11.30.00.48.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:48:29 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Mon, 30 Nov 2026 11:48:14 +0300
Subject: [PATCH v3 2/9] KVM: arm64: Drop an incomplete MMIO access when
 resetting a vcpu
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
Message-Id: <20261130-double_exception_v3-v3-2-864856664b26@pereq.eu>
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
 linux-kselftest@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.16.0

When a vcpu exits to userspace for an MMIO access, the next KVM_RUN
completes it.  So for a read, the next run increments the PC counter
and copies data from userspace to the destination vcpu register.

A reset should cancel the MMIO read/write access.  Otherwise the next
run will copy memory from userspace to the vcpu and increment the PC
which skips the first instruction.

Clear vcpu->mmio_needed in kvm_reset_vcpu().

Fixes: 45e96ea6b369 ("KVM: ARM: Handle I/O aborts")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
v3: no change
v2: new patch
---
 arch/arm64/kvm/reset.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/kvm/reset.c b/arch/arm64/kvm/reset.c
index 10eb7249aa9e..26081d273408 100644
--- a/arch/arm64/kvm/reset.c
+++ b/arch/arm64/kvm/reset.c
@@ -199,6 +199,7 @@ void kvm_reset_vcpu(struct kvm_vcpu *vcpu)
 
 	/* Reset core registers */
 	kvm_reset_vcpu_core(vcpu);
+	vcpu->mmio_needed = false;
 
 	/* Reset system registers */
 	kvm_reset_sys_regs(vcpu);

-- 
2.53.0

