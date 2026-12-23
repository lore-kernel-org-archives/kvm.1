Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798038233;
	b=fB4m/puMFTioGpcBbkczO00/HzxSSlJXqRPnhqegF3OvAkaJo9jZKjt1C9dFmtVkPbIx
	 kBEZthu+vjbSdGbmJlPmEltjs1iVXiuyDafzaj4K1wPFNsI6ANpEKdmcx/9NHhXFcjseS
	 CBJCGELOkFPUUpYTjIsNThbTXKni6LEe/lYSyWJ1Ujg8RDy6FEmbQM8NOXLS89zr4MluU
	 0qQ/quueZQu54/92Qq/0T4EI5qxXYtkHTCJvxR11X1JlvL9WaSVfH50ruwW4lLwOdieIJ
	 wngLA7MuuYSF6sAkD3rLmfUM1Jl/XMd+/MkmnQTvoD3AQd5to13KnSw52kUpe1vxOWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798038233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Mmi9EZDfDlllG/ZDIMJaSVkeeusTcQrVkG3trt12b+4=;
	b=sv+9jzayt1yEbsqMh8B6vZUOfrNdsXTIneGMqvmTGscr0vO9aEUFwoAtxCr+zH5/MI8r
	 2i6uwmMV9cv/cvqou0iOmghzG/+DNC+CUEpkTiTM1hh11iVxPY/lsMkfgjfEYSZ9jm4cq
	 EKxSAhiQsa9kvJZTP/rxV6KUU9pYWb8xKHtz3ntN5amQeKj0l4AR9fm2z46Qu1H7vsLoQ
	 zbCbAQmRDoge04KG9Y36okbrsXg/l7mremimPK1L5DZsm6KrCj8YyG91DDjAgwRV1aAIy
	 2eOBRaKpl9cFavxHxLYOoC4C13U21qd7PGsM9RO2bkbdoCDbObTwtAjhBTTGVPwC2Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eH0dNFpF;
	arc=none smtp.remote-ip=209.85.214.197
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BBBD606A31F
	for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 15:03:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BBBD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eH0dNFpF
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f17334f36fso17936155ad.3
        for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 07:03:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798038232; x=1798643032; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mmi9EZDfDlllG/ZDIMJaSVkeeusTcQrVkG3trt12b+4=;
        b=eH0dNFpFH/kgH4QP1QyjNcLoQGRaRDabTK13NMYOk1t61rSKttgwUPT+xDjP5oKUkN
         LDl3efXdVJbtigR3+AcGv7d+E+Fd8q8+Kw21HSX4UFlRPCSnIyyJTi/Pl+c54BDEpx+B
         sJQs5bhxPOzgGJ3vRxmC+IuzZ9qTuM8+e+vJ/TYbFNwzEd+vxOa5WIkYMZJbjSqRrCX0
         3505KFxwjS8PXjduMjNVg4VMvaPIpffkg9sdV+hxWhFzj2k+NuswWcJHI8UMwv8iyPuM
         tZQ105UdUVX9kGD5SNlPbjHX7/+EhQIdYiVeVIpS+PSOsp4kStc39PtBSmRiu4MfrcT5
         e7gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798038232; x=1798643032;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mmi9EZDfDlllG/ZDIMJaSVkeeusTcQrVkG3trt12b+4=;
        b=tZGpHEsVxR1R55vYfWTk3LqWk2XPKmS2rwwb0wkao2euUf5F13VyanRLQkgF5sXqt0
         85CXQi3jaOzJ7Qhe1cltn5U/w8rT8nH6SuQWAFw2JWtI98eUkxIOG9fgUk6c68urFqyx
         xJvLMhf3H9YuQXP6PyT17ttgsKJd8wnmG8JaS71AX/Lsxms6LDIjYGCLHHTzn5pwWfxm
         9NEYc+zKRYOqXi4VQujo5ahGmsKeaeOMYq5RiaS7uOm5aVXVNGPysU82wRTGXeMiZ9Mu
         cYr8SNhZ0yfTdIExhXkIoyKRGRlmO9mynnCbKvIhxPln/Ht1Nt9xn5Oli5Sq4wVp1GUd
         sYmQ==
X-Forwarded-Encrypted: i=1; AL+hErF7AxkDBSlAjhUsLpsT++uyOHp3WJOaUeIZLzrZODCjgQqZTIft/0XdF93erbwuYk/w4r8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGF9/L3jfGMnZMq2lfqiS2AM4419j+L+zg4UpYpcdPQjrTpp8LT
	8ecdw9KN4Z9QnSyr81XYqzA77/EtwNJuHdHxv2td14yBeRESAeIi6nsPjcQg/iuILwXynTDA6LX
	U7WsQGA==
X-Received: from pgww13-n2.prod.google.com ([2002:a05:6a02:2c8d:20b0:ce3:cbb8:cb85])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:1a88:b0:3b4:1cd1:c1c5
 with SMTP id 98e67ed59e1d1-3bbbb6beed4mr4602962a91.29.1798038231568; Wed, 23
 Dec 2026 07:03:51 -0800 (PST)
Date: Wed, 23 Dec 2026 07:03:50 -0800
In-Reply-To: <6b2bdda6.17e21be8.380889.04d1.GAE@google.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <6b2bdda6.17e21be8.380889.04d1.GAE@google.com>
Message-ID: <ayvi1se3RJa6sm3_@seanjc-mac.roam.internal>
Subject: Re: [syzbot] [kvm-x86?] WARNING in kvm_requeue_exception
From: Sean Christopherson <seanjc@google.com>
To: syzbot <syzbot+cc90293880defa8c5eec@syzkaller.appspotmail.com>
Cc: bp@alien8.de, dave.hansen@linux.intel.com, hpa@zytor.com, 
	kvm@vger.kernel.org, linux-kernel@vger.kernel.org, mingo@redhat.com, 
	pbonzini@redhat.com, syzkaller-bugs@googlegroups.com, tglx@kernel.org, 
	x86@kernel.org, yosry@kernel.org
Content-Type: text/plain; charset="us-ascii"

On Wed, Dec 23, 2026, syzbot wrote:
> Hello,
> 
> syzbot found the following issue on:
> 
> HEAD commit:    64d0b2eb8742 Merge branch 'wait-tail-only'
> git tree:       upstream
> console+strace: https://syzkaller.appspot.com/x/log.txt?x=14009983580000
> kernel config:  https://syzkaller.appspot.com/x/.config?x=745ec80abea45127
> dashboard link: https://syzkaller.appspot.com/bug?extid=cc90293880defa8c5eec
> compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
> syz repro:      https://syzkaller.appspot.com/x/repro.syz?x=12009983580000
> C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=145e1773580000
> 
> Downloadable assets:
> disk image: https://storage.googleapis.com/syzbot-assets/76ed17387ef5/disk-64d0b2eb.raw.xz
> vmlinux: https://storage.googleapis.com/syzbot-assets/1cb98baf26aa/vmlinux-64d0b2eb.xz
> kernel image: https://storage.googleapis.com/syzbot-assets/ed70458a0862/bzImage-64d0b2eb.xz
> 
> The issue was bisected by AI to:
> 
> commit 1b30e7551767cb95b3e49bb169c72bbd76b56e05
> Author: Yosry Ahmed <yosry@kernel.org>
> Date:   Tue Mar 3 00:34:02 2026 +0000
> 
>     KVM: nSVM: Triple fault if mapping VMCB12 fails on nested #VMEXIT
> 
> reasoning:      https://syzkaller.appspot.com/ai_job?id=56ebdc3b-0fef-47fc-964d-c4a28c3486b0
> 
> AI-generated root cause summary:
> kvm_requeue_exception() triggers WARN_ON_ONCE(kvm_is_exception_pending(vcpu))
> because cancel_injection (svm_cancel_injection -> svm_complete_interrupts)
> clears exception.pending, exception.injected, and exception_vmexit.pending via
> kvm_clear_exception_queue(), but does not clear KVM_REQ_TRIPLE_FAULT, which
> kvm_is_exception_pending() also checks. During nested VM-Exit on SVM,
> nested_svm_vmexit() can request KVM_REQ_TRIPLE_FAULT (if
> nested_svm_vmexit_update_vmcb12() or nested_svm_load_cr3() fails) and still
> queue a pending #DB when vmcb01->save.rflags has X86_EFLAGS_TF set

Nice.  That explains why nVMX doesn't hit this.  Needs a comment, but I think
this is what we want:

diff --git a/arch/x86/kvm/svm/nested.c b/arch/x86/kvm/svm/nested.c
index 81d768ec8241..d5470919919d 100644
--- a/arch/x86/kvm/svm/nested.c
+++ b/arch/x86/kvm/svm/nested.c
@@ -1459,7 +1459,8 @@ void nested_svm_vmexit(struct vcpu_svm *svm)
 	 * right now so that it an be accounted for before we execute
 	 * L1's next instruction.
 	 */
-	if (unlikely(vmcb01->save.rflags & X86_EFLAGS_TF))
+	if (unlikely(vmcb01->save.rflags & X86_EFLAGS_TF) &&
+	    !kvm_test_request(KVM_REQ_TRIPLE_FAULT, vcpu))
 		kvm_queue_exception(&(svm->vcpu), DB_VECTOR);

 	/*
