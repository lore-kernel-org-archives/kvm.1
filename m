Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798835400;
	b=ifh3ezGyk9VFPF1ggME9jg+n/W8BY2ApfwsXh3yuB1RQNeKM+X1/y0Fh3fOmz8CQ4uL7
	 mSHZrPGLQ0F3m4gY5ZJexxyBThDnCjW49Km3nkEeFg07+NkC4495SyOoMq/BaFWr//nC2
	 0hhUedJpvD5E3KNl9HVLxtth2zSv8Szy63ea74LF/sQpQn4BMJxsZeHIntNYQdEHFv76/
	 6nsTm0+9k6J8WzHPwYOY0bxxkhqxdxGY7gjhefPYwh8HEfspvptYG66XAAQ528tWLwjjk
	 HyKdFwcqtf9j/+ewwu+vQ2EBL03RZ6E+PtlV3NA/WItWDX+Nn0xD0YSotbUTxEhDI2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798835400;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=ys9rJK7zYvBjnYzNIJ+RTFdVfHsxVjKyVhKMLUiIzl4=;
	b=YA50hZ5jF8TqkVQIgkUF3JMzg5to3+hQpAsDks4VwSGicLbOLp+yCLDynPPlEeEcbUvc
	 isRdGIsbWas8NfdxU/01cmMqzePjTnAu9EyuR/hG6N116IY7cF4incK/moEhEIcdxD3xp
	 1QePhQZS1B9ku4DAxYuC13lCy2lD8yNmNcAeXjCLzezOKnBff2xqpi1qDIxxNSw9bQ3s4
	 PNTX1jZdaRnk0FaEQhn4JAOcxRaoUUMbBkHj5mAzdUrDHLoJSeVfnRSHwZ/9QD2gVIJx9
	 Tvc6m6eoopiFSzWCiH346Rlq2zFrkD+FPH1qromOF4L6+x+oryztnMxNde+/dB/BeIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=reusswig.codes;
	spf=pass smtp.mailfrom=reusswig.codes;
	dkim=pass header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b="QA6TNI/4";
	arc=none smtp.remote-ip=185.70.43.172
Received: from mail-43172.protonmail.ch (mail-43172.protonmail.ch [185.70.43.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 932F4606A68D;
	Fri,  1 Jan 2027 20:29:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 932F4606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=QA6TNI/4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=reusswig.codes;
	s=protonmail3; t=1798835396; x=1799094596;
	bh=ys9rJK7zYvBjnYzNIJ+RTFdVfHsxVjKyVhKMLUiIzl4=;
	h=From:Date:Subject:Message-Id:References:In-Reply-To:To:Cc:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=QA6TNI/48DvAOm/Fdulkhoovc1gz4IDu/zNs58hpGUKDLFAGE7mfGYC0YORJYbIu4
	 8pVP7r5u0XSepqR9aVfYu+H3PvXp7mJ89gvAJvjr2qGqImcleC6YXN05XrmXMYipx4
	 0caeV/so7eEtaw9uEU3BeWj8tkYoRAR6sJF9LSmdsY1U87bo3NeW0rB1h7WKTxz+ix
	 oq0/G8ibg0Jgwp4gB/fs/gU9B4TGwvi21XNhi9YGnrEMQ4YVr7c1wEvR+ZQrLaiFtY
	 1BLKgn0zjACz6GcRku8O31DLvgw+mxRrB2KqLf4xPFkFdamD0MwSfqcrtSSa5pgDtR
	 yu+lYIbWwkMvg==
X-Pm-Submission-Id: 4k1FmG5mXCz1DDKv
From: =?utf-8?q?Dennis_Reu=C3=9Fwig?= <dennis@reusswig.codes>
Date: Fri, 01 Jan 2027 21:29:00 +0100
Subject: [PATCH v3 01/12] KVM: nVMX: Allow CET entry/exit controls with
 enlightened VMCS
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
Message-Id: <20270101-nested-sss-v3-1-ec62e7267cd1@reusswig.codes>
References: <20270101-nested-sss-v3-0-ec62e7267cd1@reusswig.codes>
In-Reply-To: <20270101-nested-sss-v3-0-ec62e7267cd1@reusswig.codes>
To: Sean Christopherson <seanjc@google.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, Thomas Gleixner <tglx@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
 "H. Peter Anvin" <hpa@zytor.com>, Jon Kohler <jon@nutanix.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Shuah Khan <shuah@kernel.org>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Chao Gao <chao.gao@intel.com>, Maxim Levitsky <mlevitsk@redhat.com>, 
 Vitaly Kuznetsov <vkuznets@redhat.com>, 
 Panayotis Katsaloulis <panayotis@panayotis.com>, 
 Nathan Sawyer <nathan@nathan2.com>, 
 =?utf-8?q?Dennis_Reu=C3=9Fwig?= <dennis@reusswig.codes>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=8022; i=dennis@reusswig.codes;
 h=from:subject:message-id; bh=T9LiE7GoVwVVN5qiE9BxcdzfYXW9bQxTWv1dEfO6zm4=;
 b=owEBbQKS/ZANAwAIAWBucoRlTGuCAcsmYgBrOAyvKRQFuoAW3XkaKIk3hIF1/ZhkySRctmubU
 0YFK3fj2+KJAjMEAAEIAB0WIQS59eJ1vy/tsv/LkIBgbnKEZUxrggUCazgMrwAKCRBgbnKEZUxr
 ghOuD/4kP9Rmk6U8kqnaGS0Z8m36ghCx94SCAuxZV8LtjbjyInZ7rTyp6JgWhdYXBIfQuf+xCdS
 GAG+Z+BnUXFVFCTBo7zB3Awk9WA5i9h6bbIpMnewsENR7bPtMLZ20/DtC2KQleDpe1b/3tH2fnh
 dAGQS5KzYXoTJkpd5DZXXZjdaV4K7Rqx6rih2p2Nira0tYJFck+r0VlwC6ceo9DLK8YDSbCTEaR
 Oh6uppHqUXmfebXpXhoMif1mQ1Hs1u6VpMJLH7Wk4n5pzxY1SNazUGBCamza765X+Of+6S06mJ8
 IRqjhuIlB7NnYrJdoGTZoJaCDikCJPTWHzUEM2pK+Uz+tCuKleKJu17K6/HDkHiUC5NGehFnZCx
 AFTfR9QUTfYUHUh0aveu8oRWBA7zFsSg2ztMxB0yyiLikLLxIr/dkx9/fh/+hK7TF8aHj7fZV7J
 LtPbzAcMr08HzzoQuixDFXggQAeGoToKYC09fxs3k/tG2TD/CMp1kV26ENTi+CQjdkco3Mwphfi
 Fbad7U+ARPEm88GnvP3YvwFoSFuiiRMgIbyY6OAskHSE3wF6p1p/9ZosBM/QaN6rGzxMSnDxwMx
 KdEbvCnZXcgnkCpVEzmYNIfVMZMDoXVF1ffD6KASF+YDFANRuPp5XFFSl2l3edbWn2cRCHD7jfh
 cePF0LKSH9fy2Tg==
X-Developer-Key: i=dennis@reusswig.codes; a=openpgp;
 fpr=D8E955E3BCD7A0A0DEDE55D1B92D668A3A02E8CA

Since commit 55a71224bd90 ("KVM: nVMX: allow MBEC with EVMCS"), L1 is
offered mode-based execute control also when it uses the enlightened
VMCS.  Windows Hyper-V then enables CET for its guests and needs the
VM-entry and VM-exit controls that load CET state.  With eVMCS,
nested_evmcs_filter_control_msr() hides them from L1, because they are
missing from EVMCS1_SUPPORTED_VMENTRY_CTRL and
EVMCS1_SUPPORTED_VMEXIT_CTRL, and the CET fields of the eVMCS are
neither in vmcs_field_to_evmcs_1[] nor copied to and from vmcs12.

Add the CET fields (GUEST_S_CET, GUEST_SSP, GUEST_INTR_SSP_TABLE,
HOST_S_CET, HOST_SSP, HOST_INTR_SSP_TABLE) to the field table, using
the clean-field groups of the entries that were commented out, copy
them in copy_enlightened_to_vmcs12() and the guest fields back in
copy_vmcs12_to_enlightened(), and allow the two controls.

This alone does not make Windows boot: Hyper-V also needs supervisor
shadow-stack control for nested EPT, which is added later in this
series.

Fixes: 55a71224bd90 ("KVM: nVMX: allow MBEC with EVMCS")
Reported-by: Panayotis Katsaloulis <panayotis@panayotis.com>
Closes: https://lore.kernel.org/kvm/58dcd595e3187d335e103a042d196cb7@panayotis.com/
Tested-by: Panayotis Katsaloulis <panayotis@panayotis.com>
Signed-off-by: Dennis Reußwig <dennis@reusswig.codes>
---
 arch/x86/kvm/vmx/hyperv_evmcs.c | 24 ++++++++++++------------
 arch/x86/kvm/vmx/hyperv_evmcs.h |  6 ++++--
 arch/x86/kvm/vmx/nested.c       | 31 +++++++++++++------------------
 3 files changed, 29 insertions(+), 32 deletions(-)

diff --git a/arch/x86/kvm/vmx/hyperv_evmcs.c b/arch/x86/kvm/vmx/hyperv_evmcs.c
index cc728c9a3de5..f00e4edf1e6c 100644
--- a/arch/x86/kvm/vmx/hyperv_evmcs.c
+++ b/arch/x86/kvm/vmx/hyperv_evmcs.c
@@ -128,23 +128,23 @@ const struct evmcs_field vmcs_field_to_evmcs_1[] = {
 		     HV_VMX_ENLIGHTENED_CLEAN_FIELD_CONTROL_GRP2),
 	EVMCS1_FIELD(TSC_MULTIPLIER, tsc_multiplier,
 		     HV_VMX_ENLIGHTENED_CLEAN_FIELD_CONTROL_GRP2),
+	EVMCS1_FIELD(GUEST_S_CET, guest_ia32_s_cet,
+		     HV_VMX_ENLIGHTENED_CLEAN_FIELD_GUEST_GRP1),
+	EVMCS1_FIELD(GUEST_SSP, guest_ssp,
+		     HV_VMX_ENLIGHTENED_CLEAN_FIELD_GUEST_BASIC),
+	EVMCS1_FIELD(GUEST_INTR_SSP_TABLE, guest_ia32_int_ssp_table_addr,
+		     HV_VMX_ENLIGHTENED_CLEAN_FIELD_GUEST_GRP1),
+	EVMCS1_FIELD(HOST_S_CET, host_ia32_s_cet,
+		     HV_VMX_ENLIGHTENED_CLEAN_FIELD_HOST_GRP1),
+	EVMCS1_FIELD(HOST_SSP, host_ssp,
+		     HV_VMX_ENLIGHTENED_CLEAN_FIELD_HOST_GRP1),
+	EVMCS1_FIELD(HOST_INTR_SSP_TABLE, host_ia32_int_ssp_table_addr,
+		     HV_VMX_ENLIGHTENED_CLEAN_FIELD_HOST_GRP1),
 	/*
 	 * Not used by KVM:
 	 *
-	 * EVMCS1_FIELD(0x00006828, guest_ia32_s_cet,
-	 *	     HV_VMX_ENLIGHTENED_CLEAN_FIELD_GUEST_GRP1),
-	 * EVMCS1_FIELD(0x0000682A, guest_ssp,
-	 *	     HV_VMX_ENLIGHTENED_CLEAN_FIELD_GUEST_BASIC),
-	 * EVMCS1_FIELD(0x0000682C, guest_ia32_int_ssp_table_addr,
-	 *	     HV_VMX_ENLIGHTENED_CLEAN_FIELD_GUEST_GRP1),
 	 * EVMCS1_FIELD(0x00002816, guest_ia32_lbr_ctl,
 	 *	     HV_VMX_ENLIGHTENED_CLEAN_FIELD_GUEST_GRP1),
-	 * EVMCS1_FIELD(0x00006C18, host_ia32_s_cet,
-	 *	     HV_VMX_ENLIGHTENED_CLEAN_FIELD_HOST_GRP1),
-	 * EVMCS1_FIELD(0x00006C1A, host_ssp,
-	 *	     HV_VMX_ENLIGHTENED_CLEAN_FIELD_HOST_GRP1),
-	 * EVMCS1_FIELD(0x00006C1C, host_ia32_int_ssp_table_addr,
-	 *	     HV_VMX_ENLIGHTENED_CLEAN_FIELD_HOST_GRP1),
 	 */
 
 	/* 64 bit read only */
diff --git a/arch/x86/kvm/vmx/hyperv_evmcs.h b/arch/x86/kvm/vmx/hyperv_evmcs.h
index 052b62b8ed8e..a6e9210e4fa5 100644
--- a/arch/x86/kvm/vmx/hyperv_evmcs.h
+++ b/arch/x86/kvm/vmx/hyperv_evmcs.h
@@ -104,7 +104,8 @@
 	 VM_EXIT_LOAD_IA32_EFER |					\
 	 VM_EXIT_CLEAR_BNDCFGS |					\
 	 VM_EXIT_PT_CONCEAL_PIP |					\
-	 VM_EXIT_CLEAR_IA32_RTIT_CTL)
+	 VM_EXIT_CLEAR_IA32_RTIT_CTL |					\
+	 VM_EXIT_LOAD_CET_STATE)
 
 #define EVMCS1_SUPPORTED_VMENTRY_CTRL					\
 	(VM_ENTRY_ALWAYSON_WITHOUT_TRUE_MSR |				\
@@ -115,7 +116,8 @@
 	 VM_ENTRY_LOAD_IA32_EFER |					\
 	 VM_ENTRY_LOAD_BNDCFGS |					\
 	 VM_ENTRY_PT_CONCEAL_PIP |					\
-	 VM_ENTRY_LOAD_IA32_RTIT_CTL)
+	 VM_ENTRY_LOAD_IA32_RTIT_CTL |					\
+	 VM_ENTRY_LOAD_CET_STATE)
 
 #define EVMCS1_SUPPORTED_VMFUNC (0)
 
diff --git a/arch/x86/kvm/vmx/nested.c b/arch/x86/kvm/vmx/nested.c
index d0e09d59c416..1a3a30608ea9 100644
--- a/arch/x86/kvm/vmx/nested.c
+++ b/arch/x86/kvm/vmx/nested.c
@@ -1730,10 +1730,7 @@ static void copy_enlightened_to_vmcs12(struct vcpu_vmx *vmx, u32 hv_clean_fields
 		vmcs12->guest_rflags = evmcs->guest_rflags;
 		vmcs12->guest_interruptibility_info =
 			evmcs->guest_interruptibility_info;
-		/*
-		 * Not present in struct vmcs12:
-		 * vmcs12->guest_ssp = evmcs->guest_ssp;
-		 */
+		vmcs12->guest_ssp = evmcs->guest_ssp;
 	}
 
 	if (unlikely(!(hv_clean_fields &
@@ -1781,12 +1778,9 @@ static void copy_enlightened_to_vmcs12(struct vcpu_vmx *vmx, u32 hv_clean_fields
 		vmcs12->host_gs_selector = evmcs->host_gs_selector;
 		vmcs12->host_tr_selector = evmcs->host_tr_selector;
 		vmcs12->host_ia32_perf_global_ctrl = evmcs->host_ia32_perf_global_ctrl;
-		/*
-		 * Not present in struct vmcs12:
-		 * vmcs12->host_ia32_s_cet = evmcs->host_ia32_s_cet;
-		 * vmcs12->host_ssp = evmcs->host_ssp;
-		 * vmcs12->host_ia32_int_ssp_table_addr = evmcs->host_ia32_int_ssp_table_addr;
-		 */
+		vmcs12->host_s_cet = evmcs->host_ia32_s_cet;
+		vmcs12->host_ssp = evmcs->host_ssp;
+		vmcs12->host_ssp_tbl = evmcs->host_ia32_int_ssp_table_addr;
 	}
 
 	if (unlikely(!(hv_clean_fields &
@@ -1904,11 +1898,11 @@ static void copy_enlightened_to_vmcs12(struct vcpu_vmx *vmx, u32 hv_clean_fields
 		vmcs12->guest_activity_state = evmcs->guest_activity_state;
 		vmcs12->guest_sysenter_cs = evmcs->guest_sysenter_cs;
 		vmcs12->guest_ia32_perf_global_ctrl = evmcs->guest_ia32_perf_global_ctrl;
+		vmcs12->guest_s_cet = evmcs->guest_ia32_s_cet;
+		vmcs12->guest_ssp_tbl = evmcs->guest_ia32_int_ssp_table_addr;
 		/*
 		 * Not present in struct vmcs12:
-		 * vmcs12->guest_ia32_s_cet = evmcs->guest_ia32_s_cet;
 		 * vmcs12->guest_ia32_lbr_ctl = evmcs->guest_ia32_lbr_ctl;
-		 * vmcs12->guest_ia32_int_ssp_table_addr = evmcs->guest_ia32_int_ssp_table_addr;
 		 */
 	}
 
@@ -2018,6 +2012,9 @@ static void copy_vmcs12_to_enlightened(struct vcpu_vmx *vmx)
 	 * evmcs->vm_entry_msr_load_count = vmcs12->vm_entry_msr_load_count;
 	 * evmcs->guest_ia32_perf_global_ctrl = vmcs12->guest_ia32_perf_global_ctrl;
 	 * evmcs->host_ia32_perf_global_ctrl = vmcs12->host_ia32_perf_global_ctrl;
+	 * evmcs->host_ia32_s_cet = vmcs12->host_s_cet;
+	 * evmcs->host_ssp = vmcs12->host_ssp;
+	 * evmcs->host_ia32_int_ssp_table_addr = vmcs12->host_ssp_tbl;
 	 * evmcs->encls_exiting_bitmap = vmcs12->encls_exiting_bitmap;
 	 * evmcs->tsc_multiplier = vmcs12->tsc_multiplier;
 	 *
@@ -2026,13 +2023,7 @@ static void copy_vmcs12_to_enlightened(struct vcpu_vmx *vmx)
 	 * evmcs->exit_io_instruction_esi = vmcs12->exit_io_instruction_esi;
 	 * evmcs->exit_io_instruction_edi = vmcs12->exit_io_instruction_edi;
 	 * evmcs->exit_io_instruction_eip = vmcs12->exit_io_instruction_eip;
-	 * evmcs->host_ia32_s_cet = vmcs12->host_ia32_s_cet;
-	 * evmcs->host_ssp = vmcs12->host_ssp;
-	 * evmcs->host_ia32_int_ssp_table_addr = vmcs12->host_ia32_int_ssp_table_addr;
-	 * evmcs->guest_ia32_s_cet = vmcs12->guest_ia32_s_cet;
 	 * evmcs->guest_ia32_lbr_ctl = vmcs12->guest_ia32_lbr_ctl;
-	 * evmcs->guest_ia32_int_ssp_table_addr = vmcs12->guest_ia32_int_ssp_table_addr;
-	 * evmcs->guest_ssp = vmcs12->guest_ssp;
 	 */
 
 	evmcs->guest_es_selector = vmcs12->guest_es_selector;
@@ -2126,6 +2117,10 @@ static void copy_vmcs12_to_enlightened(struct vcpu_vmx *vmx)
 
 	evmcs->guest_bndcfgs = vmcs12->guest_bndcfgs;
 
+	evmcs->guest_ia32_s_cet = vmcs12->guest_s_cet;
+	evmcs->guest_ssp = vmcs12->guest_ssp;
+	evmcs->guest_ia32_int_ssp_table_addr = vmcs12->guest_ssp_tbl;
+
 	return;
 #else /* CONFIG_KVM_HYPERV */
 	KVM_BUG_ON(1, vmx->vcpu.kvm);

-- 
2.53.0

