Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898666;
	b=e4G2eTMGmDIxGMChFHLBS7Pc0VUGyGz8mJTDZDdO5KcyundmWdt7RwbwnQG3ZzuVpdt3
	 0i8MpWwS2AzSLjKDU/jomptRysc868qMooHZFxJiQUIPlTftE4xx1kVueRh+ET5bN16/Q
	 +AnSQVQfauL15caQndZdGIJMOHlHIx7n9z33H6MUtS1XM68wEMSVFOyYgjc+9a/De5WEy
	 bCn5VI3HKN4KinbQ4xEHJvPBXf1GFGuaNr/OHq6ZG/ke8Z+X8cOkvZtJtTRijVt1fGPZU
	 E6Qd2hBiPN/6LwZWlkLXPiNGXO5s7ve3HYayZ22aaQY99Kr42ZK+1YoZt1BseTlUYIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898666;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=Ub/EQU2evO5nL+Kxh4XihEREZH4/p2GOPy9CN71jHnk=;
	b=FYiM1AFNkMyrvYDZ15nwOx+9LpYu3G84H+IwZCu26b643DFWVnoW82YnbKJhpD3bRNA0
	 HSV9+VfyGgLmiB6K9h2pAbamjpJSBKM6WcktwkdMMX181+qgrbtcFQ57WwUK61ch4+gmL
	 NiNOXLcQyk06ZjX6iBAsGIeDKasNNzZhwrUaDrPBtfo1JcaEu4njXTZSici/PVELOhtjh
	 lL3VIoJWIfQR3q89xS7HsxBsiRja46AQ2FCSEoTmWPc77mdhMCBYJEkGQhbgDFURnsaqp
	 cXdjlD4IzJ/CAim5Ehn0DRqjGsVt6zoqjBVvWIFjB5dZGujf+YO9Z7GsmSPv69Kex6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=S7y7y7sT;
	arc=none smtp.remote-ip=95.215.58.236
Received: from mta1.migadu.com (out-236.mta1.migadu.com [95.215.58.236])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E21AC606A325
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 10:31:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E21AC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=S7y7y7sT
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Ub/EQU2evO5nL+Kxh4XihEREZH4/p2GOPy9CN71jHnk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796898664; v=1; x=1797503464;
 b=S7y7y7sTU1hSYBCcYhTHSNNtg+ThwUyM4bBzwN7B3pao5EMcl9hUfc6w3Wrh3TL3/9vOoZUD
 mTpsb8b7WWMyZECrwZFIrQaWagyuLrvsz94qatBwR2vpF+AJQHKmobJmgrcwjchW8WxmEudrajS
 0dwpZhlkPcIGtzyMo8PDtcxs=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c17b1643c31d4aee;
	Thu, 10 Dec 2026 10:31:04 +0000
X-Mizu-Trace-ID: c17b1643c31d4aee
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c390766295so3786e87.1
        for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 02:31:03 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHB16NMGuLdN2WfIfGEVVP5wHys+QFlt4x28h1J0NZ48LhOpyqfSY0xzP5b102FcbWC11s=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKraIuAvz9jskyaiiL1crcqb6AyMi8xXHu6Q1ztmPUhfTaE/ho
	iK92D1/M8Y7FMnmfv4qFLXLmrjBLiRlzhR701CVS71WlxrXEFURAYrKapBPUkdcVM/AwNMf1Ww4
	JNlDTQSgtOTH9n+Ya2gnT3aI/g6wGvh/aUx5kKfh7
X-Received: by 2002:a05:6512:3e07:b0:5bf:c3e1:532b with SMTP id
 2adb3069b0e04-5c472a599bcmr91505e87.5.1796898662781; Thu, 10 Dec 2026
 02:31:02 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210083513.2257593-1-fuad.tabba@linux.dev>
 <20261210083513.2257593-15-fuad.tabba@linux.dev> <sashiko-outbox-260603@kernel.org>
In-Reply-To: <sashiko-outbox-260603@kernel.org>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Thu, 10 Dec 2026 10:30:26 +0000
X-Gmail-Original-Message-ID: <CA+EHjTyETvFqV3VgAM+EYwq85njfGiG2f0CfuvM4NWuTc30_bQ@mail.gmail.com>
X-Gm-Features: Aa3M54rCI49NSt-1OUL2BOc32BriMY5Hlp0qZUx5F2-bVsR4XC5o0op_aETLGIE
Message-ID: <CA+EHjTyETvFqV3VgAM+EYwq85njfGiG2f0CfuvM4NWuTc30_bQ@mail.gmail.com>
Subject: Re: [PATCH v3 14/18] KVM: arm64: selftests: Add pkvm_isolation
 host-access test
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, 
	Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Thu, 10 Dec 2026 at 08:59, <sashiko-bot@kernel.org> wrote:
[...]
> [Severity: Low]
> Should test_process_vm_readv() skip the subtest when process_vm_readv() fails
> with ENOSYS?

Yes, the test fails without CONFIG_CROSS_MEMORY_ATTACH.

Cheers,
/fuad
