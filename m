Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798052984;
	b=afLTmtPL0wJsV7SId3/8KN6iCd+3Gk1wAx/ETezO7XwKzOE/RndLyLKwJc9f1c8KGmz9
	 gIaP/0owHvirya9NZZTBJn+LdBt9+8jC+WQF0TdVbZLUknoiBN9YfJgtKvrDzr5Tdq0Lb
	 oEjqEkuQ5PnqrwicC0Dsq/Hk3W0HRVDluH3A5LiRwwxHE1O20/2Os7we1VCYIGOowghHp
	 nrgLWmLjm598VvZ1LNhVE5PZfViwPwFVIiA+8Mu/uMDqAp2W7jHCdBKwYtiHaY9ESPnxn
	 b7Y/W9zSJdJFgatScIcyoWCa0sZyKrMaNJb5YDgjrL1Jw9jHXMi0Awb4HeX7mImhYgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798052984;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7jnJPUN3SFn1axZuPKPg9W+XDD6aP8PAYmfIMA1xuIg=;
	b=RJ5lDr7fgKCRI5hDMRLixFBP6ButKTZm89QO9/NvieyCd7f1yun8uaAYBlaEI/v6Fc1X
	 jS/yhjIIHrUcKtFcNn0Fot5xElYqgCWJRlCtAPuIGidJF9DZ+bLFCxHUw+p2ntOxiNpvG
	 YkS3aV6JEQG/jIsP0QwuV27daB7FoE9IGRxxnUdqcHCa7A9zAToeNShePvog3S9y2Yz5w
	 FMrNGw9w5qZSthQ5EhY1hay04JMZkt5VGKHhuWukNTbTASxHvnDuMIeQFxMnMB/oQ8nkV
	 ZW7+qnKQWRA5JfuNEDNnVVHxyaX7xVoH2tCrjbuw6k/xgZcYz7K38yaMUdH4v9n4VRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WmnaBrfj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C13B6606A31F
	for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 19:09:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WmnaBrfj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 987731F000DB
	for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 19:09:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798052984;
	bh=7jnJPUN3SFn1axZuPKPg9W+XDD6aP8PAYmfIMA1xuIg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=WmnaBrfjPL66jnnLHcBIpO4g240vEUfIHrocfd9SrSmXrSVt6L08OAH0YFJtPsq0A
	 OxwN8PoYWB+ujmkQ28onLPN7bb3HMXTWTGIUsL/uD50+9R95wFxav+VK00s1hRG0Lu
	 Je+sxvNTEWdDCIPNdRLsc94gUFOkRclffJOZqDDCk2P4BQHT4BVK/X2i07hQo/dUnV
	 DRUKColZs6AydXw+vL8rzyLFiYWy+cK8Uy8z6eSJtkBJUNqEdQq57krZxRsX21oqJc
	 cm9w/4Fcwl1DKdhQ/tGlIxWmaX5awgmGCqRakocAFlhwDdMkgoWJK7Ahy1ZifUXDgJ
	 /feMZ12cdqS0g==
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c55ca0025c1so352796266b.0
        for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 11:09:44 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG3FY1F39rc9xaw1eoh1rFFIdD6LsEyAEgstCa0l0riwDnrqDeZRVGd6hj0VwCxKAr0QIE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGyWwE0D9pqrEpRF/5FFawF65AfNBtJa4N49pPdLINUjNWJHdo
	yg1Qw6ZN7EUzVOAEgxhQx02d0X+Xk1A5N5ZOuVJVdqY1+6vdr5Xg3OPRuHUqZuEAayXuAPKKxD8
	Y65BPPg53SKSlhkuz7Yc02bo2fx8dRmQ=
X-Received: by 2002:a17:907:94cd:b0:c55:699d:1b19 with SMTP id
 a640c23a62f3a-c59ea80529emr548894666b.21.1798052983575; Wed, 23 Dec 2026
 11:09:43 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <6b2bdda6.17e21be8.380889.04d1.GAE@google.com> <ayvi1se3RJa6sm3_@seanjc-mac.roam.internal>
In-Reply-To: <ayvi1se3RJa6sm3_@seanjc-mac.roam.internal>
From: Yosry Ahmed <yosry@kernel.org>
Date: Wed, 23 Dec 2026 11:09:30 -0800
X-Gmail-Original-Message-ID: <CAO9r8zNG5Q4Kih18izR5h0zM0+C64umyQKUU-VGy_ifKtsXoXQ@mail.gmail.com>
X-Gm-Features: Aa3M54oXg9cCegSIxgUbA4sdAg2f0v3VnChwF90OKaHXmiXZouTALvvWHHroN9o
Message-ID: <CAO9r8zNG5Q4Kih18izR5h0zM0+C64umyQKUU-VGy_ifKtsXoXQ@mail.gmail.com>
Subject: Re: [syzbot] [kvm-x86?] WARNING in kvm_requeue_exception
To: Sean Christopherson <seanjc@google.com>
Cc: syzbot <syzbot+cc90293880defa8c5eec@syzkaller.appspotmail.com>, bp@alien8.de, 
	dave.hansen@linux.intel.com, hpa@zytor.com, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, mingo@redhat.com, pbonzini@redhat.com, 
	syzkaller-bugs@googlegroups.com, tglx@kernel.org, x86@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 7:03=E2=80=AFAM Sean Christopherson <seanjc@google.=
com> wrote:
>
> On Wed, Dec 23, 2026, syzbot wrote:
> > Hello,
> >
> > syzbot found the following issue on:
> >
> > HEAD commit:    64d0b2eb8742 Merge branch 'wait-tail-only'
> > git tree:       upstream
> > console+strace: https://syzkaller.appspot.com/x/log.txt?x=3D14009983580=
000
> > kernel config:  https://syzkaller.appspot.com/x/.config?x=3D745ec80abea=
45127
> > dashboard link: https://syzkaller.appspot.com/bug?extid=3Dcc90293880def=
a8c5eec
> > compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.=
1.8
> > syz repro:      https://syzkaller.appspot.com/x/repro.syz?x=3D120099835=
80000
> > C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=3D145e1773580=
000
> >
> > Downloadable assets:
> > disk image: https://storage.googleapis.com/syzbot-assets/76ed17387ef5/d=
isk-64d0b2eb.raw.xz
> > vmlinux: https://storage.googleapis.com/syzbot-assets/1cb98baf26aa/vmli=
nux-64d0b2eb.xz
> > kernel image: https://storage.googleapis.com/syzbot-assets/ed70458a0862=
/bzImage-64d0b2eb.xz
> >
> > The issue was bisected by AI to:
> >
> > commit 1b30e7551767cb95b3e49bb169c72bbd76b56e05
> > Author: Yosry Ahmed <yosry@kernel.org>
> > Date:   Tue Mar 3 00:34:02 2026 +0000
> >
> >     KVM: nSVM: Triple fault if mapping VMCB12 fails on nested #VMEXIT
> >
> > reasoning:      https://syzkaller.appspot.com/ai_job?id=3D56ebdc3b-0fef=
-47fc-964d-c4a28c3486b0
> >
> > AI-generated root cause summary:
> > kvm_requeue_exception() triggers WARN_ON_ONCE(kvm_is_exception_pending(=
vcpu))
> > because cancel_injection (svm_cancel_injection -> svm_complete_interrup=
ts)
> > clears exception.pending, exception.injected, and exception_vmexit.pend=
ing via
> > kvm_clear_exception_queue(), but does not clear KVM_REQ_TRIPLE_FAULT, w=
hich
> > kvm_is_exception_pending() also checks. During nested VM-Exit on SVM,
> > nested_svm_vmexit() can request KVM_REQ_TRIPLE_FAULT (if
> > nested_svm_vmexit_update_vmcb12() or nested_svm_load_cr3() fails) and s=
till
> > queue a pending #DB when vmcb01->save.rflags has X86_EFLAGS_TF set
>
> Nice.  That explains why nVMX doesn't hit this.  Needs a comment, but I t=
hink
> this is what we want:

Admittedly I didn't spend a lot of time analyzing this, but this feels
like fixing the symptom. I think there might be other ways to end up
with L1 events and a raised KVM_REQ_TRIPLE_FAULT. My LLM tells me
there are, but the scenarios are too complex for me to digest right
now (nested_vmx_abort() raising KVM_REQ_TRIPLE_FAULT and
kvm_check_and_inject_events() still handling an SMI/NMI?). Those won't
trip the WARN but it is still corrupting state after a shutdown is in
progress?

Why not prevent injecting events if there is a pending triple fault,
which is probably the right thing to do from an architectural
perspective?

Something like:

diff --git a/arch/x86/kvm/x86.c b/arch/x86/kvm/x86.c
index d99ba2cb239ea..dee44e5ec58b7 100644
--- a/arch/x86/kvm/x86.c
+++ b/arch/x86/kvm/x86.c
@@ -7654,6 +7654,16 @@ static int kvm_check_and_inject_events(struct
kvm_vcpu *vcpu,
        else
                r =3D 0;

+       /*
+        * Bail if a triple fault is pending, e.g. due to a failed nested
+        * VM-Exit.  vcpu_enter_guest() will abort VM-Entry anyway, and
+        * injecting events can corrupt vCPU state (e.g. enter SMM or deliv=
er
+        * exception payloads that cancel_injection won't undo) and trigger=
 a
+        * WARN in kvm_requeue_exception() when canceling injection.
+        */
+       if (kvm_test_request(KVM_REQ_TRIPLE_FAULT, vcpu))
+               return 0;
+
        /*
         * Re-inject exceptions and events *especially* if immediate entry+=
exit
         * to/from L2 is needed, as any event that has already been injecte=
d

>
> diff --git a/arch/x86/kvm/svm/nested.c b/arch/x86/kvm/svm/nested.c
> index 81d768ec8241..d5470919919d 100644
> --- a/arch/x86/kvm/svm/nested.c
> +++ b/arch/x86/kvm/svm/nested.c
> @@ -1459,7 +1459,8 @@ void nested_svm_vmexit(struct vcpu_svm *svm)
>          * right now so that it an be accounted for before we execute
>          * L1's next instruction.
>          */
> -       if (unlikely(vmcb01->save.rflags & X86_EFLAGS_TF))
> +       if (unlikely(vmcb01->save.rflags & X86_EFLAGS_TF) &&
> +           !kvm_test_request(KVM_REQ_TRIPLE_FAULT, vcpu))
>                 kvm_queue_exception(&(svm->vcpu), DB_VECTOR);
>
>         /*
