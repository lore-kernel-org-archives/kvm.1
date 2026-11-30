Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028520;
	b=utczCnmCyag2qdRAMoVYw1pSh+UH2R89TkZhC/m80n3a5faJFJMa6q/0clwd14NWBprj
	 CtfJmBDjFaIfh6t7G7f232INr8hZg49nGbwbeSXPtYFeSjORYfieyTnqvFKg6o+/y3JTm
	 80JUQ1yHLzNmu6jVuLm1EX8m3FdNVTWmnGfXgxudJHpD/9YOpyAPiobCXPpmRRetgpr9c
	 DxwaTWFHcclmGyXdGNlw/soGb3A0i3+i4cUJuuTNux5pzI53UVu99WSwzDivOzwMYFyuC
	 xdmPgX8XcHtziUaq9unYCGsixYFI/tS0kYLZawXFw+mwodre16z5GxWTXxRe9RaBsJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=oTw5eAML/PwDlr2LqrD/N8nTDqXGUoqFZ7/eCSUrPw0=;
	b=fjc7wkuRiNg4ueI4BlHULs6jLRaFnhar33NoBmH12MGAUD4Vk8/ZxL5YFghijJ8hJI3D
	 woitiXq2izEV18Aocd8bOIi6hYyXTAteZMLIg8OTvH20HLE18ISBZypZ6PoMhz8N5n8bU
	 ykYx58GNC6U/dtXqooCbDGhjFBFyvEIz0szd9+EUOe6OVeLqup24kBtosL/TJ/UoCH2nj
	 UPu0VPZ0zUOt32OhvJEFebo0gCluleB/g82PTsuHtVlTkTrROhB7tdM12gYEr6nP4CIRc
	 pxrv4Pc4p4iB01/bYusVv/i1pdZQYEXJPlDnlbBbxB52cUfSQY3vM0TmbEv4VitsJ2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=UxsLTe79;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E17B4606A68D
	for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 08:48:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E17B4606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=UxsLTe79
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso97480335e9.3
        for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 00:48:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796028515; x=1796633315; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oTw5eAML/PwDlr2LqrD/N8nTDqXGUoqFZ7/eCSUrPw0=;
        b=UxsLTe79QAi4QyY5u2eSr/+K/kRh1UR30dLRAYouxRq/BEcV8cUex8loAVcYsz6V13
         hsL9ZKOUUKbPrJhfLD+G8BrRJz0nWk9E5LzHQ/bJtnSCsOfl35ivKNEnbcSs5/6OIKI/
         ZmLNpyfU8qO7oaPXxBdasuqIRgz+wLQNREeHMdFTHB2v1twR8RJUVXebsXs4Y8NJukI4
         OOkZHC+c7TpYP4Ra7S8zUFaRU6Oh7WOOtQjcnPVg+GV0pB68uQqlM05LYMthxIgDTF45
         9tYB+BeFXIMllL1wVSjINHrz60Jwo9N2VXzDpRgY6SmA+h06N8ODQBwpdMocolyjtsLg
         NdKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028515; x=1796633315;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oTw5eAML/PwDlr2LqrD/N8nTDqXGUoqFZ7/eCSUrPw0=;
        b=2K2Fc/k6GOMlaZRiWUzYHOa9G6xaJ+xU2rD5ZlvXWJtCKNcIBPE35so5x/+uvteHbj
         vi9oq7JT3/6B/DjCfWjar748D+wSeEf35Msj6HBhrZz8BetMVIeQUhxTNCJFex2FL6OV
         zTcFL7t/1jMax4QRSsPsnh9qmslK22GODtlUlF3kkxx3Njc/cGEDnUZgBIuT5GvQQc+8
         Wi4fRTidQJnXDW5NETtqQwpqWEkRdjQ8ruFMEpBXPwefxCyo+XA4UQD64E5PqcVWS8mI
         gG2XWuurZEf7pLDQnrNYE6LZoP2m2hNZeaeQI38sTt9FObgWKkpifpUKTag7OArcv3UY
         RD7w==
X-Forwarded-Encrypted: i=1; AL+hErHmtDpp4/C+iaue6957Y6MwESO0zNM4euAfmlRaS6WJGoOpO7Qe1jH5OCU4XI3Kako4O8M=@vger.kernel.org
X-Gm-Message-State: APuU4Z/oit5iK8n28pao3GI13hX25kaVGWMaXnKETZ2dXwkgM5NQToui
	v2LDTjOEZvRA6nJPG+wSYRBqlk/L6rZ7pnnv4UaFqsWibUWNgFV0Tk+zIpPXgsjZSF8=
X-Gm-Gg: AZFdTZe4byyYFPMw0peHeerhXr1IFPTH6Xu3eqlOX4RY3Rl68pE7kZjkdydOf9eXMN0
	jRBJbnpSVFGIRm8WdQHFeWhSkVbzG9mPhWzHaisf2eLdk507uBOI5wdx39Yj+BcKEl24hY3lTXc
	cV1lwVd2T5m8HQLPDiLpAHcRS951j/7ytHJX0ZkXeVnsU4SsTUBlFECPmNZKqerTsjDMBEb23lT
	vD5KTRcA3PZrMLyHBSeeUkuL/7TVQuDmMmpHzMA9MB3u+yxoS2f690KPF8JJol6Mej6h9KnpfME
	SNB3Ab1KqA98kyhWCMLFzwPmzDbi1rNINucF88a2CuDp47i2iwVNPyxXQh0WuoVWwg77UPn4X4t
	XufDNSdiP1bT4hqVEttDpJfImx2Bfq05zXnKxkjs9ZL5MfGojKylJZKYxG/b05WJ90dOcC/kAW8
	SlSob9omczvcaX+IwQOTjkr76j5PnepRe5uKLaET8i+tkCTPc1OO2CJMTyQwP75wjOl1oLzcPI1
	ojNyul6/N1nqFluhkUJzGdzJ07pw1zCLPFMREoKTTpGIWbsy3csDeTmnlEWGJ3cUnMH+pGm+18U
	gAe4bYgWyGRTGnWr3aQ=
X-Received: by 2002:a05:600d:4:b0:4bb:8898:a591 with SMTP id 5b1f17b1804b1-4bb8898a596mr598027515e9.15.1796028515134;
        Mon, 30 Nov 2026 00:48:35 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a1e8bsm746281595e9.9.2026.11.30.00.48.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:48:34 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Mon, 30 Nov 2026 11:48:16 +0300
Subject: [PATCH v3 4/9] KVM: arm64: Discard a pending SError when resetting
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
Message-Id: <20261130-double_exception_v3-v3-4-864856664b26@pereq.eu>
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

Resetting a vcpu with the KVM_ARM_VCPU_INIT ioctl keeps a pending
SError.  We used to rely on vcpu_reset_hcr() to clear the SError but
commit f1ff3fc5209a ("KVM: arm64: unify code to prepare traps") changed
it to only reset HCR_EL2 before the vcpu's very first KVM_RUN.

If we reboot a guest while there is a pending SError then KVM delivers
it to the freshly booted guest.

Clear HCR_EL2.VSE in kvm_reset_vcpu().

Fixes: f1ff3fc5209a ("KVM: arm64: unify code to prepare traps")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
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

