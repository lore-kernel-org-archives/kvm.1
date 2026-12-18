Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592897;
	b=NTWHfaqs0Msld+T2wOH5496+YR92jBgXvbz/n/T++qZ38HtIF+s296W6dVqOK0JpFSGI
	 m08xHl7+1PH8eb7VsFGZzDY4YgwxtjfdzsQ7bddpGcHphuKvI7lewScxMJHqgKvXmdt9m
	 aANWsl/SPSc5xoAQJIWWe7MignlCbm6g1c4Kjcs3L5YHPQpXzr8FOFQjrZHAf20DV0GCm
	 81H9Wp/9sGJZ/PJ4S6rHc5+8XajxPIv1BzE5o0Xyj3nCUjD5ksxJdLlG/7EpOOyNWYX4T
	 zDQazm1cKNyHHgPPhCvWvrQPSgdeLz+Ffsli/WfmIZGD6qyk2QUIFnjdA3Obyy366hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=/trIjN5DnYyjpZsImjfDCW4fP2cuI8LESVFxOgHZE8Q=;
	b=QyN97sarzfQ2Fwc52xIfec1tKYEiiltk4FAFQWgBbRuuSmUcZ9qSQDO7Rr4tHp3+TZr/
	 0c2epcUhmIYOj/zld45Gzs/RFw2Dg/SM4e4Gi2uR0piROr1omUPoZjdZDM0OG+x42emOZ
	 Xbj92s1o3lLA74D4mVT9D1TFW60Wh1USajwpk4iYQcnaHPMeiWPSCQIft9jkgPVIFYtBJ
	 igZTIHYZ5wgINTIMYBq9bn8EIrVYrTTFNP5ouhx2FiiAahn/fKozT5sWfw74Fu8qX+XLw
	 IVJpzgpSXqlREs7ZPGVG40hDdH+IU6zzilLXypFrmT0n8cYfi5kRdQwDconu9N2zaRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=Ymo6Agfb;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60D74606A32F
	for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 11:21:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60D74606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=Ymo6Agfb
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so15464585e9.2
        for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 03:21:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797592896; x=1798197696; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/trIjN5DnYyjpZsImjfDCW4fP2cuI8LESVFxOgHZE8Q=;
        b=Ymo6Agfb/AkNmomnabmHfbBpqR6d8m6+kK0Rb+9suFDCo7Csp1qE2uown9RXyNMqhK
         gzMiM4xdaAFMUvtUc7cR95mYXDyRCNyGSNBJRcH9/3me1V42eTatkYeYFJiO+y4G8Xpq
         qUBRScbZJfoZQVBWpa6Uad0kWudExPSVYscumGN7062kcJ86ziuwLXSuGLeEhWZpweOo
         dAmDAcEdqTrx6ITyX6ai2evr5TfoFY0ImPH0K91DAz1MLYQYKGI2rhuqyNU+mzxbFUe3
         g6bRVTqHvNGkIb4787c/nu+BgVunAqI+1r21PRNkUNp6tGRqZ0RWeLtVSqNs1DQ5ZSKe
         HujQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797592896; x=1798197696;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/trIjN5DnYyjpZsImjfDCW4fP2cuI8LESVFxOgHZE8Q=;
        b=SW4vuXHiMHtefx+kM6c+c9VPhfjNUR4Qn8ZBFSfoBCY4sQEPg1bKXOg6T6C6mf/ShC
         AKMor7IpgVt+W8utVkN6MU9Tp00KP6EnjRIyVMU1WlBeAMcWYY53OdVGlO5PEJNDl6tY
         YkZ3EtZCwIGY0h5jEz0ZsXh7L1E0WCYMWQ1HHRXZlMzWuBkZF7DIjz3824wgzbWW2W6t
         E/Vdiro0UEazCo3L/X7oQkPNzi0TKS9wVsCtoSHVz5br+io+W8//VkBqtYhZ32CEkBzJ
         yKKhe+GZQSzGUxx5JrAOxb7ZFdEGpZA8Oyj2WKSXEFAp5/fO9RLJ/PtJ/EiFviCBj4dt
         9ZaA==
X-Forwarded-Encrypted: i=1; AL+hErEhWTzOzibk+EQq3Sjn5lmihMxndL87tn9dSE1kO6E2O9V2+NQMaW6zJklXqZOUA9v9iU8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVBUIx+uWrpbHv0rIyneUkDJXiWc/zK5kINFZo0A/L1F8UOzsO
	UyVVuePxG/TKwWVk/n5yzNoVuUoQN8EDXmrLM9vQUG2po+UwHsLUPs5EmhkerTlQKmo=
X-Gm-Gg: AZFdTZcroOZCT094xwiKLwDSmj675uoKmc1QIc5L99xs0oeP5muNJyXcilzh9G75dvE
	8VTY8xv4GEIXDpGpo6g5udwl2bRiYiMMrya9Q0cHmw/diLzFCvCuFHHCGW2ufqH7ssUYcY3FRH6
	1v+I0AgPDHQ7UnEUh9Dx1OxBE1K6J7vF+WR8OcvT7c3SXnDetwgIKVA2fSPvpcioBq8Ac0+c8uT
	vS8QCtwNyPackze/TmMSwW80JRiAWjqj90G6wy8UboMkgtUHvxwFyedoxmZTX/dUwreVwXOskQg
	eBPVtBUkpGe6KbOz1ECbr7bNblnC+R/kuSKp8TU1Q08K4kk5O/wJtU9MF9gOj+OkpeITa1vSr1l
	fMczR0e3n3B+gcW4hWH4Etxn46bGADd9v2bJQnsq+6Izj3FrBQ94merTU6Nu4U5rxTEr1kRqR7J
	SMVFcIiHwHL+xLZsfx5BiqfyKzBPKLqNwF7zlCnnirqN5SOJaXg6roDtsYxuC74y8Ljb0w3yLpb
	Yp2ZpdhQyFvfQOvqy8V23rQ5fxwWOBKKwLI07jxrqHGA0D2Jb1pZtdbzwsWWKgwoMa80hmeCI3c
	7IFPHGj6zz7Do3Yeos4GOVwi2k6PP+yn4bDAH9mn4Q==
X-Received: by 2002:a05:600c:8b27:b0:4bd:957a:b3cc with SMTP id 5b1f17b1804b1-4bda5f6955amr29491115e9.30.1797592895728;
        Fri, 18 Dec 2026 03:21:35 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd7ec72sm356115615e9.2.2026.12.18.03.21.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:21:35 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Fri, 18 Dec 2026 14:21:05 +0300
Subject: [PATCH 3/5] KVM: arm64: vgic-v3: Reject REDIST_REGION after a
 legacy REDIST address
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
Message-Id: <20261218-vgic-setup-v1-3-b4fac7ab895f@pereq.eu>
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

A VMM places the GICv3 redistributors in one of two ways:

Old: KVM_VGIC_V3_ADDR_TYPE_REDIST
New: KVM_VGIC_V3_ADDR_TYPE_REDIST_REGION

They are described in Documentation/virt/kvm/devices/arm-vgic-v3.rst.
It is not allowed to use both ways and vgic_v3_alloc_redist_region() has
a check to enforce this but it is not strict enough.

	/* Don't mix single region and discrete redist regions */
	if (!count && rdreg->count)
		return -EINVAL;

For the old style REDIST, count is zero, and for the new style
REDIST_REGION, count is non-zero.  The rdreg is the region the VMM
registered before this one.  The check rejects a REDIST registered
after a REDIST_REGION.  (Really, only one REDIST is allowed and the
next if statement rejects a REDIST registered after anything).  But
what the check leaves out is that a VMM could register a REDIST first
and then REDIST_REGIONs after that.

Add another clause to the if statement to reject REDIST_REGIONs
registered after a REDIST.  "(count && !rdreg->count)".

No VMMs actually do this so this doesn't have any effect on real life.
It's just a correctness issue.

Fixes: d9b201e99c61 ("KVM: arm64: vgic-v3: Fix some error codes when setting RDIST base")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 arch/arm64/kvm/vgic/vgic-mmio-v3.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/vgic/vgic-mmio-v3.c b/arch/arm64/kvm/vgic/vgic-mmio-v3.c
index 02292f8e0b43..2c65aeeca516 100644
--- a/arch/arm64/kvm/vgic/vgic-mmio-v3.c
+++ b/arch/arm64/kvm/vgic/vgic-mmio-v3.c
@@ -934,7 +934,7 @@ static int vgic_v3_alloc_redist_region(struct kvm *kvm, uint32_t index,
 					struct vgic_redist_region, list);
 
 		/* Don't mix single region and discrete redist regions */
-		if (!count && rdreg->count)
+		if ((!count && rdreg->count) || (count && !rdreg->count))
 			return -EINVAL;
 
 		if (!count)

-- 
2.53.0

