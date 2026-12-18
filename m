Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607501;
	b=dKux61PKCIiPk+Ti4ov56wCV5LYwDx3Cs3E8FRAUT2Mg60WM9EDVpLdyYrYaWAP9jTSV
	 /AJqmRky8qEQYUfjldOzqej0f0sAxQ4PCcsccerLX1UqvrldOckHxF9wqjGaWGAZ3UwaV
	 jS4Yt/3vJ67v0Zi0Nw5Zna39W+S6hqIWc9Jcm9AdbGzizyn0O2umlf1PMbawJ2tY3yAnw
	 hQcHiVcIiY8Rk/rdpOB5oOF6LEXo197tLDRNmNwHPx3Rt+f5gh2+0YgGRW6iJOY/U4EN/
	 LgRzAGB4H+L4o4O7w8B6orSYwpzADn4JeKo8Uk6txgYNbyBtGKUJMDyUFNcNQ2IbwWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607501;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=12uv4nT4bHMkkNvAvufekzFgRsMYUIY4XJHkSFGVaCA=;
	b=FuLwrkoKSdzmjH8I2dCqgCwKxECS3nynt+7uGlIACU2NwREAboH6eDyS7DvAb6LUSWqC
	 V5fI5zorkppvyrXmJ3T1uOhQVCP25OQ4YVqUBXUXqXK+bIEpM61xuQVxqUYRfO8U+LyMZ
	 MilfNBPOGvBtvEGWRrX5JjmINratZlqMSXXPkPQ3b2sQHeWofKX36m3MKWKPZXHEPvfuF
	 L7jew7QE9jsg/H4bs+GRVr1YRK6rgcbaKjqbwAJ4Ph1UxKKFKxev0ceg8IF6576EUzaes
	 tgt9UkJK03hd1qOPhfr+SZAkbNeEwPPdWWngWXRnQ9ipYiFjkcYeFJBh2hZuFYAfyjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Nmbx8+Z3;
	arc=none smtp.remote-ip=95.215.58.46
Received: from mta1.migadu.com (out-46.mta1.migadu.com [95.215.58.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38D35606A685
	for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 15:24:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38D35606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Nmbx8+Z3
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=V+9ecfcFzXxdiHVDHFuQGwF18J7GWrUErfavClKOAv4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797607497; v=1; x=1798212297;
 b=Nmbx8+Z3qBTq1aqLh/Sm9n7QBWJxFkhrtdZ7KqHKNpHwmxLecCo7EaDSFqtYTDwH2IdI4gYN
 ITod1hwg2GNWgaxN7BynZYHLXeL8qAQab9IUce1hkq/2WcyA2CvNoSCWJ5JKYjMVyxx4WdkMZ5e
 /2kKzLekV/L4YGu4tBX6o2LA=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ca88f77eb7efb790;
	Fri, 18 Dec 2026 15:24:57 +0000
X-Mizu-Trace-ID: ca88f77eb7efb790
X-Migadu-Flow: FLOW_OUT
From: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>
To: kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org
Cc: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	Andrew Jones <andrew.jones@linux.dev>,
	Anup Patel <anup@brainfault.org>,
	Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
Subject: [kvm-unit-tests PATCH v2 0/9] riscv: sbi-sse: extend SSE testsuite coverage
Date: Fri, 18 Dec 2026 16:24:36 +0100
Message-ID: <20261218152445.465486-1-clement.leger@linux.dev>
X-Mailer: git-send-email 2.55.0
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While testing the SBI SSE KVM implementation, some gaps in the SSE
testsuite were found. This series tries to address them by adding
new tests:
- ENTRY_PC/ENTRY_ARG readback after registration
- sstatus SIE/SPIE save and restore across event handling
- multi-attribute write error ordering and atomicity
- enable/disable/unregister state machine error cases
- complete() no-op behaviour, run for each event in the loop
- all reserved/platform event ID ranges rejected with INVALID_PARAM
- SSE events masked at boot on all harts
- lower-priority handler resume after higher-priority preemption
- resume at handler-modified SEPC (divert test using a small assembly
  stub in riscv/sbi-asm.S)

Verified with QEMU and under nested KVM with the RISC-V SBI SSE
implementation.

---
v2:
 - Use regs->sepc in divert test instead of modifying INTERRUPTED_SEPC
 - Rename sse_arg_has_higher_priority to sse_arg_has_lower_priority()
 - Fix SIE being restored wrongly even if a failure happened before
   setting SIE
 - Use a custom ecall wrapper for divert test that set t0/t1 as clobbers
 - Tests all reserved event id ranges but not the plat ones

Clément Léger (9):
  riscv: sbi-sse: Check ENTRY_PC and ENTRY_ARG attributes after
    registration
  riscv: sbi-sse: Test sstatus SIE/SPIE save and restore across SSE
    events
  riscv: sbi-sse: Test multi-attribute write error ordering and
    atomicity
  riscv: sbi-sse: Test enable/disable state machine error cases
  riscv: sbi-sse: Test complete no-op when event is enabled but not
    running
  riscv: sbi-sse: Test all reserved event ID ranges
  riscv: sbi-sse: Check that software events are masked at boot on all
    harts
  riscv: sbi-sse: Check lower priority handler resume after preemption
  riscv: sbi-sse: Test resume at a modified sepc value

 lib/riscv/asm/csr.h |   1 +
 lib/riscv/asm/sbi.h |   1 +
 lib/riscv/sbi.c     |   5 ++
 riscv/sbi-asm.S     |  27 ++++++
 riscv/sbi-sse.c     | 212 +++++++++++++++++++++++++++++++++++++++++++-
 5 files changed, 243 insertions(+), 3 deletions(-)

-- 
Clément Léger
