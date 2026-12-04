Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374109;
	b=gfWRRW+od/zBojPBChw63yin5eaYOe6PGoBX+T/LmJFojmYtmbdRb30IhV0Yc6OfuFVh
	 irYQ3jnAZaRAQsUsaiQ9UNPmOmRlxTZ83oghMny67KOFbPeaseCARbh3n4HE09vGXVTM3
	 H63qUOy6OMp0+fb2vb7laSNydTHRvgSu13+cu09vzopH5gnhuj8qnRiuy/bwzt/dJAVay
	 fRrlj6HfuaxkklKbVwdCC56ux8LKO2RfDBqprwy/T9IbLl4yzSyk1My6efiXVTxpwl2j1
	 1xIvekMrO2ok4tfH6wXl4UHb5K1vdXRyYMcDK8Xz75aV8NcPW1dLcIqyUCcvM1FtOqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374109;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=jsSYgT8A1+R0yRXM/Xa2wY5JSG9WjFCm8ok8ZCO+nBM=;
	b=4LXuutGlK0evPWCG2wBj5Y7h4oQWTFqXwaSe8DGmqWijTtFiMmo1qFAn/37GIctdiUEk
	 iHffiPK/mSu0CjWOzgnnE7sxzsQI38dc1LCicylvOTNFok84mvezVHbyinILOC7EGedcR
	 zUuXV+3JsR/R7pGTjzp9E1GgqMPqTmx2PrSGbbcTiNzQ9vai1fFMftKcw783vBtHLvZkx
	 eAybR5/bwkhlWeVqbMNSTX3JCB3VOFV6eUvjcAwZj+u7HZXZWaaPeSUzNcCCCQP4w3hWB
	 jztAfZLOVtm/vvarVUnh+vErDZiBJ53X56EtDr36357C1UW2egRhYJsku1F6pWDdy8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b="MnS/+5p6";
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A239606A6A1
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 08:48:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A239606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=MnS/+5p6
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4c84abcb549so529021f8f.1
        for <kvm@vger.kernel.org>; Fri, 04 Dec 2026 00:48:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796374106; x=1796978906; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jsSYgT8A1+R0yRXM/Xa2wY5JSG9WjFCm8ok8ZCO+nBM=;
        b=MnS/+5p6eVHgTLvOsuYSS29DEVKeXqLo1uqCM4Hc1UZUwgqum0uUAfmJgWhczbUSaL
         +tYQx7060VpIEn6VHoPlhkgi+rFLsEuUelAyn9jfYwXDJXYcZgjTrmkGVGOBmr1XPRC4
         As0Eq9+8uw3RGpRM5gsFgjPrb8c/OYXh7OLue4+UQGNA+2cpfpkHn3DaOx1lt6ovZaQB
         yqQ3GPho7QRi7AuKzYkOZKLOGt6Qg9cOKj5L7yKe2yMz5CClR9d+1qz3JYfzk0FIPNou
         WB3yske5EY/guYy6OczxxUJjvVzEcBLSs1VCVVYFIgnqSYPQEyV/Yxt8mD6ZTuGrgDvN
         ckcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374106; x=1796978906;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jsSYgT8A1+R0yRXM/Xa2wY5JSG9WjFCm8ok8ZCO+nBM=;
        b=h3lxMOR8i/rQGbZATq7atejMAPivLnJXaEVon+n3NecWtpR0uQU+75q5AuzDRZCkYC
         4JONz5ePINr9427YFkeOv8auAutX7b/ptGqJf3/kaJhRm7n24HfzwUwwK5v6pWm+mb53
         HJVjjCzCgSrVgaKaz6Aa3X3jOXK/wJ0T/IwUsZRTQQXREJasCZBVmG6q4xWaOcFTycV3
         9MKhLIk8TEGmffUDjxt6myDweAFH/ertIf32k+oHFOeP/kvOq+QedJgPBP0dZATmqUiX
         r2uWDNBZsq+3/jrnM+U8fyy1GKSVA9z1uAhRUS6rn66xAt3IXA8xGxmlpkhLLVhzPZA4
         Ukwg==
X-Forwarded-Encrypted: i=1; AL+hErEZPQcwUvwtXK3Xw7dQa5E3SDWCRRNcjGeNxKt+XeCz/ZI7fHFiAtGxqYLlyo8yCSvWLQg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9mQGxhLOa9TW/NWdbEEzDHUlwk8jODiF9gTj6+ORqDg48yv8A/
	GiNAcYsHBKc3RLGpIdrl68dB1tfe1JFZw1He8HLyoQrSUydu2LOvnHa57YUJ8MLQNDM=
X-Gm-Gg: AZFdTZcjO0XNs7Z4qrxECYoZnpixTV6AbsDNBMeubm9cSkTOJR4Uvlt4/jsh9l0t3WP
	p2oJDA5dlCeyw0+BUSBhBv33wh6FeTZMDWRyHyb8wUQVe/XJZDG1xhMtHNUfN4qvBSezrPCuso4
	YrOHnmrl6upsqkg1CARQUtqP0Y/PlWyvG/CCpa3eHbcyUwAUFJMWZrz+T3U/NH7I0dgZ2RvphCO
	x5vkN+P3RUAF8YBFhPu/+gJin8hEZmLEySbVXKByuodtj6nPSLOB3xFaSz2eupSD35hIo+mC9o0
	Yo5r+jia93LNkiJKzrTbkZ6J4U9zicn5vyT5B5c9NGgiqAG0wUM3T3uaeePTXq/snpnIXBMQLIS
	UQWERpOQDOz4SHo82DdWNP3FQF2r88ERs/C/h8Yxw3yhxUMPtIrunEAtIEjmJ5V4ypgQclR+Mls
	6v8WW30AUqlhxJZZbl6DnOlPPAoTiQIw72ppFE8ZtE60S/+rEdn6WnEGHfh7Yav8mSlEbhYDH/d
	yY0xppq7KzZ24hsdohR20O6s2aDTJ1kpOEHDIgyfBsBLAUbVCDOaEKr2H2/etviqYtajmm/mjEH
	Bmh6V8QYf9WBuNoXwmo=
X-Received: by 2002:a05:6000:4312:b0:48d:ba3b:af36 with SMTP id ffacd0b85a97d-4d1eb4f8c10mr2570871f8f.37.1796374106526;
        Fri, 04 Dec 2026 00:48:26 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm3826655f8f.34.2026.12.04.00.48.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:48:26 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Fri, 04 Dec 2026 11:48:08 +0300
Subject: [PATCH v4 4/9] KVM: arm64: Discard a pending SError when resetting
 a vcpu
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
Message-Id: <20261204-double_exception_v4-v4-4-523921511673@pereq.eu>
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
 stable@vger.kernel.org
X-Mailer: b4 0.16.0

Resetting a vcpu with the KVM_ARM_VCPU_INIT ioctl keeps a pending
SError.  We used to rely on vcpu_reset_hcr() to clear the SError but
commit f1ff3fc5209a ("KVM: arm64: unify code to prepare traps") changed
it to only reset HCR_EL2 before the vcpu's very first KVM_RUN.

If we reboot a guest while there is a pending SError then KVM delivers
it to the freshly booted guest.

Clear HCR_EL2.VSE in kvm_reset_vcpu().

Fixes: f1ff3fc5209a ("KVM: arm64: unify code to prepare traps")
Cc: stable@vger.kernel.org
Reviewed-by: Steffen Eiden <seiden@linux.ibm.com>
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
v4: no change
v3: no change
v2: new patch
---
 arch/arm64/kvm/reset.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/kvm/reset.c b/arch/arm64/kvm/reset.c
index 26081d273408..4b1917b48edc 100644
--- a/arch/arm64/kvm/reset.c
+++ b/arch/arm64/kvm/reset.c
@@ -204,6 +204,9 @@ void kvm_reset_vcpu(struct kvm_vcpu *vcpu)
 	/* Reset system registers */
 	kvm_reset_sys_regs(vcpu);
 
+	/* Discard a pending SError */
+	vcpu->arch.hcr_el2 &= ~HCR_EL2_VSE;
+
 	/*
 	 * Additional reset state handling that PSCI may have imposed on us.
 	 * Must be done after all the sys_reg reset.

-- 
2.53.0

