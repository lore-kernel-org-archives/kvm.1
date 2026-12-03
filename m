Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796276096;
	b=SuaHARtsJ9cg83DBsA93IIKtxYIrNlhkwwbvkmv8MjE3rHlEq4Vx1Un/FCj91t4BC2vH
	 xVwza6DXhUQSBllIwOITEtOsRgmtGltgZ4GWn7WnLyyZIkQ3x3Fi3hfo3czjQUlejXF5x
	 BeN8tMQjRxo4nOn9dYbbYuq+LoQwrVtXgrRYigAHqI3Id+q12v6WzjDFbn//JhmLO8I6n
	 mwzcKYNLteaJ5ZfsGiK9ErLeEQzcbYZl9cjRc/FWjJas16wEhtywGt+FUdvxHRwRm6v6J
	 XUaQMg/qwUK4JCny34cn6ZahJsyQ4B4A4bjBbkBTA8ZEGPiC56CzRcSkIaHgW06B+SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796276096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TFyz9w7pwS/igeVE54ZRMe48akZx8IKrMHocs2sLGeE=;
	b=vPZJP4nBo3WaRpT63ugcS4fXC3D/cr2Ii1eBFXcYAFxOUvOU8uBMkRakU8mLq+Lx2ZHw
	 CtuEDM9jKSqNmaX556hjrPT5HYW0LPEM+DPB6hBWKKLcaVXpqifysZhKaA8YHKA053Rcl
	 CmrHB+8FeqHg0SLRaZQHoBL8t5Dg+Fag5rV5E0+Xd8s1WkZ4HPpmi4LJIbTOTX6p9+PCv
	 BgcEhk3M1R52mAhcVBcW7HceQpOAZ8y071DfoIB8hrTfhoCZ4xWCXcS/2D9brL5k1N+yC
	 WDziKJlCrJlaIvQjhblxD8p6UrzKd8DJGGztVLzi5tvP81ShYftRra252Gxhg3ja8uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e8nr48Fz;
	arc=none smtp.remote-ip=74.125.229.137
Received: from mail-dl2-f9.google.com (mail-dl2-f9.google.com [74.125.229.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BF60606A339
	for <kvm@vger.kernel.org>; Thu,  3 Dec 2026 05:34:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BF60606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e8nr48Fz
Received: by mail-dl2-f9.google.com with SMTP id a92af1059eb24-1397ad3d891so2609325c88.0
        for <kvm@vger.kernel.org>; Wed, 02 Dec 2026 21:34:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796276096; x=1796880896; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TFyz9w7pwS/igeVE54ZRMe48akZx8IKrMHocs2sLGeE=;
        b=e8nr48Fz6g90pxN6RBzMFzt/mtTYCieKDo2m766jz4A5o6AEglOc7wmPZWItRTT5pJ
         /4kA73YMpbwSiG5PqMmv83CtQpbAjqHSTuk23onfCKTNxaBhuNYObCXcIIw5KfV1VnLy
         feAmFw8enAnJNhVcSUTBi87e62rW9qbUXsEqtCRvOkrfTnliHd/1ASEU7LV7Gbc8Ipxf
         F4d9f58W+dtTe/d9mtWbz2/fzAMSVnaBBs5xhLAut6+QPnRd+GBM1tWQWFaJpn6ocC77
         nHiXeS17rKE9AIMCBq4bdMXiu+0CKGrMY/WFnYRIfcaajlM/GuTWB/byLGemf3nldPvb
         vuDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796276096; x=1796880896;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TFyz9w7pwS/igeVE54ZRMe48akZx8IKrMHocs2sLGeE=;
        b=emPz/f3TChFWOLz6R9DzX/N9p4VLwNF12FB+xMmNDyiGbzqjW1cS80dt88YhOQ7Wws
         ibDAzdS/gVIMCReL2/Llbj6oEfy5CyMd3y5ZtRJ2THeqAjr/ydc6uRj+vZSgCq63DjVl
         mNy1Xbvi2NlojAd/kLqe/AkN3o7ASETWLU6hgIgaRlXsTE4u13ECuG6AfpvskJoEOoJ9
         x6aym56fJMGE68QI2jAkuJrAi967vblpiVTWBd1vMfrb2DORj50MJs+AwSN4wS8O3eHB
         MVGY6UvQIfKqYJA8nJRZyM2ebdz3+t3KXS5eX8WlrlricrY/noNluzRF01aPsqof/suh
         h7hQ==
X-Forwarded-Encrypted: i=1; AL+hErEHw6wgROWUVnH3KOau3YnhA4rtvGgC0By1dVar9PaieDvVNyPLGod2Zr636Fc/qU+L+q0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9z9bbqtajoNdacAwL5wwAfyqGIf9NPd7h798jfSxJM/mXphagb
	Oo36K5MM/SZ+SvsSc/pa5ymLKgHf7hqaPymsUnYKhmCUDvZ4UqvY1TVj
X-Gm-Gg: AZFdTZcV3SoGidpqpH3RWo8zCZSV/3B8bYUSfT2jeiBUA89ECaWe856b/L04fEVrlIS
	J4d/7Kpj08TFpHcdwg+soyEDIngh2Yf55i2QVZ8lHJDPbHCXVMO0X4qcGk0j+nEVNGgE9veutDx
	NqWQFqDpgU3fzxRq6lGrzjqH59lEcBmSA1CXMnX41rhdVkhtkjz7c9BiEbNtV1SJVVCgUgAFzbW
	54C6xIxvEZ7NVqhOqBCOWZGOisvR6+1Ehsevvunfwkp/0Qkq+Ppj9X12dFTqeZvL/VPX/DtmAG2
	nkYpisr/hwQnnLsp4Z8UroYW4c/XTE+iwexptlMV0xrwVOJ0nLXfS0uDe26RksxaVedOl2IGJcZ
	V71TaK7WbWrSsCmsoKMvEPaS/fDeuLFm8ggD9P5decBGWXtH5w6dNVsXE7U+9Ro+nFSEiwHkbg4
	cuHcJIj7C6fuJ1W0iqa08YcAd/vgQC5ulAlZBYmgHP9Dx503BB/m8NRlFcPaT6KvV7Ff6sd003/
	ZG66IDjPr/EooMloJ4ErelyVRRSdHoeJ4NW+bkpXxO2f3SnlVkVHUFLhfqHeKmXQs6xCFcKHAtq
	+dj/6XQbUZmOFpjPencOvlrHMfYrM8NgC6gdjHmHQPuu/FTNTizKfI70AD24OBww3lufY2+5iy/
	AE2BTqqY=
X-Received: by 2002:a05:701b:2815:b0:1b5:2746:8cee with SMTP id a92af1059eb24-1b5568c342dmr39364296c88.18.1796276095540;
        Wed, 02 Dec 2026 21:34:55 -0800 (PST)
Received: from zihui.lxd ([137.132.218.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b562a82b3fsm122877169c88.5.2026.12.02.21.34.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 21:34:55 -0800 (PST)
From: Zihui Guo <youzih27@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Cc: Chao Gao <chao.gao@intel.com>,
	Binbin Wu <binbin.wu@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/3] KVM: nVMX: Check that the guest's IA32_S_CET is canonical on VM-Enter
Date: Thu,  3 Dec 2026 05:34:46 +0000
Message-ID: <20261203053449.25917-2-youzih27@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203053449.25917-1-youzih27@gmail.com>
References: <20261203053449.25917-1-youzih27@gmail.com>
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

Check it next to the SSP check.

Fixes: 62f7533a6b3a ("KVM: nVMX: Add consistency checks for CET states")
Signed-off-by: Zihui Guo <youzih27@gmail.com>
---
 arch/x86/kvm/vmx/nested.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/x86/kvm/vmx/nested.c b/arch/x86/kvm/vmx/nested.c
index 1a98f28651f7..92397516885d 100644
--- a/arch/x86/kvm/vmx/nested.c
+++ b/arch/x86/kvm/vmx/nested.c
@@ -3384,6 +3384,10 @@ static int nested_vmx_check_guest_state(struct kvm_vcpu *vcpu,
 		 */
 		if (CC(!__is_canonical_address(vmcs12->guest_ssp, max_host_virt_addr_bits() + 1)))
 			return -EINVAL;
+
+		/* Unlike SSP, IA32_S_CET must be canonical (SDM 29.3.1.1). */
+		if (CC(is_noncanonical_msr_address(vmcs12->guest_s_cet, vcpu)))
+			return -EINVAL;
 	}
 
 	if (nested_check_guest_non_reg_state(vmcs12))
-- 
2.43.0

