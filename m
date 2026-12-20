Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778106;
	b=MbyR2NtlPUTcSCNcXpM5bRHKpqQ/JZhIzq86zLrCAx6rs34mk9dmDvFIZ9hQGXuczpRR
	 6PY8wsnz5RMXBohf805uxi8M4xW4xLoFS9qwMYkopNC31QBfIyRJXV/neZ/MHFVmWQPjt
	 /Z4WO4kTKt1Z9XSNT/OkFEPG1CwegaNeXm3usO2NMZJmzKpnV3xw2sWK62xagCL8fhPE4
	 2sbX8CeuveXdsQvMgelq2LB5n4m86UUHCu7lSR1N+aO12VZsNPCs996WQ7+aX6dH9LAf0
	 F3oHsFLSZx8EfIRJPE/Ph9XtnSL5XxeUuTprSgsfS9K78DtHQNC9yeZAazy5LuXSPYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778106;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=S7ciDDJFIc+0G4lr/HLLcxxHeWpb9hksrqLDdVmvQ3Q=;
	b=Y24ahIyb3Qo9qQh40wfNY0AKF9MdWvNDArekl4wawtqBKl3khR7vYMwcnxPFCTt8Zkj8
	 LlzniXeIVM8dqCvZ1+D2BYXvgEP2g/2StVSBNsZXd5HMdZ4TOns2aJGWKFvzxpVFjr5+i
	 ZCB89qN+U/HeeCZoS5UVanitIYEi8hRNLI0cJjvajU+2HGMFjS3lmEgoSE8YK6f6AURO6
	 6nBVyFopsk4qNO0RgF5vTb+lbvMOVzaOIfTQqLIyCByVkuAg5Zom/3bbGfkDwafSPxIxo
	 oLA7fYehzJCWlCNS4cJmpuInpaan6ajSKIquiLrL9Uq/cMmz8OdBhH14LlrHC7qkgGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FIo1Gx2s;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E8FB606A69F
	for <kvm@vger.kernel.org>; Sun, 20 Dec 2026 14:48:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E8FB606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FIo1Gx2s
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-560211b9935so35370481cf.2
        for <kvm@vger.kernel.org>; Sun, 20 Dec 2026 06:48:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797778105; x=1798382905; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S7ciDDJFIc+0G4lr/HLLcxxHeWpb9hksrqLDdVmvQ3Q=;
        b=FIo1Gx2sw7pAYW+4cuSeYFkiGALQVK4gPk8ypotcQUNwEdXd9vQaMKknBRw52kQp08
         1lDlwSTL+3aT/lHQefhpJGi9vonqoRA5be1UXkypm6Fj6jArkjr78lyVptjuVverlV04
         ApQxpacflMekcR5aDFAqxt9hjyf5yzZAODKMoAU/WCSM8A0LgNr6OmGEgF6xVizyExoD
         uJBfTZ2hBPNNW5OtWGsWtMigxkKOMHAbBDrh3PX9Yfqbk6EVC/1G84OmMBZ+4M9d5KIG
         Pz52/BheFHxSNxwrnoptekpthcLxWlXUmcBQ3FfcIjOqiyVXLtFfcjoq1kkoN1Ps0+Xe
         7HAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797778105; x=1798382905;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=S7ciDDJFIc+0G4lr/HLLcxxHeWpb9hksrqLDdVmvQ3Q=;
        b=uaF7aUaaAdw5w7zZE0xc8PW+dGUt6nFLMfIFgTtot/6H+0jt3FRsRHEEePOqF3iPYc
         DAxfpDAUEZ6Cznko9WaMrpkAFUG6G27oEVnYZQxNdqgY2eaL0eaZb2pgKByZcett86aD
         2QkRyTkFzcA+WtE3rTQJZ4+pQ6viTLHHVfYhLJ4dR6tKr7UMOTS+tpqXl+5u+A7aIUXz
         xE4VQp1VWiMCc/KBu1HyDD/O4S93UxZapl0+TjqqaDcSsHgYXrzuXno0WIjhONtxK47s
         d1e84nJuv1HHeFR/fG0QRRTv9oG1NLXJDGH1MVdr1LAhk3nhV64o2EYoGleUZ6JhejKh
         d+WA==
X-Forwarded-Encrypted: i=1; AL+hErF7l9RbC5dOth1Wn6MUt0/EkmK7SdJZErmDX/xuAuQ7VwiOBvt+jptcsxE+qCqaDiPMRko=@vger.kernel.org
X-Gm-Message-State: AB4q+uHG8R6fC4kYRx9/REuAtX1/nkavFtDWoV9/xcc/HVqlJ4j6O3Uj
	Rl62n0I8abSeNpnwu+Mh28+s8WIc073z/kQ+Dy5GKIoDhNx4za8wj056
X-Gm-Gg: AZFdTZed+Kiq1ZyS1h2Ru64UedRT5eQTd07oH+ShRuFl+pxrnV/no25cE+1djpEK9NU
	AE0sy280Ohjogh17xxL/Ta8ly0Qyat2R7e/GnIFHoHeHQM/TjCP7+OxI3wvW8cjRJOJISUPHxxM
	wsQ5dEBHJ5boP9A0a5LN0Ysf1yGenEC9wRK9qDes9h7B2419VsshGoPcOX1L6ad3G/8/Q3+8eyb
	nlrh1/dAgBTzGFk8MsJtOhXiLAU6H3I/f4TA94RNpVdFBC9FbGiPE9s2qLDpEbK7YfwYC/4yh8b
	SYTg5rRoKN7xwNI4xNzjBNMUJ9gVQruL4iGhvM0ik2tF+WiCQZy9CI8Za1racvY/ZJjp0hClDxQ
	n8dxnfpT8spocvLDrf9MJx6F/nTuOSsD9EzD5vnL0ZMBlkyN0I9rljlliI9A+0Nh9UAT7RWNig9
	gQ9VsELidWDg80r6hc8vlqRS1PDOsW8iLREoMFAbNkSe0nW5iRhsTOoO03k3o76pVexuW5Mnzt/
	JxEcWalOEq0TKcrN0ZSKnzpyHT5lSB9xH1oIJMIn5llynI4uTSG5L/ZZKQGdNwj3iSgUB+JayjG
	rOBO+dkcp19o7GFuQcp6yddaI1ekV0JWxZukRYif9RRDYMR8IaLAWQPQ+ernEsUh05FfL71NAie
	H2AHJUXi1oy6iTMRTdL7sPuwAggYlxYAj9gvELHKWvPzbsWI=
X-Received: by 2002:a05:622a:34f:b0:55d:6cfa:3e85 with SMTP id d75a77b69052e-5606a511463mr75994811cf.16.1797778105378;
        Sun, 20 Dec 2026 06:48:25 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607be10facsm11046491cf.26.2026.12.20.06.48.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 06:48:25 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	weibeu <deepakrajko14@gmail.com>,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH 2/4] KVM: SVM: Report event vectoring error on NPF
Date: Sun, 20 Dec 2026 17:48:15 +0300
Message-ID: <20261220144818.1169-3-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220144818.1169-1-ndokutovich@gmail.com>
References: <20261220144818.1169-1-ndokutovich@gmail.com>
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

npf_interception() treats any non-zero return from
svm_check_emulate_instruction() as handled and returns 1, causing KVM to
re-enter the guest with the pending event still set.  If an NPF with the
reserved-bit flag occurs on an IDT access while vectoring an exception,
KVM re-enters with the event pending, immediately takes the same NPF, and
loops in KVM_RUN without returning to userspace.

Handle X86EMUL_UNHANDLEABLE_VECTORING in npf_interception() by preparing
the same KVM_INTERNAL_ERROR_DELIVERY_EV exit used by the VMX EPT
misconfig path and returning 0 to exit to userspace.  Keep returning 1
for other non-zero results, including X86EMUL_RETRY_INSTR for SEV-ES.

Fixes: 01cde4eaaecaf ("KVM: SVM: Add support for expedited writes to the fast MMIO bus")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 arch/x86/kvm/svm/svm.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
index 2dd05cd6b757..80857efecc07 100644
--- a/arch/x86/kvm/svm/svm.c
+++ b/arch/x86/kvm/svm/svm.c
@@ -2039,8 +2039,14 @@ static int npf_interception(struct kvm_vcpu *vcpu)
 	 */
 	if ((error_code & PFERR_RSVD_MASK) && !is_guest_mode(vcpu)) {
 		const int emul_type = EMULTYPE_PF | EMULTYPE_NO_DECODE;
+		int r;
 
-		if (svm_check_emulate_instruction(vcpu, emul_type, NULL, 0))
+		r = svm_check_emulate_instruction(vcpu, emul_type, NULL, 0);
+		if (r == X86EMUL_UNHANDLEABLE_VECTORING) {
+			kvm_prepare_event_vectoring_exit(vcpu, gpa);
+			return 0;
+		}
+		if (r)
 			return 1;
 
 		if (nrips && svm->vmcb->control.next_rip &&
-- 
2.43.0

