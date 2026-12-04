Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374104;
	b=dn5HFy9mIiGO6jQMdjdq2NOiAG1XEE8vGLgH2dN4GNjU0B2bPJmyGlXkb+jJndEC6+6A
	 AIXbmqv2Pn6eJftDDdYDOrnIBVsWT/iG7JTorn7+3D5jJUhccPHFyowpxIjpj2hYx9EB8
	 pZOIx2ncmn59w8r7fIgqFPN3F+8z67d1ShXZvDR+z+8xZRkGX4GRIUWQxUshBgskky2yF
	 uddb6T2jAoSdZYbFwdadursm5DQcg2McLjNXSeFo9yaC5oYQ+ZBxJ3wpQcqjCVQj5+Bau
	 UWSmBXvkPKbkunXcSqyid20n7zhplfbFnqVi5xeIAVeLXDhrUiN2/tfz2Jc1c4HhtMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=fa68+9z0FXsZwd7X17lgZ6l6h7ds/0CDZkPrXWHcsAc=;
	b=yTeHKssBbiW8emkO0rzY2WOvXqHiBKGaXxNw4mIZU8d68nZCMn9MmxI+xgNe3sTyPBOI
	 +ZO/fsOwDCdJmQv+MkMWGFDqN97p78W7u/OK1Z3XctO6aSPzoUjkXG0Ai+S3hts3lDfu0
	 INHwWNYMzXOoDieCAKJDo6AsgOM0W5NvIMVknHz5uyFnuHvaTH90UXWAPXtk/uN3xdPvQ
	 DMM1+FEms0Lc4ZsX9T4UhgYDYAYVUxRJDKeZcXjUnNf4WDw2R+MMZUK4oa1qYJaWqRkVz
	 dN0pAn2SQ5E74FUo3Um+WUTSka2OIkHx0tg2nLaQSDSnnqMNAqQ458ce0E7aqVgjVtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=MBjua2Tb;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 062C9606A692
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 08:48:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 062C9606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=MBjua2Tb
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a357b1c649so357794f8f.3
        for <kvm@vger.kernel.org>; Fri, 04 Dec 2026 00:48:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796374101; x=1796978901; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fa68+9z0FXsZwd7X17lgZ6l6h7ds/0CDZkPrXWHcsAc=;
        b=MBjua2TbZ0HpLFIHMfUQOVMFqu6yoSZ37C6RiAz0kzd0THwID9rXJs9mcsnsJuq/1E
         +olh4/F7KHE57667NqaEZK2Yadsyfe87AFP1py7e/uuIpzJyHXV9+4LTOYoArLWoHapS
         /YSyyInWJZ2prYgmu0OJkGyUPscQWxdMo0xgNsWabfbZFMoSR20h+qWSBj9qMF+rUyx2
         DwNwgRPztW5ilSGMhYxzGm+r2V9p8SXITiz46L0dDLpcKk1UJdpU9oRT+5JOJtSMGCrB
         MczhZ5nfdR77leUy8odkwKbUzI7vxdizaI3qjbFYjgxp9026G+PElT8YeiZCF6lIg4GR
         GkJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374101; x=1796978901;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fa68+9z0FXsZwd7X17lgZ6l6h7ds/0CDZkPrXWHcsAc=;
        b=DBDvTpPKQgjOUWDrEGhTGEbBbhkDQj1MwYO6GI0zQsAoLUDUc1TTPKbqxn5VGg/u3D
         ey07i6viGMwS8p4jP5yEg83jerK86PO/T3+FF9iaQgPv+k6mpfLZXCib2Vfq6EEBiNbl
         nkEKYL5M97HUxG9fbUSghtfahtGxa////nV9BAj2rBGslNHnggS3+06dfubdosp2JbIL
         qFWwTJey9u2PSBZKLNa4syTccSrrQDtZiKQXvK6mWupMYHHjZ457dGZRBXGVEvrZ7v9s
         E6Aqc83OCPgcz4AfkjOa5zEKiJbM8I0hbAGjgw54G6fBpQfHHO8G+z98rIKwQ878CuXr
         my/w==
X-Forwarded-Encrypted: i=1; AL+hErG3XUadbPvYfpR3dYYioSewSMDNnqoHRvSu9a44IKyoVc2gpJwtONcZ9UkBwDLMJj7G9Xk=@vger.kernel.org
X-Gm-Message-State: APuU4Z80EUc4hsz+2tGH76l0nN0T8uAT2AeDdJ9zzh0D0ukQ6FVQZn2U
	w1DbnAdzEhQxqKi/eTHvxy99ljSulvOGF04sneRMk8MqehsB3+Chbdh1Dy0XwV3bR8U=
X-Gm-Gg: AZFdTZdawTg+CB3nyTpfSCNoWRNIp9k5Jk3GyhqEiQgNB+Y08S5qPbyr5V7CeK1wU95
	e/Q/+ZT9JUZyGj/xrs9QAM730fPs19BNrqT9jDmyEXmWTgb7BTq3DIhJiI+4fqj25Cbd+WusJlS
	ROtcdada3SDz+av6phMmXOh4oA8FhOuXtPYvRpgqIHstWRsqBmhGwxY0LpDLtBLI3i9wQaVJTym
	+41QAIIyHXUp+wqIasyGFRQzlXsfs2tQTwtht9gLdKI6ekhvdR+FjWWr/YUhKJgFEYp/iHGWJMX
	bxkWyMhFv/DHU0o0Zmvr7E2nv6iAD/vj2u3/w+agWX9zyIkh0QEsF785jGRAn/f1cv+xHo8sJTL
	GOTOC9DqrihY8UKki9yxewrGbHFG3dcWHq3+SUFfYYiYEiMn8KcNterGf3AzXu70fXIzOgFoHmP
	3QVHpHB6av1bgW3mXPj/16XuVRZvgFXCRK3UTvEO3TWjs8TUKeDNgIb1dgR4jdeY0xdrcow16eD
	O11+zOVG8pj9gcgCvShKSdZV9g1ColYKsfKzaLY0hL7GHLXLzkXKybEi3MsPYTccfNZBdQQltwF
	mt6voaiXRPrdZQBIOnM=
X-Received: by 2002:a5d:64c5:0:b0:4d0:ceb6:cbc1 with SMTP id ffacd0b85a97d-4d1e8dbce3amr2827944f8f.14.1796374100816;
        Fri, 04 Dec 2026 00:48:20 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302edc3sm3923941f8f.32.2026.12.04.00.48.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:48:20 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Fri, 04 Dec 2026 11:48:06 +0300
Subject: [PATCH v4 2/9] KVM: arm64: Drop an incomplete MMIO access when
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
Message-Id: <20261204-double_exception_v4-v4-2-523921511673@pereq.eu>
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
v4: no change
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

