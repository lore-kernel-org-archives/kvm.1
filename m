Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.207
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646646;
	b=AsYN2EInRBlnY2zL1Bb9f5u73flXIon+ZaZ3hFIyekOMRkmYBpGoObRffo3RM+hRz7js
	 BdujQK5QimgpaQtimUAgUMB+Dxfcqo9bbvihGtVADHLWhNKI+NecdrTa7pgrfh8QC9T5C
	 MDZDX2cYBJYZj4OEehsyaqX2+zin+3BzpEM9lEuQb0F1f/CzdiuR/TtNohbhzs6wp6ZDM
	 jDwE/jWeUTH19G8l3viXqR/6SwaiOBuVu0yV8bSGWinc9iKPrH5ch2ddDySzC3yeQjE/P
	 XE6z6B3jIoXm09XADHrS9OL5OCR3MomPKV55GsS7AuuAQVHH8IfoDtxBD3JTFiPhyFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646646;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=TW8OwBIRMo3jHaDqZT3eXFPpQuZI8+27CGPU/w4UPSw=;
	b=fKlTRWPuph1j6mZthth1SO3KHx0dHzC4OJm/6if9Dxmg7H1mMKVAoEjxbC8q0Rc+p72O
	 L6dWYi1lHfBo7IZ5LD5xHNvfC1pg/z92iWo6zkaWxClX/IE6HSC3zWI63wQNqMVbl0GCf
	 m8Mf32vaP1I77A4H8K0jRvu5On98VoccRce4DppRfYlrHhZBnjiJJtPkgiCfvxJuAPy2z
	 KhYZ68OJYla0Zz3csNjtCAjwzXj6EDrqIRe9XDI83Y4vfrzQvwvdXeRlyY6yBGrnaM23R
	 r/C9GFLY1KdL58elY7j+f7RnadzpHqz1FSS5LERvKPs2ifh5TM8IBTOcrAwP3eqGO+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.207
Received: from mail-oi1-f207.google.com (mail-oi1-f207.google.com [209.85.167.207])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1405E606A326
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 12:30:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1405E606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f207.google.com with SMTP id 5614622812f47-4eb0b989f0eso3569889b6e.0
        for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 04:30:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796646645; x=1797251445;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TW8OwBIRMo3jHaDqZT3eXFPpQuZI8+27CGPU/w4UPSw=;
        b=wq2lMZ9pod1S5S5F/Z7MJeufaUMWQPeJxmcX4kAHqu9PUcV7/1m5Uxq4/rBoyQDn95
         OXvv+u2iH/gq6Oa+9K8assf2QgDfB3vSq/uqpu9ZoYRZjSM1F7Nq0v0eEh8jbNLq1yF2
         Cp+B89dTUYMl36p20Nnhy4KZ3x7aSwbm5vey/bgWuEWGN/Gn1/U+sEbZgGJKHGqef7GT
         KoGVielT58bql8GH/ZfLqsIJ9JiaRFrdNX/RCsMOtaASNnZqUN/Kioue0IixOsvYyGxw
         9Z4EWbNgyvVz08Gpz4iOoQjY24Q1mPatSNVHnyHhZ3E33MeiW0lZMvSme3q+I/+ReeXU
         mDSg==
X-Forwarded-Encrypted: i=1; AL+hErEiqxtwCZ1mq+u+bEPlte5Yebaa9BktKIle/mqZ2ID9nClmZ4N9/AI7JpFYHCOx1zdd3Nk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8InwkoI5O8rgme8FSzwsKo/tpMiWfaGdsEErcd5Xa+xvJ+oaII
	dP7n4HXHzwgrxvWsaNUe1zrplbuEM2k9DLy2+XA8ePBAqmMbFATWEmKm23mcG7q0JrOvVqnpHQl
	as8OxSF6GIThxPzaBNqmEXbfXCTQUGe/IOeDx1maPy657ch6R2Ncd1n475+I=
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:150d:b0:568:195a:3bb0 with SMTP id
 5614622812f47-57f07c436eamr8989630b6e.23.1796646645055; Mon, 07 Dec 2026
 04:30:45 -0800 (PST)
Date: Mon, 07 Dec 2026 04:30:45 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b16a6f5.fe9f304b.d2479.0198.GAE@google.com>
Subject: [syzbot] [kvm?] [kvm-x86?] WARNING in do_syscall_64 (2)
From: syzbot <syzbot+9163f51a35c2f0823135@syzkaller.appspotmail.com>
To: bp@alien8.de, dave.hansen@linux.intel.com, dwmw@amazon.co.uk, 
	hpa@zytor.com, kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	luto@kernel.org, mingo@redhat.com, pbonzini@redhat.com, seanjc@google.com, 
	syzkaller-bugs@googlegroups.com, tglx@kernel.org, x86@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    9437ee8b6cf6 Merge tag 'net-7.4-rc5' of git://git.kernel.o..
git tree:       upstream
console+strace: https://syzkaller.appspot.com/x/log.txt?x=16ffeb4d580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=a8bb47198c4ead1
dashboard link: https://syzkaller.appspot.com/bug?extid=9163f51a35c2f0823135
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
syz repro:      https://syzkaller.appspot.com/x/repro.syz?x=1285dbbe580000
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=137ae2bd580000

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/7b24e324ca74/disk-9437ee8b.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/3f8bb1e2fb2c/vmlinux-9437ee8b.xz
kernel image: https://storage.googleapis.com/syzbot-assets/88c2abc84445/bzImage-9437ee8b.xz

The issue was bisected by AI to:

commit bbe17c625d6843e9cdf14d81fbece1b0f0c3fb2f
Author: David Woodhouse <dwmw@amazon.co.uk>
Date:   Wed Jan 11 18:06:49 2023 +0000

    KVM: x86/xen: Fix potential deadlock in kvm_xen_update_runstate_guest()

reasoning:      https://syzkaller.appspot.com/ai_job?id=3ddc3aaa-2303-45a1-9faf-ca70dfe8b870

AI-generated root cause summary:
In arch/x86/kvm/xen.c, kvm_xen_update_runstate_guest() pairs
local_irq_save(flags) and read_trylock(&gpc1->lock) when atomic is true, but
releases the lock with read_unlock_irqrestore(&gpc1->lock, flags) on all exit
paths. On CONFIG_PREEMPT_RT=y kernels, rwlock_t is a sleeping rwbase_rt lock
whose read_unlock_irqrestore() only calls rt_read_unlock() and does not call
local_irq_restore(flags), leaving hardware IRQs disabled. When triggered via
ioctl(KVM_XEN_VCPU_SET_ATTR) with RUNSTATE_runnable, the syscall reaches
syscall_exit_to_user_mode_work() with IRQs still disabled, triggering the
warning.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=9163f51a35c2f0823135

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+9163f51a35c2f0823135@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: bbe17c625d68 ("KVM: x86/xen: Fix potential deadlock in kvm_xen_update_runstate_guest()")

------------[ cut here ]------------
syscall 16 left IRQs disabled
WARNING: ./include/linux/entry-common.h:292 at syscall_exit_to_user_mode_work include/linux/entry-common.h:292 [inline], CPU#1: syz-executor246/5621
WARNING: ./include/linux/entry-common.h:292 at syscall_exit_to_user_mode include/linux/entry-common.h:341 [inline], CPU#1: syz-executor246/5621
WARNING: ./include/linux/entry-common.h:292 at do_syscall_64+0x31b/0x540 arch/x86/entry/syscall_64.c:107, CPU#1: syz-executor246/5621
Modules linked in:
CPU: 1 UID: 0 PID: 5621 Comm: syz-executor246 Not tainted syzkaller #0 PREEMPT_{RT,(full)} 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/06/2026
RIP: 0010:syscall_exit_to_user_mode_work include/linux/entry-common.h:292 [inline]
RIP: 0010:syscall_exit_to_user_mode include/linux/entry-common.h:341 [inline]
RIP: 0010:do_syscall_64+0x31b/0x540 arch/x86/entry/syscall_64.c:107
Code: 85 53 fd ff ff 90 0f 0b 90 e9 4a fd ff ff 90 0f 0b 90 e9 58 fd ff ff 90 0f 0b 90 e9 69 fd ff ff 48 63 f0 48 8d 3d 35 99 5e 05 <67> 48 0f b9 3a e8 9b 40 57 f6 fb e9 6b fe ff ff 4c 89 f7 48 89 c6
RSP: 0018:ffffc90004af7ef0 EFLAGS: 00010046
RAX: 0000000000000010 RBX: ffffc90004af7ef0 RCX: 0000000000000093
RDX: 0000000000000000 RSI: 0000000000000010 RDI: ffffffff90d7ad00
RBP: ffffc90004af7f38 R08: 0000000000000000 R09: 0000000000000000
R10: dffffc0000000000 R11: ffffed10074ca00a R12: 0000000000000004
R13: ffff888039fa1f40 R14: ffffc90004af7f48 R15: 0000000000000004
FS:  0000555578203400(0000) GS:ffff8881247fb000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 000000000069a6c0 CR3: 0000000040752000 CR4: 00000000003526f0
Call Trace:
 <TASK>
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7fd290f985c9
Code: c0 79 93 eb d5 48 8d 7c 1d 00 eb 99 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 d8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007ffd90c4ae28 EFLAGS: 00000246 ORIG_RAX: 0000000000000010
RAX: 0000000000000000 RBX: 0000000000000000 RCX: 00007fd290f985c9
RDX: 0000200000000240 RSI: 000000004048aecb RDI: 0000000000000005
RBP: 0000000000000001 R08: 0000000000000006 R09: 0000000000000006
R10: 0000000000000006 R11: 0000000000000246 R12: 00007ffd90c4af98
R13: 431bde82d7b634db R14: 00007fd29102bc40 R15: 0000000000000002
 </TASK>
----------------
Code disassembly (best guess), 5 bytes skipped:
   0:	90                   	nop
   1:	0f 0b                	ud2
   3:	90                   	nop
   4:	e9 4a fd ff ff       	jmp    0xfffffd53
   9:	90                   	nop
   a:	0f 0b                	ud2
   c:	90                   	nop
   d:	e9 58 fd ff ff       	jmp    0xfffffd6a
  12:	90                   	nop
  13:	0f 0b                	ud2
  15:	90                   	nop
  16:	e9 69 fd ff ff       	jmp    0xfffffd84
  1b:	48 63 f0             	movslq %eax,%rsi
  1e:	48 8d 3d 35 99 5e 05 	lea    0x55e9935(%rip),%rdi        # 0x55e995a
* 25:	67 48 0f b9 3a       	ud1    (%edx),%rdi <-- trapping instruction
  2a:	e8 9b 40 57 f6       	call   0xf65740ca
  2f:	fb                   	sti
  30:	e9 6b fe ff ff       	jmp    0xfffffea0
  35:	4c 89 f7             	mov    %r14,%rdi
  38:	48 89 c6             	mov    %rax,%rsi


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
