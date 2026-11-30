Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028521;
	b=2VR6IMj/T/evoHkbg1T0Q4Oc6avKzOU+zG7mEn5qIXt6qVKsN/MQ4XGwLDyTxxu3MHwX
	 y3FOfo/kyRTsUG8Dn6Hl/cTCj5tOcYPEFdv5UdfzYV4SuVHxYEbzEI4eHr38ZfRfRlkMP
	 mYt5jImAt78s3NFD1kIjQ2fVrm5geURr72C3OItrqVwraQyMupbUdORC1YCPkxex4mRDt
	 h+t6Lun9v0lPkgQF/0UUGfZyDJl6Js4pmOLankv7wzgxB4VIvttrVikrQ2mEM4N62N5Rz
	 BOutqn3Hi2ykHX0vrOofdSouU8nV9p7bb3of+scSQTP+IGg3dfxiljcebWYRsgfc/RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028521;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=nIHVmc6cVI6OaXbHsG/Nsd9cKZX4w3HTjqutkD5KvjU=;
	b=uh/B/1FPbbf6RJdLsw7TNP4q1WLqUg+/2Er+JFz4mfbuKL997n4yRleB/CjwsUZneOlB
	 odwYW63fFQBvt0qhp1C0VSPE+xuesgsHJwLLqeMYOR7cR/0xd+RejidUvlS5rR6Yc97k3
	 RndMfxF8omm+d6DOFSXB/BoxFvcassuFR1qZ/MSnR1brLesGnc8LO8Na6MkiME0F1vFyQ
	 8gxPwgij350NM827z1bAdGVdt84UlBCM7DWO9CeS7Me4+ofr1UQvuGyH22uQpbeSAjlG0
	 XPfiaeRPHPh8xyKlPcPYSQBOUt9gQ0nfqveCKiI8hsd/PS2Tc2USgWquYQkRkg65+Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=atnFxtez;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6EF6606A695
	for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 08:48:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6EF6606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=atnFxtez
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-491971ac844so8839423f8f.2
        for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 00:48:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796028518; x=1796633318; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nIHVmc6cVI6OaXbHsG/Nsd9cKZX4w3HTjqutkD5KvjU=;
        b=atnFxtezWmgHF5mEGEAcOlYF2FwDjqaGUG8KKy2aoME/pwgngKXZpVzCu7sokKlhRT
         Sh8P5p081826CZbEmx4aD2v45C29PLpAr8FSbklo7BXWiOYh36uB5kT9+be/AlsOKOuV
         NBOI0QcLvi2JwFfUFLiqn4q+FTBuOaBFbqtOEz37w2epFLV9/HMpRjt7TsE8UpQH/Lra
         yNLFa1XnHk/PzVy8LoDYMTtUYhN2jt54+gx84+XS/HRid+BP9fIq6N45QaxWEt7+A6ZD
         NPLiyewqXZggwUUfF8MXsPmTuNDsGSY5EzpheqZUqEWDuwlCgqsGKTw9isNGYpQl6i6f
         qqcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028518; x=1796633318;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nIHVmc6cVI6OaXbHsG/Nsd9cKZX4w3HTjqutkD5KvjU=;
        b=c1fAl0/93po69pt41E2Gr/pSaiW7RZyBX+MA941aNPrsL2nW2F7ZSOBMtuRuAsptLa
         EXpQ2YEBjcPIYvHTSUh8bkK/Om6zwhW9sCZiYqgwETDkMp/fGIg5oh70GnY80Vdwouaj
         64OSb+vWceOwDvHROhpYCxTUW4FHhSzT50uxx2Bh4kMybfkXf/EnWwfGJixrvUOiWHg8
         V5vru9De8ahGYUVS/YXIpPQ6c8emUWsWhAgB7JfTDXzwBU/wHWW8RDr/Qbl1PpVCpiMY
         87OwK9RveZuWa4jmBPioOoHsm59wiWJD44gCzxK25C+atAjfql39xDjwkjB3X+A9RPtz
         RCkg==
X-Forwarded-Encrypted: i=1; AL+hErHn9pfE+mNm7vWurWnhS0obG8B5c179ZpTUvRPGyQ70odJecQA/1nK1Lnc/HOS7mLTKJfs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+vX2L1ZiUG9Rxk0SMEMcIml0JTYr90HSkzxN7mew9q2qtOGBgK
	IM/THmbTjn9JHqxBKR4zxYC1/WHRIIN3+3ME7catmcTI8PUUKh7HvwnBquYxlIBBtHY=
X-Gm-Gg: AZFdTZdRY0t92gOjJMVQu5kpkj5jtYJydy86EtZ/BIcDNK1qf4Yjxai5HUwucWYktP6
	yFRitDOeT3STcteOlEOtPRYtSLhqX9Pf/GOcXqD1SnEQ4kKr4jKU0QDV0a67X8QSfDVoTU8BDty
	OQeH7vljYlJE7dKCwNh08Ul0/LjYFIde5cXJfnpKFsG8r47mvqf3goV7Dev2MXlKDEHgHfXbfkl
	s3X5VKHJ36i8rr4fSfOICsNt4bIAHiKcBvOHFMur4wD/151ZuxJkYxiUMknkdRdUL04MUAocazM
	+jI66owqyCw0kKrlQveN9Ke8gof9qNMHT3YB0dKJQRmAyfAtMKNddRiIV/yUVQ2APYgGEZKqve8
	AaMn7eOVlcwDQE9pHfT77gfEexs0+ln/qKmUo8Dp2kmcH0Q+fn9hxEuJKTq2as16Rjz6dXzwAdK
	dTst3Vba3Gri2DmLxoPYGwrE4GVPHJoLL5UogtGFDLyK0bOa47UPCd84lw65gag+DIxaokvQ3UW
	fHxfuMXEBe9gyLPuK0dpBGQiQxeM/iP6BSZ1Dzv3yjBKM1fEJv7fPGRHApKk9jZZsYHeINuOm95
	MMIniSf2GCzlptPG15um
X-Received: by 2002:a05:6000:2881:b0:491:ef0a:1f5d with SMTP id ffacd0b85a97d-4be2d386aefmr20426362f8f.39.1796028518034;
        Mon, 30 Nov 2026 00:48:38 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe48sm57666215f8f.23.2026.11.30.00.48.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:48:37 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Mon, 30 Nov 2026 11:48:17 +0300
Subject: [PATCH v3 5/9] KVM: arm64: nv: Discard nested SError in
 kvm_reset_vcpu()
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
Message-Id: <20261130-double_exception_v3-v3-5-864856664b26@pereq.eu>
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

Vanilla KVM stores a pending SError in ->hcr_el2 but nested KVM stores
it in the NESTED_SERROR_PENDING flag.  Clear the flag for nested
SErrors when we reset the vcpu.

Fixes: 77ee70a07357 ("KVM: arm64: nv: Honor SError exception routing / masking")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
v3: no change
v2: New patch.  I split it up like this to make backporting easier.
---
 arch/arm64/kvm/reset.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/kvm/reset.c b/arch/arm64/kvm/reset.c
index 4b1917b48edc..1899d927164c 100644
--- a/arch/arm64/kvm/reset.c
+++ b/arch/arm64/kvm/reset.c
@@ -206,6 +206,7 @@ void kvm_reset_vcpu(struct kvm_vcpu *vcpu)
 
 	/* Discard a pending SError */
 	vcpu->arch.hcr_el2 &= ~HCR_EL2_VSE;
+	vcpu_clear_flag(vcpu, NESTED_SERROR_PENDING);
 
 	/*
 	 * Additional reset state handling that PSCI may have imposed on us.

-- 
2.53.0

