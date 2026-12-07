Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618028;
	b=Qq5aCDRUSDjcV+dXwsC+KsHu0ids7Pszbmtb3JIHnV/5ZqJQsVxTYwZyJM6U2NByjVrg
	 qHGloKjAjd0P0CZQDrSsF4zMsp4jBkguq6ITcx3Ay10+WTHpkc+5u5lPkswCclkvNkR9Y
	 et+a/tIJ7mqEwp3YlXCqYfZh93IS5rAHAJYRKCmDFu9MdjZZrdGUMnEgYYPFlUIpuBr8m
	 RNzosB1gDB6CGXIeS6rGyTfV3S6dbAsUKtY7ju3VDMSwxpZ6u80XfTwMXxPWAobO9juEk
	 DYdY84UMKi/rGued8uzsEdmVptUzpFVm7uaXKFkkGQ/x4XahsN4DBiOs71u1XUekp1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618028;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:
	 Content-Type;
	bh=KRzdfTGOV+IRtkMfvq1a8RzST/ajGiMSjTIeAI9+B54=;
	b=Z0j4YB413tmd9rdGigvhFsKX7Kuz/sQTcVgeqL/ax4Ia0DMgKkOfM85K7pJPOsbErimj
	 gQ1zgVHHdcznAQ1Di3802jWXYOKahpKXmaKFect9o4VdfSMd1P6KANry52FueOLT04J1+
	 LEVskKl/MOFN9vAPjW2p/WGsyMIEzk5eVRCeb67nI+UWIdL2xirHxchl6iXKQMNw6NjaD
	 /76vvJWFYXGVWuXM+r7uTeP44XIzaIq8mzFPpl9Bj6dvSvicp5B+VR+CrMRruHuvieCtS
	 DKkJozLxEfP3rHElfHZrGby7L0R9v6Sbd4vYb6QD+RM9ZODQYopRybTkWwQNo88Do7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.70
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16AEE606A692
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 04:33:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16AEE606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-862b952fb06so2080256a34.0
        for <kvm@vger.kernel.org>; Sun, 06 Dec 2026 20:33:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618027; x=1797222827;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KRzdfTGOV+IRtkMfvq1a8RzST/ajGiMSjTIeAI9+B54=;
        b=yA0Fs6om2IDZY3tu5s3WnGsE0TXsiYKwaDjkOqVPl+jQ3kSvGEld0lffVgmTApynm2
         dYVu8O/y6PbJHQDOA7rdbxVKtWCR2tFhF3UKP/2Ao9JUJ//P1NqL+L34uYr+uqvUYdnP
         iTzGUbuq7gnLtoAxbeKUPyR8L6Ohz4mFumTqznMmVTw0ouesgi0QjzjTrI4n8RIR8V4x
         /QUcry1Gvb+8qHQ9v6LbM/ekL7WGihCzZh/AAPUXicg8QFj6TFdxcyWFuXdobzaPCTK5
         ISMjAz+VdXxjQunKHAMte+iLvp2bAVggzHXK1OklTjbkWlI3/6UOPC4BFYGs5BvzWIVo
         CZsw==
X-Gm-Message-State: APuU4Z9uOjGnYgXnoVlHK4+erJSQzhYU9QDre0/Ge2Irn5XOBFBDxvfZ
	zBJ9UNyzF/QbTK0lLiOmKAFgC2DElZ2MhhhhM3OkknPDp+0XGpDOxB9VTD0KUzp49RYAeABpqtB
	uINPVBP8pn3cgJ3XgU2XCGBHJeyEmxqbABqmdlNDSur7tG025cWwkiYyKBao=
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:bd1:b0:567:cbf5:bb96 with SMTP id
 5614622812f47-57f207be077mr7107101b6e.44.1796618027288; Sun, 06 Dec 2026
 20:33:47 -0800 (PST)
Date: Sun, 06 Dec 2026 20:33:47 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b16372b.7375a9b9.1d867b.1108.GAE@google.com>
Subject: [syzbot] Monthly kvm report (Dec 2026)
From: syzbot <syzbot+listb15383405e1ea2e0fd5e@syzkaller.appspotmail.com>
To: kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello kvm maintainers/developers,

This is a 31-day syzbot report for the kvm subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/kvm

During the period, 0 new issues were detected and 0 were fixed.
In total, 7 issues are still open and 72 have already been fixed.
There is also 1 low-priority issue.

Some of the still happening issues:

Ref Crashes Repro Title
<1> 4428    Yes   WARNING in __kvm_gpc_refresh (3)
                  https://syzkaller.appspot.com/bug?extid=cde12433b6c56f55d9ed
<2> 48      Yes   BUG: sleeping function called from invalid context in kvm_mmu_notifier_invalidate_range_start
                  https://syzkaller.appspot.com/bug?extid=c3178b6b512446632bac
<3> 22      Yes   BUG: sleeping function called from invalid context in kvm_xen_set_evtchn_fast (2)
                  https://syzkaller.appspot.com/bug?extid=e42793f1299e53beb2ee

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
