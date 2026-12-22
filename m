Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797931813;
	b=ol050gPyzgPYJThImbAMrHdB0Kzc+QwnFC/1FXcuaP03rbDBkdleuBsrUr2hXpJfnrve
	 khwlgPrN9xtU9GHLouAf5rei74+f9y0rIPwH0phexg/BZojN1RhOe45tV2Un+nIstCSog
	 HGIt5XPSmoaiqTAur9hRAlvV2fZdXEkucoFHKLJ2YgIcjUXx62wep9XRXiWrpdlTu5Y48
	 yt9vFOskbXpUuulmLpGENgMzRu01g1xXoDlIrLThBUsMYAbI6+vh++mO0EdcZiHniDrjP
	 mm/nVRkl4nmC+WP7Yce5wsXoBiQ49XpS0JYBTLUvq17NkdP+FpTJyC+JlLjMLN1LzWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797931813;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=VT1Y6tEIRceoUqkQJR0G14PfTaLx/chXYmnV6hD1zkY=;
	b=I/r0+SUJRYNoVPqORkAASFFUqz4cWaXI8IKzKbZ0fsq6nZ6t2eP0iOb7UO0Nip589E5P
	 p+aNyQoMbZ+LDWRsR8SFf34dzqDjtpDugK4gky0nb74Xju6iCQBdqdbbkEOwtD/0pNgjG
	 gPyqIvfssZXhXIQeJMxRXWzBEmwf+Z9nfiyTGTgFmv0E7elLWUnCvBdOI1jEKBkdhgtfh
	 OLxx7NaLS6VtSQte5lziTAU+BaKd8fo7E6E+honYoifshPbutlh93vNGf7Mg+xcQtHTKd
	 wDaUafrhm4eu0R94wwOhmNMIULYSOdTv0BE49xgpmRnrKVxKPVlVMdjQfG5YB6GI5wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=E5fuai9m;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB183606A334
	for <kvm@vger.kernel.org>; Tue, 22 Dec 2026 09:30:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB183606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=E5fuai9m
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=VT
	1Y6tEIRceoUqkQJR0G14PfTaLx/chXYmnV6hD1zkY=; b=E5fuai9mY7PeGtRsMi
	cqIQZRCq3+7i1E49MwF3WnBBg5zYC1kS1+H5mGus69aFtx+k2QxoFyYAQur5kerS
	+riN8iHrzH8YHve/fx+ZqJlV/c0c/31GyTeASJ2JkhNKKHOYU/cLsxG1F1EO+euG
	JlcYXJKtZUowHiMcdshxLTlsk=
Received: from DESKTOP-B68BL5H (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgBXKZSdQipriZ5ENQ--.51484S2;
	Tue, 22 Dec 2026 17:27:58 +0800 (CST)
From: koazy <koazy_0@163.com>
To: qemu-stable@nongnu.org
Cc: qemu-devel@nongnu.org,
	Zhao Liu <zhao1.liu@intel.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Marcelo Tosatti <mtosatti@redhat.com>,
	Yang Weijiang <weijiang.yang@intel.com>,
	Chao Gao <chao.gao@intel.com>,
	kvm@vger.kernel.org
Subject: Re: [PATCH v5 00/22] i386: Support CET for KVM
Date: Tue, 22 Dec 2026 17:27:56 +0800
Message-ID: <20261222092756.1453-1-koazy_0@163.com>
X-Mailer: git-send-email 2.52.0.windows.1
In-Reply-To: <20251211060801.3600039-1-zhao1.liu@intel.com>
References: <20251211060801.3600039-1-zhao1.liu@intel.com>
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
X-CM-TRANSID:PygvCgBXKZSdQipriZ5ENQ--.51484S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGF1kJFyDWr45ZFW8CryDKFg_yoWrGFykpa
	98Cws8tw4kXFn3J348Cr48WFWru395G3y3GrykKryvqan8CFy09r9FkFWUZF48WrWvg3s0
	vFWjkwnrGFWDZaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRPKsbUUUUU=
X-CM-SenderInfo: xnrd65jbq6il2tof0z/xtbC8B4de2sqQp5NSAAA3Q

Hi all,

I am a QEMU user and contributor. On an Intel Core Ultra 9 285H, I hit a
guest crash that appears to be related to inconsistent CET state exposure
in older QEMU versions. I have tested a local backport of selected changes
from this series to v10.0.16. Before preparing formal patches, I would
like to ask whether stable-10.0 would consider such a backport.

In the field, PID 1 (systemd) in Ubuntu guests took SIGSEGV. The guest
kernels logged page-fault error codes 0x44 and 0x46, indicating user-mode
shadow-stack reads and writes, respectively.

With -cpu host,migratable=off, stock v10.0.16 exposed SHSTK
(CPUID.7.0:ECX[7]) and XSAVES, but did not enumerate CET_USER.
CPUID.0xD.1:ECX[11] was clear and CPUID.0xD.11:EAX was zero.
The extended-state table lacks CET entries, and its initialisation
checks only XCR0, missing the CET components managed by IA32_XSS.

I compared five builds on the same v10.0.16 baseline:

  A  Stock QEMU runtime
  B  A + CET state enumeration
  C  B + CR4.CET handling
  D  C + KVM CET register save/restore
  E  D + CET VMState support

The host ran Linux 6.19.9-1-t2-noble (microcode 0x11b). The diskless
guest ran Linux 6.8.0-106-generic with 2 vCPUs, 384 MiB of RAM and a
custom initramfs. In all five SHSTK boot runs on A, init[1] faulted
with error 0x44 at the same ret instruction in __clock_nanosleep
(IP 0x46875c). This reproducer uses a custom init, not systemd, so I
cannot confirm that every field incident had the same cause.

Results (passed/total, "-" means not tested):

                                   A       B       C       D       E
  Boots with SHSTK active        0/5     5/5     5/5     5/5     5/5
  CET_USER enumeration          0/12   12/12   12/12   12/12   12/12
  CPUID qtest                   FAIL   43/43   43/43   43/43   43/43
  Migration, mostly idle           -     1/1     1/1     1/1     1/1
  Migration, sustained load        -     0/3     0/3     0/3     3/3

The 12 CPUID samples per build covered two machine types and two CPU
configurations, repeated three times with migratable=off. I added the
same CPUID qtest to all five builds. On A, the new XSS assertion
failed and the CPUID test binary aborted. I have sent that test to
qemu-devel separately.

The migration tests above used two instances of the same build on
one host, with -cpu host,migratable=off,invtsc=off. Under sustained
load, the source reported completion in every run, but the guest
workers' checks failed on the destination in all three runs each
for B, C and D. E passed all three runs and one additional run after
120 seconds of sustained load. D and E differ only in the VMState
handling in target/i386/machine.c.

One compatibility issue remains. In a separate run using the same
source changes as E, I migrated to unpatched v10.0.16 with CET state
active. The destination failed to restore IA32_XSS (MSR 0xda0) to
0x800. I do not think this should be solved by silently dropping state.

I have not tested heterogeneous hosts, TCG, nested virtualisation,
snapshots, older kernels without the KVM single-register API, or the
Ubuntu-specific pc-q35-noble machine type.

I used AI assistance for the backport and testing. I have tracked the
upstream commits and authors, including e46dcef1d0 (XSAVE support),
b775eff300 (guest SSP save/restore) and 93608c99bd (CET VMState).
A formal series would preserve the original authorship and reference
the upstream commits.

I have two questions:

1. Would stable-10.0 consider a backport with CET state support, or
   would you prefer a narrower fix that avoids exposing SHSTK without
   the corresponding state?

2. How would you like compatibility with older machine types and
   unpatched migration peers handled? Would you prefer a versioned
   compatibility switch, a migration blocker for incompatible
   configurations, or another approach?

I am happy to run further tests and submit a properly split series
if there is interest. No patches are attached.

Thanks and regards,
koazy
koazy_0@163.com

