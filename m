Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582976;
	b=sR4nJ3rREVJ9AdCNKo+CliKy2ndFw2Qs8q/gbvMjCUERC2sKgEWdfdfmUseQT1bctash
	 WwviSc1T4FGwcuxjebJGSITVU9u+7paaI7iMlObcp6Iq8bDgHf546zjRgqelBTBJV5Ul3
	 rhEifuCCMWNRHV06oXc2YDtevkTvwsVAG9xAkx2qCXrwBJEinmMyAJRirYxYiHRsJ5eEp
	 XRtLAf3/OiM4py583ruoD8IbO/Fm1ScejuL7RwerGk4OjQ9ZHed4pJVE2p0D9cOjk4Fjm
	 I4VO0PcsAhOKRavW6TYG9VqZnQQBZnU6UDf3oZuQu3rZgkOyoWhsiAGBKJ7qJT1NaRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:To:
	 Cc:Message-ID;
	bh=Sjp4tlUUdOgDez2SSU+cmeq9dcatjBbjg3bIKSTevbg=;
	b=wSDCyFPTIl3R8fEgpQfO/uXD4ZRwmIGY0JUZ73AJXeIGlkzDLqOZmq4DmpHCyQ6I50RN
	 fE2YdCfVa6TYKqi3ItrMjEnX7eM9hYfu+QLfoC4MSigTphH00fbEffdsshSaOBX7JL+ll
	 /FOQVxSZ8T9OhfCbtdJGZPK5rhKYNyIYfx43QKCDocQKsBHsW5LEpLpFuNn7OXWjUVPU6
	 AvbCPdxvjC6IFOG5xmmF1tCmCG6KgFIwPdE2CmP4g0XZfLDrK3w0HKTS7d06JFn1qcf6y
	 aLdE5yOm95bqyp6qb+kNV38BGfAYc2hpNJsCb2WWweLN7BxFGGSKFNyDrZI2apPXtOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aObgRpg9;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9548B606A333
	for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 08:36:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9548B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aObgRpg9
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8dfd7870927so938063b3a.1
        for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 00:36:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797582976; x=1798187776; darn=vger.kernel.org;
        h=message-id:cc:to:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sjp4tlUUdOgDez2SSU+cmeq9dcatjBbjg3bIKSTevbg=;
        b=aObgRpg9jcpQJ2dB9cje+WXgLhS1vxxITIkkdEYijwaCMpcCg/iaZ+CW1p0DDIlZT/
         3vT9Pt2oL2K1fa0WEs0dKIo7F09VhF1zFoGiTmtqbYMxa515UOBYRBoaqdL6AjzlrSwz
         3A3W6WIy2IsOiINoMh2rTwRP+pU06NF6r/unIV2aa9zR9OQh0l/u2Ztkawec+UTbJb1E
         6accT9pCqQ8/orJWeWHSol+Ya34YHpQ2tZ81ejsdpGgWRjejL8NCo1askcHHNULsPbii
         X1Kp6/efduHo80fSNrSz/CwD4J1J0UwFtYySbqn2812pDhXuFtmyUDWkERbLGuY0ryjJ
         e40g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582976; x=1798187776;
        h=message-id:cc:to:subject:date:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Sjp4tlUUdOgDez2SSU+cmeq9dcatjBbjg3bIKSTevbg=;
        b=HCHhombtfFb/d8gFWmZ+0O05ukUxvWcxrUXxiWgjBBWXtC0qgO59PisTPgTtEhQASC
         hb6jAae3v7QlOpwgnWJ4jmHqy9hBQExfq4faOMkKG1Bk2o9tvk8PoEko2j3kr275Rpxf
         xiPbteZ2rM3cU0rUuLdG4zLMun9cdWsRrqRxdSF52alA5YqL6f3AOW0B5RHKqhPb2OOM
         YgTbkzaJ/zjt4leSOPkGgRmC3Of0uhVRJIpiEcUs1LHcMIS9JQV2W/qHf/ODZI7khhAH
         uPu0PoyKVJ5/8N3ItY1r4W8ma7h/gZMHNf/cTLwaUcpnwIhoRjs+phMcvBcS6qa+EWiX
         cFUg==
X-Gm-Message-State: AB4q+uF+ZIRRLbMK6X6xX72gJillacoE4Lg11jY5BnVCB5BgWdHFuJt+
	piOkJpoqAJxZE8WCoIhmqyOmiEWciDMbhKcqCjJrqiw1Ywhmkfp8jNKQjs2IURmm5b0=
X-Gm-Gg: AZFdTZfZ+ugSiLxNCH8c4PIMeUgc10MZTQZNILCPt5bYL9hABAc59eI5iPeY/LpIdsA
	YiF2+NpAokKZ1Qsc9FdekoK1w7HQpc0Of5c+MNfDhNphxIJ9lQbDLBNFdLWEt/y2Tzqj10DXwIh
	63NJNFjNJzfCgq7TrUF7NVmRVWAqzDVL2D8EVvlwvqkpFwzQVAFldryvjlSWscu30uTQJt56znE
	1bSy3G2W6oDn7m1W8Qs4DDwCoKvbRfYs7d3b2MdgwDgXIsvfuV3p7/6CceczEtIW1bD2zNwaNlQ
	QdbWBA/Eedpi/OMBRI0g5IpxD36TiF+rugJY4hOKwEfZrnFJqKHj4jIrJGUInuI+7bRaFsHu2ZS
	H1p1Gg36zH9btpVCCGnHKykAX4VwIqoMHa6U+lUZkOLcmWiXH6Q96Ulzh9wt8RChkj0602wiOXT
	X1BAtSgsmK7dZ+zcsYs93OAKS9Kg60Grx2qBvJZmegWi14ssWB9g4bls2ls7L6EwWzeAxb76z6V
	KkhCwxuLNhme1UGvjZm8Nhk6Q2TVkLPDGuTL5d1qQRMUvovllWunn0jmrTxwHAQYuQRhOW4Ri2z
	mv1Qw0zuojBOdVmmcZhq6qDQmFrwSuLNEWJYnGMsHN9ZcWAazlLMt+1q2SAIwyGJT2i0INlGg0Q
	HKqpHFeKWntwOGQ==
X-Received: by 2002:a05:6a00:92a3:b0:8a0:3ed7:93a3 with SMTP id d2e1a72fcca58-8f22c5afff8mr1187793b3a.29.1797582975804;
        Fri, 18 Dec 2026 00:36:15 -0800 (PST)
Received: from [169.254.42.106] ([113.200.174.42])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a59d407sm10334589b3a.46.2026.12.18.00.36.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:36:15 -0800 (PST)
From: Zheng Shuhao <viennaoffh@gmail.com>
Date: Fri, 18 Dec 2026 16:04:41 +0800
Subject: [PATCH] KVM: x86: Validate LAPIC state before applying it
To: kvm@vger.kernel.org
Cc: Sean Christopherson <seanjc@google.com>,
    Paolo Bonzini <pbonzini@redhat.com>
Message-ID: <179758163097.14636.10918938598020250854@gmail.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list

kvm_apic_set_state() applies restore side effects before validating the
userspace-supplied LAPIC state.

When KVM_X2APIC_API_USE_32BIT_IDS is enabled, a LAPIC state with an
APIC ID that does not match the vCPU is rejected with -EINVAL.
However, kvm_apic_set_state() currently calls
apicv_pre_state_restore() and updates SPIV before this validation.

On VMX, apicv_pre_state_restore() clears the posted-interrupt
descriptor state. The SPIV update is also observable through a later
KVM_GET_LAPIC. Thus, a rejected KVM_SET_LAPIC request can still modify
LAPIC state.

Validate and fix up the supplied state before applying restore
side effects. A rejected LAPIC state then leaves SPIV and the
posted-interrupt state unchanged.

Testing:
Built tests/kvm-p6-lapic-invalid-set.c with:

  gcc -Wall -Wextra -Werror -O2 \
      -o kvm-p6-lapic-invalid-set \
      tests/kvm-p6-lapic-invalid-set.c

Ran the reproducer five times on the unpatched
6.18.54.1-microsoft-standard-WSL2 kernel. All five runs reported:

  P6_REPRODUCED: invalid KVM_SET_LAPIC changed SPIV: 0xff -> 0x1ff

The reproducer confirms that the rejected ioctl returns EINVAL but
still changes SPIV. It does not directly inspect the VMX
posted-interrupt descriptor or demonstrate a lost posted interrupt.

Signed-off-by: Zheng Shuhao <viennaoffh@gmail.com>
---
 arch/x86/kvm/lapic.c | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/arch/x86/kvm/lapic.c b/arch/x86/kvm/lapic.c
index 68baefabe..7bdd759fc 100644
--- a/arch/x86/kvm/lapic.c
+++ b/arch/x86/kvm/lapic.c
@@ -3341,17 +3341,15 @@ int kvm_apic_set_state(struct kvm_vcpu *vcpu, struct kvm_lapic_state *s)
 	struct kvm_lapic *apic = vcpu->arch.apic;
 	int r;
 
+	r = kvm_apic_state_fixup(vcpu, s, true);
+	if (r)
+		return r;
+
 	kvm_x86_call(apicv_pre_state_restore)(vcpu);
 
 	/* set SPIV separately to get count of SW disabled APICs right */
 	apic_set_spiv(apic, *((u32 *)(s->regs + APIC_SPIV)));
 
-	r = kvm_apic_state_fixup(vcpu, s, true);
-	if (r) {
-		kvm_recalculate_apic_map(vcpu->kvm);
-		return r;
-	}
-
 	__kvm_lapic_reset_timer(apic);
 
 	memcpy(vcpu->arch.apic->regs, s->regs, sizeof(*s));

