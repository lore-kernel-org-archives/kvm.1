Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798134657;
	b=3yfZsRVy7aOtQeIk+6MZ2FzXJnk8Gq9vcJNqRw4EhX0hub89/vado/uTvCdMHJROT+qu
	 Gj29BtvA3a8EvZtzIeEjHdMyrb5b0ScfnUWgEfsFtJVYLrENyOkS98sC2gxvx5wZGxOyn
	 /WvoddAipk4oOhnkcDPcmT9bTA9oWSaefnSBj4H7uIV+7VuCKHk/E1D/Cf5aC1i8u5BMk
	 yRz2QmcZ9KThC3ve5B6S2LdRp1bFaAcDuUUK1FEuBelLMpYsBxlEn1+NGGbrmP+jji+S7
	 ZYUicKQ18Ngba+dCyQ4Kypc7fKtp3BrU1M5IE6tucpM0Eyb6KrVZ7IiZ8C5f1PxG7ng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798134657;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=G0TtnIuyUaQvx7Ran9eae4m7qsI6WAFG/JD5qf+TMTw=;
	b=Sfh1iVRxmYlbU4YFlS/PVANBVmZODPLySJM3xzWoj6JMnRT4xW8i22w5J+Gxm1DGckgS
	 aghUTmYie+nDOr33QGZT3EJ97DfhmgH7nv1mwDBsTu3nfHuHeGz+ooP4t3wanv40Q28sf
	 vtKaGEvQU71ZXXpuWZM+7mW5oSboMdRnktrBNRJ99yEdy8FsaZO1iuAeKJmXa8uDn+5+A
	 ueDcyjfp0x0YteX/PUb/uR+DbcmZ8KQ2/uijSN5lMlUCQTQtlpoexklnCYq8ViwnuPlrt
	 kvI6z6QwNSpKWYXerFGEAGyxnvQRga8MbSLHQKqDdaSp2a17k9N4RFPr/+qwcv5VJcg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iijCDNkR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3936606A33A;
	Thu, 24 Dec 2026 17:50:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iijCDNkR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798134657;
	b=VXACfwoczWiyjjmaZkNIl8TYuV0N0gUWCHHknO9fUl6Jzdaqq5WQkFIKh3ST7lPlLeHQ
	 SMm/TkT1V29HlB+8zleThi4HwI/gioZ2IckN/RkggdLnvjoI5tVkszSIkUcIG8LsPHtO4
	 GmDzANfcHgAWjuPaI1REPS3ZIu380tqt9Lo2JHjzMgQ6rksdNRC42Yvsny7YU7ixjX97r
	 q/kd6LRifU12LmIIVefv0P5wjtyRtRd5igpkmXErH5EOI64dOFB+C8LOZAgM1hTmdHWmL
	 bE+iCNKXXGBxNRG8TIihVsiY59PjwBeAsjpODqzVQlBdmbIrj/EG3cEMUkBc1rn5ueQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798134657;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=G0TtnIuyUaQvx7Ran9eae4m7qsI6WAFG/JD5qf+TMTw=;
	b=wT7IbKmkXl6XrYQ2ZLqL7g/zwRiNWB2YhjpUiWAeZU/Pb8T06lHPfA+OF0F5IBPM2pyH
	 P974TUVYbWB6aU9vJqrGEfm3O1sfC77pHiuHCK6nU/70VIt0M9NRgZh1RwUcmn9dH9OMo
	 1So06XMWDSfPFvls9rp9dM9FUHCA7Uym5cTZsCNsO3ojqa1D1kMH8enpcc7Ctk0/tH1o3
	 wZKJ9itI3PukYV2uuXHRlCxjYN05A+cCP/YF/l9b4vha0UrLhkWsOrWDxXQ+2grqLc5a9
	 QourZKqCF0eG6Us6GwO9NcDLdTaUibU4VXkSgr0aJQcSnM8olLLLqS23bvsTA+HSrLQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2DEF21F000D9;
	Thu, 24 Dec 2026 17:50:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798134657;
	bh=G0TtnIuyUaQvx7Ran9eae4m7qsI6WAFG/JD5qf+TMTw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=iijCDNkRIzDrE8glO88DnLc7peFpUnyqoAOUFMaqKi27QBQF7+fxxa+V32GZevUNY
	 e0RqB72QkteJmrSgCibx21zQ2qnaXsHhlM8MAjIw3kbaW4SCRRkV3I510TeW6w93tA
	 yIU8EI711HNI8y8ZZ7jtIacrIM4cy8lLuaeE3loQ6JxmAAUKdcI6wjIJESdQam2Ikq
	 msGNWlyetO6aejR2A1XcQ2/VVQ/FonRCL1YgXT8KexTQV4sKpJrPbwPo3UZopsMW0Y
	 YQk0YZqNHedUYb4X+dOorwC0N4fdW4lCceVn98OGvUSI3cLSahNVl1k+i06pw980xy
	 vh3tgu6M37Slw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B28DE57657;
	Thu, 24 Dec 2026 17:50:56 +0000 (UTC)
From: Ahmed Abdelfattah via B4 Relay <devnull+me.ahmedabdelfattah.dev@kernel.org>
Date: Thu, 24 Dec 2026 19:50:55 +0200
Subject: [PATCH 3/3] KVM: selftests: Test SMM in VMX operation without a
 current VMCS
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
Message-Id: <20261224-kvm-nvmx-smm-vmxon-v1-3-4be7f5c5a435@ahmedabdelfattah.dev>
References: <20261224-kvm-nvmx-smm-vmxon-v1-0-4be7f5c5a435@ahmedabdelfattah.dev>
In-Reply-To: <20261224-kvm-nvmx-smm-vmxon-v1-0-4be7f5c5a435@ahmedabdelfattah.dev>
To: Sean Christopherson <seanjc@google.com>, 
 Paolo Bonzini <pbonzini@redhat.com>
Cc: Vitaly Kuznetsov <vkuznets@redhat.com>, 
 Jim Mattson <jmattson@google.com>, kvm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798134655; l=3506;
 i=me@ahmedabdelfattah.dev; s=20261106; h=from:subject:message-id;
 bh=XElG5j51i/F/0MbFUeP0cbRrP+AMKt8u7BGV0ObslYs=;
 b=LFPkgM2pmzdv8XHEZqk6x4I85vf2hSuap5yFc/Ftpt+BcwcvGe5PWv4Qsn5o79ptJU+iEVlQQ
 U5elm3Iam80D9s4k3Sj99+VNfmqQ72KtS5AMSQSkRulD4Bka3Y8OdXQ
X-Developer-Key: i=me@ahmedabdelfattah.dev; a=ed25519;
 pk=DHEHKU4PddrkJ/iYMZpwyyXsFyIQ6ySjTttKLrt9YqI=
X-Endpoint-Received: by B4 Relay for me@ahmedabdelfattah.dev/20261106 with
 auth_id=1438
X-Original-From: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
Reply-To: me@ahmedabdelfattah.dev
Content-Transfer-Encoding: 7bit

From: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>

Add a stage to smm_test that enters SMM after VMXON but before a VMCS is
loaded, and make the SMI handler write CR4 after the host has saved and
restored the vCPU in SMM.  If KVM restores the vCPU in VMX operation while
in SMM, the CR4 write gets #GP, and the vCPU shuts down, as KVM enters SMM
with an empty IDT.

On SVM, the new stage enters SMM after enabling SVM but before VMRUN.

Signed-off-by: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
---
 tools/testing/selftests/kvm/x86/smm_test.c | 36 +++++++++++++++++++++---------
 1 file changed, 25 insertions(+), 11 deletions(-)

diff --git a/tools/testing/selftests/kvm/x86/smm_test.c b/tools/testing/selftests/kvm/x86/smm_test.c
index 377df09e582a..bd3f012f621a 100644
--- a/tools/testing/selftests/kvm/x86/smm_test.c
+++ b/tools/testing/selftests/kvm/x86/smm_test.c
@@ -29,11 +29,16 @@
  * This is compiled as normal 64-bit code, however, SMI handler is executed
  * in real-address mode. To stay simple we're limiting ourselves to a mode
  * independent subset of asm here.
- * SMI handler always report back fixed stage SMRAM_STAGE.
+ * SMI handler always report back fixed stage SMRAM_STAGE.  The host saves
+ * and restores the vCPU at that point, i.e. while it is in SMM.  The handler
+ * then writes CR4, which KVM intercepts and which faults if KVM wrongly put
+ * the vCPU in VMX operation, as CR4.VMXE is clear in SMM.
  */
 u8 smi_handler[] = {
 	0xb0, SMRAM_STAGE,    /* mov $SMRAM_STAGE, %al */
 	0xe4, SYNC_PORT,      /* in $SYNC_PORT, %al */
+	0x66, 0xb8, 0x20, 0x00, 0x00, 0x00, /* mov $X86_CR4_PAE, %eax */
+	0x0f, 0x22, 0xe0,     /* mov %eax, %cr4 */
 	0x0f, 0xaa,           /* rsm */
 };
 
@@ -51,9 +56,9 @@ static void self_smi(void)
 
 static void l2_guest_code(void)
 {
-	sync_with_host(8);
+	sync_with_host(11);
 
-	sync_with_host(10);
+	sync_with_host(13);
 
 	vmcall();
 }
@@ -75,19 +80,28 @@ static void guest_code(void *arg)
 	sync_with_host(4);
 
 	if (arg) {
-		if (this_cpu_has(X86_FEATURE_SVM)) {
+		if (this_cpu_has(X86_FEATURE_SVM))
 			generic_svm_setup(svm, l2_guest_code);
-		} else {
+		else
 			prepare_for_vmx_operation(vmx_pages);
+
+		/* On VMX, enter SMM in VMX operation, with no current VMCS. */
+		sync_with_host(5);
+
+		self_smi();
+
+		sync_with_host(7);
+
+		if (!this_cpu_has(X86_FEATURE_SVM)) {
 			load_vmcs(vmx_pages);
 			prepare_vmcs(vmx_pages, l2_guest_code);
 		}
 
-		sync_with_host(5);
+		sync_with_host(8);
 
 		self_smi();
 
-		sync_with_host(7);
+		sync_with_host(10);
 
 		if (this_cpu_has(X86_FEATURE_SVM)) {
 			run_guest(svm->vmcb, svm->vmcb_gpa);
@@ -97,8 +111,8 @@ static void guest_code(void *arg)
 			vmresume();
 		}
 
-		/* Stages 8-11 are eaten by SMM (SMRAM_STAGE reported instead) */
-		sync_with_host(12);
+		/* Stages 11-14 are eaten by SMM (SMRAM_STAGE reported instead) */
+		sync_with_host(15);
 	}
 
 	sync_with_host(DONE);
@@ -154,7 +168,7 @@ int main(int argc, char *argv[])
 		 * Enter SMM during L2 execution and check that we correctly
 		 * return from it. Do not perform save/restore while in SMM yet.
 		 */
-		if (stage == 8) {
+		if (stage == 11) {
 			inject_smi(vcpu);
 			continue;
 		}
@@ -163,7 +177,7 @@ int main(int argc, char *argv[])
 		 * Perform save/restore while the guest is in SMM triggered
 		 * during L2 execution.
 		 */
-		if (stage == 10)
+		if (stage == 13)
 			inject_smi(vcpu);
 
 		state = vcpu_save_state(vcpu);

-- 
2.55.0


