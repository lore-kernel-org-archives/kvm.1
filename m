Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798840096;
	b=hTKJxUNbZXOG/9lfWdnI6bT+nUmoTE6dX2VLNgfklomQtpYnkiauQLaxxHM0fp5nRnvK
	 9zQtpT3/8kGPdznYt5pc96wj8NYCXRiy5w7XrLhzt3mmvGL4gz0Z0wVvQHeOzWp6qkOmV
	 18eUoybyJ182+lnDaBDH0zneCXX5gH58M4pr0h7EIHWyCR2oEFCEFUCL3B1I0uVeK+m3V
	 fni5Q92rFjjnwaE7I63rVLe+vQw2D7Yy7kXlgWYWMmS8e4376FqaXtsNu7c8yyMvRUU6S
	 PNWLQv5rmrg8gsm9dcpOV/YBJMcJ/JdbiIQe9ZS1ybK9moHjKlferibXiEEJqfeJzWA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798840096;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+7+KwRt9hvKOn0ahHwRffbtbHe3O0SBiPMqb+8ilYIM=;
	b=YKoi/zxkXq9ukagjlltFfqP8NfRoZQhS+MhtMLIT+i2z2tfXUbaoafr39rEDYkXe3jH2
	 JZgkbPrlGhSiY08IG9zhrJIYxN26yYLG6fiB6s8d6K+A+jlMoVGJ3QWXgmpwPicsW5tu9
	 Fk5M9EoD9Qkm8v229atDtiTfYErhvx42Xh8r5YYtNOzcqOP7gUsD7KQrZ/UA+aqSemrWV
	 Q9759hFte0z8IWqhu8RLPebdC0ih3IvPJXNRDrRqcHmJrQNnYuHIOn+eBRa8bOBl3AfGs
	 2CXRFiJ6yTg6m08qX7j+67bSkGYiRi/HnLY5SoE2CyuxpEvr4QjQjpTII4mrckd9org==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gNw3mhEU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1CA3606A687;
	Fri,  1 Jan 2027 21:48:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gNw3mhEU
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798840096;
	b=LhNcoxIhIxt4f2zfFmuyyZZUHLJfh0QImhHJas+R0g6BacDlz5H6N7zLYKgUDIIVRLOr
	 TP1tKAc15sZ9fAFLWC4fPRDAaqHkB+gnNZXjrpdbK+a6V1UmnsdU9kqzqOTvHligbHFv2
	 +PDmAZcWD8lsrbmh+7TmgX9QqO/8odoKMMkqS0JerVpYs7SGKefZLtWCBj7isuX1kf9ya
	 UtdjhwlRD4kMge46DUauNUlHe12XO6orliVAlafWeCClQOWoJHz+rax87WS86rc10/rHb
	 MkgEjZlXZ29ln4H5AFz82BgSpKLZ1uEwNRWxLMCNox1HuXJ+Zq3EzkxkpfCCTXa5W0A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798840096;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+7+KwRt9hvKOn0ahHwRffbtbHe3O0SBiPMqb+8ilYIM=;
	b=J7JW5MVfuruP9g/JOSyI352o/Sv+DgJ9CivCRYdkSkXrMpdAa9OfLnUebZzNU0Y3C4xS
	 AT2g8iO5kfb0L2BZqXscWpDqRNkxD+taNUbY54M1EIQ6JzuUEkh2FdfOVZvIgW3s+O6Dv
	 EEQuyUQGWsb5EFg6CAE+WhwtaBK3ixXgpoFkzNzhgFvfOWgOV1EosyPX8ofHAm50tJzDe
	 Y+vN1HaLpaFiqQ5BSZfk2nrMEgliIY7k+pQX+2Q+xxpkxy2hO9K30gSpZG3vruSZh8y7N
	 Ef+GMXqSyvA1kXiVcFtQswwqb3fb/qMSaOAlGL0RvavTb/G2nJx9Jv/FlhspGmYKllQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3092C1F000D2;
	Fri,  1 Jan 2027 21:48:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798840096;
	bh=+7+KwRt9hvKOn0ahHwRffbtbHe3O0SBiPMqb+8ilYIM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gNw3mhEU/s1P4V+AZltEZ7GlW0CQWe8CfwguqWpVavO8AnS40s7ZjtOGWNfkTKhNv
	 XE4cvHj6WS0ljUVZB8xex/pEJcGhd7Y6bASx9HZJPis0pA/dqNZ31/GdTiX3hyD0O+
	 k6L5tW1Vw8NuKly/G77sOMYh2o9xx8wNNBWFjnyHClfgTv+iA4XP3haes8yvJw2Old
	 s4B4AM5tkapgwiymx9WWe+Tc7yc5JBzS3PsNwdavtCuKnLwLaS7r70xUxmy7ta4Wqh
	 PCh3f34dL2e7wghnHZjO4ZrHOU/XuMlgKgkntpEb1NRd1BqpCWNwvo3tZtNrpDC1Gr
	 ZUib90aa1rwUg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B27BF551CF;
	Fri,  1 Jan 2027 21:48:15 +0000 (UTC)
From: Chenrui Zhang via B4 Relay <devnull+zzhou5797.gmail.com@kernel.org>
Date: Fri, 01 Jan 2027 22:46:01 +0100
Subject: [PATCH 1/2] KVM: nVMX: Expose Pause-Loop Exiting to L1 hypervisors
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
Message-Id: <20270101-s2-send-v1-1-2622d92a7641@gmail.com>
References: <20270101-s2-send-v1-0-2622d92a7641@gmail.com>
In-Reply-To: <20270101-s2-send-v1-0-2622d92a7641@gmail.com>
To: Sean Christopherson <seanjc@google.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, Thomas Gleixner <tglx@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
 "H. Peter Anvin" <hpa@zytor.com>, Shuah Khan <shuah@kernel.org>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Chenrui Zhang <zzhou5797@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798839960; l=5862;
 i=zzhou5797@gmail.com; h=from:subject:message-id;
 bh=34muJMqFGvt2X02Rl06gSJSSbp9CrkcKg3wPOvG0q88=;
 b=zxbZXx+K6D3r8mwQtacBInW42HtTqtW2YOJ2y2UnrRHnUyJJfHZWeVnUd6A4nBRbXuX1Fovwz
 qxITjUfIpM/A/fzYhfnxgbvZ1s12ySYew1ZJ7tPdNKUfqeEEjmm9Uf2
X-Developer-Key: i=zzhou5797@gmail.com; a=ed25519;
 pk=lYObAy4s7Qrka8qQxVL+lip89k4vbt2ppKqA+L3XZYg=
X-Endpoint-Received: by B4 Relay for zzhou5797@gmail.com/default with
 auth_id=2022
X-Original-From: Chenrui Zhang <zzhou5797@gmail.com>
Reply-To: zzhou5797@gmail.com
Content-Transfer-Encoding: 7bit

From: Chenrui Zhang <zzhou5797@gmail.com>

Expose SECONDARY_EXEC_PAUSE_LOOP_EXITING and the PLE_GAP / PLE_WINDOW
vmcs12 fields to L1 hypervisors when hardware PLE is available, so that
L1 hypervisors (e.g. KVM, or any hypervisor not using eVMCS) can detect
and yield spinning L2 vCPUs under overcommit.

Place ple_gap and ple_window in existing padding32 slots of struct
vmcs12 (offsets 932 and 936) so that the structure layout, and thus the
nested state ABI, remains unchanged, and gate both fields in
cpu_has_vmcs12_field() on cpu_has_vmx_ple() so that KVM doesn't
advertise or accept them on CPUs without PLE.  The fields' VMCS
indices (0x10 and 0x11) are below KVM's existing maximum, i.e.
MSR_IA32_VMX_VMCS_ENUM is unaffected.

Take SECONDARY_EXEC_PAUSE_LOOP_EXITING solely from vmcs12 and write
PLE_GAP / PLE_WINDOW to vmcs02 only when L1 enables PLE.  Note, this
changes behavior for L2 when L1 does NOT enable PLE.  Previously,
vmcs02 inherited the PLE control from vmcs01, but KVM never initialized
PLE_GAP in vmcs02, i.e. ran L2 with PLE enabled and PLE_GAP=0.  With a
zero gap, every PAUSE is considered the start of a new loop, so L0's
PLE never generated VM-Exits for L2 and no L0 PLE VM-Exits are lost by
this change.  However, simply having the PLE control enabled can affect
PAUSE latency: on an i9-13950HX, 50M PAUSE iterations took ~880ms in L2
with the PLE control enabled (PLE_GAP=0) versus ~3040ms with it
disabled, the latter matching bare metal.  With this change, PAUSE in
such L2 guests executes with its native latency, as it would without
nested virtualization.

Restrict the vmx->ple_window_dirty writeback in vmx_vcpu_run() to
!is_guest_mode() so that L0's adaptive window updates neither clobber
L1's PLE_WINDOW in vmcs02 nor get consumed while running vmcs02 and
thus lost for vmcs01.

Signed-off-by: Chenrui Zhang <zzhou5797@gmail.com>
---
 arch/x86/kvm/vmx/nested.c | 7 +++++++
 arch/x86/kvm/vmx/vmcs12.c | 5 +++++
 arch/x86/kvm/vmx/vmcs12.h | 6 +++++-
 arch/x86/kvm/vmx/vmx.c    | 2 +-
 4 files changed, 18 insertions(+), 2 deletions(-)

diff --git a/arch/x86/kvm/vmx/nested.c b/arch/x86/kvm/vmx/nested.c
index d0e09d59c..9187f92a3 100644
--- a/arch/x86/kvm/vmx/nested.c
+++ b/arch/x86/kvm/vmx/nested.c
@@ -2457,6 +2457,7 @@ static void prepare_vmcs02_early(struct vcpu_vmx *vmx, struct loaded_vmcs *vmcs0
 				  SECONDARY_EXEC_ENABLE_RDTSCP |
 				  SECONDARY_EXEC_ENABLE_XSAVES |
 				  SECONDARY_EXEC_ENABLE_USR_WAIT_PAUSE |
+				  SECONDARY_EXEC_PAUSE_LOOP_EXITING |
 				  SECONDARY_EXEC_VIRTUAL_INTR_DELIVERY |
 				  SECONDARY_EXEC_APIC_REGISTER_VIRT |
 				  SECONDARY_EXEC_ENABLE_VMFUNC |
@@ -2473,6 +2474,11 @@ static void prepare_vmcs02_early(struct vcpu_vmx *vmx, struct loaded_vmcs *vmcs0
 		/* VMCS shadowing for L2 is emulated for now */
 		exec_control &= ~SECONDARY_EXEC_SHADOW_VMCS;
 
+		if (exec_control & SECONDARY_EXEC_PAUSE_LOOP_EXITING) {
+			vmcs_write32(PLE_GAP, vmcs12->ple_gap);
+			vmcs_write32(PLE_WINDOW, vmcs12->ple_window);
+		}
+
 		/*
 		 * Preset *DT exiting when emulating UMIP, so that vmx_set_cr4()
 		 * will not have to rewrite the controls just for this bit.
@@ -7205,6 +7211,7 @@ static void nested_vmx_setup_secondary_ctls(u32 ept_caps,
 		SECONDARY_EXEC_RDRAND_EXITING |
 		SECONDARY_EXEC_ENABLE_INVPCID |
 		SECONDARY_EXEC_ENABLE_VMFUNC |
+		SECONDARY_EXEC_PAUSE_LOOP_EXITING |
 		SECONDARY_EXEC_RDSEED_EXITING |
 		SECONDARY_EXEC_ENABLE_XSAVES |
 		SECONDARY_EXEC_TSC_SCALING |
diff --git a/arch/x86/kvm/vmx/vmcs12.c b/arch/x86/kvm/vmx/vmcs12.c
index 1ebe67c38..0b6b51929 100644
--- a/arch/x86/kvm/vmx/vmcs12.c
+++ b/arch/x86/kvm/vmx/vmcs12.c
@@ -82,6 +82,8 @@ static const u16 kvm_supported_vmcs12_field_offsets[] __initconst = {
 	FIELD(VM_ENTRY_INSTRUCTION_LEN, vm_entry_instruction_len),
 	FIELD(TPR_THRESHOLD, tpr_threshold),
 	FIELD(SECONDARY_VM_EXEC_CONTROL, secondary_vm_exec_control),
+	FIELD(PLE_GAP, ple_gap),
+	FIELD(PLE_WINDOW, ple_window),
 	FIELD(VM_INSTRUCTION_ERROR, vm_instruction_error),
 	FIELD(VM_EXIT_REASON, vm_exit_reason),
 	FIELD(VM_EXIT_INTR_INFO, vm_exit_intr_info),
@@ -196,6 +198,9 @@ static __init bool cpu_has_vmcs12_field(unsigned int idx)
 		return cpu_has_load_perf_global_ctrl();
 	case SECONDARY_VM_EXEC_CONTROL:
 		return cpu_has_secondary_exec_ctrls();
+	case PLE_GAP:
+	case PLE_WINDOW:
+		return cpu_has_vmx_ple();
 	case GUEST_S_CET:
 	case GUEST_SSP:
 	case GUEST_INTR_SSP_TABLE:
diff --git a/arch/x86/kvm/vmx/vmcs12.h b/arch/x86/kvm/vmx/vmcs12.h
index 21cd1b75e..62b8fcc7b 100644
--- a/arch/x86/kvm/vmx/vmcs12.h
+++ b/arch/x86/kvm/vmx/vmcs12.h
@@ -171,7 +171,9 @@ struct __packed vmcs12 {
 	u32 guest_sysenter_cs;
 	u32 host_ia32_sysenter_cs;
 	u32 vmx_preemption_timer_value;
-	u32 padding32[7]; /* room for future expansion */
+	u32 ple_gap;
+	u32 ple_window;
+	u32 padding32[5]; /* room for future expansion */
 	u16 virtual_processor_id;
 	u16 posted_intr_nv;
 	u16 guest_es_selector;
@@ -353,6 +355,8 @@ static inline void vmx_check_vmcs12_offsets(void)
 	CHECK_OFFSET(guest_sysenter_cs, 920);
 	CHECK_OFFSET(host_ia32_sysenter_cs, 924);
 	CHECK_OFFSET(vmx_preemption_timer_value, 928);
+	CHECK_OFFSET(ple_gap, 932);
+	CHECK_OFFSET(ple_window, 936);
 	CHECK_OFFSET(virtual_processor_id, 960);
 	CHECK_OFFSET(posted_intr_nv, 962);
 	CHECK_OFFSET(guest_es_selector, 964);
diff --git a/arch/x86/kvm/vmx/vmx.c b/arch/x86/kvm/vmx/vmx.c
index 47608d6f0..b1ef60aa1 100644
--- a/arch/x86/kvm/vmx/vmx.c
+++ b/arch/x86/kvm/vmx/vmx.c
@@ -7387,7 +7387,7 @@ fastpath_t vmx_vcpu_run(struct kvm_vcpu *vcpu, u64 run_flags)
 
 	trace_kvm_entry(vcpu, force_immediate_exit);
 
-	if (vmx->ple_window_dirty) {
+	if (vmx->ple_window_dirty && !is_guest_mode(vcpu)) {
 		vmx->ple_window_dirty = false;
 		vmcs_write32(PLE_WINDOW, vmx->ple_window);
 	}

-- 
2.56.1


