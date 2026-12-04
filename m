Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374105;
	b=4PURDBMR23GMm7fWXk5Sj1u2A+0vHx8qHqkKTDSarf6+Rkwchw6z9YwOjAdOjZDnVUTL
	 J1N9x8ZvhBvEfovdAg0uiWbCYnntoYz8IRKtWSYtI4YJG9pCWfdl4jDZUX8ptJhUDTqxW
	 f1GivOO/1ZT8E4f6XkTtBewCwMPiY5azh/f2UUTQPbjaIbQgpPOH6c3qPSyN+FluylrQ8
	 R3HpioiPHB6MBtcsFIhciYEYoFUvfPKjGb3FnvKRt4rPZnxdNTKhLnuY53UpjpJPomI2Q
	 jQbn5dbLeKzcfRVhFQodfw7gYIVb82Q8r4bV4iSaXLOMdG/L4pE+/RJVZIUClN9wCLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=NM03CoAmd2dQWjQu6VHT/nNl5Qn/P3/wF6ymXHA0faA=;
	b=iI+3lNldUFByxV4aOJE8CfoAxTXG93iEtojCn3XSSRILcO/WqF3NUoZ+fiIUokatCIxh
	 UxJ5ILLnNhATHvVJ7aaAL1NI/tl/UKshRdk38pLlujYX1ilGSpqQalnmwj9V8Q7PsZvOO
	 rPFUUYSfCKILNlZbgGKs4/VilSeJOWsTg1UpnjNDG2Ho+HM6iWk9KV6seS+c1SPem9ca/
	 c/MVdLaIe/pm2OMfoQ2J5ZQmMaRDEJvrA3LMz3h6Ns4QM6mM8ypH78ThAa0bO/aZpfrKF
	 sXRokQDlPAGHeHsIXHkBkxyypq05zRkH/m9qweNp4fnoPQKD75aDkHlpFqQ85kCQ6DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=WWvn1VzC;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 316DD606A691
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 08:48:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 316DD606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=WWvn1VzC
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so5956135e9.1
        for <kvm@vger.kernel.org>; Fri, 04 Dec 2026 00:48:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796374104; x=1796978904; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NM03CoAmd2dQWjQu6VHT/nNl5Qn/P3/wF6ymXHA0faA=;
        b=WWvn1VzCdQvQ7u3sggX3funaUwVc8/nBceG6G37qvJv250BUu1L/6+DI2BPsc4kGHC
         3DMKdxwuam+jYSaeNJTXAbz4FF58e4o2WcRQbf365GthiF8wHWUEqXbCVJa3CKbGCgco
         F7WffMcOMw6qUdTV5gryZ6NXbHr9zc2aR5WGhovA4DxJftzbQcT4GPtv26savgC35I2R
         8Uodjh5kv6Eh12nwUmIqDPpR5LXHsnx2BYaJSDVCF7C0tCGL465H99o5yr/HxZx1wPgb
         iJKWeJbbk+sbkqcg67GWw70kwsbn4X8CgQSGicSlktVv73MtOitGFtPymUDBh08E1oNJ
         G8jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374104; x=1796978904;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NM03CoAmd2dQWjQu6VHT/nNl5Qn/P3/wF6ymXHA0faA=;
        b=zmm5Dy0sfC2v3PeKVNNeVwkjkgP13/MPOUZc7+M8/FeUZgyAp61whg91ptU5m4O7/l
         Ot/myG74+BUxQyXQD8LqYmQ7IMwDo6hGfDboHk1/90ezu9Su/1pfqr68fgQABHQuqXpx
         gfhprUz4+pPxdXpsFDZHtUftj6V4wtp0bBnfqgYL/oqLeCNjPEMKO4bDOd7uMnL17af5
         E5rpusZtqnL7CCZcqvfN/7b974F8SpdIuzuqY5a4OW8BHE3j55SSLJP9gqpmVzj6Cv4x
         7I1K8JuLvYo8V9SOBhudDSzEKa9KL3Yn2KcCSN5IBBXJXyLOoL/KV13FvGoUwAHJc20Z
         01WA==
X-Forwarded-Encrypted: i=1; AL+hErE3zMSC75U6AB1Qsy45R3nVXKEu9jt6QIIdV0Qm0g7boMLYlRRzSi1HIGPL5AgaB39uvRw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8i2YISKooeKR8p5ZDxnChFvlHKNHX5q/rnZ1yDVSL+tDmMXakL
	0pBBHWf6wndw/D97BfPsdkDw+OkSouiUfobxCTnupe4skYX16DZNB8FGBw5/dUOCsAQ=
X-Gm-Gg: AZFdTZcMbaKytjiwB5K6l3oVv9kwdjagxVwLKZ1EaW9n87pAiTCM04co4dL6jVZk6xX
	6/VIgl3q55rl7TUr9qaVlFNww2oKCnEzx3hnmtRFTlNhZ6V3fqGIndmoN2XU0LyURn2Ytswswqg
	h9OMyeQYDD9XZr+5p7I/uEqOlfR0AavrXYpQDB6r1t8K5rXFHBZAaroGDBDokgcr6RsNzhlL215
	mXPE68PxKLdWDaDWiLOj4Esf8vpOJpmdg48cSzIgEnhoYJ1pSSMDi4MuFnIvrnl+MFDa2jWk1rh
	laWLsVspnrwlvI1OzYx/ybkvlLmuGJtCDG7KbXRAIQ+6uB6E2VbSiV3TqabavUy591AMZxpBxDl
	Ynasp6Omc39WuJuVJ3ed90+3PEit4Ex5Ys73/JQujzxBose7Nz3j38nKJjyGopr20HTuG0ylWKG
	NonL2QjS7j4tjKrFTmEy8voDLp2KErLJ4xo7DTpQbuJQEBwSI4LL2hx8wnjGCZ1mMJqhoR74zYx
	zVY3kBGbYYIWnLNow2KHamXwq7ZqBvRU469o0auE/vhu/sLO6EKeHYXtvwD3Px0ZJfhlngFv982
	+ICVFMkRD0y9zN07Whw=
X-Received: by 2002:a05:600c:a4b:b0:4a7:8fe8:130c with SMTP id 5b1f17b1804b1-4bbeb8d0de5mr20720805e9.28.1796374103631;
        Fri, 04 Dec 2026 00:48:23 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2ac245sm34676285e9.13.2026.12.04.00.48.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:48:23 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Fri, 04 Dec 2026 11:48:07 +0300
Subject: [PATCH v4 3/9] KVM: arm64: Reset SP_EL1, ELR_EL1 and SPSR_EL1 when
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
Message-Id: <20261204-double_exception_v4-v4-3-523921511673@pereq.eu>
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

Resetting a vcpu keeps the old values of SP_EL1, ELR_EL1 and SPSR_EL1.
Commit e47c2055c68e ("KVM: arm64: Make struct kvm_regs userspace-only")
changed the reset to only clear the general purpose registers, SP, PC
and PSTATE, and later commits moved these three registers to the system
register array without a reset value.  Commit 85d703746154 ("KVM: arm64:
Fully zero the vcpu state on reset") fixed the FP registers and the
32-bit SPSRs the same commit missed, but not these three.

The impact is that the guest that boots next can read the previous
kernel's stack pointer and exception return address.  KVM_GET_ONE_REG
also returns the old values to userspace, and a rebooted VM doesn't
start in the same state as a new one.

Zero them in kvm_reset_vcpu_core(), which pkvm_reset_vcpu() also uses
when a protected vcpu is turned on with PSCI CPU_ON.

Fixes: e47c2055c68e ("KVM: arm64: Make struct kvm_regs userspace-only")
Fixes: 9d4ec80be2eb ("KVM: arm64: Handle PSCI calls for protected VMs at EL2")
Cc: stable@vger.kernel.org
Reviewed-by: Steffen Eiden <seiden@linux.ibm.com>
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
v4: Drop the "NULL on s390" comment (Steffen Eiden)
v3: Suzuki K Poulose pointed out this should be done in
    kvm_reset_vcpu_core() instead of kvm_reset_vcpu().
v2: new patch
---
 arch/arm64/include/asm/kvm_emulate.h | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm64/include/asm/kvm_emulate.h b/arch/arm64/include/asm/kvm_emulate.h
index 2d7c82cfb8a4..b66689818515 100644
--- a/arch/arm64/include/asm/kvm_emulate.h
+++ b/arch/arm64/include/asm/kvm_emulate.h
@@ -777,6 +777,8 @@ static inline void kvm_reset_fpsimd(struct kvm_vcpu *vcpu)
 /* Reset a vcpu's core registers. */
 static inline void kvm_reset_vcpu_core(struct kvm_vcpu *vcpu)
 {
+	u64 *elr_el1 = __ctxt_sys_reg(&vcpu->arch.ctxt, ELR_EL1);
+	u64 *spsr_el1 = __ctxt_sys_reg(&vcpu->arch.ctxt, SPSR_EL1);
 	u32 pstate;
 
 	if (vcpu_el1_is_32bit(vcpu))
@@ -790,6 +792,11 @@ static inline void kvm_reset_vcpu_core(struct kvm_vcpu *vcpu)
 	memset(vcpu_gp_regs(vcpu), 0, sizeof(vcpu_gp_regs(vcpu)));
 	*vcpu_pc(vcpu) = 0;
 	*vcpu_sp_el0(vcpu) = 0;
+	*vcpu_sp_el1(vcpu) = 0;
+	if (elr_el1)
+		*elr_el1 = 0;
+	if (spsr_el1)
+		*spsr_el1 = 0;
 	kvm_reset_fpsimd(vcpu);
 	vcpu->arch.ctxt.spsr_abt = 0;
 	vcpu->arch.ctxt.spsr_und = 0;

-- 
2.53.0

