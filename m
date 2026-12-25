Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=134.76.10.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798192086;
	b=J2106kNswW962WfuzsymRZ/zovw7pV039UJUjv+N41Svhwfib6ofLgvbFg9X9S4cwvN/
	 29+ccqTw76QRm2yjY/uPvhMH9P9ie/+5DETNKI/PJ4KeFqoggc6b+iZj5H3nQ1fb9V1Ku
	 SNycvBB9uflWxyRiQ23WvCEYiKDtCaCbiiLFNA3CU/V8Kb1gpZoUCqx2m0bt/CKRKmAFf
	 brp2up4f0CNuIBIF6GMqib/5j9ZgZNdOwOr1Sh77zTuf0lANcVBpuNoxRR0vQNqDv0X/f
	 YrJAGqYNZ8Qazz0lkS2v/FgHMsqov6SCXfNN/u8LfPx3hdGIX0jjTN2C7M5LbUQIzlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798192086;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-Virus-Scanned:X-Spam-Level;
	bh=FGtzMof5rDOdwZxuHzow6KQ7xFAotkXS/vfjr3Aw0hk=;
	b=gelRwcCs922IMmaFv8bs1CWPWPVGPh+5zRSdV41xy4wrpB5E1YH8Rl3BokRtf4ZIMkNV
	 NlpblRY53zx/5CjSZ8Iqr5oh3o3ZkaG91qvDi8fVWVmLLD+ysAPX/vd8akcUG2yd7HVcq
	 xaxib66Pl721qqZCYlkEtfGI32BdfWS2kwdqJ3zCKFWY7pbENw6ve30B5lziFcQrACU4o
	 RWEQalcEokAXg9wV1I4f++suabaVZET5eeHliSAB3U44TZuOyGUFROl7HNcKajEhbIJAm
	 6RlCIZ0EdZufZ3qbrUmuwuUz2vIqXdpTpMdpT781jvOnoVEHy7Yx62T/dNWHdE3xcJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cispa.de;
	spf=pass smtp.mailfrom=cispa.de;
	dkim=pass header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=a5Qmr6mx;
	arc=none smtp.remote-ip=134.76.10.21
Received: from mx-2023-1.gwdg.de (mx-2023-1.gwdg.de [134.76.10.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50082606A31F;
	Fri, 25 Dec 2026 09:48:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50082606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cispa.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cispa.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=a5Qmr6mx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=cispa.de;
	s=2023-rsa; h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:
	Date:Subject:CC:To:From:Sender:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=FGtzMof5rDOdwZxuHzow6KQ7xFAotkXS/vfjr3Aw0hk=; b=a5Qmr6mxpPuLzpVkRF+HVLeHXw
	z8wqdNdISogwPzAcy/twBIcNW+0dKYFE7IgLcooKIViMSBnIZNzjzxuTLuRpP6io7RmFww47cC7Fs
	8km1/Tt7jbckAg0oj/wdXRa7Kt3Q/K8KM5F6NoaR5HfZQ2bv1f/gR4uoZP12d08E39DBu0+fEdBkt
	XUIotovOhcOcZVl067logs4Y/wjjvEjFOoKJEDoowQ9QeOtclhHj8qDYUL9mlIVxYV3apKki170lq
	g/10yunIpAxRcx+kLVIAT99UoFwFv6YXfBupCX8eYZdBHDgjF3fF4GFKzTfHZQrSDQJaTbiP8lwe4
	MmE4UEAg==;
Received: from mailer.gwdg.de ([134.76.10.26]:39749)
	by mailer.gwdg.de with esmtp (GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xh1u6-009asa-3C;
	Fri, 25 Dec 2026 10:48:02 +0100
Received: from mbx19-gwd-01.um.gwdg.de ([10.108.142.50] helo=email.gwdg.de)
	by mailer.gwdg.de with esmtps (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256:secp384r1)
	(GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xh1u6-00000000MMF-3tBY;
	Fri, 25 Dec 2026 10:48:02 +0100
Received: from localhost (10.250.9.200) by mbx19-gwd-01.um.gwdg.de
 (10.108.142.50) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.58; Fri, 25 Dec
 2026 10:48:02 +0100
From: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
To: <seanjc@google.com>, <pbonzini@redhat.com>
CC: <kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-kselftest@vger.kernel.org>, <shuah@kernel.org>, <tglx@kernel.org>,
	<mingo@redhat.com>, <bp@alien8.de>, <dave.hansen@linux.intel.com>,
	<x86@kernel.org>, <hpa@zytor.com>, <amirmohammad.eftekhar@cispa.de>,
	<amirmohammadeftekhar@gmail.com>
Subject: [PATCH 0/3] KVM: nVMX: Fix nested PML-full when KVM emulates L2's write
Date: Fri, 25 Dec 2026 10:47:48 +0100
Message-ID: <20261225094751.4022948-1-amirmohammad.eftekhar@cispa.de>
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
X-ClientProxiedBy: MBX19-FMZ-05.um.gwdg.de (10.108.142.64) To
 mbx19-gwd-01.um.gwdg.de (10.108.142.50)
X-Virus-Scanned: (clean) by clamav
X-Spam-Level: -

Hi,

L2 can trigger the WARN in nested_ept_inject_page_fault() that checks that
a nested PML-full exit comes from an EPT violation (23ffe4bbf807).  It
does if the CPU does the write, but KVM also logs to L1's PML buffer when
it writes to memory on behalf of L2, and then the last exit was something
else.

It doesn't take an unusual L1.  Xen leaves port 0x80 open to its guests
and uses PML when it live migrates them.  With Debian 13's Xen 4.20 as L1,
a PVH guest that reads port 0x80 into its memory with INSB triggers the
WARN when it's migrated, 3 out of 3 times.  With a plain store instead of
the INSB, or without the migration, it doesn't.

Patch 1 fixes that.  The exit that L1 gets was already the right one, it
only got a stray bit in the exit qualification.

Patch 2 fixes something I found while testing patch 1.  The "PML buffer is
full" flag lives in the vCPU, and not every caller of the page walker ends
up injecting the fault that would clear it.  If one doesn't, there's
another WARN, or L1 gets a PML-full exit where it should get an EPT
violation.  The patch moves the flag into struct x86_exception, where the
rest of the fault is.

Patch 3 is a selftest for both.

Tested on an i7-1355U.  The selftest fails 3/3 without the fixes and
passes 3/3 with them.  The other x86 selftests and the VMX tests in
kvm-unit-tests, the latter also with ept=0, give the same results as
before.  With the fixes, migrating the Xen guest doesn't trigger the WARN
any more (3/3).

Thanks,
Amirmohammad

Amirmohammad Eftekhar (3):
  KVM: nVMX: Don't WARN if emulating a write for L2 fills L1's PML
    buffer
  KVM: nVMX: Track a full PML buffer in the page fault, not in the vCPU
  KVM: selftests: Test nested PML when KVM emulates L2's write

 arch/x86/kvm/kvm_emulate.h                    |   1 +
 arch/x86/kvm/mmu/paging_tmpl.h                |   6 +-
 arch/x86/kvm/vmx/nested.c                     |  38 ++--
 arch/x86/kvm/vmx/vmx.h                        |   1 -
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 .../selftests/kvm/x86/vmx_nested_pml_test.c   | 187 ++++++++++++++++++
 6 files changed, 212 insertions(+), 22 deletions(-)
 create mode 100644 tools/testing/selftests/kvm/x86/vmx_nested_pml_test.c


base-commit: 692aec42b44998269c8c70b6160b127308bc9114
-- 
2.34.1

