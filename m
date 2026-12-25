Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=134.76.10.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798191715;
	b=izDejrkhqyxwvD9WMjvlwjRmebJzCLe/Iyh3WmBNKXkDTj05DhuKF/JhQEwGQUAOwYJW
	 uXCu3It8VCYK+mULXbMcU4XhMpKUh0bLbAuuOWN3NVmh7548QGzR83smMU2W5HOioDiAV
	 eK5xEjSF2+IVWJzUD9f7AI5UQpyMvV5oq18TefzgJPUqAPif375uzaJARHpcI2xAcirYf
	 kZo3rZubSN85qFy66c7iydhpN/mUKCYuUOvdZvsnukhBEKnCanbaQet/Pr7VsPq7EXeDH
	 AUC5Lq/fZznT/lw8k7UeKtx8Pxgje2MycZixTzTr5FaronM4wYEYKh+IrRen0FV1Cdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798191715;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-Virus-Scanned:X-Spam-Level;
	bh=IpVdgJ5ErbNzExctp6ak5hmv/c5txQMvEBLmAAZmj+o=;
	b=mbXvC7gfU778D7dCoM8MyaCkY0rP+jWXzXq3kkt6Lk084ZKch3m5aZ5AfBXyjksoUHod
	 RswN1S04zvuf8Mkm602ami8kM8n8ZUjhwqfLkrFPlLprpX2y0cP84t1GOO+vZY383CWJz
	 KyKOX+BUDeRG9bS7xbU/I5BS3rPX4fHPA3ty5UHF2+H/BpWafVe7Q1GFgHHhpmLm+q6Hb
	 Y4FwU59jU2aFcbXpYpDn6bVc8nej1J3Ftn5O7Er6svGB3TPbMg0aXZZM9sKVa13WPuObM
	 zxKTCm+o9Nt/6YfaduhJSYoAVEkK55r6naslc+6hPLgClozsS+ZNK3XSZUtKbi6GDLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cispa.de;
	spf=pass smtp.mailfrom=cispa.de;
	dkim=pass header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=Ulm+EKP1;
	arc=none smtp.remote-ip=134.76.10.21
Received: from mx-2023-1.gwdg.de (mx-2023-1.gwdg.de [134.76.10.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C931B606A320;
	Fri, 25 Dec 2026 09:41:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C931B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cispa.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cispa.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=Ulm+EKP1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=cispa.de;
	s=2023-rsa; h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:
	Date:Subject:CC:To:From:Sender:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=IpVdgJ5ErbNzExctp6ak5hmv/c5txQMvEBLmAAZmj+o=; b=Ulm+EKP1wtyznHZ2XYRGXcv23s
	o7m3V1YYWZlpMToinmWwUoXoa/7bgGVx0j9Dy9LWH+TMGEQnf0u0OQU9p0ZPkRVZE69YSpDK1QbWv
	u+Ts6WvOI4D/xvH0wP+8W9oIKSFd0+oi8zq2CVqlCgOdg7U9XtH55LnDbR3we8lZcAJ8dLwrQn8rl
	w8viEtYHnoC8s+VkrbFQeJdsrdHy+HiJF7Q+e843rgnndf0rf82EMsLyLsAVsXoUuEvJKra082su+
	TiMVy1+Eyjz9jofiSbh58Rt3BufGOYSCfcZuYObIvo01TmFSE1l1LSRqlEPKMi8qV+8KCRXE1IN6y
	RSAEHNpA==;
Received: from mailer.gwdg.de ([134.76.10.26]:42658)
	by mailer.gwdg.de with esmtp (GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xh1ny-009apA-2o;
	Fri, 25 Dec 2026 10:41:42 +0100
Received: from mbx19-gwd-01.um.gwdg.de ([10.108.142.50] helo=email.gwdg.de)
	by mailer.gwdg.de with esmtps (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256:secp384r1)
	(GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xh1ny-00000000LWV-3Py5;
	Fri, 25 Dec 2026 10:41:42 +0100
Received: from localhost (10.250.9.200) by mbx19-gwd-01.um.gwdg.de
 (10.108.142.50) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Fri, 25 Dec
 2026 10:41:36 +0100
From: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
To: <seanjc@google.com>, <pbonzini@redhat.com>
CC: <kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-kselftest@vger.kernel.org>, <shuah@kernel.org>, <tglx@kernel.org>,
	<mingo@redhat.com>, <bp@alien8.de>, <dave.hansen@linux.intel.com>,
	<x86@kernel.org>, <hpa@zytor.com>, <amirmohammad.eftekhar@cispa.de>,
	<amirmohammadeftekhar@gmail.com>
Subject: [PATCH 0/3] KVM: nVMX: Don't lose INT1 and MTF events injected by L1
Date: Fri, 25 Dec 2026 10:41:20 +0100
Message-ID: <20261225094123.4018057-1-amirmohammad.eftekhar@cispa.de>
X-Mailer: git-send-email 2.34.1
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
Content-Type: text/plain
X-ClientProxiedBy: mbx19-fmz-01.um.gwdg.de (10.108.142.52) To
 mbx19-gwd-01.um.gwdg.de (10.108.142.50)
X-Virus-Scanned: (clean) by clamav
X-Spam-Level: -

Hi,

When KVM can't deliver an event on the first attempt, it takes the event
out of the VMCS and queues it again.  __vmx_complete_interrupts() does
that for all event types except for two, INT1 (privileged software
exception) and pending MTF ("other event").  KVM never injects those
itself, but L1 can inject them into L2, and then they are lost if

 - VM-Enter is canceled, e.g. because of a signal, or

 - in case of INT1, its delivery runs into an EPT violation that KVM has to
   fix, e.g. because L2's IDT isn't mapped yet.

L2 simply keeps running in both cases, and L1 has no way to tell.  With a
signal every 20us or so, about 5% of 300,000 MTF exits got lost.

I haven't seen this with a real hypervisor.  An L1 that runs KVM isn't
affected, as it never injects either of the two.

Patch 1 fixes MTF, patch 2 INT1, and patch 3 adds a selftest.  Patch 2
needs a new flag in struct kvm_queued_exception, since INT1 and any other
#DB have the same vector, but have to be reinjected differently.  I didn't
add the flag to KVM_{G,S}ET_VCPU_EVENTS.  The instruction length isn't in
there either, so INT3 and INTO already have the same gap.

Tested on an i7-1355U.  Without the fixes the selftest fails 3/3, both for
MTF and for INT1.  With them it passes 3/3, and the other x86 selftests
and the VMX tests in kvm-unit-tests give the same results as before.  Note
that the selftest needs to run on bare metal.  In a VM it depends on the
KVM below, which loses the same events if it isn't fixed.

Thanks,
Amirmohammad

Amirmohammad Eftekhar (3):
  KVM: nVMX: Don't lose a pending MTF VM-Exit if VM-Enter is canceled
  KVM: VMX: Reinject INT1, a.k.a. ICEBP, instead of dropping it
  KVM: selftests: Test events that KVM only injects on behalf of L1

 arch/x86/include/asm/kvm_host.h               |   1 +
 arch/x86/kvm/vmx/nested.c                     |   7 +-
 arch/x86/kvm/vmx/vmx.c                        |  19 +-
 arch/x86/kvm/x86.c                            |   3 +
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 tools/testing/selftests/kvm/include/x86/vmx.h |   9 +
 .../kvm/x86/vmx_nested_event_reinject_test.c  | 203 ++++++++++++++++++
 7 files changed, 240 insertions(+), 3 deletions(-)
 create mode 100644 tools/testing/selftests/kvm/x86/vmx_nested_event_reinject_test.c


base-commit: 692aec42b44998269c8c70b6160b127308bc9114
-- 
2.34.1

