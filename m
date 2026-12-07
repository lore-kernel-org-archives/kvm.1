Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796625330;
	b=OEUqV5xQaZr9Bk/wDajjZEv0uFicCbvUZSLR+dmE5hxEC7MM5ZHxI2FzTZ5NL+LvZiP3
	 W5M9vkIj3+mWjW0g/zw8VDyUaAj+iMZpxtqyn/na2ZAYrTqdQBu7kjFplDHToT1o0xspf
	 G8DT0qKjxUC9E0dh0lTket2KRva/7XmCHiYP1UChwmzEuoYEIEKRxM+6JKEiXd7W4/PqU
	 qpkyw+RbaoktbuDpafwrvgAbuFMDOmTs8JpcX+0+pBdp4enACeJFNia7/nEOzDS1e66r/
	 Mhj1MTQn8pEpf/oZI34DunlmAuYkuYCy4Bn8rzHLkx1k0A1Bv5H7r0qzXh2xOa5NLow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796625330;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MrHqicgQsG2n9Kf58Qaai3QMxmYxnKSwTj2hzF40Awo=;
	b=gq1OO3iZiG6bWfYtNtWkTCSZC4sUyvq7UEHld9zVSabtsh2MQYQlYiceSuZ9vQN36rKz
	 B0REHWpv1SzvYNPLXlMjlxIpqWi3DOwseXW/WpexotNS6asUJgh9DO3oIXjb4PieJD+e7
	 M8CUedvriKqSv93y2ZD3+8KqKp+3ipBPxSFpiO1nNNOl33/3GZGNBFIlaQFOuj1NFTor1
	 QcDRPGcZ8rN3KI01YI8s5X4eLV2eTkv/s/05tJ/OEHBx9FeZfk1WYkOe3l1gTneYVbZCY
	 WtVTzN1Ra0dVQ0XJqKZYdLP589vXo0wm1ALLo4mJDBXzoN3nsvJMnTkeVUqza0e5FJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XbEAs5EY;
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A4AF606A31F
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 06:35:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A4AF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XbEAs5EY
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-36f936424f2so713130eec.1
        for <kvm@vger.kernel.org>; Sun, 06 Dec 2026 22:35:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796625329; x=1797230129; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MrHqicgQsG2n9Kf58Qaai3QMxmYxnKSwTj2hzF40Awo=;
        b=XbEAs5EYTwUH+Ozu49lzhIqkaXlCMRlb0ZHCQNhRFAnv6Ad7vX26JXMN/qaICIJjEr
         50cmYqEiPAMgAgstWtk1uxLp/v1Fb/2m57dxrJAfwvFRaHxfGiOVAUufNtQ83kJVsDF5
         OFbHizM6xqHxhyewQKXvqj8l4FIupHl3JAjz2klvEOzn8a4zFkphVCa4YWXKx82HNTea
         RKamFl1xeR8D88B4bO2jO8TZC0uoTQ5LPd7XE92D5PzkfRnXhI3/ygnCiF9cIuI6iu1u
         r5XBcaRkBcOIgh6wYZjOcKtk21O9tpCBPTFQG0ZjX8ivX0NGaoafhBj0ggPl7gLshuPF
         dehQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796625329; x=1797230129;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MrHqicgQsG2n9Kf58Qaai3QMxmYxnKSwTj2hzF40Awo=;
        b=q3st1s+oqSHr4I8vSAfbsV2HlGpYrpy2lsTZqSr1E5VJxofFO/btI5u44z1/PqK67y
         F1fKgs8vTOVVxZNkF6318kV5pqrngYjchye/qPqN6YBfH4kQw95NVmLzPA/OyUA1drcR
         D6QmGNeu/to+LOMxzDhq/qbYDWuItCMOROuYd8ggH18danynq1kgKhhYh6CZo44ImKAx
         g+vfq89966gNwknATClL1Ab7HR950lZNZ34Xi0/2g8ZUeGkWr/9kMVCW27FfRP2GnNoL
         tSyRINQ+lBIv2SKrYY3zXe81WL+R6Bc+R1q4xOJHexVKAqBESLRSEK0/Di/Eib59TJHf
         r+DA==
X-Forwarded-Encrypted: i=1; AL+hErGj6IW0CIoSoe/G+3HwZuaz5FrlHAghawD+IvdV267kJzLhZIIJKpnTQVddXySfZ6YKw7s=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcxEMbahGYVZDIWgsxmADvEHFGFUnHI4fG6AmwdOgyzxib1Thy
	VQg3NMrn4DBhIoGGprDrcFfmeLUWh7zh/XDVP6y30bDCjA0YNSzSlp3XabfoUt5AsA/XxA==
X-Gm-Gg: AZFdTZdcBNgxk/f0I9e8N8Ybyq+ify9X9O3cIVQDQXG9+fZxuV2LtL9lQnsz16ylYGk
	OtfeQe4+83Fphv+lVKOiqQ9Z6Wiw+A+N6P7VCytPK0OH1BdDhyXo+RoDJtlTEUpk9V26GNly2Pk
	ZrIzRs5dT2amd3kSux1faapX89mAOaOoxuFDL0errxM8JpCXA2ObxYgE9zl1DuOhGaGPxDYMv2j
	2O6O2/I1WrywxB4DUER+fS77sj/JY+djRcP7b6W45JJsnV+fNKrSGWzikH7ICXe2Du62N027GUN
	zIJ+8KcoeTdmZRnmdc54d9xqChWjr+ZVvNpXGx5SK9OZdwBwM4sIEEqQDDgwsf8Ia1vb5CwPBzI
	ofdAy4hj3U0+ZPvBuygS0x64u7KkJaqkkoI7V9Sljaw74k5WuTMEtv7dbYphHTcHFw004M3ITdW
	kM/+xucwytvrsSscBXM9jzL1fSywiAh64WAGxah+LqLgZLoacRxaF2teJgen3o3TWj4h5tHNemK
	PUAPKoUFTYyDQBxnvdtVMqpsjfct6+dN/GW4k59NNgLJENCav8S16hM7gbBg1M3Oz1hiJnIO3rD
	puyvk+iSy0drDfc7qhY4MBE0Ydrf4FNt/2G5L0Hp39/Q8nNYxZf6DY1g1e263xdZnQA4MeLnZZ6
	T1+UWwHo=
X-Received: by 2002:a05:7301:190a:b0:384:6487:b155 with SMTP id 5a478bee46e88-38752143a6fmr9834131eec.29.1796625329298;
        Sun, 06 Dec 2026 22:35:29 -0800 (PST)
Received: from zihui.lxd ([137.132.212.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm42889309eec.19.2026.12.06.22.35.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 22:35:29 -0800 (PST)
From: Zihui Guo <youzih27@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Cc: Chao Gao <chao.gao@intel.com>,
	Binbin Wu <binbin.wu@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/3] KVM: nVMX: Check that the guest's IA32_S_CET is canonical on VM-Enter
Date: Mon,  7 Dec 2026 06:35:20 +0000
Message-ID: <20261207063522.3605425-2-youzih27@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207063522.3605425-1-youzih27@gmail.com>
References: <20261207063522.3605425-1-youzih27@gmail.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

SDM Vol. 3C 29.3.1.1 says: "If the 'load CET state' VM-entry control
is 1, the IA32_S_CET field and the IA32_INTERRUPT_SSP_TABLE_ADDR field
must contain canonical addresses."

The nested consistency checks were meant to cover all CET checks of
VM-Enter, but treat the guest's IA32_S_CET like SSP, for which only
bits 63:N must be identical. IA32_S_CET has no such relaxation. With
IBT enumerated to L1, bits 63:10 of the field are not reserved, so a
non-canonical value such as 0x0000800000000000 passes
nested_vmx_check_guest_state() and is left to the hardware VM-Enter of
vmcs02.

Check it in nested_vmx_check_cet_state_common(), next to the check of
IA32_INTERRUPT_SSP_TABLE_ADDR. The host's IA32_S_CET is already checked
to be canonical when the host address-space size is 1 and to have bits
63:32 clear otherwise, so the common check makes the host's separate
canonical check redundant; drop it. No functional change for the host
state.

Fixes: 62f7533a6b3a ("KVM: nVMX: Add consistency checks for CET states")
Signed-off-by: Zihui Guo <youzih27@gmail.com>
---
 arch/x86/kvm/vmx/nested.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/arch/x86/kvm/vmx/nested.c b/arch/x86/kvm/vmx/nested.c
index 1a98f28651f7..fc459ae82349 100644
--- a/arch/x86/kvm/vmx/nested.c
+++ b/arch/x86/kvm/vmx/nested.c
@@ -3148,7 +3148,9 @@ static bool is_l1_noncanonical_address_on_vmexit(u64 la, struct vmcs12 *vmcs12)
 static int nested_vmx_check_cet_state_common(struct kvm_vcpu *vcpu, u64 s_cet,
 					     u64 ssp, u64 ssp_tbl)
 {
-	if (CC(!kvm_is_valid_u_s_cet(vcpu, s_cet)) || CC(!IS_ALIGNED(ssp, 4)) ||
+	if (CC(!kvm_is_valid_u_s_cet(vcpu, s_cet)) ||
+	    CC(is_noncanonical_msr_address(s_cet, vcpu)) ||
+	    CC(!IS_ALIGNED(ssp, 4)) ||
 	    CC(is_noncanonical_msr_address(ssp_tbl, vcpu)))
 		return -EINVAL;
 
@@ -3231,13 +3233,12 @@ static int nested_vmx_check_host_state(struct kvm_vcpu *vcpu,
 			return -EINVAL;
 
 		/*
-		 * IA32_S_CET and SSP must be canonical if the host will
-		 * enter 64-bit mode after VM-exit; otherwise, higher
-		 * 32-bits must be all 0s.
+		 * SSP must be canonical if the host will enter 64-bit mode
+		 * after VM-exit; otherwise, the higher 32 bits of IA32_S_CET
+		 * and SSP must be all 0s.
 		 */
 		if (ia32e) {
-			if (CC(is_noncanonical_msr_address(vmcs12->host_s_cet, vcpu)) ||
-			    CC(is_noncanonical_msr_address(vmcs12->host_ssp, vcpu)))
+			if (CC(is_noncanonical_msr_address(vmcs12->host_ssp, vcpu)))
 				return -EINVAL;
 		} else {
 			if (CC(vmcs12->host_s_cet >> 32) || CC(vmcs12->host_ssp >> 32))
-- 
2.43.0

