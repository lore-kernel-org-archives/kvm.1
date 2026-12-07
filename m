Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681941;
	b=w6jUlYUhyhag013Ipi/wxZEGhk2+Ox6fm70obwEoD2UDx3sIoG0HEnLgk4M/ZwdTAOnF
	 tBqtkB1Rmg86AZ6QburjIWun9rAudX3gjV+V03dQMr9Nhtg9BhLK0x9068FGRWXoiFPgi
	 GMv09QzxR0mawPDUPBus23F2zNlMNs5wp3XVGnUlAXuV07ppWDSEQr2dNHk/h+ipbGUqN
	 TdA9QAU7yRqXy8UqtlKenESuS+v6cg2O2UkMJWaqeeH/d0oub2cm/PV4NU/x0GAiPklbV
	 VI3YWr3WRUFAc4Liw2zxPh29ULoqCP0Vpuv5ka9gymY/OQ8bnSlmApqgckC00NDBNKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=6Q6cQBvzm73zY52wnb87BCfjZ458QaXsakZzrhX24Hk=;
	b=5kmWTcynCgv8mbKzr7dxkxi88N6GOeZjBILf5+vYVwf0bWnNVHEuYMdi4yJ4YKkRnfZy
	 xz3ku0bQtFNABezHXGz34kf2zAzs91VOZiszVaeRiIAvhVpZJxYe0qwig0PWjlup6wUDn
	 0c4DFaumSRUBPjYJ72wlB7P5zW3qC5d/6MsiLPdIJdK9MxiUUWbnN2qbFnJiNvo0zX7rq
	 U4/FZMAswir3y1JHOpqXoIWrqpb1shbF5fp/mYIikTuxL/0OJgOaOvLT6f6m1iH28yMXy
	 zdpKwrj7zp2HHEYI+zZegcWzKE7jLcHY2ThJWmSlu7qFysTE7/9G3XYXDaGcjFbDqSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=k4BLtIIU;
	arc=none smtp.remote-ip=209.85.214.198
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 692A8606A32D
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 22:19:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 692A8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=k4BLtIIU
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f03a137f6aso36856745ad.3
        for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 14:19:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796681940; x=1797286740; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6Q6cQBvzm73zY52wnb87BCfjZ458QaXsakZzrhX24Hk=;
        b=k4BLtIIUBNdqYGJpC8hgF9VTmrl0ugmFLVUo8fVaoasD4m5A5L3mIFs6khxZjX07Yy
         ddbWAr6HEJ/yRb46g8DaZoB8tiJXg/Pp7w4Imw8sMSJvznKD7N8NiARVi68wbuHb1bHD
         ukWc/VdRQTAh3v6zCtYY3i+8VehrdiqSWviOlYakDovmLVhy5cXewpBYNkyRMJBiF6Ez
         73q0oEbmJFCuP6yPESEIRLfQQ1flOhk3KNGFyeERwpBW+m8aPBaDcafi0X/bljgMimTr
         3ARi8fSGYOfL4xwArigdD0J14c/FSy6DHoyHF/u5CcJqwn33rxP2Ax480fS6QJ+04yHE
         yfqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681940; x=1797286740;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6Q6cQBvzm73zY52wnb87BCfjZ458QaXsakZzrhX24Hk=;
        b=LUFUGInkzSudn2Q9hbiaT1Hpb/u8+6pPLaK+5dYzyzdTqI0o+FRJuLnSnqf8jprQZS
         szvrmidoedmhE5MT8VCeJM29+xAXDl+kTJNEo3euLqiKgNr7HCvPSBfrdCNS6Eseqqvs
         g9WLmKlu+5FMzYOystjzBnS0CgLLRMFPZ72EoBX2kym4CnmBeze+aVy0QiuFOL5Gbx69
         cjIrkT1DOQtmi/kXtFdzbl7mXca1HEwB1tcmKAMRdKaSAVjwqPVq2bk4SRLl0zX6N5J8
         uw8Q7hRqIh7IAM8Wg1DjSpIjkPCsdipRbk2E50CF8AChfpJkBKPeyi4cYZQbOBX3aUbB
         VeyQ==
X-Forwarded-Encrypted: i=1; AL+hErH1b9l9lEA9LUQ7DKz+Qy6oqlVvapGwPadJwZbXoEBSgyNyFodyh4C3FBdnBtP2YePFKNg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUaRtadGepsUzjPxFlqgdtF3LUJaYvuDJ8vGgOW0IOvjqzL8FA
	68zXKh5S74Pas6+WN40jjYSdVAXubZFn+14GPsq2iEL2no4SIgJUd3Q2ppRe3pQCwOBItoRSI+P
	nW5QHeg==
X-Received: from plrj13.prod.google.com ([2002:a17:903:28d:b0:2f3:fc8b:61df])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:902:f641:b0:2ec:ff7f:6f1
 with SMTP id d9443c01a7336-2f1ba12d050mr123936715ad.11.1796681939673; Mon, 07
 Dec 2026 14:18:59 -0800 (PST)
Date: Mon,  7 Dec 2026 14:11:45 -0800
In-Reply-To: <20261118233719.2101265-1-jmattson@google.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261118233719.2101265-1-jmattson@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <179668132622.59621.14625856521787082113.b4-ty@b4>
Subject: Re: [PATCH] KVM: SVM: Set V_IGN_TPR when enabling a dummy V_IRQ for
 an IRQ window
From: Sean Christopherson <seanjc@google.com>
To: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>
Cc: Yosry Ahmed <yosry@kernel.org>, kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

On Wed, 18 Nov 2026 15:37:19 -0800, Jim Mattson wrote:
> Per the APM, the processor takes a virtual INTR interrupt only if
> V_INTR_PRIO is *strictly* greater than V_TPR, unless V_IGN_TPR is set to
> bypass the priority comparison.
> 
> In svm_set_vintr(), KVM injects a dummy V_IRQ with V_INTR_PRIO=0xf to
> trigger #VMEXIT(VINTR) as soon as an interrupt window opens, but it does
> not set V_IGN_TPR.  If V_TPR is 0xf when the window opens--e.g. when
> CR8=0xf (in L1, or in L2 with V_INTR_MASKING=0) while a TPR-independent
> ExtINT or userspace IRQ-window request is pending, or in L2 with
> V_INTR_MASKING=1, INTERCEPT_INTR=0, and vmcb12.int_ctl.V_TPR=0xf--the
> priority comparison (0xf > 0xf) fails, and hardware masks the dummy
> V_IRQ indefinitely (also stranding any VM-wide AVIC IRQ-window inhibit).
> 
> [...]

Applied to kvm-x86 svm, thanks!

[1/1] KVM: SVM: Set V_IGN_TPR when enabling a dummy V_IRQ for an IRQ window
      https://github.com/kvm-x86/linux/commit/985f2fff3ee5

--
https://github.com/kvm-x86/linux/tree/next
