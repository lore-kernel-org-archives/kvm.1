Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798105403;
	b=uKFvepBnXd9UfRagfVy1Wa/DoEUb6fQJEIifIzZFsF4uf5uO4JU85Prxr5jIzvAIkpvW
	 +GEWfGPskxUqmmGoeLPu7+CGMsjRBjuY8CnPfo8/5Pur4K/T48CopXO2XWnlprwVXa7da
	 h4e34jlVjwQDsUZ//OBz4V1bA0qxeJ2geoHnTTRnGBB7Wg/qaSR0vjvvBA+mL8L54lOJ2
	 cESerJJhhSCnFV5gT9KsOaXbP/d7s5GOHBr8Fa7SKr3O2lplsAcdD9289LID/pPgTWkrS
	 828hUNU/B8Go5ovugHsrJmFfP6kMHfBB0E0/rgYWwKn3+Fm6KBYHc58d+p+V+hEj2Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798105403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/70RQZMe7MbLFmDYwKb0NTGR37oHSSdJX8xGnSxcVws=;
	b=USJk6t23ApbTCgQ+K/lfL/NLvvMy3RPovJXX7SYjw22V0NBDfVGNYptOz9xZnWjrpj2y
	 UpwasX6ogPYawRlqB7FgRCy+4DgCfCY2/+mSyD+ddKbOhBeE4/Jt8ShRRTisl7BjvPTiP
	 USwG8loCnUUM7jiJqpbSXU731S0RYSeN0bP3UK4PipePMOL0GRMHT2LGx3lRhyVwHVEbV
	 bS1UGSXUU20SL6YUzw+6unmUoV84Mlxf4F2JvKor/OcmoxM7ZbGu8UXgjhDWDnFTgtohc
	 S7Iwcn4Z2xbIDS8O+74SYd1RrqRQvxiBcvrETVQXRNa18EEAl2jA8lhh/xDMUclXk4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s0HpquiB;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5359606A327
	for <kvm@vger.kernel.org>; Thu, 24 Dec 2026 09:43:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5359606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s0HpquiB
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f72cbf9d45so20005895ad.0
        for <kvm@vger.kernel.org>; Thu, 24 Dec 2026 01:43:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798105402; x=1798710202; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/70RQZMe7MbLFmDYwKb0NTGR37oHSSdJX8xGnSxcVws=;
        b=s0HpquiBD/2d8R3BD+mHMiV57RCF6hqeP9EnBGgvG5gpj5qnSaRSmrgOrJrkNqNYVc
         DzfkwboAr/qFQogkzpdzCItNqnk2DkrwqI3q2Ys7OwPj8DMJbHGzdJKUYsYkTrEFKFME
         hf/FGOBJ0tAmgYjSnv99SaqqLrBQX4vRkaCog/G9J5c18vJG4Pf8WFQm8V952r+6I49L
         SHa2TM65kRVHuNwrJyKdv+TrgG5XK95MWqkrA3HI73qH8nXvGbtMLfG/0zfTGVbqec6e
         qM36lBKkkRbCQIb3PiRX35tf2jFhGUKLUF5EiI5XnazJTfHV+sgqfBfa6R2JmPZrGIzB
         bYgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798105402; x=1798710202;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/70RQZMe7MbLFmDYwKb0NTGR37oHSSdJX8xGnSxcVws=;
        b=1Y10F0OTYUR9EqHBFTXVK5wdt0zpYqHlnb5LsiK4aZ3MW8eXB55UIZqZQjYlcbEPwn
         yTH961JI8NZdOMNrw/xI+xB5sUmY/bxtKFnNXx0VReqzUJHQq57kEtbND2kgidTZ8GML
         Oa2Vu3KN/8ammx1Qr+9hr95R4chTh4yOcpHj1vlfoWc9lyAH02CAZix9X9CiG74hncAq
         8IjZ8BoFWA/jV2JcvPkKU60ED8yqaeXaIFICxdSc1xFbgG1AiQGfK/YOfmkQcTipHRZP
         BwWJYrVdFkBfneVQgwKS9ZjGjSnmc+pPTo3XI56UUcwwe3ML0uIh7f6v4DKSQZY5fEzY
         g1vw==
X-Forwarded-Encrypted: i=1; AL+hErGWlg0iPPZPkykBRwegZj9L3hCXu4YJpMoz2V37Z1TjtDc+QJBLt8d3hbHtoGw15PNF2IE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEub8vZFMRAMKo4y7Dhxd60JNtir8BGnDIeo2ICoL5JbUkZgh4
	rWDZylDO08gaxQxxaavHJSB51BBtMBKrymce1VI4gHTx4a/eT6TyAT8W
X-Gm-Gg: AZFdTZdrWnXYrCItcPeqY6QbyyUwXbabRBkY7rvGhN426fqS/RekCEias3WXJiFF2FN
	MZ4J0a4PlcuiAVDZatA138ZkI8cZBO7crIZfi2eh+A5NkCVQhQDqr8YNPvS8tr3UGcir+CsmX4h
	QMKy/j0GDEemcMNDTmOTFRNUgAp4NZOrOVylcZ3Dk/TTqDHWenzjHkjff/9bbdIH52i1o02uMdc
	Ilc1MiZrmdPGUzAHFCNXdxbZN95k/C/4MVIG3AKHLdh7+sdyWIOetjDls2QJwJqZoYVIamFngxk
	/ecYAJsQWnGenVDWZ/LeWSWNbOOV0y+UL5yRSr/iT8pCpi10Op3dnNyET1ghuVcRogb2gBVpLJc
	kXdxAdWCy2UHu+mIapztCdSI6/2IYCfdJJ5PBZJ3JsEN1BYcR8Z7U93EiYxyYEu5FH8Ynsv2nHo
	p0+5igG5wR8g8lnkixfDKyv41MiDvfjPbKEcUJ3QuL4wmlXo1I/b7XRO3zQTztjfnSowybcfng9
	HffY2ewcIQsmWjZlP8WyV7DkOD+3B2EqrJk8RfaQTErZMPQi0CyVj4E9nYa28N3ZBXCxdrjED+J
	Rm0MlvSbNyLTx1SL5egrKCHBLc3fB1hUVfJDZDddoASqxSm8dmvjOQjpImOyXiik7PeURDk/WA3
	JFfkfKRHNT9A4KYtl1HdtGRJPmolmSg==
X-Received: by 2002:a17:902:e5cd:b0:2f7:13f7:52b5 with SMTP id d9443c01a7336-2f771d443e7mr70402005ad.5.1798105401966;
        Thu, 24 Dec 2026 01:43:21 -0800 (PST)
Received: from a-virtual-machine.localdomain ([218.194.32.161])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75509fb9bsm78859135ad.34.2026.12.24.01.43.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 01:43:21 -0800 (PST)
From: "Yuhang.chen" <yhchen312@gmail.com>
To: anup@brainfault.org
Cc: atish.patra@linux.dev,
	palmer@dabbelt.com,
	pjw@kernel.org,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	pbonzini@redhat.com,
	shuah@kernel.org,
	kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	zhouquan@iscas.ac.cn,
	"Yuhang.chen" <yhchen312@gmail.com>
Subject: [PATCH v3 0/2] RISC-V: KVM: Add PMU event filter support
Date: Thu, 24 Dec 2026 17:43:09 +0800
Message-Id: <20261224094311.1032167-1-yhchen312@gmail.com>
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

This series adds VM-scoped SBI PMU event filtering to RISC-V KVM.  The
filter lets a userspace VMM restrict the SBI PMU events a guest may
configure.

The v3 UAPI stores event_idx and event_data together in each filter entry,
following Anup Patel's review that the v2 event-index-only representation
could not distinguish SBI RAW and RAWv2 events.  RAW and RAWv2 entries
require an event code of zero and compare their valid event_data bits.
Hardware, cache, firmware, and reserved event encodings are validated on
both the ioctl and Guest SBI request paths.

Firmware event handling follows the SBI PMU event table.  Codes 0-21 are
standard events, 22-255 are reserved, and 256-65534 are
implementation-specific.  Code 65535 is the platform event.  Non-platform
firmware event_data must be zero.  Legal implementation-specific and
platform encodings may be stored in the filter.  The current KVM
firmware-counter implementation returns SBI_ERR_NOT_SUPPORTED for Guest
requests it cannot execute, before filter matching.

Changes since v2:
- Store event_idx and event_data together in each filter entry.
- Validate complete SBI event encodings, including RAW/RAWv2 and firmware
  ranges, on both host and Guest paths.
- Add SRCU-protected VM filter replacement and preserve ALLOW/DENY
  semantics.
- Extend the selftest for Instructions, RAW/RAWv2 identity, firmware
  ranges, invalid inputs, and failed filter replacement state preservation.

Testing:
- W=1 CONFIG_KVM=y Image build passed.
- W=1 CONFIG_KVM=m Image/modules, modpost, Module.symvers, and kvm.ko
  passed.
- RISC-V KVM selftest built with the cross compiler and ran statically in
  QEMU 10.1.5 TCG with both built-in and module KVM.
- Instructions, RAW, RAWv2, and Standard Firmware Event ALLOW/DENY tests
  passed.  Firmware boundary and invalid Guest request tests passed.
- RV32 and RV64 UAPI layout static assertions passed.

Tool-use disclosure:

The original v2 implementation included assistance from
YuanSheng:deepseek-v4-pro.

For this v3 revision, Codex was used to assist with kernel implementation
changes and KVM selftest development.  ChatGPT was used for design
discussions, technical review, and test planning.

The submitter is responsible for reviewing the resulting changes, ensuring
their correctness, and taking full responsibility for the submitted patch
series.

Based on 4f069ab1ec243e6b60dc438772905855c60774e8.

Co-developed-by: Quan Zhou <zhouquan@iscas.ac.cn>
Signed-off-by: Quan Zhou <zhouquan@iscas.ac.cn>
Signed-off-by: Yuhang.chen <yhchen312@gmail.com>
