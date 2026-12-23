Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798036904;
	b=W5TUVLn2g8d5CTlCn03hAjxeQL0DwfkYOq/VPOQKh6etlwCaV5zx7iQGxpKHF4ebDAdD
	 mn7LI9OB9xSllvYRWeOg6hLvijJXbqs8cREbJ6+BueiZ4bKAFwzskWMNDY0SKJvU1brEO
	 BNFiqprRPXthpNu3FKt8G0GKal2TfPEdGpZ4QBWi6POX5n0PhmMxB2KQRti2Q10xazMG+
	 yUBjs2ML7gJQ3wT7hztfS3Wj1EUZWkHlJflSjCLcsA7LVWz6l4QWrFOYwa0PSWmCezCOm
	 /iynafeJvNOpPQGWt/79wKejHZhffju52t2nyn1HWx9PUPT95sR6SZhmk2v+fyZ6l2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798036904;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=FFiViGIgIZ08xUVVpmkWNjNFoQlAUbkg6tgstC5c3tA=;
	b=2TPkuoaQDmFpESFiUQenNwl+PSGl8OIyMbBojsz1ym42908+uQKNah8R/UYe+DjltGUv
	 D3iD6cYFkNXbhRdoo9BjFpDHL/7IuCfOT+nWWqfGedgu7kkBfZ0vgYpCJC4gMveGwVn4i
	 Oid545dceDb/St3S6/AiV0WvMf7/mpdgrhFOO9XezKK3C7CzsByOgqRiMGnKP4QGpFN5k
	 MSu+7dpWc9oX12Jicu8n34MIA+0oIvR0PKhHyRK9irh16GpdHc40vSt99PjCn3TJ29Ikh
	 jM0KuO4kRIzEb89Lg0yn5uETG6wUInxncsLy6UJdCnsFfDpoetRtrZ53exbCKhTuD6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.72
Received: from mail-oa2-f8.google.com (mail-oa2-f8.google.com [74.125.231.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C5B2606A31A
	for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 14:41:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C5B2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oa2-f8.google.com with SMTP id 586e51a60fabf-520a0ddf386so128755fac.1
        for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 06:41:43 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798036903; x=1798641703;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FFiViGIgIZ08xUVVpmkWNjNFoQlAUbkg6tgstC5c3tA=;
        b=GcOGbh8Sz7PVqfh0NDzZ+y8zEXNmvJkG5IxkDWSzbU0s7fLV5iptSkpY5k4u2ddxmO
         ZuEI40EbpRmS7qsDBKRdWq2FbtePxQWop6eJnEh0+ViFt1ndf+bZ3Db9aSlf4xquolpr
         ybJOd4SeLr04234BPPbPHqoeSYvNeAMjWnql+FkMsPjlscgWaC5cKuE5sF88PmsKjC0L
         Y+Eh65rNC/JBaGLTWYqcCQHxNM0RMhlrmMnvKXBqjlfW1hHWyV5Vq0CVQaQ+aDrwgM6U
         qDJg8gA3GXWsI86+jkfuSg26ADwL8SrJKA8d7BxLgfLKsayihGxZA1Id0T6LG6dRWPz/
         pXZQ==
X-Forwarded-Encrypted: i=1; AL+hErFaJaUtFl3sjJ+cUS3hIcRUspIYFI60Yp6QlE1HlBEROc/81EhfD3coSv1V/pra5B8+yfY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVJWykG8zBJ0xZ/0XJ/TVFSCcVuh75ffObPZKtkSLYeGQhr/Ac
	Im/SUF+IOQaKdxZD2yD+i7I/M/pIO1wE6mNMPGrBmJaMHCm0NrhpFUMV1NCLHN2d1B3DbY9GgK3
	/oB9NmLlcBNpOJ86HyS8TagZhF4KtxKeT79Av0VVeyxiDHXodeJOEgHpTSa8=
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:c126:b0:54c:d3dc:b544 with SMTP id
 5614622812f47-589a2d380fbmr4695385b6e.32.1798036902971; Wed, 23 Dec 2026
 06:41:42 -0800 (PST)
Date: Wed, 23 Dec 2026 06:41:42 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2bdda6.17e21be8.380889.04d1.GAE@google.com>
Subject: [syzbot] [kvm-x86?] WARNING in kvm_requeue_exception
From: syzbot <syzbot+cc90293880defa8c5eec@syzkaller.appspotmail.com>
To: bp@alien8.de, dave.hansen@linux.intel.com, hpa@zytor.com, 
	kvm@vger.kernel.org, linux-kernel@vger.kernel.org, mingo@redhat.com, 
	pbonzini@redhat.com, seanjc@google.com, syzkaller-bugs@googlegroups.com, 
	tglx@kernel.org, x86@kernel.org, yosry@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    64d0b2eb8742 Merge branch 'wait-tail-only'
git tree:       upstream
console+strace: https://syzkaller.appspot.com/x/log.txt?x=14009983580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=745ec80abea45127
dashboard link: https://syzkaller.appspot.com/bug?extid=cc90293880defa8c5eec
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
syz repro:      https://syzkaller.appspot.com/x/repro.syz?x=12009983580000
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=145e1773580000

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/76ed17387ef5/disk-64d0b2eb.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/1cb98baf26aa/vmlinux-64d0b2eb.xz
kernel image: https://storage.googleapis.com/syzbot-assets/ed70458a0862/bzImage-64d0b2eb.xz

The issue was bisected by AI to:

commit 1b30e7551767cb95b3e49bb169c72bbd76b56e05
Author: Yosry Ahmed <yosry@kernel.org>
Date:   Tue Mar 3 00:34:02 2026 +0000

    KVM: nSVM: Triple fault if mapping VMCB12 fails on nested #VMEXIT

reasoning:      https://syzkaller.appspot.com/ai_job?id=56ebdc3b-0fef-47fc-964d-c4a28c3486b0

AI-generated root cause summary:
kvm_requeue_exception() triggers WARN_ON_ONCE(kvm_is_exception_pending(vcpu))
because cancel_injection (svm_cancel_injection -> svm_complete_interrupts)
clears exception.pending, exception.injected, and exception_vmexit.pending via
kvm_clear_exception_queue(), but does not clear KVM_REQ_TRIPLE_FAULT, which
kvm_is_exception_pending() also checks. During nested VM-Exit on SVM,
nested_svm_vmexit() can request KVM_REQ_TRIPLE_FAULT (if
nested_svm_vmexit_update_vmcb12() or nested_svm_load_cr3() fails) and still
queue a pending #DB when vmcb01->save.rflags has X86_EFLAGS_TF set, returning
void. Neither kvm_check_and_inject_events() nor vcpu_enter_guest() checks
KVM_REQ_TRIPLE_FAULT before injecting that #DB into vmcb->control.event_inj, so
vcpu_enter_guest() subsequently catches KVM_REQ_TRIPLE_FAULT in
kvm_vcpu_exit_request() (or fails MMU reload), jumps to cancel_injection, and
hits the warning in kvm_requeue_exception().

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=cc90293880defa8c5eec

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+cc90293880defa8c5eec@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 1b30e7551767 ("KVM: nSVM: Triple fault if mapping VMCB12 fails on nested #VMEXIT")

------------[ cut here ]------------
kvm_is_exception_pending(vcpu)
WARNING: arch/x86/kvm/x86.c:562 at kvm_requeue_exception+0x1bf/0x280 arch/x86/kvm/x86.c:562, CPU#1: syz-executor412/5606
Modules linked in:
CPU: 1 UID: 0 PID: 5606 Comm: syz-executor412 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
RIP: 0010:kvm_requeue_exception+0x1bf/0x280 arch/x86/kvm/x86.c:562
Code: df e8 d5 67 fd 00 48 c7 03 00 00 00 00 5b 41 5c 41 5d 41 5e 41 5f 5d c3 cc cc cc cc cc e8 f9 24 85 00 eb 05 e8 f2 24 85 00 90 <0f> 0b 90 e9 fb fe ff ff 44 89 e1 80 e1 07 38 c1 0f 8c 6e fe ff ff
RSP: 0018:ffa00000036277c8 EFLAGS: 00010293
RAX: ffffffff81447928 RBX: ff11000078ee8000 RCX: ff1100002da54b80
RDX: 0000000000000000 RSI: 0000000000000400 RDI: 0000000000000000
RBP: 0000000000000000 R08: ff11000078ee803f R09: 1fe220000f1dd007
R10: dffffc0000000000 R11: ffe21c000f1dd008 R12: 0000000000000400
R13: dffffc0000000000 R14: 0000000000000001 R15: 0000000000000000
FS:  000055557ce15400(0000) GS:ff110001236e0000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 0000555e7a6afc48 CR3: 0000000029b4f000 CR4: 0000000000751ef0
PKRU: 55555554
Call Trace:
 <TASK>
 vcpu_enter_guest arch/x86/kvm/x86.c:8587 [inline]
 vcpu_run+0x4ef3/0x7b50 arch/x86/kvm/x86.c:8736
 kvm_arch_vcpu_ioctl_run+0xe83/0x18b0 arch/x86/kvm/x86.c:9076
 kvm_vcpu_ioctl+0xa61/0xfd0 virt/kvm/kvm_main.c:4596
 vfs_ioctl fs/ioctl.c:52 [inline]
 __do_sys_ioctl fs/ioctl.c:604 [inline]
 __se_sys_ioctl+0xfc/0x170 fs/ioctl.c:590
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7fb61861fd69
Code: c0 79 93 eb d5 48 8d 7c 1d 00 eb 99 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 d8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007ffe3b4c1428 EFLAGS: 00000246 ORIG_RAX: 0000000000000010
RAX: ffffffffffffffda RBX: 0000000000000005 RCX: 00007fb61861fd69
RDX: 0000000000000000 RSI: 000000000000ae80 RDI: 0000000000000005
RBP: 0000200000c00000 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
R13: 0000200000000880 R14: 0000000000000081 R15: 0000000001281003
 </TASK>


---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

syzbot will keep track of this issue. See:
https://goo.gl/tpsmEJ#status for how to communicate with syzbot.
For information about bisection process see: https://goo.gl/tpsmEJ#ai-bisection

If the report is already addressed, let syzbot know by replying with:
#syz fix: exact-commit-title

If you want to overwrite report's subsystems, reply with:
#syz set subsystems: new-subsystem
(See the list of subsystem names on the web dashboard)

If the report is a duplicate of another one, reply with:
#syz dup: exact-subject-of-another-report

If you want to undo deduplication, reply with:
#syz undup
