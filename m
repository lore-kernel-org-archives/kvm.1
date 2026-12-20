Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797775657;
	b=xhjMA3WQjAB+Rg4bcsogbL/8P3QvM04etFdWjxMeSqkioQUpSdFlDJf9oQORXjVkyP5C
	 Qy6JloDCo8Y6rEv3K7jCC3ccpteGfWuX5uIrSJJl0Z5G6nQ5J+SBs7AhDNkOJzsPWBFlZ
	 Mzqf5UQSPV6YpC2prKFvmdQ/rzsl25x2jZdUq9A2ww+ige1Se3i7Ibc7aJo057okQc1vw
	 IaNJ3N5uyjelQd4IWbXMQTzzzQhNquqgbuClo4HnoZV2eb6bvc7RdxHrDxboqsL/H7WiP
	 OKlgZGLVJsiEp9axOcuc0XNovjncq53Bs9kCvYq18yq5ScQcJL+BaHLRJ8MuH7f71mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797775657;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+XMClARiXSw25dwz1cS+N3OZ1HHifsmx/nJF56RCwD8=;
	b=EzTyf2QMaD+kP/nYM5iZLYAiZTDE7QlfMjv18jZehV93Ng9i2gi/7RkQsaTtcZxrt31I
	 AeROxM30yLz9iLLeESZIPEPmaWUJhuOf77ZQNFsHYAOcnLgVewq2+ZfN8NrF8Yq1P+Kry
	 +gh9kDfQ58eUK8+TQcTlF1f+50R5zqIK7DfSrw5gyf1gr5BYPODQ9VK5BnfcCMUoqFf30
	 KjxMq0VK8Q9NheC+973Wn27vexcFxLzpNqy/PCF/6ydJD2g+Cduh/vdbLqWTxOxtc1+FJ
	 LuIKVt8HwjvGPW3kkPf1G8BMnCM8I7l2TSNFa1GroDgG3qad77HVmHTF+foKYDK2tbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PVmiGJTM;
	arc=none smtp.remote-ip=91.218.175.219
Received: from mta0.migadu.com (out-219.mta0.migadu.com [91.218.175.219])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBCB3606A688
	for <kvm@vger.kernel.org>; Sun, 20 Dec 2026 14:07:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBCB3606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PVmiGJTM
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ZmyzGvAJfUw1FyM6/AMk3n76FZ45j/PjDz5B9UphMcA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797775655; v=1; x=1798380455;
 b=PVmiGJTMyf6TKHKd5zwTcG2wLlxVrH3/pSWAWvB0KVe11hV8rmLKhyeRafVvtRbAk7iJ2LOu
 4yWqvtIEUnrS2sP712pmcOkyc/jSnFlhh2TSTdfSjM6vHyYvacJ7cFf5DxpB+HmosRQYgO0n7HP
 VBFa0SL5vg3LiJ+RxkLhbcWc=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 744ee17a3459a294;
	Sun, 20 Dec 2026 14:07:35 +0000
X-Mizu-Trace-ID: 744ee17a3459a294
X-Migadu-Flow: FLOW_OUT
From: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>
To: linux-riscv@lists.infradead.org,
	kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Anup Patel <anup@brainfault.org>
Cc: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Atish Patra <atish.patra@linux.dev>,
	Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
Subject: [PATCH 3/7] RISCV: KVM: add vcpu_post_init hook for SBI extensions
Date: Sun, 20 Dec 2026 15:07:21 +0100
Message-ID: <20261220140727.1258131-4-clement.leger@linux.dev>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261220140727.1258131-1-clement.leger@linux.dev>
References: <20261220140727.1258131-1-clement.leger@linux.dev>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The SBI extension framework walks the sbi_ext[] table to call the
per-vCPU hooks, but it has no hook for the point where the vCPU
configuration is frozen at the first run.

Add an optional vcpu_post_init hook, called from
kvm_riscv_vcpu_config_ran_once() after kvm_riscv_vcpu_sbi_validate(),
when the ISA and the SBI extension state can no longer change.

Signed-off-by: Clément Léger <clement.leger@linux.dev>
---
 arch/riscv/include/asm/kvm_vcpu_sbi.h |  7 +++++++
 arch/riscv/kvm/vcpu_config.c          |  1 +
 arch/riscv/kvm/vcpu_sbi.c             | 12 ++++++++++++
 3 files changed, 20 insertions(+)

diff --git a/arch/riscv/include/asm/kvm_vcpu_sbi.h b/arch/riscv/include/asm/kvm_vcpu_sbi.h
index f8ef52589b34..74ea4b0d8e92 100644
--- a/arch/riscv/include/asm/kvm_vcpu_sbi.h
+++ b/arch/riscv/include/asm/kvm_vcpu_sbi.h
@@ -65,6 +65,12 @@ struct kvm_vcpu_sbi_extension {
 	/* Allow the extension to correct its parameters before the first run */
 	void (*validate)(struct kvm_vcpu *vcpu);
 
+	/*
+	 * Called once at the first run, when the vcpu configuration (ISA,
+	 * SBI extension state) is frozen and cannot change anymore.
+	 */
+	void (*vcpu_post_init)(struct kvm_vcpu *vcpu);
+
 	/*
 	 * Global init/exit functions called once during KVM init/teardown.
 	 * These might be used if the SBI extensions need to allocate or
@@ -115,6 +121,7 @@ void kvm_riscv_vcpu_sbi_init(struct kvm_vcpu *vcpu);
 void kvm_riscv_vcpu_sbi_deinit(struct kvm_vcpu *vcpu);
 void kvm_riscv_vcpu_sbi_reset(struct kvm_vcpu *vcpu);
 void kvm_riscv_vcpu_sbi_validate(struct kvm_vcpu *vcpu);
+void kvm_riscv_vcpu_sbi_post_init(struct kvm_vcpu *vcpu);
 int kvm_riscv_sbi_ext_init(void);
 void kvm_riscv_sbi_ext_exit(void);
 int kvm_riscv_sbi_ext_init_vm(struct kvm *kvm);
diff --git a/arch/riscv/kvm/vcpu_config.c b/arch/riscv/kvm/vcpu_config.c
index 9b8e4f1f12f4..1b86a7d9318a 100644
--- a/arch/riscv/kvm/vcpu_config.c
+++ b/arch/riscv/kvm/vcpu_config.c
@@ -71,6 +71,7 @@ void kvm_riscv_vcpu_config_ran_once(struct kvm_vcpu *vcpu)
 		cfg->hedeleg &= ~BIT(EXC_BREAKPOINT);
 
 	kvm_riscv_vcpu_sbi_validate(vcpu);
+	kvm_riscv_vcpu_sbi_post_init(vcpu);
 }
 
 void kvm_riscv_vcpu_config_load(struct kvm_vcpu *vcpu)
diff --git a/arch/riscv/kvm/vcpu_sbi.c b/arch/riscv/kvm/vcpu_sbi.c
index 6de246d22398..5c065fa701e2 100644
--- a/arch/riscv/kvm/vcpu_sbi.c
+++ b/arch/riscv/kvm/vcpu_sbi.c
@@ -754,6 +754,18 @@ void kvm_riscv_vcpu_sbi_validate(struct kvm_vcpu *vcpu)
 	}
 }
 
+void kvm_riscv_vcpu_sbi_post_init(struct kvm_vcpu *vcpu)
+{
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(sbi_ext); i++) {
+		const struct kvm_vcpu_sbi_extension *ext = sbi_ext[i].ext_ptr;
+
+		if (ext->vcpu_post_init)
+			ext->vcpu_post_init(vcpu);
+	}
+}
+
 int kvm_riscv_sbi_ext_init(void)
 {
 	int i, ret;
-- 
2.55.0

