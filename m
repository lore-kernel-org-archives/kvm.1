Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797775657;
	b=5saZAmQYVRQwyB+zDDd8iQShi50qjBYLElgY+lY1jhfTCTwm9HupgT4Mo0PurT+K8sYs
	 A/ijbBVBh3GqWDQZp9Vq01S7s4j7Bb3dm0CtvN37ZYe/rwmSk6c66eXIuzT/ZRCoh3Ibr
	 1YMG0hpvhF/xyyTNgJTMH4hP6eq/4uUV7ehmsmRRWCb+a+71dhvz+quCK4z5jaMVSTGCx
	 VidK5KmOJAla6zkrUdgQ0bJmpfkT+fS+ud8eTXDvfwTxGBHChx4yU/5hgHIoKsR8rdivF
	 yCrlTLDaarDcaj/ieDeWTaztH8JNiCRngGNLwnIxzglXNMhPAltLiWySj1t/Udy5Z3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797775657;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Zde9gqmmAEXC0z6aMSlmd9Lnl6jYtnJgoMkAEKPDnSQ=;
	b=jzYp1NUQqE7xwGQK6/TxPm/gVFXVLGqwcg1vwiaztZyDYxVE9AuNH+i36a6kYiz9hEiW
	 ckAQAkkVcD8MJx7SX9yfuwvB4o6u65WPecmJo5wvlHu/4ZBCSACKPB+25Tv3wHGMWLqYy
	 tM7DKpvDDLwHsXM0NOtahqufNMC0m2+K0dLpv+yraj32Q8cod/LyjNV1uItEHFq3i3wmC
	 yT/gft+hvtOskY6FkPMQDAz1NWrD/+Il1Ew+Elih83u/4m7M27p5zOSjxIucbNWBmcwIj
	 NClFjc1wbEUHvljLPdtlNv49YYf9T/88sshNJJ0OqN+Nd+wFvSJfRxv89GsIEhIbaKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ewx5WSDT;
	arc=none smtp.remote-ip=95.215.58.211
Received: from mta1.migadu.com (out-211.mta1.migadu.com [95.215.58.211])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76327606A33B
	for <kvm@vger.kernel.org>; Sun, 20 Dec 2026 14:07:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76327606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ewx5WSDT
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Ot46ZkLrC8L5lWZ2Irscu98geusf2Uc1gXttp5Pb6Tw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797775654; v=1; x=1798380454;
 b=ewx5WSDTy1ULyxjOwbiY3fYOgBfjPAOVT+FkUG81KyBuqadsB1KwJZNZUL3I18nuQMWIIVQ1
 80MsVNx4Bnjqv7uFW/tFrJ/vbrqmer2znfhuMX6QJL9XVyJ5u9+xvOLCs8JtrTtsZTJnL2PDIcj
 rg8UsILHt/TPrSZ+KoNLV2Q0=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 05c1f79cd193b507;
	Sun, 20 Dec 2026 14:07:34 +0000
X-Mizu-Trace-ID: 05c1f79cd193b507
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
Subject: [PATCH 2/7] RISCV: KVM: add global and per-VM init/exit hooks for SBI extensions
Date: Sun, 20 Dec 2026 15:07:20 +0100
Message-ID: <20261220140727.1258131-3-clement.leger@linux.dev>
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

Add global_init/global_exit hooks, called once from riscv_kvm_init()
and kvm_riscv_teardown(), and init_vm/destroy_vm hooks, called from
kvm_arch_init_vm() and kvm_arch_destroy_vm(). This is needed for SSE
which initialize multiple structures at different init time.

Signed-off-by: Clément Léger <clement.leger@linux.dev>
---
 arch/riscv/include/asm/kvm_vcpu_sbi.h | 22 ++++++++
 arch/riscv/kvm/main.c                 | 23 +++++---
 arch/riscv/kvm/vcpu_sbi.c             | 76 +++++++++++++++++++++++++++
 arch/riscv/kvm/vm.c                   |  8 +++
 4 files changed, 122 insertions(+), 7 deletions(-)

diff --git a/arch/riscv/include/asm/kvm_vcpu_sbi.h b/arch/riscv/include/asm/kvm_vcpu_sbi.h
index f01a2860c751..f8ef52589b34 100644
--- a/arch/riscv/include/asm/kvm_vcpu_sbi.h
+++ b/arch/riscv/include/asm/kvm_vcpu_sbi.h
@@ -9,6 +9,8 @@
 #ifndef __RISCV_KVM_VCPU_SBI_H__
 #define __RISCV_KVM_VCPU_SBI_H__
 
+struct kvm;
+
 #define KVM_SBI_IMPID 3
 
 #define KVM_SBI_VERSION_MAJOR 3
@@ -63,6 +65,22 @@ struct kvm_vcpu_sbi_extension {
 	/* Allow the extension to correct its parameters before the first run */
 	void (*validate)(struct kvm_vcpu *vcpu);
 
+	/*
+	 * Global init/exit functions called once during KVM init/teardown.
+	 * These might be used if the SBI extensions need to allocate or
+	 * register global (not per-vcpu) resources.
+	 */
+	int (*global_init)(void);
+	void (*global_exit)(void);
+
+	/*
+	 * Per-VM init/destroy functions called during VM creation/destruction.
+	 * These might be used if the SBI extensions need to allocate per-VM
+	 * (not per-vcpu) resources.
+	 */
+	int (*init_vm)(struct kvm *kvm);
+	void (*destroy_vm)(struct kvm *kvm);
+
 	unsigned long state_reg_subtype;
 	unsigned long (*get_state_reg_count)(struct kvm_vcpu *vcpu);
 	int (*get_state_reg_id)(struct kvm_vcpu *vcpu, int index, u64 *reg_id);
@@ -97,6 +115,10 @@ void kvm_riscv_vcpu_sbi_init(struct kvm_vcpu *vcpu);
 void kvm_riscv_vcpu_sbi_deinit(struct kvm_vcpu *vcpu);
 void kvm_riscv_vcpu_sbi_reset(struct kvm_vcpu *vcpu);
 void kvm_riscv_vcpu_sbi_validate(struct kvm_vcpu *vcpu);
+int kvm_riscv_sbi_ext_init(void);
+void kvm_riscv_sbi_ext_exit(void);
+int kvm_riscv_sbi_ext_init_vm(struct kvm *kvm);
+void kvm_riscv_sbi_ext_destroy_vm(struct kvm *kvm);
 
 #ifdef CONFIG_RISCV_SBI_V01
 extern const struct kvm_vcpu_sbi_extension vcpu_sbi_ext_v01;
diff --git a/arch/riscv/kvm/main.c b/arch/riscv/kvm/main.c
index 0725c8e03c6a..8df83ee95f94 100644
--- a/arch/riscv/kvm/main.c
+++ b/arch/riscv/kvm/main.c
@@ -141,6 +141,7 @@ static void kvm_riscv_teardown(void)
 	kvm_riscv_aia_exit();
 	kvm_riscv_nacl_exit();
 	kvm_riscv_v_exit();
+	kvm_riscv_sbi_ext_exit();
 	kvm_unregister_perf_callbacks();
 }
 
@@ -165,9 +166,13 @@ static int __init riscv_kvm_init(void)
 		return -ENODEV;
 	}
 
+	rc = kvm_riscv_sbi_ext_init();
+	if (rc)
+		return rc;
+
 	rc = kvm_riscv_nacl_init();
 	if (rc && rc != -ENODEV)
-		return rc;
+		goto err_sbi_ext_exit;
 
 	kvm_riscv_gstage_mode_detect();
 	switch (kvm_riscv_gstage_max_pgd_levels) {
@@ -184,17 +189,15 @@ static int __init riscv_kvm_init(void)
 		str = "Sv57x4";
 		break;
 	default:
-		kvm_riscv_nacl_exit();
-		return -ENODEV;
+		rc = -ENODEV;
+		goto err_nacl_exit;
 	}
 
 	kvm_riscv_gstage_vmid_detect();
 
 	rc = kvm_riscv_aia_init();
-	if (rc && rc != -ENODEV) {
-		kvm_riscv_nacl_exit();
-		return rc;
-	}
+	if (rc && rc != -ENODEV)
+		goto err_nacl_exit;
 
 	kvm_info("hypervisor extension available\n");
 
@@ -264,6 +267,12 @@ static int __init riscv_kvm_init(void)
 err_teardown:
 	kvm_riscv_teardown();
 	return rc;
+
+err_nacl_exit:
+	kvm_riscv_nacl_exit();
+err_sbi_ext_exit:
+	kvm_riscv_sbi_ext_exit();
+	return rc;
 }
 module_init(riscv_kvm_init);
 
diff --git a/arch/riscv/kvm/vcpu_sbi.c b/arch/riscv/kvm/vcpu_sbi.c
index 1c4f874368fb..6de246d22398 100644
--- a/arch/riscv/kvm/vcpu_sbi.c
+++ b/arch/riscv/kvm/vcpu_sbi.c
@@ -753,3 +753,79 @@ void kvm_riscv_vcpu_sbi_validate(struct kvm_vcpu *vcpu)
 		ext->validate(vcpu);
 	}
 }
+
+int kvm_riscv_sbi_ext_init(void)
+{
+	int i, ret;
+
+	for (i = 0; i < ARRAY_SIZE(sbi_ext); i++) {
+		const struct kvm_vcpu_sbi_extension *ext = sbi_ext[i].ext_ptr;
+
+		if (!ext->global_init)
+			continue;
+
+		ret = ext->global_init();
+		if (ret) {
+			for (i--; i >= 0; i--) {
+				const struct kvm_vcpu_sbi_extension *e =
+					sbi_ext[i].ext_ptr;
+
+				if (e->global_init && e->global_exit)
+					e->global_exit();
+			}
+			return ret;
+		}
+	}
+
+	return 0;
+}
+
+void kvm_riscv_sbi_ext_exit(void)
+{
+	int i;
+
+	for (i = ARRAY_SIZE(sbi_ext) - 1; i >= 0; i--) {
+		const struct kvm_vcpu_sbi_extension *ext = sbi_ext[i].ext_ptr;
+
+		if (ext->global_exit)
+			ext->global_exit();
+	}
+}
+
+int kvm_riscv_sbi_ext_init_vm(struct kvm *kvm)
+{
+	int i, ret;
+
+	for (i = 0; i < ARRAY_SIZE(sbi_ext); i++) {
+		const struct kvm_vcpu_sbi_extension *ext = sbi_ext[i].ext_ptr;
+
+		if (!ext->init_vm)
+			continue;
+
+		ret = ext->init_vm(kvm);
+		if (ret) {
+			for (i--; i >= 0; i--) {
+				const struct kvm_vcpu_sbi_extension *e =
+					sbi_ext[i].ext_ptr;
+
+				if (e->init_vm && e->destroy_vm)
+					e->destroy_vm(kvm);
+			}
+			return ret;
+		}
+	}
+
+	return 0;
+}
+
+void kvm_riscv_sbi_ext_destroy_vm(struct kvm *kvm)
+{
+	int i;
+
+	for (i = ARRAY_SIZE(sbi_ext) - 1; i >= 0; i--) {
+		const struct kvm_vcpu_sbi_extension *ext = sbi_ext[i].ext_ptr;
+
+		if (ext->destroy_vm)
+			ext->destroy_vm(kvm);
+	}
+}
diff --git a/arch/riscv/kvm/vm.c b/arch/riscv/kvm/vm.c
index cb8f604d3b54..34dda0e22853 100644
--- a/arch/riscv/kvm/vm.c
+++ b/arch/riscv/kvm/vm.c
@@ -42,6 +42,12 @@ int kvm_arch_init_vm(struct kvm *kvm, unsigned long type)
 		return r;
 	}
 
+	r = kvm_riscv_sbi_ext_init_vm(kvm);
+	if (r) {
+		kvm_riscv_mmu_free_pgd(kvm);
+		return r;
+	}
+
 	kvm_riscv_aia_init_vm(kvm);
 
 	kvm_riscv_guest_timer_init(kvm);
@@ -56,6 +62,8 @@ void kvm_arch_destroy_vm(struct kvm *kvm)
 	kvm_riscv_aia_destroy_vm(kvm);
 
 	kvm_mmu_free_memory_cache(&kvm->arch.pgd_split_page_cache);
+
+	kvm_riscv_sbi_ext_destroy_vm(kvm);
 }
 
 int kvm_vm_ioctl_irq_line(struct kvm *kvm, struct kvm_irq_level *irql,
-- 
2.55.0

