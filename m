Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028516;
	b=pzzJ8C2YSH36Cc5QhzIN+cHkZRf5qKUwzuGDaWhnUzx6fH34W7q0XOFHjOknPiUCUCs/
	 W5LEQyY/pUQbRUMZGSOAcYt6mKg7eufthxuknBC6Ux9nPGC7+QlGIwEHhXm9ThtuX7wtc
	 8zdsQkwP29Yxtj/7OSJNzjJf0M6XB9IsuckdRAKpX7C/Rj+8bYAI48aeszlBetrspaICF
	 UQNtyBHFR7PGx7RzEf8Mo9aCCInxXrjxqgLGAcaWhMWvdW4HjnD+vPVSCPO8K9fkAc9cy
	 Tk3nJXQJQw48oHqCW0jNkKd9KMgAxllHLO8d5m24eCW0kiTtUP8qvn4lry6hp/BxQIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=6uTSobnL4k4ybO4ZXY4EpWCjeat9pQnMAIUKoVaT0bk=;
	b=wgBegQgZIbmFytTzjlp7+c3Xy4fwCOoizXRNrFlb8to53L3BngvCN+SpMgU2WzvtWkRd
	 E82kR9EQtQOL6AbtqRTsXdMBWSD0tR/vddRIvV15yh7ZL/hVzHrgo1sgjH9cwp0pbYNGD
	 HgH/QgWUuP5SoTGuepJ03/dNbU18bIswqq/5KiwOYsBQmDqJOoqxcD3wQ70ErLUeoXctD
	 a10jiDYqnFCIAkxZh70YjUDIsoxu6zAhA7fxdXFhu3eaLLtG5jC+tLsVn1u6aqfBz9AKR
	 WssCHOcsBLbGt5LxBPL7H7ub5Ot9zjdIIaAIjAAVXf4AfWQ+Z5hTZs1ixp7KRe/INIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=SYsY+2SG;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FE0B606A680
	for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 08:48:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FE0B606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=SYsY+2SG
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a3e706b5dfso6409724f8f.2
        for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 00:48:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796028512; x=1796633312; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6uTSobnL4k4ybO4ZXY4EpWCjeat9pQnMAIUKoVaT0bk=;
        b=SYsY+2SGO+PCX4Sbca/o6bCkc3pMD7DaGyc34za3W1iIC6orRpeuaZQwV3fZODWtYl
         l3L+pcAiKg/ehBlPcHEnMQuGCgEr77TxBh4HJrO2o2znoH1poVrz6qI8+S+JnPmoF+nK
         cOG6IFFOAtgeA7sFr7A+sHmt5igq+1ct8iizuFZptsZPYuh9xmTNByLlV5r80gHuery4
         1taZRoCkt/LiOy9iRMRgJAht7tjAk+Lqri/eav/EVF76NNostBCM5KouhRIZCsg2R1Rb
         AiqjHSzKt5WygegPxHqrkRXn9nMxXEotC+MkmRWSEXX2EBv8MpmmhXCgqJ6FGnFTLye1
         K5Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028512; x=1796633312;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6uTSobnL4k4ybO4ZXY4EpWCjeat9pQnMAIUKoVaT0bk=;
        b=XmV/DB14tnPw+19pspxiQLniRBvFsOa6gsWzIbY0do+WtzRIFrzxahYMmpw4JrEJdj
         hiJfe++EhRnxWKrTtwng9cYtBRZJXAB39AOWaoI4AZlW0YhasmqdQIPzUzqzhRTyPGIX
         qqqksGq3OeLkTwK/+X8n2TqIACXLvqqKq1kwEOOcYphsrfMB17jFaO2DFZ5iXfBXyWhL
         QuxXZ1Znz0SXRChrRcIcqus9p43AAv3ODhq5gnWVT8AyR8y1yLQgHNU7HJyU15wFdB5b
         b/GsiXQJh4BcX0EhBlZNvxaBzeoxWdxIWl3WBH/ZCkvBCa63t+sFvQW7lzILoBw5dYsu
         pbIw==
X-Forwarded-Encrypted: i=1; AL+hErE21rGL3q1Cl4MOpxtjt8ha8/KtjxcMine6ytkmq21y+9QBwLDxr7GilBEClw+2fVv6QmI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8COKXo+Al+Wp4mDXrXVq9Dos54KBT8aIoqVUmhRnqogPT7ko7f
	UFAmiADwXxKFexUVuOKPCA8it3Bocx3DsLTT4ykUl9H2iZw2a+XSD+H2yGPRbgN6coI=
X-Gm-Gg: AZFdTZfWzJ8t9A+TorqM7r5bbXBlCR8ly0dwpgMQTgmwlw2VSKOEJFtD3eC+GRNDZDh
	QE0jtDFVgqec0v6+INJ6mSgwUSYlSUOZhhv3WbhUXcoUxaJDZUyLu59ozzFRCrxOl3IZyeoiTVJ
	b70TADkFafl1QtUe4si8jN9afe73XE3HWap/DMCf1MQMUvpT+oLb1BNxL9HICnf8sM07hnDRHg/
	bETaFMEbUNI4qxE5+36Of0hqYjFu+/GAJG0ZW89pRRuV4Kq4AopxMBzjVgE5a67WJCKcvScEcqr
	oJ8fAFX0RcyTskxL+eak3e50tPWMLmK22gt8R4JyQkMj4ft7x/BNKh+xrG0WtcbHoIjUlTXQjny
	NTsQ3QWs2NacEKMOY7JiL4Id8vX6PnUH9Iex/BcjrRYCCUsFsXDH1Icm17REpohRDawc9hLsnCq
	1D0wkxv+/pTDQmI06VmeqqjlE1QDVcHA6EfmQF+EIEv8oB4/pk/qqYd6uUqQx1rwIbZB0podkUm
	S3MRRPLw3UpmjFVw8THyvRVPW/EZC++ZcYxy2K/BQ/XCVJhY0q3TrMqUsrgvkjddNyhp6WUZf+o
	J2N68LT9LZHcIjs+ZQ0=
X-Received: by 2002:a05:6000:2f87:b0:4a6:bc53:246b with SMTP id ffacd0b85a97d-4abb5144ebdmr62647432f8f.30.1796028512349;
        Mon, 30 Nov 2026 00:48:32 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ad6403fdbbsm52857691f8f.15.2026.11.30.00.48.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:48:31 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Mon, 30 Nov 2026 11:48:15 +0300
Subject: [PATCH v3 3/9] KVM: arm64: Reset SP_EL1, ELR_EL1 and SPSR_EL1 when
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
Message-Id: <20261130-double_exception_v3-v3-3-864856664b26@pereq.eu>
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
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
v3: Suzuki K Poulose pointed out this should be done in
    kvm_reset_vcpu_core() instead of kvm_reset_vcpu().
v2: new patch
---
 arch/arm64/include/asm/kvm_emulate.h | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm64/include/asm/kvm_emulate.h b/arch/arm64/include/asm/kvm_emulate.h
index 2d7c82cfb8a4..a40f434b64f0 100644
--- a/arch/arm64/include/asm/kvm_emulate.h
+++ b/arch/arm64/include/asm/kvm_emulate.h
@@ -777,6 +777,9 @@ static inline void kvm_reset_fpsimd(struct kvm_vcpu *vcpu)
 /* Reset a vcpu's core registers. */
 static inline void kvm_reset_vcpu_core(struct kvm_vcpu *vcpu)
 {
+	/* NULL on s390 */
+	u64 *elr_el1 = __ctxt_sys_reg(&vcpu->arch.ctxt, ELR_EL1);
+	u64 *spsr_el1 = __ctxt_sys_reg(&vcpu->arch.ctxt, SPSR_EL1);
 	u32 pstate;
 
 	if (vcpu_el1_is_32bit(vcpu))
@@ -790,6 +793,11 @@ static inline void kvm_reset_vcpu_core(struct kvm_vcpu *vcpu)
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

