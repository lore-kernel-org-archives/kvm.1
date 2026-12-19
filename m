Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=134.76.10.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695166;
	b=iR89DycMuR8k+eFnqtjJxuHO0a9P29doaPznvM65IZws8nTSTVqn+Ddbmf1LXiYiodzV
	 xTd+KilwK3273AwbqiHBZpBX6eNLlW7do93dlQrODo89Ae95Lpon4kuBmwH33yvaxkdU9
	 en5fpr71FzMP5os0UZ1zpx84O41wyz8Mdb9TSpPeDhT7mSaeh1EuyiZIIxkUrbxHk//lA
	 fn/QvynyMXWfmBRMdoxQFw9n6/a6tpVuSAa37+koxyeI9dbp7PA77hpUfXwIXFZr6PGG0
	 /gRGMmLHvVZOMPS8BlcWTcZIfuScJ/DWpZK2YjydDtfEKdsPTdO27uShsYgyArzYnIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695166;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-Virus-Scanned:X-Spam-Level;
	bh=2R6wxRgVgvsRCk2UErbzqy/GPAui4RjVyIpbaR4pXiU=;
	b=aOWnxoXavkscGkesQKy25k5bmeF1OWHc1t/9V+cXQQbkqkCK7TE56qrvFvAQqLEKjF9Q
	 o7gZuqG4HFaY7mL6lOMEj+LV+Q75F4lPM5BJUR7bDNEHZvsIjzspSXHaifPP0PVbuzFuE
	 lXDvPr8bPQP/rW1b2GN4LDF7cY7r839DLp38Yzm60BxUquUdXqZef3qMO+3+FPYnigYq+
	 SDUIsT+PMhBtNVeVsWrMFAXp1lV4rLKDstgISa/Zqc8mE4SozoQO3SAYhggJ5p8/g+OR6
	 XQMGtbHQfXg23wSH6NwBRCytur0wfkkPDphVe7AXUEpQGGJunoMXowsdEbi7wK64/Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cispa.de;
	spf=pass smtp.mailfrom=cispa.de;
	dkim=pass header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b="qG/iDuFd";
	arc=none smtp.remote-ip=134.76.10.21
Received: from mx-2023-1.gwdg.de (mx-2023-1.gwdg.de [134.76.10.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AD11606A33B;
	Sat, 19 Dec 2026 15:46:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AD11606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cispa.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cispa.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=qG/iDuFd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=cispa.de;
	s=2023-rsa; h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:
	Date:Subject:CC:To:From:Sender:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=2R6wxRgVgvsRCk2UErbzqy/GPAui4RjVyIpbaR4pXiU=; b=qG/iDuFdHnNSxFrcXYwuq96wyT
	VH1Qqf8wYOAFBfoKNVPEJ04rOOPMdvoAdzgowi4gpNxioOO5uYxYHJlhLy6hSDfdHmMuzZhbTAFSz
	FShjhthNAChIp5M4gF+2RfdSGITedRG36GMw+evvfjSqYQYxPoUJnQlINGoh6lhz4UiqBTCc6L7hZ
	Ph9CAQe8Pnu2CnZKGTZOj1vYNG3Be1BGSlBRLlmF5PTAr5+DYlDeMDlJIOmhqUDYpy6T5hkAILUwl
	uxcgMQBKamnYYb8PI5X/gI9Oet/5LcMiO7ZbwXJXE31dOu6sBcfWZ9+v7zRkWybgBvkCOyHsif1yt
	VZ4MbDRA==;
Received: from mailer.gwdg.de ([134.76.10.26]:55810)
	by mailer.gwdg.de with esmtp (GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xewdI-007ZDd-2L;
	Sat, 19 Dec 2026 16:46:04 +0100
Received: from mbx19-gwd-01.um.gwdg.de ([10.108.142.50] helo=email.gwdg.de)
	by mailer.gwdg.de with esmtps (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256:secp384r1)
	(GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xewdI-000000002Bg-2jqs;
	Sat, 19 Dec 2026 16:46:04 +0100
Received: from localhost (10.250.9.200) by mbx19-gwd-01.um.gwdg.de
 (10.108.142.50) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sat, 19 Dec
 2026 16:46:04 +0100
From: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
To: <seanjc@google.com>, <pbonzini@redhat.com>
CC: <kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>, <tglx@kernel.org>,
	<mingo@redhat.com>, <bp@alien8.de>, <dave.hansen@linux.intel.com>,
	<x86@kernel.org>, <hpa@zytor.com>, <shuah@kernel.org>,
	<linux-kselftest@vger.kernel.org>, <amirmohammad.eftekhar@cispa.de>,
	<amirmohammadeftekhar@gmail.com>
Subject: [PATCH 0/2] KVM: x86: Don't process INIT/SIPI in KVM_GET_MP_STATE while userspace I/O is pending
Date: Sat, 19 Dec 2026 16:45:52 +0100
Message-ID: <20261219154554.4082373-1-amirmohammad.eftekhar@cispa.de>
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

KVM_GET_MP_STATE calls kvm_apic_accept_events().  With an INIT or SIPI
pending while the vCPU is in guest mode, that goes into
kvm_check_nested_events() and can synthesize a nested VM-Exit.  VMMs call
KVM_GET_MP_STATE whenever they sync registers.  QEMU's vmport and
kvmvapic port handlers do that, and they can run on a KVM_EXIT_IO while
an L2 instruction is still waiting for userspace to complete it.  The
completion then runs on the next KVM_RUN, after the nested VM-Exit, so
it runs against L1:

 - complete_emulated_pio() (string I/O) replays L2's emulation context
   with EMULTYPE_NO_DECODE.  The data is written through L1's MMU at
   L2's linear address, and L1's RIP and RFLAGS are set to L2's next
   instruction and L2's RFLAGS.  L1 never sees the VM-Exit and runs L2's
   code in VMX root mode.
 - complete_fast_pio_in() only checks the linear RIP.  If it happens to
   match, it writes the data into L1's RAX and skips L1's RIP.

Patch 1 skips event processing in KVM_GET_MP_STATE while a userspace
completion is pending.  KVM_RUN handles the events right after the
completion anyway, and a latched INIT is still visible through
KVM_GET_VCPU_EVENTS.  Patch 2 is a selftest.  L2's REP INSL exits to
userspace, another vCPU sends an INIT, and userspace calls
KVM_GET_MP_STATE before it completes the I/O.  Without patch 1, L2's
next instruction runs in L1's context.  With it, the INSL completes in
L2 and L1 gets the INIT VM-Exit.

I tested on v7.3.9 on an i7-1355U: the selftest fails without patch 1
and passes with it.  A small test VMM that calls the same getters as
QEMU on a REP INSD exit from L2 shows it too.  Without patch 1, L2's data
lands in L1's page and L1 continues at L2's next instruction.  With
patch 1, the result is the same as without the getters.  state_test,
smm_test, sync_regs_test, userspace_io_test and nested_exceptions_test
pass, and the kvm-unit-tests vmx results don't change.  I haven't
checked whether nSVM has the same problem.

Thanks,
Amirmohammad

Amirmohammad Eftekhar (2):
  KVM: x86: Don't process INIT/SIPI in KVM_GET_MP_STATE while userspace I/O is pending
  KVM: selftests: Test KVM_GET_MP_STATE with an L2 I/O completion pending
