Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796684090;
	b=2jytaUSNgD7QcNxCR8NRkBygyryO1kjAEo2zflYXxTKLldGONwXfwLVRixZL3DSr3glU
	 sQrsDId2bR8YjQfdXxRfI9YeyWynhrONklGoNrs3U4Ve+pcR90nd9ZG5VJqCdhgHi/257
	 RD46PazfVKkOrIlcIV3WC49m3ONuQXmX7aJBFXjnSOidrtc50zbd1iD1Ov9Apl/q4aXb1
	 D0tJhsCXL+1MzVLvbseB5L2a/LQsHOLx3iZY1cJudd49lRuylqqcq8cOaK2vnyTOxIPAe
	 xI122pp/O5xE1xYttllcIlcaC0FR7e4SvG8jjRQbuWcrh4hWNOnLLJRJsj33gYqHn8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796684090;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Hmf1PZFkJvHtrkyr90G6AopcYUsc93tjhSR2k8w0RHI=;
	b=I86qrNTYvr+9g3odS15gc3H2nyq/jGOAWWBRftM+NGoCxiSKvB6iK3WutqEIKtO6VySP
	 167Af8Ir3w6+r4Wxo7llb8tBZM4zSPgSOy1uKCey/O3BKGaUiGfcQuVTxSppG8z4Id/I4
	 4KhOOoKTz0tiUAjAtH9R1g0nO4MT+yT8kDBGGyoSpRoiqF0n12/6VdUPtgWr9PRWWUl3y
	 J/ZUd6fp6TqjBFGicCNjuze5U3CbQJFCNiyktWTa15yYHy/2nR+d9s5V10uNWRALLB0Bw
	 1D9ggQ6Hph4FV5HCpgoZYOWuFDJgx4V6i6RcL7uZIU4mgJJR43iAdvLQ1yc3hGYRArQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K+yca9bk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41828606A698;
	Mon,  7 Dec 2026 22:54:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K+yca9bk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD9C11F00A11;
	Mon,  7 Dec 2026 22:54:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796684090;
	bh=Hmf1PZFkJvHtrkyr90G6AopcYUsc93tjhSR2k8w0RHI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=K+yca9bkA97shFn1KeOG4ZVnUm9IwnTJgcMmQzFWzcTgpeTvFhWrdunr1cRGw+wCg
	 hXX6jL5n0p3xpLH+IDQNhG5mKMGGeYeyJQSdS2OiqyV0F4h/NPITuVVAxmg1eNxN+7
	 u7dZBpCDT4wGeYyO0mpv8RncZ6/s7PhFXw3st+RfTkLf43pQsDkX37w8fXy6EzFQgv
	 72mPE6k/fJkLHXbRUcGg7BCfI+LT9bMlKhdIWJMdeSsFBtEXoMUSMPGka/GJ/GqKNp
	 rrgOK8gcJlx/+QHCDLxKeTNwvlBwZePS7Vb0WUGzby8RM56WhdrsQGm9rvy2ms2UY8
	 5Z3JeZZUz3nUA==
From: Yosry Ahmed <yosry@kernel.org>
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>
Subject: [PATCH v2 4/4] KVM: nSVM: Explicitly initialize misc_ctl2 in vmcb02
Date: Mon,  7 Dec 2026 22:54:42 +0000
Message-ID: <20261207225442.1954184-5-yosry@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261207225442.1954184-1-yosry@kernel.org>
References: <20261207225442.1954184-1-yosry@kernel.org>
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

misc_ctl2 is currently not fully initialized on nested VMRUN when
preparing vmcb02. nested_vmcb02_prepare_control() sets
ENABLE_V_VMLOAD_VMSAVE if L1 enables VLS (and is allowed to), but it
never clears the bit. Instead, it relies on
nested_vmcb02_recalc_intercepts() setting VMSAVE/VMLOAD intercepts
otherwise, which renders enabling VLS ineffective.

The only other bit that KVM ever sets is ENABLE_V_LBR, and it relies on
svm_update_lbrv() to explicitly set it or clear it after vmcb02 is set
up.

Explicitly clear misc_ctl2 when preparing vmcb02 for better hygiene, and
to harden against accidentally leaving bits set across different nested
VMRUNs when they shouldn't be.

Suggested-by: Sean Christopherson <seanjc@google.com>
Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 arch/x86/kvm/svm/nested.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/kvm/svm/nested.c b/arch/x86/kvm/svm/nested.c
index 44afa4068e05b..c4ac245a49cf8 100644
--- a/arch/x86/kvm/svm/nested.c
+++ b/arch/x86/kvm/svm/nested.c
@@ -990,7 +990,7 @@ static void nested_vmcb02_prepare_control(struct vcpu_svm *svm)
 	}
 
 	/* SVM_MISC2_ENABLE_V_LBR is controlled by svm_update_lbrv() */
-
+	vmcb02->control.misc_ctl2 = 0;
 	if (!nested_vmcb_needs_vls_intercept(svm))
 		vmcb02->control.misc_ctl2 |= SVM_MISC2_ENABLE_V_VMLOAD_VMSAVE;
 
-- 
2.56.1.987.g2ec0ab4260-goog

