Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666476;
	b=fUcoBgz/2cAd81w8H7rqOARQxpCV/z5ci8otwoLLvp5dpriGYmmdt9UU0rVBDc1lH3cY
	 0UFm2kvofprxrnEww9zZuNrmh8v4g12C1TFBaxBzvfrUF3CL5yhLhnB4pjyFRAtrH2uED
	 U4crUbsdpZNrsQb7wSC/KfbMTtSoNwXIiGbEMHpF0c2Ft3cK9NwxjqW90n/9ik6NCrQJ0
	 yMWraiASBAtBkK5pFCb/pwvMbvbZnBMEgADB91a+q/5j+nLU9XOmnXFryiPh0fnN7QBeR
	 H7h0v129oly/XeCZ31YfvbtMzZ7VtFAamf9zghnbh7VI22lOTYQkTHDVeEdMxXVje6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666476;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=iqvgDOkRQaCtf7SAINRWit8/3E4z84+na8SKUgjRimo=;
	b=I5B6ItZ1dvAOioGM+5o5F31Vlis3Ej4KZZ4+pVOgcOkdQSMZoTVKv+T8/PNm1Y6NXnhg
	 6QqoWnCyCEYl3Jsn6a62mb95i6gqBspsZ1DWy5S7mHurxnkDM0bMPiRtUVGbmmdAUNk/6
	 j116G0ydl/EkEILwge2bMrC32r3bgOPbzZeYsuPcFaOG3trxHr9MKYX3SodhJcQAm3boq
	 r5EQmjP7uwYvVxGJ3j26E/Ql9Cqx+WW+2sq9d+JmearXdvmh96dkUk3B24vq66hDTZ1JA
	 qDsFWzmGs2IAkf3TkLOrhj2Hq/Ic1gfGwW2543rUvpHp7k6vKkSXWwC+21JQ+j+cs+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Ea8BLFfQ;
	arc=none smtp.remote-ip=95.215.58.71
Received: from mta1.migadu.com (out-71.mta1.migadu.com [95.215.58.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EAC7606A31D
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 18:01:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EAC7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Ea8BLFfQ
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=N2sHq+5HwvrhPQGUrPkGKfNcywaydWtb1fBztZtaZcw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796666472; v=1; x=1797271272;
 b=Ea8BLFfQMc2iFI+rx7p33j6jeyS4NBCYbENitCT8GkUaJePLe2xsLAfyZkPU0UD1CwM0I4vo
 aoRDFEZ6lw9dClgaNRzcsvca14AmZro8ODCJuNcsRkXb/O/6jJ3X8nBAYdIgROVfzrtclUKendW
 GwvXMPrnBVibLdO6Qcuyu0nQ=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 43ef96414681dc72;
	Mon, 07 Dec 2026 18:01:12 +0000
X-Mizu-Trace-ID: 43ef96414681dc72
X-Migadu-Flow: FLOW_OUT
From: Andrew Jones <andrew.jones@linux.dev>
To: kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org
Cc: wangxiang@iscas.ac.cn,
	pbonzini@redhat.com,
	thuth@redhat.com
Subject: [kvm-unit-tests PATCH v4 00/11] riscv: ACPI boot and BRS-I SBI tests
Date: Mon,  7 Dec 2026 19:00:06 +0100
Message-ID: <20261207180017.421875-1-andrew.jones@linux.dev>
X-Mailer: git-send-email 2.56.1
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

A v4 for Xiang's v3 series[1]. I noticed we needed acpi_available()
instead of !dt_available() to support handoff DTs. Also, --console=sbi
needed to be restored so it would select DBCN even when a UART is
available. Did a bit of refactoring and other minor changes too.

[1] https://lore.kernel.org/all/20261125014409.79852-1-wangxiang@iscas.ac.cn/

Andrew Jones (3):
  acpi: Provide acpi_available
  riscv: Apply acpi_available
  riscv: Capture IMSIC addresses at boot time

Xiang W (8):
  riscv: Initialize the ACPI RSDP from the EFI system table
  riscv: Add ACPI support for CPU initialization
  riscv: Add ACPI support for timer frequency discovery
  riscv: Add ACPI support for ISA string discovery
  riscv: Fall back to SBI DBCN when no UART is available
  riscv: efi: Allow ACPI boots
  riscv: Initialize ISA extensions for all harts at CPU setup
  riscv: Add BRS SBI requirement tests

 lib/acpi.c                |  18 +++-
 lib/acpi.h                |  70 +++++++++++++-
 lib/riscv/asm/imsic.h     |   8 ++
 lib/riscv/asm/isa.h       |   3 +
 lib/riscv/asm/processor.h |   2 +
 lib/riscv/asm/sbi.h       |   8 +-
 lib/riscv/imsic.c         |  87 +++++++++++++++++
 lib/riscv/io.c            |  58 +++++++-----
 lib/riscv/isa.c           | 122 +++++++++++++++++++-----
 lib/riscv/processor.c     |   1 -
 lib/riscv/setup.c         |  76 ++++++++++++++-
 lib/riscv/timer.c         |  35 ++++---
 riscv/Makefile            |   2 +
 riscv/efi/run             |   5 -
 riscv/riscv-brs.c         | 192 ++++++++++++++++++++++++++++++++++++++
 riscv/unittests.cfg       |   4 +
 16 files changed, 616 insertions(+), 75 deletions(-)
 create mode 100644 lib/riscv/asm/imsic.h
 create mode 100644 lib/riscv/imsic.c
 create mode 100644 riscv/riscv-brs.c

-- 
2.56.1

