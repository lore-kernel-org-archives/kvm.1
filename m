Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.207.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797221314;
	b=39iF/8YytIPc4VlN7qpA5zSeV0a9kLlHBUapVrZLj4qqqk87v1zKpK9VtWio0KDRQ60F
	 M0UEsEIX3bte95RYzvM7zRS1E1Qh8vsN2aD/LalVLYXEuE1rdqKndXCgrXg93g9HoJj4t
	 sXC+7J1pPhg0rHYMXLS1yZFTLm4IQriFvINcY4tpFZhCoptyTE1grYwt5Xgp+gC5/IgwF
	 PSr+hDMWaH2ilO+A+4FpE08co3MutKx6RGGojfUleh1cf99QBqPSovT4q6qTuPNJGWEHs
	 Aa3NVMr1VApeKdr7JeCXRVB3O5DeDmmVQXb2w3n8YMpmcQ/ycDDS/lztfaQS4WNsgrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797221314;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=9MLmY91Zmf5H3xyL/uVoMGhisaqPLFYUGf88IUjHrFg=;
	b=ETKdaBARt1n4MI0cq0NPFDqKQ0zcS7V2PfVBRwAAaAzOCm7GB60onTisMaN+K0W0NXJd
	 YuKOqU+ma5oQH4YtHNBeiu/Fs0k2K/nkbmX9S+KHlMXQxxE/Z3ddGNUITf+fKrbuxjCzO
	 HXnJpFJmIzAOoU1nu7esHZPM8YKFFCBdw+EZG9bN3d0K334BKnj3Eu8g2JH4OB0yLMsqn
	 ydZ4xqO1LvsdEMRv56luz4hRbR0KrnK1JvcMCb4UZF6nd7qPtr2jR15Zxj4gntofIEQqA
	 fvHGAnkXEQstIaqCn2MOO+Y4OuEruSL5cAOe4X08nQddywrnZRf7pzSqVCgZ1WntMtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andreas-ziegler.de;
	spf=pass smtp.mailfrom=andreas-ziegler.de;
	dkim=pass header.d=andreas-ziegler.de header.i=@andreas-ziegler.de header.a=rsa-sha256 header.s=default header.b=T+KT6Igw;
	arc=none smtp.remote-ip=213.95.207.39
Received: from l5m.de (l5m.de [213.95.207.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 633C3606A6A7;
	Mon, 14 Dec 2026 04:08:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 633C3606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=andreas-ziegler.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andreas-ziegler.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=andreas-ziegler.de header.i=@andreas-ziegler.de header.a=rsa-sha256 header.s=default header.b=T+KT6Igw
Received: from localhost (localhost [127.0.0.1])
	by l5m.de (Postfix) with ESMTP id 53C4E10F865;
	Mon, 14 Dec 2026 05:08:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=
	andreas-ziegler.de; h=content-transfer-encoding:mime-version
	:references:in-reply-to:x-mailer:message-id:date:date:subject
	:subject:from:from:received:received; s=default; t=1797221303;
	 bh=sqk3PSl7B9cRlB1BfM+VstUk4WTy9wCBADrvkQUj+u0=; b=T+KT6IgwUraq
	H6j3hKkNok3I/RwtClrw0OF4k1o+b8SCEh/JEh90rAsj5XQ4S7/MWtcmrW5T3b3o
	6Ma+fWXgNNBm1r1RoF1t/cFJs6EoQ1mZqKXSdU3CxQizXzpH43rBqof3DKb1cJqo
	2lV0fzQbutPRS8B2M4VI43MQ4JBWHSs=
X-Virus-Scanned: Debian amavis at l5m.de
Received: from l5m.de ([127.0.0.1])
 by localhost (l5m.de [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6p1FftiAtMOC; Mon, 14 Dec 2026 05:08:23 +0100 (CET)
Received: from andreas-6a (unknown [IPv6:2001:9e8:3347:a800:fcb:4bf1:dc6c:67eb])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (secp384r1) server-digest SHA384)
	(No client certificate requested)
	by l5m.de (Postfix) with ESMTPSA id 2EEF610F93F;
	Mon, 14 Dec 2026 05:08:23 +0100 (CET)
From: Andreas Ziegler <dev@andreas-ziegler.de>
To: stable@vger.kernel.org,
	kvm@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Vitaly Kuznetsov <vkuznets@redhat.com>
Subject: [PATCH 6.6 5/5] KVM: nSVM: Restore !CONFIG_KVM_HYPERV stub for nested_svm_is_l2_tlb_flush_hcall()
Date: Mon, 14 Dec 2026 05:08:05 +0100
Message-ID: <5fed6d1683f0edb179a3e0bb922759b14446c65e.1797220776.git.dev@andreas-ziegler.de>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797220776.git.dev@andreas-ziegler.de>
References: <cover.1797220776.git.dev@andreas-ziegler.de>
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

Commit fcef67506c02 ("KVM: nSVM: Raise #UD if unhandled VMMCALL isn't
intercepted by L1") backported upstream commit c36991c6f8d2 ("KVM: nSVM:
Raise #UD if unhandled VMMCALL isn't intercepted by L1") into 6.6.y
before CONFIG_KVM_HYPERV existed there, and therefore omitted the
!CONFIG_KVM_HYPERV hunks in arch/x86/kvm/svm/hyperv.h and
arch/x86/kvm/hyperv.h.

When commit 51383f32fe9e ("KVM: x86: Make Hyper-V emulation optional")
was later backported on top, it wrapped
nested_svm_is_l2_tlb_flush_hcall() inside #ifdef CONFIG_KVM_HYPERV
without providing an #else stub. As a result, building with
CONFIG_KVM_HYPERV=n fails with implicit function declaration errors in
nested_svm_exit_special() (arch/x86/kvm/svm/nested.c:1565) and
vmmcall_interception() (arch/x86/kvm/svm/svm.c:3343).

Restore both !CONFIG_KVM_HYPERV hunks from upstream commit c36991c6f8d2
("KVM: nSVM: Raise #UD if unhandled VMMCALL isn't intercepted by L1"):
provide the inline false stub for nested_svm_is_l2_tlb_flush_hcall() in
arch/x86/kvm/svm/hyperv.h and drop the now-unused !CONFIG_KVM_HYPERV
stubs for kvm_hv_is_tlb_flush_hcall() and
guest_hv_cpuid_has_l2_tlb_flush() in arch/x86/kvm/hyperv.h.

No functional change for CONFIG_KVM_HYPERV=y.

Fixes: 51383f32fe9e ("KVM: x86: Make Hyper-V emulation optional")
Signed-off-by: Andreas Ziegler <dev@andreas-ziegler.de>
---
 arch/x86/kvm/hyperv.h     | 8 --------
 arch/x86/kvm/svm/hyperv.h | 4 ++++
 2 files changed, 4 insertions(+), 8 deletions(-)

diff --git a/arch/x86/kvm/hyperv.h b/arch/x86/kvm/hyperv.h
index 1dc0b6604..cd45b07a6 100644
--- a/arch/x86/kvm/hyperv.h
+++ b/arch/x86/kvm/hyperv.h
@@ -302,14 +302,6 @@ static inline bool kvm_hv_has_stimer_pending(struct kvm_vcpu *vcpu)
 {
 	return false;
 }
-static inline bool kvm_hv_is_tlb_flush_hcall(struct kvm_vcpu *vcpu)
-{
-	return false;
-}
-static inline bool guest_hv_cpuid_has_l2_tlb_flush(struct kvm_vcpu *vcpu)
-{
-	return false;
-}
 static inline int kvm_hv_verify_vp_assist(struct kvm_vcpu *vcpu)
 {
 	return 0;
diff --git a/arch/x86/kvm/svm/hyperv.h b/arch/x86/kvm/svm/hyperv.h
index ed040b3db..9af03970d 100644
--- a/arch/x86/kvm/svm/hyperv.h
+++ b/arch/x86/kvm/svm/hyperv.h
@@ -55,6 +55,10 @@ static inline bool nested_svm_l2_tlb_flush_enabled(struct kvm_vcpu *vcpu)
 {
 	return false;
 }
+static inline bool nested_svm_is_l2_tlb_flush_hcall(struct kvm_vcpu *vcpu)
+{
+	return false;
+}
 static inline void svm_hv_inject_synthetic_vmexit_post_tlb_flush(struct kvm_vcpu *vcpu) {}
 #endif /* CONFIG_KVM_HYPERV */
 
-- 
2.56.1

