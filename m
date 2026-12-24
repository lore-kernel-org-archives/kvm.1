Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798134657;
	b=N09hMshc/rDULI850n6LE9+Hc+yqVhMHp9S2juG4OjPqTyHo6F4m9K51/TPjok26lLZZ
	 V+FciwfRYEABcWHIxctwOULiadMikMkqMu+oco9+MvkARztVha/H6WOGOSL7fb9jc0At0
	 MYzSRG7ftT0Mj9ZkprFjs+Ss4EZDrZd2FeosEIW5DTdJqkD9vHFPBTYVQBiD+AeZn4jf+
	 X3YIM4nSk0Qg/UfMSvsjLdqWxMKUyygdKypO1rdGTqZ5FQjwbs8F65dzHYBrieKIes5Nx
	 zJzQZ/Q0/NK6rIS04vVOXXrDZVHWCL7G2mxYesrgrBiXWd4775h5ZEObFm2cxVF4eWA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798134657;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gZqr7s/42KpWSP1EMljbA0EW+kjytag8StZmSldeGlA=;
	b=SFfyn2+++MBS5ftj1XlN1fwNLvGbZo4+/kCLeV1iFEKqE7NEL+YGVSerofrlsCKtSktq
	 Wo+FedicAJ1ItyGtHLF8eFXkBzd6ccl3oYHM///9ZhUTP/OxuaV+LV7DWv0KXK1dQtodt
	 SjvAamNSkCbzobgpnvEYQm+v3lWYpKTa5o/wo5DSwd4901O5gGcnoVlO8dNLla+X4CvSG
	 8dG5jspffEM2hBaIMedHrzpJbht2ihaFszLhem8jWrpDqQiph1cdMwkFA3L1QYGsPVhOD
	 qc7emAkOSq2ho5gIj75iLFsg4roDtj3NTPN9IozT1KyxUV1YmgMeiNalNv8junZzYuw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hFq8twVb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37CCB606A324;
	Thu, 24 Dec 2026 17:50:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hFq8twVb
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798134657;
	b=1EaP5I1Wx1xactVYbrmMF8VOyO2aujVbioFauQBa6yWtgm8I04tSphhVgJvqAYXnNCuR
	 qJYGq+7Lem+0/DGjGmdyJWKjrsVxOFMx6qmznVef3E1Gr4DFLqkFoe3vWP8azAZp5svhn
	 pCAnRIrnVxOWn1o2YOGlBg+CajViAOxp8kLE1AUlYzrpHp5vbb9CJSoqlBGZ9chKbh3Ka
	 4YAhXM+lx2JnrKDwf3BJhaMR5rYIbvqTBrg8krHZF4rer5xhK4kqar+6dm7K0QwQCvqBz
	 1v7LveLPgksjn9JUjcliXF0vFAMIrqdKlpgdU4UDGNt7k9dhS2BnPamUy1S2JLbH3Kw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798134657;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gZqr7s/42KpWSP1EMljbA0EW+kjytag8StZmSldeGlA=;
	b=vQ+1L4c8OhSzdIcbJhwPbAIyFu+1pWRBbRu/Lq9z6SEm4+G8rYXmgK1kVxTvEt9tcDLn
	 4siKtV/9D8WQHE4VM6N3v1g49w2uxXNw5dHoappYCOXCKfpXLI0/Lt0J7kajEvTbpQT9c
	 3qUeksrxhE62NYREEPGHHr8hrMyUNI1OxAkUpCjKtPZzxNrdUSEWxhCTlqt4GdhiQUZuu
	 9wpl/kCaORfSZRg4xsShUBj7LecRJNFyE+kC54Z+f425RDVwQ8m6Losja9eeZ94lnogIe
	 ARYdvYawc/F1lyaJH/Gd3YbRZb0o1FHAs072d6QNzlC3fIXvEBQBsINtXBoyPYXuXhA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 93DF61F000DA;
	Thu, 24 Dec 2026 17:50:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798134657;
	bh=gZqr7s/42KpWSP1EMljbA0EW+kjytag8StZmSldeGlA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hFq8twVbxkivJnhZCNafFPHh3asCI25p4hR190eca53pgSnndh/NbZb9Ibmh90aTk
	 95kmrsqM6p93shRIMH5Q3UniPg7V+7VKVPDZWG8a6wdAsrA31WF/1fzRc71xwsmW7T
	 jNZrHvXpcoEFyKBXt1y9lhiSb3iec21thKzTDJeBBFBu4Y+X07tRJ0wjX/bOFyZKYg
	 FA6zCqxw8gA7xuVHP16Ao/OC73v7qCHfnuScBOdtIA8807aILJuSvSkz0y5tYo3DUx
	 pLrqa0mPH6DnKR5G34V+4/At/3BaUSV/BtiM5HRVFP0nMZqLLRVC6aA0oPZEqqI2pG
	 494ISYuHoxvKA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2489157642;
	Thu, 24 Dec 2026 17:50:56 +0000 (UTC)
From: Ahmed Abdelfattah via B4 Relay <devnull+me.ahmedabdelfattah.dev@kernel.org>
Date: Thu, 24 Dec 2026 19:50:53 +0200
Subject: [PATCH 1/3] KVM: nVMX: Restore VMX operation in SMM when no vmcs12
 is loaded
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
Message-Id: <20261224-kvm-nvmx-smm-vmxon-v1-1-4be7f5c5a435@ahmedabdelfattah.dev>
References: <20261224-kvm-nvmx-smm-vmxon-v1-0-4be7f5c5a435@ahmedabdelfattah.dev>
In-Reply-To: <20261224-kvm-nvmx-smm-vmxon-v1-0-4be7f5c5a435@ahmedabdelfattah.dev>
To: Sean Christopherson <seanjc@google.com>, 
 Paolo Bonzini <pbonzini@redhat.com>
Cc: Vitaly Kuznetsov <vkuznets@redhat.com>, 
 Jim Mattson <jmattson@google.com>, kvm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798134655; l=3094;
 i=me@ahmedabdelfattah.dev; s=20261106; h=from:subject:message-id;
 bh=xQSbrgMHJFmdMoz8CXq39tXv0o/oVzcN+8lbF2LAUcw=;
 b=Yw5qmjjw9l2kxiZTuqvnfyq1iIcye1uYzRq/9LwHOJFF3LOZp2p29pNuN4Xp36sdRcX7bzzpR
 ooRdu99Op4KBq7/FKEm/G5wenEST+3ltG4GRWRrVSkcbfjsL3CzY4f3
X-Developer-Key: i=me@ahmedabdelfattah.dev; a=ed25519;
 pk=DHEHKU4PddrkJ/iYMZpwyyXsFyIQ6ySjTttKLrt9YqI=
X-Endpoint-Received: by B4 Relay for me@ahmedabdelfattah.dev/20261106 with
 auth_id=1438
X-Original-From: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
Reply-To: me@ahmedabdelfattah.dev
Content-Transfer-Encoding: 7bit

From: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>

Apply KVM_STATE_NESTED_SMM_VMXON in vmx_set_nested_state() before the
early return for a nested state without a vmcs12, and reject
KVM_STATE_NESTED_SMM_GUEST_MODE in such a state, as L2 can't be active
without a vmcs12.

A vCPU that executed VMXON but has no current VMCS, e.g. a hypervisor
that is idle or between VMCLEAR and VMPTRLD, saves a nested state without
a vmcs12.  If the vCPU is in SMM at that point, the state carries
KVM_STATE_NESTED_SMM_VMXON, but restoring it returns before the SMM flags
are processed.  The vCPU is left in VMX operation while in SMM, instead of
having VMX operation pending until RSM.  As a result, CR4 writes by the
SMI handler that KVM intercepts get #GP, as CR4.VMXE must be clear in SMM
but set in VMX operation, and so do CR0 writes that leave PE, PG or NE
clear, e.g. the handler can't set CR4.PAE or switch to protected mode
without paging.  KVM_GET_NESTED_STATE also stops reporting
KVM_STATE_NESTED_SMM_VMXON.

Only userspace that restores the vCPU events, i.e. SMM, before the nested
state can hit this, as KVM_SET_NESTED_STATE rejects SMM flags outside SMM.
The KVM selftests do; QEMU restores the nested state first.  Found by
inspection.

Rejecting KVM_STATE_NESTED_SMM_GUEST_MODE without a vmcs12 doesn't affect
states saved by KVM, as KVM sets it only if the SMI arrived while L2 was
active, which requires a vmcs12.

Fixes: a1b0c1c64dfe ("x86/kvm/nVMX: allow bare VMXON state migration")
Signed-off-by: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
---
 arch/x86/kvm/vmx/nested.c | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/arch/x86/kvm/vmx/nested.c b/arch/x86/kvm/vmx/nested.c
index d0e09d59c416..d618891212c5 100644
--- a/arch/x86/kvm/vmx/nested.c
+++ b/arch/x86/kvm/vmx/nested.c
@@ -6945,11 +6945,17 @@ static int vmx_set_nested_state(struct kvm_vcpu *vcpu,
 	if (ret)
 		return ret;
 
+	if (kvm_state->hdr.vmx.smm.flags & KVM_STATE_NESTED_SMM_VMXON) {
+		vmx->nested.smm.vmxon = true;
+		vmx->nested.vmxon = false;
+	}
+
 	/* Empty 'VMXON' state is permitted if no VMCS loaded */
 	if (kvm_state->size < sizeof(*kvm_state) + sizeof(*vmcs12)) {
 		/* See vmx_has_valid_vmcs12.  */
 		if ((kvm_state->flags & KVM_STATE_NESTED_GUEST_MODE) ||
 		    (kvm_state->flags & KVM_STATE_NESTED_EVMCS) ||
+		    (kvm_state->hdr.vmx.smm.flags & KVM_STATE_NESTED_SMM_GUEST_MODE) ||
 		    (kvm_state->hdr.vmx.vmcs12_pa != INVALID_GPA))
 			return -EINVAL;
 		else
@@ -6977,13 +6983,8 @@ static int vmx_set_nested_state(struct kvm_vcpu *vcpu,
 		return -EINVAL;
 	}
 
-	if (kvm_state->hdr.vmx.smm.flags & KVM_STATE_NESTED_SMM_VMXON) {
-		vmx->nested.smm.vmxon = true;
-		vmx->nested.vmxon = false;
-
-		if (kvm_state->hdr.vmx.smm.flags & KVM_STATE_NESTED_SMM_GUEST_MODE)
-			vmx->nested.smm.guest_mode = true;
-	}
+	if (kvm_state->hdr.vmx.smm.flags & KVM_STATE_NESTED_SMM_GUEST_MODE)
+		vmx->nested.smm.guest_mode = true;
 
 	vmcs12 = get_vmcs12(vcpu);
 	if (copy_from_user(vmcs12, user_vmx_nested_state->vmcs12, sizeof(*vmcs12)))

-- 
2.55.0


