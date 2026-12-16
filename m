Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797405199;
	b=B74QnHzRwaYj1DbIdpkl4yts0VAslZaKPV0Dj1zK6QuW2NXEGFg8LVzG0CExDoC5l68/
	 W4tUgKhMrNY1AnGdHIUCbbtypZfpPGYS34E6x4125kEL1dG6douagGRDn2K43zo7AT+2L
	 lvzd4mytAzx6TJtjdfgol5PrQ8ZMM4829ai42LotQzcJ/t8BjvHqnArloNPsq1AikGmeA
	 YI0ZIcAHFbRIShh73pJZ6mxXu3+0yi8Xp8WAWe7AcETR/U3OLWeIgZIgrvy2BDk2BSlQT
	 SbpH2hHNGXKEfvB3e7xDKGcVgb5h5Xh+c3oxPD8ivPER8IL8I/exHRrKl6Ioi0/A/ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405199;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=NBSa4LHWyjLQa6UoAFqmYEaiPC5nNGpx7vsrAx5OfHQ=;
	b=DTS7yxf/QVp8fGt5FQY8TbdYC38o/emPQa4EiB/TAFzXaJ5hH5+Pr7bgiGZTvl0R/XMB
	 1glYFwpruLmOMThj4M187K3tIelcwRjwF+CgM0FpeFo+pkyA+tTl30UFMjOUub3JlI1ZO
	 DQNypHeYImxp1aiPZmoQhUJknMmXMj61jAiIOXK1owIOE7OfJJoy8ok5g0aZQAHu8vhso
	 Q61YHWkrk4GN5uoR6vUpCD+czXIUNRE8L+CHvX2IQTZKVI7088IqMvT/m4BebxAmOoOsg
	 iJ7AeR0TviakS42y3r+Nb6xbmbch8n3OB2yvFiu/8888e9F1WfUkDDvyc+RlpvBYfHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b="VqJe0/pN";
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE468606A320
	for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 07:13:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE468606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=VqJe0/pN
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so14479125e9.1
        for <kvm@vger.kernel.org>; Tue, 15 Dec 2026 23:13:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797405196; x=1798009996; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NBSa4LHWyjLQa6UoAFqmYEaiPC5nNGpx7vsrAx5OfHQ=;
        b=VqJe0/pN6BYmIMw1w/HEG9xF7ABBHPzqQjx7hcbgW9pPwX6V/wDkgZJUTJoE96QFI2
         5CIzhqi+pH4UgNqHxLcnhb8TveKrO9+3NXLONCXaOxnJCaAYkZ1psjt8Se+PfTPuKefY
         tlVfTlM6Bojmv6fuvgaKXNFvdYIFOOm+gKdl9o/Wt6omA4j1Tj3Hk6zGzSu9MI1I35hC
         QrW6ZUvFF/9NVXjTqe1DSZZetH18IvhlxyUtUZcCWg1bQ82W63lz/q94KIqW7mGap9Zh
         KMD7wRrfoUm0KyuUm68ksBleQWSrDudfoAF/zmWVIU6TPV30pfrpWIeMA20mOJA+RK+T
         +xDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797405196; x=1798009996;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NBSa4LHWyjLQa6UoAFqmYEaiPC5nNGpx7vsrAx5OfHQ=;
        b=RzzA+keYhzG7nGbDasROsTXySpvGrSyeOiZ4Th1BwXweHYt1c6iUczC0a9Q+fYOAny
         /nZ+qbqpnRmvu66gTb4lr/O8EOTvgdRqCmEEElk3jbu231+SOluqL/EeEegd/tpeSWXI
         nSmqXK2u+1entC/MeiPJxsl9uYkv8lfPaFcdSZvekxaKMGzRTCnTGsow2i5omxALuEA9
         wTt+v5EVqFu/4jiRYEINOJrmOFtBppXvrs2Ezh+EeNxh4yxvXWcY+kSYwMNpJY/9OxLl
         NvRF/sMqW52ekUdc58t+01RdUnB1gLtF52+Om8CrLXK09V/pVShJKQ7ihpS4hmuup9oT
         wtfg==
X-Forwarded-Encrypted: i=1; AL+hErEYuqfDfdg6FNRqcFYJiWQFkcG7vnzr6E4GeRVZDixb2Fi9AoIH+xMGodmIx+W9W/5rhpo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHN4AeqlFcyw9Kb4V4ZLYkn8mAfhI+GO2VV5jc5Sb6YV03iHfx2
	jA7h4IFhXnazzimlJdL2JkWMIAp9Qv1Hgx5nbi8gOThNnAI/qK2jnV855oHRGhZZOeo=
X-Gm-Gg: AZFdTZewlxytSfcAfhgTH0lAIIMKlgJ+cbFFJzq0Spk/bxWErBUK4g/qSffVwJiimGB
	tgXH0/dPmpaPxB1mxe9Wxozz498lxxZL/ZjH9ijfyoITEGHkTEjXoaTZisG2rNDQ5SonvZE4MsO
	ngjPCWHa7HEcxEbWB5lApNZQA5qFI7Puhbmv6XgLPPJCISFXwRS9LjSENIBqou7L5pd4XBLqtNJ
	dnJ8xzNm/Z8Q7g0pINZl5z0iRORzDQLamCnGZKSj5CarwVeK3ISrczddt6GhbW/YeEnLvxa1YBt
	/VE8f+u/jkfz2buUaPjKz5j8C+X+YplSZspxi38RkFqO65QbPOAEnzMfXtyspls8lOI2MTovmHk
	IaaTW2IhE2V1N4TTPeAqLu7RcZXses8EVawCQc86gHmkDyZVbNZ74tBFGTEzZgotEdeUzxojhkc
	toGwQLKjhDbZ9mGxMc5ZL4R17aczuhd9TmG80vQCAcTR9bYLE+lxTiJjdSs9pPZKEvozHYyf0+0
	0SoxPhRjBD6tp6hBzhof2Cxh+elbVIDsrB3resiEmpeimw0lDuFHVnjwbJAIbNJUl1wGhLN7lxv
	oFA1N70PwGrZgWb0XFePtkaBJjpoSeOAoVYZBR/o0w==
X-Received: by 2002:a05:600c:a10f:b0:4bc:6f51:e8cd with SMTP id 5b1f17b1804b1-4bd938cbd8amr19547705e9.1.1797405195892;
        Tue, 15 Dec 2026 23:13:15 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f2715sm3663385f8f.49.2026.12.15.23.13.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:13:15 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Subject: [PATCH 0/3] KVM: arm64: selftests: Add a couple selftests
Date: Wed, 16 Dec 2026 10:13:09 +0300
Message-Id: <20261216-nv-selftests-v1-0-edf9df930080@pereq.eu>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/1WMywrCMBBFf6XM2gETSAj+irhI0ts2RaJkYhFK/
 91EVy7PfZydBCVB6DLsVLAlSY/cQJ0GiovPMziNjUmftVVaGc4bC+5ThVRhZ020ZnQOBtQuz4I
 pvb+66+3H8gorYu2OvghewKH4HJce/dl6R8fxASddzgCUAAAA
X-Change-ID: 20261215-nv-selftests-865c65d88e5e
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

These are a couple selftests that I had promised earlier.  The
first patch is necessary to make the first selftest pass. Together
both tests take about 6 minutes to run on QEMU but they would
probably be faster on real ARM hardware.

Checkpatch really doesn't like these selftests but I'm willing to
live with that.

Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
Dan Carpenter (3):
      KVM: arm64: nv: Make non-shareable range TLBIs UNDEF if not advertised
      KVM: arm64: selftests: Test the stage-2 TLBIs by IPA of a guest hypervisor
      KVM: arm64: selftests: Test exceptions injected with KVM_SET_VCPU_EVENTS

 arch/arm64/kvm/sys_regs.c                          |   2 +-
 tools/testing/selftests/kvm/Makefile.kvm           |   2 +
 .../testing/selftests/kvm/arm64/nv_s2_tlbi_test.c  | 881 +++++++++++++++++++++
 .../selftests/kvm/arm64/pending_exceptions.c       | 562 +++++++++++++
 4 files changed, 1446 insertions(+), 1 deletion(-)
---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261215-nv-selftests-865c65d88e5e

Best regards,
--  
Dan Carpenter <dan@pereq.eu>

