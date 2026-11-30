Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028506;
	b=X2JOtvUdKzNzXuH87qMcf3xutxb4tc4hLgwpH4n7Me4svr579Z5gSsO3YO8EN/swse3+
	 uXNA3s6ELh5Qdcb+Rd+DNoMYm8Iwrgsk3jF9bWdTsmgcDSlwu9p/btUWsd6JoLgN7qaiu
	 wOrNPRgyQ8eXL7uvaJeWmYs+xO4x4gyLfhMZPObz4iptN5wmTZj8OP6mJYlJqS9+UHFST
	 rWhygYxAewkzzAAmQEbMie7LV4fQnA+TvigrPWef3SJuInCmx3Xm4NatXsbP0I673ddWP
	 zUJz4Qf0imwEJQyFNUg+vOsZM5RYH3v7D/2IVPE82T/HLr3064L40RkWSgwPSIE1HWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028506;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=au4cTEZ9XKJJeizw3eA0KgON7drUVuM5+kK0VA/8BvI=;
	b=3fMoAk7EWadxgpUQoKxAQ85EmHSP40bIPdkaBov4g5+4CeQlewKjAWVKh/brH6edHg2d
	 aL9+AQo1jFbT70Rr2ejRI3ZNHDaNd5oLq5UTksWohmmr1L7iOCyohSMlCf5p/eIDqWLSM
	 6iPa5Sdu5sbZQVcP9Tq6OwIvcdx1/PfmMjd3iYSKvx06jY/oIF4d6WAy40Tos/ob68boz
	 0UPSCdh8ok3Yt6HW9fsiprabzMnLdvVIi4C0GiqY2we+XXnyRntxoUfb9fRafnInOCc8x
	 e2qOJYPXhXOKxBLYak0b1lxEanI+9N9djC7CZijWYf5wjev05UNmE7b8O3edrsXwufQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b="g8ZA2md/";
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03692606A688
	for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 08:48:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03692606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=g8ZA2md/
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso4490273f8f.2
        for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 00:48:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796028504; x=1796633304; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=au4cTEZ9XKJJeizw3eA0KgON7drUVuM5+kK0VA/8BvI=;
        b=g8ZA2md/lx2Hp6y2FNkqvcBmT+kyXYjd/2fSGqgGupuzj5OBv5Uy219n3fADgcPu8Q
         xbN3PTGW7FgSz80sqkdYmpnxgTdWX2DCzwZBjdxC5rN/FNMuMOCYDgJt+Yzhbg+3GsK0
         M5QguSBYSGXiPhDWnwmVo7RGuvgQch5weZs/1/H3y8xJ8DFJbJuyN4H4OGCjafscRIgp
         RFI0xp08w61CgsNg39E1+J+II+uOXcsFNHm01nBUnDrznjZslQSNlWsp3Z1j1QaR9nxv
         B2DSX5kKto+akrZRazHEtW0Ndn4Qw0Y4BNZQ2hA8OljaZvtF5iLxdQYbvAbYvGHRYLy7
         OK8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028504; x=1796633304;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=au4cTEZ9XKJJeizw3eA0KgON7drUVuM5+kK0VA/8BvI=;
        b=dK82xaX1+w4zFdDxCR6yqt95kjgHZZe2zl7mHXtr7/sQRPyNQOA6zLhgFL8NgdK14G
         Xkk3SoSQeBhGsEA8ncv2NpWibn7PgdeiP/CukoQEeq2UChuicNE0wvi4mb7JeT8jGNdR
         w16U5ZvK+D+F+2UMZ/6a+C37Rv1aO/lhtQLCZSlgLU7TNk9T1P2CqeNwRQLE4oOjzjGM
         VcZD2OsXwgc96Rsz4pVusxEVqU+296iQD6+0GLlcR4oottzqW2Kdm7uNjePMGhHczmhQ
         6DV+Non8m+fcIHafV2g5TeQ94l86brFiiAxtxIPEcV8fQdESXiXTRbVy4R2Hy0h9Qenf
         mP+A==
X-Forwarded-Encrypted: i=1; AL+hErGCY1ExJYlrOLfrE7f49O19fgoWQFxYUbqdRQXzASdGENUMKM6uKNGV5k648qYxrGT9jLE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8JvQmiFQ16Je+t1/07IULFgz3g6tl94KQsC7dDXwfyeD7+hdmf
	DstJOt16tVJcmTsj1JVqSQfe/jCY7RrS0hY1AmAYE2pmKbAhYoovezCQ9lFCkzv7bp0=
X-Gm-Gg: AZFdTZdR5fnbHq90D1kkl5NTH1BiyCxokw4EzMso/MbCuSuum8xzUIF4B7z783OfDva
	zsZR6+dJN6371lniIZh/nvtf2ruRQRItt2HWk/xxjExmc5FTQHvxS+4BSXMszrfWarhFjioYxwT
	dfdBfYHDcZ0rKFqv3NFV462Scc/rDOSOsO5rX8v0E0q8TpWV/h0Ll8ZWbfoEDmVwapKFJ8EpQD9
	2i+UZm01QUhO2yiC/2r54BFU1A09aZaCZX9gGjIyAjaxBCcaAUQR8cFGqRTLfsbnCp0Z52X7/Jq
	+NL5pSH/dACq34Uo2PpVaRGHLFzmgLDMnyE3AEI3b0FGxmohf7IqCTavkY60pN822l9z9IWYuT4
	r3k9ygdC/GcEvFwteJzOzkkT2Z2AvVOBm0fsba029NhK4txLk7ZsBYjHivMmHs0fMqA9smyrdw8
	L6D9Kdgxsb00fevycokO2gMrxpPfOiswnnvf1rzK8qYFwQur/prgiTs3wtfxLI8NBxA8QGHEMku
	aOzct5DyqG6e/H3yU+VI3ZPzpO08SBXLbF+wTXyvfRfcWDDYRCxmJUaEUMXJpg+yIJBYtqT6Lxw
	od2rqT1uBqWp0xRlKiqc
X-Received: by 2002:a5d:64c9:0:b0:4a7:69c3:94d5 with SMTP id ffacd0b85a97d-4abb0e469cfmr61609724f8f.28.1796028503750;
        Mon, 30 Nov 2026 00:48:23 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6ae2dd55sm61761810f8f.30.2026.11.30.00.48.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:48:23 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Subject: [PATCH v3 0/9] KVM: arm64: Fix kvm_reset_vcpu() and SError
 handling for nested virt
Date: Mon, 30 Nov 2026 11:48:12 +0300
Message-Id: <20261130-double_exception_v3-v3-0-864856664b26@pereq.eu>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22MQQqDMBREryJ/3YAmKrRXKUWS71hTSpR8FUG8e
 5N22+Ub3ryDBNFD6FYcFLF58VNIYC4F8WjDE8r3iUmXuq0qU6p+Wt0bHXbGvCS524yyVz1wg7p
 pXU3pOUcMfv9W748fy+pe4CWnsuGsQLloA495+hfNCp3nB+o0QXuiAAAA
X-Change-ID: 20261130-double_exception_v3-a92fc5e456b4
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
 linux-kselftest@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0

Our formal proof work at Pereq found a way to trigger a WARN() by
injecting two SErrors.  That single patch evolved into 8 fixes and
a self test.

Changes in v3:
  PATCH 1: KVM: arm64: nv: Use a vcpu request to reprogram the PMU
  This is a new patch.  Sashiko found a sleeping in atomic bug.  Move
  kvm_pmu_nested_transition() to a vCPU request to fix this as Oliver
  Upton suggested.

  PATCH 3: KVM: arm64: Reset SP_EL1, ELR_EL1 and SPSR_EL1 when resetting a vcpu
  Do this in kvm_reset_vcpu_core() which is the shared helper with s390
  as Suzuki Poulose suggested.

  PATCH 6: KVM: arm64: nv: Replace a pending SError when injecting a new one
  Improve the commit message as Oliver requested

Changes in v2:
  Added 7 new bug fixes and a selftest.
- Link to v2: https://lore.kernel.org/all/20261125-double_exception-v2-0-224689d8a764@pereq.eu/

Included in v1:
  [PATCH v2 7/8] KVM: arm64: nv: Re-inject a stored SError after the exit is handled
- Link to v1: https://patch.msgid.link/20261123-double_exception-v1-1-cd82b59a232d@pereq.eu

Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
To: Marc Zyngier <maz@kernel.org>
To: Oliver Upton <oupton@kernel.org>
To: Fuad Tabba <fuad.tabba@linux.dev>
To: Joey Gouly <joey.gouly@arm.com>
To: Steffen Eiden <seiden@linux.ibm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>
To: Zenghui Yu <yuzenghui@huawei.com>
To: Catalin Marinas <catalin.marinas@arm.com>
To: Will Deacon <will@kernel.org>
To: Mark Rutland <mark.rutland@arm.com>
To: Rusty Russell <rusty@rustcorp.com.au>
To: Marcelo Tosatti <mtosatti@redhat.com>
To: James Morse <james.morse@arm.com>
To: Sebastian Ott <sebott@redhat.com>
To: Eric Auger <eric.auger@redhat.com>
To: Paolo Bonzini <pbonzini@redhat.com>
To: Sean Christopherson <seanjc@google.com>
To: Shuah Khan <shuah@kernel.org>
Cc: Karthik Bhargavan <karthik@pereq.eu>
Cc: Clément Blaudeau <clement@cryspen.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: kvmarm@lists.linux.dev
Cc: linux-kernel@vger.kernel.org
Cc: kvm@vger.kernel.org
Cc: linux-kselftest@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>

---
Dan Carpenter (9):
      KVM: arm64: nv: Use a vcpu request to reprogram the PMU
      KVM: arm64: Drop an incomplete MMIO access when resetting a vcpu
      KVM: arm64: Reset SP_EL1, ELR_EL1 and SPSR_EL1 when resetting a vcpu
      KVM: arm64: Discard a pending SError when resetting a vcpu
      KVM: arm64: nv: Discard nested SError in kvm_reset_vcpu()
      KVM: arm64: nv: Replace a pending SError when injecting a new one
      KVM: arm64: nv: Don't deliver a pending SError to the wrong guest
      KVM: arm64: nv: Re-inject a stored SError after the exit is handled
      KVM: arm64: selftests: Test that a vcpu reset clears the vcpu's state

 arch/arm64/include/asm/kvm_emulate.h           |   9 ++
 arch/arm64/include/asm/kvm_host.h              |   1 +
 arch/arm64/kvm/arm.c                           |   4 +
 arch/arm64/kvm/emulate-nested.c                |  18 ++-
 arch/arm64/kvm/inject_fault.c                  |  10 ++
 arch/arm64/kvm/nested.c                        |  16 +-
 arch/arm64/kvm/reset.c                         |   5 +
 tools/testing/selftests/kvm/Makefile.kvm       |   1 +
 tools/testing/selftests/kvm/arm64/vcpu_reset.c | 210 +++++++++++++++++++++++++
 9 files changed, 262 insertions(+), 12 deletions(-)
---
base-commit: adcad7f4e6332cff3d6d7165f41584899f598534
change-id: 20261130-double_exception_v3-a92fc5e456b4

Best regards,
--  
Dan Carpenter <dan@pereq.eu>

