Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336024;
	b=C9A29qsKoCE389wYulCNVQ1FRvECb9tdmU6A6zNsIAkH0n0xRn+sHGN5tQI8UbHbEcqH
	 oMpaTnMpArAISHLoFXXVeoCCzkuGhK14yzVFFtszOMeypKQvfUVMrZxqzgo7A9qm3UTjB
	 j4asxWVnHYZ9UgcC7RYNkuTUJ4s+AhkLccDo6faASdUF1M9UEDtDZDS7L4qIKf3kQA/2U
	 qx0hIQzj5JWq4X/tkahiaXmkxa7XfZxoaDlyzKMfB+f0YkGpNvshwUgJuDokIrrDIPDSR
	 sB9TGSfkyPUBejt1tMFORRldLKhyxGKNdmzcKefFdTQl/FPwFbAmM8Uvr+AqgxEabbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336024;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=X+u87euJWlSCWM04zFig1VN5FJpRiSIprjyXDB2cw6Y=;
	b=PF53PlHJl1w+iJb8q3JTS/vXALml7QW4YYDhsuZLt+akZkSClgubgAWRkn1w49nNQaOQ
	 ql8hYPI2EYnlZIPMKK4xvGHC1yelmM9yCCqKfyU4BQ7NAszEyH74PQt0SWEAWMAcJp3De
	 B3GYrvl+vcL6jv3aEj/PUlLU51srdNhIlfgN0FmXNqrj0Noar5CPjQUbT+FKjmT5VQ+kP
	 nHk6zqgn70cweVentY6DCN1BC51jqzhIs1zKM3Fp6euGBdKKpo1CsDWytSVKgK1Zgs2k+
	 I4Y7q2VlxKeFKor5/bVCYg+mi7RfJbKxI3TNZca4BbJ7xf/5e7R2D53WN7Hfwn5eBDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=bV3Q5wY2;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20545606A324
	for <kvm@vger.kernel.org>; Tue, 15 Dec 2026 12:00:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20545606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=bV3Q5wY2
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso5467745e9.0
        for <kvm@vger.kernel.org>; Tue, 15 Dec 2026 04:00:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797336022; x=1797940822; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=X+u87euJWlSCWM04zFig1VN5FJpRiSIprjyXDB2cw6Y=;
        b=bV3Q5wY2ocAZtLdsywhtBNC2svfXsHW2K6QEB50+NQrdWVZoLQb6+TTs3c09Wn93af
         +dfBq6tuHyc+xSuLq9MaYHkFsR0af+WGEegXRQAOt5ZgJrB82UjxDcucpgiEa5KG/1fy
         D72cZ6ukWhoQlG1RKQ99bWB/YvWz3YLWlwS7YkiavPgR/9B90w83l7N2U7hl3gNDF8U1
         Ei5Si9ZUjDJAjolkzADaXojna8YOoK0nYNhcC6vZyPRCQMssJnDx8rBVsGgGqZvT0pvF
         /cWBxgoi4wp9NkpT5ebgafsOdcJhWNRu2TkaX8yuJH05m9WQrsJeXFd5cVbNS30CZYlH
         WmmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336022; x=1797940822;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=X+u87euJWlSCWM04zFig1VN5FJpRiSIprjyXDB2cw6Y=;
        b=VGG/nj+y/1o+aXCgi+FGFFzC8B6RErUn8ulzO8E7PoAyRF5svUl+P1HzBl7RQfrYuO
         vbO5jFMW044G+lurE0f5ZWEYLwbw3lSMeDPIPaczpi1pMU9acVT/pEXi0KqXx7A+ZrAv
         9+lFpWctmfO7s0AtSES0izE4k6jbQdGA6GAxLBbRlzQtsGXvzE2eHM9wqrmapcNHbsWV
         mrqz/L1yFaXKXica9lzGWLqAi4aX9snBaO46HITeLIRlgUmHguxhrPb2SBrn+JCoHcF8
         f6v+NqVEsYXEQOAjK95qWD2reCpVO6nwOyPJEKW0pXxaJVctTbZvSmlOaJ1GNaKVDIXf
         VKIA==
X-Forwarded-Encrypted: i=1; AL+hErGJMpAdU/uXN7ndu/3glZvj80vgApjOWkd6+YUHH2mZzR5jaaDJ3jEi/64mNFO23Wi4kns=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFd4X3tlQuEX00wpGPxAtQ2qtcsDBVEi3hiVH8SnrnUaG0Ftal
	WJ4JSlhX5SiEjP48D9dYAVZx8XkJjX+MNMlGu3XeWaquAp3VT9K8tw3ta/CYJuXply0dNJjyev6
	mX9E/b0U=
X-Gm-Gg: AZFdTZc/i+E/nRKZomefPHYuTASONS66akO7naaIfsvAPDeDD4itDfs9JwQ+dcZtIln
	bvBDvavmXva9OuKgghe+vn+PUqqpHsbEz3DDMEwJpnf9sEABC9YMofn1V9yYBkRDuMs2s4QR4ku
	hJWvEFERdG9cB1itobxPvndDei0OVGSW9CW8v3UcPj3yGxB79y1zCCsPTPu6pJZRpQ4NCGqaE9b
	alL+OJc5ByQv2Husk2eWC40cNVGBG2TyDYpgArIlaHpZc7VH+clcF+AAmAinQYA1JmzyPMhHYqV
	mbIS6Ze02IU3+vDe5YZpSA4jZuvWI9PY7R9TdsAugTBxqxiJyIaEb/qT1kG/Va6saSeExyUPqMF
	/4+EkRQClbb8sg84GAMjYxl5DquTeLkqdB4KBOnvaQITLg9MrpbFtMXQDNn/AVi6Fx43czHWs9O
	TzQskS4x94M7ilDI4Ozhv7JP+6F9U4fvAyDp2G70ha9ZgCobqP/h/nAR/x5kSbX43YSIop+q5NP
	ZzjHXTIZ/NrPtNPex1pyYJW7h7VfhRmnuUvaEvqevz34tI7EjuL5tZvN4Ud2P2Y25z/X5SKPEQY
	mO1/wK/L6dekAl3PCiw8+h/mniIrskhDDy+YD5Dtyg==
X-Received: by 2002:a05:600c:c172:b0:4a3:59c9:a756 with SMTP id 5b1f17b1804b1-4bd8c1cf282mr34537525e9.6.1797336021782;
        Tue, 15 Dec 2026 04:00:21 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcaeaasm41227155e9.10.2026.12.15.04.00.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:00:21 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Subject: [PATCH 0/2] KVM: arm64: nv: Fix a race in stage-2 TLBIs
Date: Tue, 15 Dec 2026 15:00:13 +0300
Message-Id: <20261215-s2-fill-race_send_v2-v1-0-0f8d4bef3e4d@pereq.eu>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22MywrCMBBFf6XM2oFmJIr+ikjJY2JHSpRMLULpv
 5vo1uW5nHtWUC7CCuduhcKLqDxyBbPrIIwu3xglVgbq6WCot6iESaYJiws8KOc4LIQhkjN7Ph2
 TtVCvz8JJ3t/s5fpjffk7h7m1muGdMvrichjb9LfaHNi2D4bSw06kAAAA
X-Change-ID: 20261205-s2-fill-race_send_v2-cd2a13e97f55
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
 linux-kselftest@vger.kernel.org, Dan Carpenter <dan@pereq.eu>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0

Pereq found a race in nested virt TLBI.  Fix the race and add a selftest.

Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
Dan Carpenter (2):
      KVM: arm64: nv: Make a shadow stage-2 fault retry after a stage-2 TLBI
      KVM: arm64: selftests: Race a stage-2 TLBI with a shadow stage-2 fault

 arch/arm64/kvm/mmu.c                               |  38 +-
 tools/testing/selftests/kvm/Makefile.kvm           |   1 +
 .../selftests/kvm/arm64/nv_s2_fill_race_test.c     | 567 +++++++++++++++++++++
 3 files changed, 593 insertions(+), 13 deletions(-)
---
base-commit: a9c48428cbd8d96b26f92631d0db6f8519c5fcc5
change-id: 20261205-s2-fill-race_send_v2-cd2a13e97f55

Best regards,
--  
Dan Carpenter <dan@pereq.eu>

