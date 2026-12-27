Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.252
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798340595;
	b=1GIFup6eYRbFO8KDeIPLJ0ypXRfzFd5gVn/++QYak6khRAkMlJftDRq0P7x4IlyKeG21
	 DcqWvbHr+voaPz8DnLRsuHz/xxpb+ZbA2/3P9CBTagj41D2YXGJGj73XaaXbk5Bluo5cm
	 ywUmIPARivMA8FiDS6PVk1HTD5M3diYpy+lLxNVI0nlNQwpEVtbTwa7HxQ6S5AG72KApd
	 1DjmHa4iL2hbybvgu8F7kUD6NZj3WC/038mSo7rfeYNCWuMkejjoRkLxpDIsKWAUQCPpf
	 aSj3AdmbPZT3WEzzUPuFuxF0XP+rCCBUyC7qlRKpwEJiT5dfk2xaEW9pcJfO1tCzd4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798340595;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=RXc/jvtaX9jUe6t7PTugXMkxFQHehBffXdiDXE+mRKw=;
	b=YPzh3N3/EHxKnLvhllNOa20ZD9Gn7iYwWtzuc6rMAvEAouKl67mJY8vlYTfwJaS/fDxZ
	 9nMoYQfR0AqSPkzaxQ+IRjTce2FV0JMuO7uu0cBaWubPS12zX30/9YDiaiyEt1A+wxID0
	 P5fA52eDJPBfbbi2OKRiSMnQNGbwr36dPkCiIy5rs46Rh2aazYsxS9S/JA8sQyAn57ZCH
	 5X6CY0rec+FFyLEpeF0d4TZ5JLemhiQZ7TwTTI8EIpCEY32xzFgXD0y6eao2hzETYOZBl
	 N1i1Cjncg+4okQdA/oZmRLrqnOcmh31fvvxGHw0WAIPFvASHvY0G66iu85RmNs4xUeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=itczp+WG;
	arc=none smtp.remote-ip=162.62.57.252
Received: from out162-62-57-252.mail.qq.com (out162-62-57-252.mail.qq.com [162.62.57.252])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E65B606A31A
	for <kvm@vger.kernel.org>; Sun, 27 Dec 2026 03:03:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E65B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=itczp+WG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798340583; bh=RXc/jvtaX9jUe6t7PTugXMkxFQHehBffXdiDXE+mRKw=;
	h=From:To:Cc:Subject:Date;
	b=itczp+WG/ewZc8q5WvhG+yL3FAwzFiVjNFavsZiHOZFhaSB9bR1dcLlpgBN4yCgt4
	 JW2aMLIBfV8r76WABhtKgXVZLlPcdHRJrTOXtV+DDqk1jkGZnIMh3dKujm7BYgRQ+i
	 ja2RLQ3JUJeHNK+1rN/rxGAYubimlqw2zyXMUSOw=
Received: from localhost.localdomain ([14.22.11.163])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id B5B16FA; Sun, 27 Dec 2026 11:02:53 +0800
X-QQ-mid: xmsmtpt1798340573t2b4u3n62
Message-ID: <tencent_A450AC67B7988B2CC9288F6683A39AF7690A@qq.com>
X-QQ-XMAILINFO: OBlHcmIAkWj95tCcdPomfbfRwvTdAxO3NGfuAcrv46r2mZPYayCifV7D7ZpEuz
	 scpSufzC2qGmt3d/6qHKHuwxExhtpl+y8l7kg7u+pCeL24h4IVGqqXbqkERR5z2pEgcWc3xjQ+3c
	 nNK3Jt8YBIZcZuvZMsTt9A7FQenfgkHLy3aVjxINtqhIz1gUE7/4nORG3lNE2wssBeAYDUX9t0jz
	 l0YeXecNKquyYMh4OuYSj67fXHvlhnfioP/Dh/d2td99y1PaiRNsMfVb1ND/k/37CBgBbEKA5wbr
	 b5rFTxcNbDU273LiUaSBXK6t/YVhuWyF7CF9Sdxb91a+SRr0mJjgXjhRGIU2d0PK25oNe3sj3p5O
	 6KwzcO65wJhyyf2j5IwKFZYWjBhgrw4+W3AMVajPIeDD1m8NdfgTMnm38pt02p7YMUX51jV7fK2Z
	 jaemnZhclfelNaiom63PqhIDOh6G6Cv2M1EjfcR6zaIO+rN9TZIwOFgTY+cjnVyftMjNuzGd0ITR
	 mylgQbcbvSWibMiOG1QySuc28Kuwc8wwwDeufGZnQijUy3y8HWddjOTtsRUUufDJFZblMjuWjnfq
	 2S/yLxNRceq2/g6IpaRoflCm7eb8q9i9iX/XmmCJGo9+m1PaT9A02uayGbjYwqLurvCLlc76Cnom
	 +QfmaEelHvM7Py2+RzcOvySZbCwqQBQxfqxEbUJzBcyTSWllCGZDehgstltLCjQsoSW3qDI7dZBk
	 KABSA3rrBc2HT0UhTyO5w/iEIc+4LSechTDGTRj7wwsl3MYDcA9wM4TAIGZsvw+NRyDQ3RrMxWXf
	 kz17N/VD6Kzm84Axgn3VSyb0asCl310YQ7Hd2PiboGCkCh45S8bZUwkHuPAbEV8akVRs9Oc6tmBA
	 quO/4o+mPU7ea6D75D+mpGSDglYjaOXLViujuB7lqFD9i7+FooTqoa3C86JQCME7gXLO49mLNygB
	 edJfJD0gl/Ctuk+BTRXechmLNNLnrARJXNvUpNCaqJKKgXV1OZlxKnbk0yFYjifNgOweAuopPUx6
	 f+GrwgkK+djqGLB/1bFKdzBawZL6FpxEeLF2YOfyNFrJQWlbUFK3q3wMXtQJtd4uH2hDIM7jXLyO
	 nApYv0j1ltRn/IIk4hsPBctBpQwPzLDO3afrmRguOt8yl9N1s=
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: xin guo <459498995@qq.com>
To: qemu-devel@nongnu.org
Cc: pbonzini@redhat.com,
	mtosatti@redhat.com,
	kvm@vger.kernel.org,
	459498995@qq.com
Subject: [PATCH] target/i386/kvm: Set HV_PERF_MONITOR_AVAILABLE when vPMU is enabled
Date: Sun, 27 Dec 2026 11:02:51 +0800
X-OQ-MSGID: <20261227030251.2362607-1-459498995@qq.com>
X-Mailer: git-send-email 2.43.7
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

When vPMU is available, set HV_PERF_MONITOR_AVAILABLE (CPUID
0x40000003 EDX[2]) in the Hyper-V features leaf.
Windows HAL checks this bit to select the hardware PMU profile source
over DefaultProfileInterface.

Signed-off-by: xin guo <459498995@qq.com>
---
 target/i386/kvm/kvm.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/target/i386/kvm/kvm.c b/target/i386/kvm/kvm.c
index 302621f30a..46a945d1e4 100644
--- a/target/i386/kvm/kvm.c
+++ b/target/i386/kvm/kvm.c
@@ -1614,6 +1614,9 @@ static int hyperv_fill_cpuids(CPUState *cs,
 
     /* Not exposed by KVM but needed to make CPU hotplug in Windows work */
     c->edx |= HV_CPU_DYNAMIC_PARTITIONING_AVAILABLE;
+    if (cpu->enable_pmu) {
+        c->edx |= HV_PERF_MONITOR_AVAILABLE;
+    }
 
     c = &cpuid_ent[cpuid_i++];
     c->function = HV_CPUID_ENLIGHTMENT_INFO;
-- 
2.43.7

