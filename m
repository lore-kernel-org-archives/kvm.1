Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858274;
	b=OgdOURbfIOPAhamGUkooKXOpCSi8C/lgne7nP+GtrRMX+5o2MWM9hxMwhJSoS25MhHPI
	 BmDaQdN37VYv/re137gERFmP5/FLSR+3g+RdkeCUCprnvuazeSit/rTXDo55mlCI45FQL
	 qwllM5FGuutzD3te2paiqAIyks0I893GeFL5u136nfDKTIEhEONHBo6SF5vI79oEoeZHm
	 5hHNrZn58JQHlVpA5cPkuX14XNRIYIeCR6c/epqqF1hRI+lUXKCQDPPuTQqdCWVn8KqWV
	 BcucQsKvO8b4o37wYxXF0JQ+GzjMIZZklld808H/sJOVqrFtsJgIC2M0PlWMAk77aOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858274;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Type:X-Mailer:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=JGJYyYIg0nqW7OuHnCxcZqCh4W7EDvO0ei6JzRIsM+Q=;
	b=L7bmhnVOtDlGNgwDhtb2+NnfyNp8pvz9Poslp/e7ohzZzi0SbAWvzGLSaGQ2BEmz+WFV
	 CvsRpvz3Ee1EYmVIntRT0zz8XJw46PVRbP7iOqJmnOPlrScjLojwQlD2SkK96OZOo4Cre
	 YJ1fS3xLPtlHC0KDNo4YujahXgm8qj+yU25VWPQ9IqPKXeI6ELbB6HZviWCm3LzC2kCQr
	 LkPbGll4S8hkcRBXGYar0UIkKtINSjh/ip18SMTB1sSEH55kGOrz56LpbphOMfpMw+kLg
	 2h9OoKJTcXZPiwfNea5PvUXqQUEovgGb4EV+l9Ewh7iIx7UmYhuiEPBiM4bwX/PaYKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="hZY/aQ+m";
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CB73606A339;
	Mon, 21 Dec 2026 13:04:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CB73606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=hZY/aQ+m
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id C9B661A1B7F;
	Mon, 21 Dec 2026 13:04:32 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 9ACA860360;
	Mon, 21 Dec 2026 13:04:32 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 94C49103C0FB2;
	Mon, 21 Dec 2026 14:04:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797858269; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=JGJYyYIg0nqW7OuHnCxcZqCh4W7EDvO0ei6JzRIsM+Q=;
	b=hZY/aQ+mALUxUpd9k0tNpw2vE7Dxnkbi2/Ia/7Guv0wMTqi+5r0zZ1FsKIuo5cwAEsjjK2
	ZLxWutkyeBvwIseX88w3fBTxPDWPkUVTze19nYplI4NZGRzx8Je9U9JP1nL0me5HLJb07u
	20qm+/G4qSoWnxdpkXoFTLuM9/Fjw/qp+giyG0pIMZybyETcIoCxj/LVUL2Nure2f7tCQA
	4WSdybyZ+X1tZjXthtpJYQYjpy7qlLBWVoVhpYwnsrzpP3Lm4cbEyY9B6eFsaajjc1gNFr
	DOlleqmLuuHn/jTPAeXQ73tlUpDEEg78gV9AxT/pi/Y+Yo2H4TSikaP+pN8Xog==
From: =?UTF-8?q?Th=C3=A9o=20Lebrun?= <theo.lebrun@bootlin.com>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Paul Burton <paulburton@kernel.org>,
	James Hogan <jhogan@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Dengcheng Zhu <dzhu@wavecomp.com>,
	"Maciej W. Rozycki" <macro@orcam.me.uk>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Kevin Cernekee <cernekee@gmail.com>,
	Jonas Gorski <jonas.gorski@gmail.com>,
	John Crispin <john@phrozen.org>,
	Petr Cvek <petrcvekcz@gmail.com>,
	Jiaxun Yang <jiaxun.yang@flygoat.com>,
	Wu Zhangjin <wuzhangjin@gmail.com>,
	David Daney <ddaney@caviumnetworks.com>,
	Atsushi Nemoto <anemo@mba.ocn.ne.jp>,
	Huacai Chen <chenhuacai@kernel.org>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sanjay Lal <sanjayl@kymasys.com>,
	Kevin Brodsky <kevin.brodsky@arm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Qi Zheng <qi.zheng@linux.dev>
Cc: linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	linux-perf-users@vger.kernel.org,
	kvm@vger.kernel.org,
	Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>,
	Gregory CLEMENT <gregory.clement@bootlin.com>,
	=?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>,
	Tawfik Bayouk <tawfik.bayouk@mobileye.com>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	=?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>,
	stable+noautosel@kernel.org
Subject: [PATCH 13/21] MIPS: Octeon: mark the PCI MSI demultiplexing interrupts IRQF_NO_THREAD
Date: Mon, 21 Dec 2026 14:03:38 +0100
Message-ID: <20261218-rt-mips-preempt-rt-v1-13-860f28dc63e9@bootlin.com>
In-Reply-To: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
References: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Mailer: b4 0.16.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3

octeon_msi_interrupt0-3() handlers demultiplex the MSI summary
interrupts: they read the pending MSIs, acknowledge the highest one and
call do_IRQ() on it. That type of irq demultiplexing was designed to be
done in hard irq context, which needs to be explicitly requested using
IRQF_NO_THREAD for PREEMPT_RT systems.

While at it, fix typo "MSI[127:191]" -> "MSI[128:191]".

Fixes: e8635b484f64 ("MIPS: Add Cavium OCTEON PCI support.")
Cc: <stable+noautosel@kernel.org> # MIPS doesn't support PREEMPT_RT yet
Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
 arch/mips/pci/msi-octeon.c | 24 ++++++++++++++++--------
 1 file changed, 16 insertions(+), 8 deletions(-)

diff --git a/arch/mips/pci/msi-octeon.c b/arch/mips/pci/msi-octeon.c
index 4ac6bed3175b..20f2b7a8779f 100644
--- a/arch/mips/pci/msi-octeon.c
+++ b/arch/mips/pci/msi-octeon.c
@@ -375,37 +375,45 @@ static int __init octeon_msi_initialize(void)
 
 	if (octeon_has_feature(OCTEON_FEATURE_PCIE)) {
 		if (request_irq(OCTEON_IRQ_PCI_MSI0, octeon_msi_interrupt0,
-				0, "MSI[0:63]", octeon_msi_interrupt0))
+				IRQF_NO_THREAD, "MSI[0:63]",
+				octeon_msi_interrupt0))
 			panic("request_irq(OCTEON_IRQ_PCI_MSI0) failed");
 
 		if (request_irq(OCTEON_IRQ_PCI_MSI1, octeon_msi_interrupt1,
-				0, "MSI[64:127]", octeon_msi_interrupt1))
+				IRQF_NO_THREAD, "MSI[64:127]",
+				octeon_msi_interrupt1))
 			panic("request_irq(OCTEON_IRQ_PCI_MSI1) failed");
 
 		if (request_irq(OCTEON_IRQ_PCI_MSI2, octeon_msi_interrupt2,
-				0, "MSI[127:191]", octeon_msi_interrupt2))
+				IRQF_NO_THREAD, "MSI[128:191]",
+				octeon_msi_interrupt2))
 			panic("request_irq(OCTEON_IRQ_PCI_MSI2) failed");
 
 		if (request_irq(OCTEON_IRQ_PCI_MSI3, octeon_msi_interrupt3,
-				0, "MSI[192:255]", octeon_msi_interrupt3))
+				IRQF_NO_THREAD, "MSI[192:255]",
+				octeon_msi_interrupt3))
 			panic("request_irq(OCTEON_IRQ_PCI_MSI3) failed");
 
 		msi_irq_size = 256;
 	} else if (octeon_is_pci_host()) {
 		if (request_irq(OCTEON_IRQ_PCI_MSI0, octeon_msi_interrupt0,
-				0, "MSI[0:15]", octeon_msi_interrupt0))
+				IRQF_NO_THREAD, "MSI[0:15]",
+				octeon_msi_interrupt0))
 			panic("request_irq(OCTEON_IRQ_PCI_MSI0) failed");
 
 		if (request_irq(OCTEON_IRQ_PCI_MSI1, octeon_msi_interrupt0,
-				0, "MSI[16:31]", octeon_msi_interrupt0))
+				IRQF_NO_THREAD, "MSI[16:31]",
+				octeon_msi_interrupt0))
 			panic("request_irq(OCTEON_IRQ_PCI_MSI1) failed");
 
 		if (request_irq(OCTEON_IRQ_PCI_MSI2, octeon_msi_interrupt0,
-				0, "MSI[32:47]", octeon_msi_interrupt0))
+				IRQF_NO_THREAD, "MSI[32:47]",
+				octeon_msi_interrupt0))
 			panic("request_irq(OCTEON_IRQ_PCI_MSI2) failed");
 
 		if (request_irq(OCTEON_IRQ_PCI_MSI3, octeon_msi_interrupt0,
-				0, "MSI[48:63]", octeon_msi_interrupt0))
+				IRQF_NO_THREAD, "MSI[48:63]",
+				octeon_msi_interrupt0))
 			panic("request_irq(OCTEON_IRQ_PCI_MSI3) failed");
 		msi_irq_size = 64;
 	}

-- 
2.56.1

