Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778109;
	b=Cd3C/DNEveENeu6uf3VUAhyHygllw8vv7uzdv9biLR84fk3z0DSTekW1DnhkMvLI9pXJ
	 Y4W5lrxrQPkHbZbJZ1g+rZL1np9ci5+dGlM9g0L0RL8rDVt7zyiKYjC24eKKhbAqTjeQh
	 vXjN2cZ1S3ytSbgwzD9zymw/adUBzm+jEgzb5V9CRju1SQYUw33e4LSVqh8NSN1M7acNQ
	 D6HxNTSMsoPTfN+2TzZKifOI4Wa6ztct0lQbHBNzxrhYnm//3hOLyXEVgVpISULVC5Fzf
	 ulZydWrwMSrzi4cZnAjUgAWN6JmfzwqlPNsKlaW0QaSU/OKjk6EVmvR8vNx/fUGe6Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778109;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MqfKgwDxuqBlVBiiSbSSnplPXNkn+st8s+ZfO3OS8fw=;
	b=DRgt8UmRX58/t1hz2gMzpikmRZZ2yVtJCJtCKugarsWfvT4LfGnQaDgA4qrPu1iMTrNJ
	 UHZH72BXpXMG9zcJnrGe3dT8ilDg56y1uuoqWiPZ2u0DMbO2+/msNJzF0K8S1zIQfVd5j
	 gdwcvBxSd5uhy/UCHjCP5qfTyCLOymHsrFVgrYoqQXNHKFDNDzKyVwN4XcLpm7XYynhWm
	 /oMP1Ha+LiXPCBn63hauCHNXLncpQKiz6pKePnYgabCwCS5Abix4UNPVxcYZbU0ugsRl9
	 0/Mo1bh7gEKwQrotjCzMpeCqd8rajNvB5HiKkDjZl+xb3NL79+lS+YfeSY6M0zIjenw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QsTTgaR0;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ADD5606A6AA
	for <kvm@vger.kernel.org>; Sun, 20 Dec 2026 14:48:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0ADD5606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QsTTgaR0
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-56078cd1033so5572081cf.3
        for <kvm@vger.kernel.org>; Sun, 20 Dec 2026 06:48:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797778108; x=1798382908; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MqfKgwDxuqBlVBiiSbSSnplPXNkn+st8s+ZfO3OS8fw=;
        b=QsTTgaR0AsgYCOnw+wdbjRU1Qt2yT959CRaQPTZAMmyixV5fUUzAmafMoQYa264IgY
         OqyhnkVb2WyfvuMIzh4EC4IATcbEKeZueHx+ENU6Z1WUB/6GZFElr1jF3OAnb7Z2F6cZ
         Mqo+e0cIQoNC03Q5K6X97SynT6TloDC0vQDn/KNNE/pztibEBwv+jnX8qIFtfypkYeUu
         TkhkKmatAMBDx3ocZf4lJYAqEgk8ZR+fd6J2SMwDC9N1OiSO7UcctxMkqO2/Jhco1NkC
         YOz/Jmm+v80trAI1xJX33kkNWYpVtAxigirUB2A5Fzog4hQ2h9FZj3+BZUlhwJ3+JmLL
         Disw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797778108; x=1798382908;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MqfKgwDxuqBlVBiiSbSSnplPXNkn+st8s+ZfO3OS8fw=;
        b=HsCTzqxAepOENeIrPFg4tz2MwN0gUg/xufjWgRcw6fQKrJR7t2G3b5AJK06Gxd5b8Z
         sj9/dKsg9e5qLh20YFsp8Mj8qSQwees4j1ac2bysUGhibmSKM2Db+JHkcgIbs5B81Kwz
         iMFHsvzVX2EsXuAdavlsFEgNDaIXtedfn3Hc0IXn5pRvxYSerHH0Ui+vq2GlATwGYwmZ
         F/7GFZa70RnLa503N7qdXY/VGpTcJDV7mXk8gCdiqbNi4KKJpNy/AX4jz6p72AR3qiuB
         XKOkwe2VeDMUf+Fw8rB3CaBsil42aSQWVBj5u0Eeq4QwPXSLM269s5EfD9WXmha1dMO5
         oRPg==
X-Forwarded-Encrypted: i=1; AL+hErELLd3HjbYfgyBoFdwBJOmx7mvOsa7UjM2eWWfl8l+xIkRcx9funqw5hsVbCavSHkyrGzc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLXsizNdPx9rhAEEo1ORptVRuQ4OlPTk84uFZCsaiqqKFfe1iU
	4zeBoEbidilWpVPyxt6ZHNFCzFi5BiWL+vb3sw4HZWOtj3xBrPWhVRmo
X-Gm-Gg: AZFdTZe/XsGRwsbHevrYrvoJSRit4s0+xHEkkdwYB/n6H/qr5VCBTf98mLA53miv72P
	dpOLagzfQEAYFFL3CTcjtzXJTWvGtBrdFczjR6lcZF+xqf8IgxlItS2/h/y2bxKQVMZsfCLmmHq
	fAA3wEttHH7p9J/iRUmQbelXDnULspPWCVOSa7CX207P7uA7nbei519mxsHS1j66HcRxoem5dJJ
	rOZbnPbsedzq5M34sedgLerOfaKol78QOd1S3VAPxka3QyQNVCUpaGgki7xSaW4oWQEd+fQshXU
	7De0BuVh7usi6kaBWPP3Cu6UcLByA9eG/gPp7r/1G7DoqbgByhcyyjyS+5Gxb1qGqsCxT+DK6cd
	iKqtjbIm/rshlBDYtBkYSJuaW5tfdm8C46xmQ9zDV7xzVvIiee5Li31DK9nbxnj3ELuBkj2hvYT
	bTaFOnR2VaBLRkdDFts8X+DUiLUXxHDCQGL6nfc64WZq+3jsn8UDXtdxCofl2DvgykUM58iFzoE
	OnjlPQ5FUwaBNR7ShdSmLbuwwki3WY+XKYdgtolTpNB7/y2ocu/Zk+nKZn06B8tQdk48GsKhIY0
	65FbI5F0uzUM7/4pTkMSx1qEJnARpDExA96NAwLzaD4HHx2lDgaIAKbt9A4ZvmP9iCmHwhrMS26
	2i5MNh/KdjplI8hRdTJjBO+GWzA==
X-Received: by 2002:a05:622a:548:b0:560:1f7b:71d5 with SMTP id d75a77b69052e-5606c4883f0mr70763941cf.57.1797778107920;
        Sun, 20 Dec 2026 06:48:27 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-56073e16097sm26378041cf.22.2026.12.20.06.48.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 06:48:27 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	weibeu <deepakrajko14@gmail.com>,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH 3/4] KVM: SVM: Check EXITINT_INFO valid bit when deciding if vectoring
Date: Sun, 20 Dec 2026 17:48:16 +0300
Message-ID: <20261220144818.1169-4-ndokutovich@gmail.com>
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

svm_check_emulate_instruction() tests SVM_EXITINTINFO_TYPE_MASK to detect
event vectoring, but an external interrupt has type 0, so a #NPF while
delivering an external interrupt is misclassified as non-vectoring and
emulation proceeds.  Test SVM_EXITINTINFO_VALID instead, matching VMX's
use of VECTORING_INFO_VALID_MASK.

Fixes: 7bd7ff99110a ("KVM: SVM: Handle event vectoring error in check_emulate_instruction()")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 arch/x86/kvm/svm/svm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
index 80857efecc07..e6affddbdabf 100644
--- a/arch/x86/kvm/svm/svm.c
+++ b/arch/x86/kvm/svm/svm.c
@@ -5293,7 +5293,7 @@ static int svm_check_emulate_instruction(struct kvm_vcpu *vcpu, int emul_type,
 	u64 error_code;
 
 	/* Check that emulation is possible during event vectoring */
-	if ((svm->vmcb->control.exit_int_info & SVM_EXITINTINFO_TYPE_MASK) &&
+	if ((svm->vmcb->control.exit_int_info & SVM_EXITINTINFO_VALID) &&
 	    !kvm_can_emulate_event_vectoring(emul_type))
 		return X86EMUL_UNHANDLEABLE_VECTORING;
 
-- 
2.43.0

