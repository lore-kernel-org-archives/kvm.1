Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592891;
	b=NSZz3QHLeLIV35PKy99xeQIhtNb5RXekHB15NXeqBPEaseW2dqu2V+I7jmpalzcsNmY6
	 V5ow1Av61Ro5P/niGXZWUEyDLFPONm0ICflFgPt+KfKaEz+iWCctb4XW62+T3EYw2deCb
	 7UD1wSAhIrgXmkWwVGkvMKTbsh0LSDeG5CVUpX2rrJvlGY+ilMpyQORfdIsifKUbHJY1m
	 qwmlj1ZJ8jyJ1k9J7yEMknQ8HuYHrtKI2Tj4nEifLtYsKUCRkZ+fvG0ba1OMlMpuDFlaV
	 2/C9gaVtUxdccZsH1Mwheza6mGJ6WlqYzOV0dCHoAqC76eL2IrSK92I1ZW8wl0bPSUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=PCBmFKnZEWdPWbmA93hjcmTEDQFpdXV+O7QnAJtbpjI=;
	b=IXqvJqBDNF/EbGj4feHHw3ZQ98m7kW278TGIlYGDCWYYGIfOqN0KaJ4TfTwQPNtvvswY
	 vOK0cJ8aDcAtK5HM8wu92HcOyP94hsaAxarbcT4JbGDitFik28HhhpE03qhscy3z2Nn0Q
	 3OuSYcSUlJUmCIohJ2ahkccjnczBuRpWDV5AjOsLMOqptZXIbQ0Rve6JMdzivuN/EkNXU
	 WblScAUAgLtN1tZZ8CH3VKvaT2is1pylbXGYeaAaq0CnfrT37JOLwS1eoqXX+7Wpod2Oc
	 Fk9naZCe0AbtQ38RrBr4Lo8+B07KykDYT18Y++/cEkZcJHbwix8jt4X3S8TOadNSm7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=glwRYtFf;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76243606A32F
	for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 11:21:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76243606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=glwRYtFf
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so15713035e9.3
        for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 03:21:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797592890; x=1798197690; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PCBmFKnZEWdPWbmA93hjcmTEDQFpdXV+O7QnAJtbpjI=;
        b=glwRYtFfOsH0lPCuf0pthdjADWxUXsBsrZK5dKOiDlYOUEfYTvWPCk8wA9ECs4ZX/t
         SxG6OgOYV139fanJxpWEUmVlOLUmLR4Cy+k7zf0rh+4eRo2WzsoJerhVSnrm9MGJwmPh
         D6iyuixaCut88r4XGyod802yR1YNAezXf/qwTuyo1sT1g5ZS0DXAi1kzYBZqVGIMeNoo
         FJ/O4I7QJ0Z8Dyc1CBiSJI87I3GLC5kXX+QZGERJ3hUuhMYffQxc/PJX2Lo4EMhI8AfZ
         2CIdtC3mkbA1ljNxZu/vosTBuwwTJecSgncYdZAmCmbpHWB8j2UqhGEVrmbjiO3ol301
         yn3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797592890; x=1798197690;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PCBmFKnZEWdPWbmA93hjcmTEDQFpdXV+O7QnAJtbpjI=;
        b=OlMeWAQLDu0S2YaUMPLcd3tIclhOOr3PiWtBpelNVmeuJxnaK0IP1lZf/j2/QrWvp5
         wG5AzJQ8JVoBM9NFtLS1tFONggm9YKBMKXmznHhKOFvFq8Cb+1wChVgLORFJ+PojQUMp
         iyO5/MkJ1nCbTtojq+ET3l61HuV2X/8rUDBGrBPTeanCkGsW72OGXNxs00k+l2gqo3qi
         ENUu+gXoHcIf/8+7eYsd6P+pk+KPqRLhCKHWCKS1GUi4bm1pphg4r4WzLjeWW6Mr6T86
         fBLkDOt4R/3VYll8w0N2h9fsIfsjmOtWpw9XMxV86ahh7KFIYr5PwkDhvghBniByanP9
         qfkw==
X-Forwarded-Encrypted: i=1; AL+hErFuk6cKghIelJsZrLutHNTteVtulR7LmqUzRevvGFR8TdR+i4qm/WdGi89vtOZlVQyJjGE=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5MRshzAfEs8gwbRZrv6gqW+nbci44vSRbEZwjPTnhNgORvlKB
	QzmHKtLroW3aNmZNGoSAwDbI+k0ew2aS837gnrPykV69E65LjLbfko+Yln1V0wY90Kw=
X-Gm-Gg: AZFdTZf4iouh+XkNN0ylNiW+tWOPWGuDAU2/jZYv0pltX33wZTg3/fB7EESKD3FeomT
	IWMLIwvIOSfLG0mE7XfxhikZr0spFc0cJq4wzoVMbHojTijQQC5awGgUllmjki7yvChRTC7/Ezc
	VsR/9zL5Fm+fb17q7tNz6GN99Q/8dMXkzzfw5hp0YQM4DPeOEEnosnvtNun04vu7R8/CiN8sS6i
	0e81MlqZ+icJ5sKqmplHWYPed2lkrkxhBRfHhEZ7GuTI2+rIvtV5MwYZTBN/jzqVeJfbVxjGOcF
	V86IL992Ptzig6LKABPmbYL6dFy5dVwJ8q5GVYe6l6p5EUkrrzaz/sV1bG84UtnZZTiAi3cuN0d
	ZjFC9r3iNF+gW0GeqRkbg97LJZyfJW1aNxHKesgYO6SfWc9/lm5lUUpdAy02e+UDkbyBBxGNS6B
	5sP8MWn3e3QeSjQaEJhWr6XqLA3jsPbWaPUpGPHbfEr3a2/rFoLmC1oq7JIrMMdFv4dE2p9BjYr
	htNuRz8Cw9aERLxCTIWWqTUBecskvWPRlKMr+QAEVG1b6wui41MViMx90xWbmus8rtKfb7c6rUG
	59kMSTi7t9dMkaUoJ16FDd8ivAo8v9Bb8taA19GXWQ==
X-Received: by 2002:a05:600d:c:b0:4bb:6687:5386 with SMTP id 5b1f17b1804b1-4bd9e0cea28mr72702445e9.19.1797592889718;
        Fri, 18 Dec 2026 03:21:29 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eba2ea9c6asm12307982f8f.18.2026.12.18.03.21.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:21:29 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Fri, 18 Dec 2026 14:21:03 +0300
Subject: [PATCH 1/5] KVM: arm64: vgic-its: Reset ->vgic_its_base on error
 path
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
Message-Id: <20261218-vgic-setup-v1-1-b4fac7ab895f@pereq.eu>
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

The ->vgic_its_base address is supposed to be VGIC_ADDR_UNDEF until
we have a usable ITS device.  Reset it back to VGIC_ADDR_UNDEF if there
was an error during setup.

Fixes: 30e1b684f0af ("KVM: arm/arm64: Register ITS iodev when setting base address")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 arch/arm64/kvm/vgic/vgic-its.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/kvm/vgic/vgic-its.c b/arch/arm64/kvm/vgic/vgic-its.c
index fb6be8d74f21..68727c091db5 100644
--- a/arch/arm64/kvm/vgic/vgic-its.c
+++ b/arch/arm64/kvm/vgic/vgic-its.c
@@ -1905,6 +1905,8 @@ static int vgic_register_its_iodev(struct kvm *kvm, struct vgic_its *its,
 	iodev->its = its;
 	ret = kvm_io_bus_register_dev(kvm, KVM_MMIO_BUS, iodev->base_addr,
 				      KVM_VGIC_V3_ITS_SIZE, &iodev->dev);
+	if (ret)
+		its->vgic_its_base = VGIC_ADDR_UNDEF;
 out:
 	mutex_unlock(&kvm->slots_lock);
 

-- 
2.53.0

