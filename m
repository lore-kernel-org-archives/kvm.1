Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797504018;
	b=10ODu/h0lJ1Zq7BtJvG9qkBrgt8w74dly0AqPA2eozE8FEQQTm3zpERJX0T7MvEqTI2K
	 1emHO/M5FTRCQMvVfholyS5p6rPCDEv7yQMKjp4/oWRz1+Ne7IzSqVIbpzJyp2IQEY3WM
	 LlgaytVTLz2D8q38HuRtl5WqHsRAZlh8/uBK0hXO8GzmnKpFRyljVa7thDiG7tE1gVYMk
	 chf9ljvHE8NItBvEQxhKgJwF+qLfz+F+dK4315uInog5BeNLIlAccFNlcK8KbxGnJEDSD
	 j7qwMefqst6LSBdZOizDaBH5tdR3RcW6+HHOzyj8yKYCjn0n9W2VCQ8a3RILQFsMqSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504018;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Hu1RA5u475W1XWtebQAZsEP2fmSVfrZWq4YMDSHoi3E=;
	b=OVQGIpZ8OHwhVndeRruhiFW5vgla/sRYGCsKoY29yG8/od0j0mxa/cy0m0Oi9VkvK+Kp
	 mDAfMhmm1Pkmp21oqGtWUlzqUOed2uTk3GWM25j3gEy0sLxZLtyzu2YCuK8sK2Ki+VaWq
	 O+7NqmKlCyyVcOxi6VuPNumOa6/soIIJ73Q4L8vU3i6HatRYRfsBrI6aR1aTJrrRscsmK
	 2u5Fuxn1vVfn7y78GksFphlo9Wha+/DWPTwDCt+GlKzJv7Qao0FKI9fBDoVKMs4GSoVlr
	 OcaEb2aXH6fkS+7c8UBbiSVCwMA7IXHAlcG1lQwo2aq7myR8yFkvM9J2FcJv+KkL0OQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XxvShFkq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 404A5606A32C;
	Thu, 17 Dec 2026 10:40:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XxvShFkq
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797504018;
	b=aBigM0tU4cNn9ETlTowYSg6K6MUEoxlhbitJe14Zc3CyM7BdypkXhZ98W+VqVBhvnrJp
	 qlx5l8HweIxiIn+YMZRqibDD+6wwucIgNxpU3gSOHYrf5CZ/hVJZVxafsVCH+bRed09El
	 Oft1QO+Wh7YRySLAwt9Yl6kbF/WVJwdq4rxHOd9dBnqPnGRnwfMLTehf3W1gEs8xVwAPD
	 YOVCGFIUZbnN39B28UY69MXuwslyhEBlwsZzJMIGbUXVWCTznAtqWaxy9Qpsb+MDbsv/A
	 xrrAj5/E6Rz4qAcUWhuP65Zjirzkj40xx7meQtwpITOMFzsFsYCtyF6LMHGYmVLe2VQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797504018;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Hu1RA5u475W1XWtebQAZsEP2fmSVfrZWq4YMDSHoi3E=;
	b=1IEUPEvCp3EYRHJZGxR7Iz5DnMloKtoPfck3I3gv+JfxZeaF0stPrZQEmEn4HhVcKxIs
	 vRu2TsrYxh55ChMg2TunHflNKcYDE2TGGX0mqSoMu0+2DgTwFuplnM7jeSmnXP7UZ35rR
	 ATFZu8mor1f30TkRfuLfrw8foS5jHs1mzVTxkh9qu/dxX5PazfjhshjrESrRVf5YzzQ61
	 oDyOppdWNJ8xaurlLgWcUrRKvvwUtssQCKprI/dsZ1QnRPNh7ZlDVDNMNhgqre6TawVtZ
	 7vZQ6q2V6iwQcuCUyu5R0Ds7ihz6W3SfHo7cLRTZ+KUqrdIgD+Nmh/S9v+8IilbMTQA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9070E1F01567;
	Thu, 17 Dec 2026 10:40:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797504018;
	bh=Hu1RA5u475W1XWtebQAZsEP2fmSVfrZWq4YMDSHoi3E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=XxvShFkqZ3YPBwzp3m+rnQG9ltUNg3aII6rsfoIAQPrsTYU5TYIfaAsayeGK1n5S/
	 yDz3hbc4r6dQ2iuJizmw3a5drE8uGnzG0CpwBvskCv3+IyL1XqUjnd4f0Ig4sGCnDw
	 35YIzqIRnCgp/vHR/FBdeNW77NSSfT1L5FdgyGc3433obDhpDgT5/6Qq6+3GIt3FRq
	 4H6cElhMtvZOz7HQ1qLZBo1Ztx0uoXrLTEe8if3q3Sxz+XxxUgilpW1Q7W8yKHivLl
	 +YDeAF3PtYnLYmaf7mOuLtVrygkPbOGoH0aBu/bsY6599ebTcFhwB2HpaRwbVoDKi7
	 LzpBaW3kEdmIw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2295354BAD;
	Thu, 17 Dec 2026 10:40:17 +0000 (UTC)
From: Ahmed Abdelfattah via B4 Relay <devnull+me.ahmedabdelfattah.dev@kernel.org>
Date: Thu, 17 Dec 2026 12:40:14 +0200
Subject: [PATCH 1/2] KVM: x86: Apply the userspace MSR filter in the WRMSR
 fastpath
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
Message-Id: <20261217-kvm-msr-filter-fastpath-v1-1-0b71a18a249b@ahmedabdelfattah.dev>
References: <20261217-kvm-msr-filter-fastpath-v1-0-0b71a18a249b@ahmedabdelfattah.dev>
In-Reply-To: <20261217-kvm-msr-filter-fastpath-v1-0-0b71a18a249b@ahmedabdelfattah.dev>
To: Sean Christopherson <seanjc@google.com>, 
 Paolo Bonzini <pbonzini@redhat.com>
Cc: Alexander Graf <graf@amazon.com>, kvm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797504016; l=1311;
 i=me@ahmedabdelfattah.dev; s=20261106; h=from:subject:message-id;
 bh=axR5cIRBef/0OEeMlp+M04STgGSf7rSB8+KDTx5yW3w=;
 b=zeoL3X33/D4y4zaIeuWszEn3GPCEKjt2C3uZzt2D7jp1mLlvSRNlk81mcR8laa3Sdv6nixj9K
 eZ1e+sMfdHAC/qOR0QixglZwMGEQeQd/IBZU4tLhrxhU/+2wa+AmTnZ
X-Developer-Key: i=me@ahmedabdelfattah.dev; a=ed25519;
 pk=DHEHKU4PddrkJ/iYMZpwyyXsFyIQ6ySjTttKLrt9YqI=
X-Endpoint-Received: by B4 Relay for me@ahmedabdelfattah.dev/20261106 with
 auth_id=1438
X-Original-From: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
Reply-To: me@ahmedabdelfattah.dev
Content-Transfer-Encoding: 7bit

From: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>

Check the userspace MSR filter in __handle_fastpath_wrmsr() and leave the
fastpath if the filter denies the write, so that the full WRMSR path
handles it and applies the filter.

The fastpath handles writes to the x2APIC ICR and to MSR_IA32_TSC_DEADLINE
without consulting the filter.  x2APIC MSRs can't be filtered, but
MSR_IA32_TSC_DEADLINE can: if userspace denies writes to it with
KVM_X86_SET_MSR_FILTER, a guest WRMSR still arms the TSC deadline timer,
instead of exiting to userspace with KVM_MSR_EXIT_REASON_FILTER or
injecting #GP.

Fixes: 1a155254ff93 ("KVM: x86: Introduce MSR filtering")
Signed-off-by: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
---
 arch/x86/kvm/msrs.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/x86/kvm/msrs.c b/arch/x86/kvm/msrs.c
index c58889cf36f5..a66632c4753a 100644
--- a/arch/x86/kvm/msrs.c
+++ b/arch/x86/kvm/msrs.c
@@ -924,7 +924,8 @@ EXPORT_SYMBOL_FOR_KVM_INTERNAL(kvm_emulate_msr_write);
 
 static fastpath_t __handle_fastpath_wrmsr(struct kvm_vcpu *vcpu, u32 msr, u64 data)
 {
-	if (!kvm_pmu_is_fastpath_emulation_allowed(vcpu))
+	if (!kvm_pmu_is_fastpath_emulation_allowed(vcpu) ||
+	    !kvm_msr_allowed(vcpu, msr, KVM_MSR_FILTER_WRITE))
 		return EXIT_FASTPATH_NONE;
 
 	switch (msr) {

-- 
2.55.0


