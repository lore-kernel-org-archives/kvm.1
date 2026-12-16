Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797405201;
	b=Kbt3+kMJEZqLE+xeRIwCqCbtZ/svXM4NTupmWwl/usQtCROl3550jsMmEZO/MEa0PZpe
	 5KtFL3Bo+7+VfSX4IUzTtpO5cDkasbtvSby8vTfj5ulKvSrUrKpzykbLPzJrB6rry4JSL
	 r+lI7bzle23dUsu0mH0c7svBpH150K1zzE5UtEk2o8XQXR8xGo4GuxE/diHN6zz0O7kMX
	 65eHII4KVf57VcWOlcfjVYtJ2DtmQ1LB0v58NvsaezamKgmyByjjcfU4vHuvMbpAOXgBw
	 1VZDqFDVOgWj7KI5kyfkqEgikvyiC5w0dVopxK/h8XmSOmVoqQbcEBjqYnVw2/zE/bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405201;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=jk+Vtw4c4mhCujHLLSvu7jRxShYsuHJLTSh4kcELXcw=;
	b=DPyR32aVm1EEl/4+HpNn0p699RyrD2hYbMWX0LWYDxyHQbfS6Fdlm/jFJet03LzcHzT8
	 /05RcwQ26hvK8ZXvhamkzLwg4MCVtxx/LNP5R7MODRUwZSZiYE6rBCsYgeXJu21U5W1B0
	 e0Erp05qkTKQ6JlxBD2Ex3ExcfrFFZbN996RvpbfT09uaUGyWjpydL/J8dqjNjlgiswyJ
	 YdNWQaKBOa2zU0nTtPV7IrcJ2PQpwbRQ6bQqvok9e5eWYPUdCL7OaSYdIt3Lpxkr0uf+1
	 1Ad30LBT9mcvrfwT6RBZSEEhAyNlLY96UVpXZlqzhUMFcpmyrz6QGIlKyZTOEEoxYVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=XRorO2AR;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EC7C606A338
	for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 07:13:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EC7C606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=XRorO2AR
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so11275975e9.0
        for <kvm@vger.kernel.org>; Tue, 15 Dec 2026 23:13:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797405199; x=1798009999; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jk+Vtw4c4mhCujHLLSvu7jRxShYsuHJLTSh4kcELXcw=;
        b=XRorO2ARY+r3L5+RxfNzPnAqQANA2NA7/7S5AArn8qEEPZXPzUH/PRUA9KxxdVqWd5
         1idqjFNEHLUQ6RQGRIr+UQ12eP/H5Pok02QcKZpbUA+yeP9SmcAgmnNH7AeYTVLUBApi
         xhT1sDxOVj+sCLMcnqaA+a7o1AD9ssoXXGKNaqVLZ0ayX4BERXyXLH4wGBesLV7dIpkW
         gJfLDuJ8uAw3pOPo9af1cgWO8Z/qirfupuoKOrpsQBSWsvQ9Jrio1j2UcBZYBV9Krw3n
         uppL9tMf26ppTW8YsmKRmr2lMPAJdq7dH5m1BbtSR1QDHfgeIMPf2esh0xdMToTRZ+KZ
         ac/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797405199; x=1798009999;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jk+Vtw4c4mhCujHLLSvu7jRxShYsuHJLTSh4kcELXcw=;
        b=V0WpegNnpAPX8lrueFiJc3sVy12iizT52p/+Eyh7F+JmdRk/+epPpkHVswBbJB923P
         +Yw3HUggOY9YEHNzdmdgqgwDTfRoCnAVRerN7iQRQXoBG1FZuoqOo8o2BjV+aVVKpUEy
         4JHWaEO/3nG9X4gfCa1kJqOEq2MIyLFHPaKqGheiM4uZW5iLyc4OCYHdGJUJ6Kl34BO3
         8+fdIhlmd1g/NxAK08jd6TLbl/RhTmpF98fOFEsANh2jw8NtsAQZdNbbPI8Qa7k8eNcH
         96AagPYYSKWQg/hipg0zhqLDyTDJ2H8ZRPnQ9g/w6Ha/0UKNe2tbPAJBuDfohs6KKLl4
         nUQQ==
X-Forwarded-Encrypted: i=1; AL+hErGbWPTV9hNL3KbgQV+aVi2y/+Hc1llXaCm0/DQLFV/B2lWjDkN+Qb6HlxTzfZ/vFzCuLQI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEEvol+UVdBJSvZ3DxXz+GXViA0zoyY4MCJJ4j5snRgXgKT2iCm
	4z2/L/Mtoz3NNSLyB3lpYZQdK0oIE3eyMYNksIvbu655FpRztl9PHyMWZxHkhZYDt5M=
X-Gm-Gg: AZFdTZdAF04GWLdgJUnmE7/AMoRkGmmhXEbYtrJLOuICpBnMFhJ/aY6QKuJomqjxlWe
	/UuwHKAOs5KT5jGSWXylDX0ZVtJlmN59it0IKBg8N+MkyrTjgyaU3T619jH2g5QNiJkdzWOCD3e
	pyZQRf6NEvZdlHLG0AK1OHROnXIdxEC2qfUp2cNsoNqlw5yOMmbJ8OWqinflshHzjLBbj/ttAnu
	MpgQVmcyU49Zd0E59GFFdi3jWc569rV+9s/v0A2mwSnZ7Qk00tebnthlJirIOo/IFdvGIEv5gyW
	Lb+K7dccUwPlSL1B9TDCYGHohui3sfye+Y03fxaPq+PKkrpenk/K0BpRqGi85XCAL7ZR03lS66R
	z0+0ZHsgLOaZ4i/jcyvlC2SM4fCSviBo/4wQg25bGdZ5Nl+denHW2z3pi7OmssktR9mzc2p9d6Q
	4kqFvxiFs9pRtSbOV/kAdS/jY+a32irQlebF0wBAEAfKFiNOZvMtfa0Qgh5MDXPXqaDz71Vb/CX
	Y6cX9ZDi00yYHSqC48/auWSopXlw/DWfrH2LCrcr4f/DSmPZ3BfXGQu8iwIwpRk/rfaQnMx80SZ
	BDaLvmVx6rmJBBjSgaHUaxXNlYd2PeLfGsv7Uh9DaQ==
X-Received: by 2002:a05:600c:350e:b0:4bb:5f07:10d7 with SMTP id 5b1f17b1804b1-4bd92e614eemr28872705e9.26.1797405199013;
        Tue, 15 Dec 2026 23:13:19 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5ce08sm3597529f8f.21.2026.12.15.23.13.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:13:18 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Wed, 16 Dec 2026 10:13:10 +0300
Subject: [PATCH 1/3] KVM: arm64: nv: Make non-shareable range TLBIs UNDEF
 if not advertised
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
Message-Id: <20261216-nv-selftests-v1-1-edf9df930080@pereq.eu>
References: <20261216-nv-selftests-v1-0-edf9df930080@pereq.eu>
In-Reply-To: <20261216-nv-selftests-v1-0-edf9df930080@pereq.eu>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Dan Carpenter <dan@pereq.eu>
X-Mailer: b4 0.16.0

CPUs which support nested virtualization also support range TLBIs.
However, a VMM can turn this feature off by clearing ID_AA64ISAR0_EL1.TLB,
so we test for that in kvm_supported_tlbi_ipas2_op().  The problem is that
non-shareable range TLBIs weren't checked.

	if (CRm == TLBI_CRm_IPAONS && (Op2 == 3 || Op2 == 7)

The "ONS" in "TLBI_CRm_IPAONS" stands for "Outer and Non-Shareable".  The
Op2 values are RIPAS2E1OS (3) and RIPAS2LE1OS (7) which end in "OS" and
are outer-shareable.  Add RIPAS2E1 (2) and RIPAS2LE1 (6), which are
non-shareable, as well.  (The inner-shareable Op2 values were tested
earlier in the function).

This probably does not have a large impact in the real world.  However,
I need it to make my new selftest pass.

Fixes: 5d476ca57d7d ("KVM: arm64: nv: Add handling of range-based TLBI operations")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 arch/arm64/kvm/sys_regs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
index c84182e2d569..ba0a56f6550d 100644
--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -4110,7 +4110,7 @@ static bool kvm_supported_tlbi_ipas2_op(struct kvm_vcpu *vpcu, u32 instr)
 	    !kvm_has_feat(kvm, ID_AA64ISAR0_EL1, TLB, OS))
 		return false;
 
-	if (CRm == TLBI_CRm_IPAONS && (Op2 == 3 || Op2 == 7) &&
+	if (CRm == TLBI_CRm_IPAONS && (Op2 == 2 || Op2 == 3 || Op2 == 6 || Op2 == 7) &&
 	    !kvm_has_feat(kvm, ID_AA64ISAR0_EL1, TLB, RANGE))
 		return false;
 

-- 
2.53.0

