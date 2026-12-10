Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898093;
	b=AswJiHMJM9XaKNEjDwKaJjALkICuN1b6f24vi5YbCiBVsA96L7BRhRq84GiTCy7y5uFV
	 +gRQGm5g5+4YYOHo25GrkcI4aL/T7NNWsi5cnRufuTwYUz9ssxWSFGWtsRijFFL9LBTsQ
	 clGFVdXawoKKXoLDIO24F0TAEmlQLlQ8HQd0cqp7yXzUD+l4a1Rroh/9jQTaiinTeOGXs
	 vFxiK2FpRYw95uJ7jrNDBlRnNn/ga2bbP4EFmZnpQhE/LOzCSRTH3WM+lqhEP9/0lt8RJ
	 RIdyqbAORYZvGuzx85BWnSTwfe520YvFjIFj9MMrG5pFVhlQWsR7dac+EQOglHfdSQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898093;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=3ZIxc/IAoa7Zubru1HmPBCrnsDtXoHR3Sf5ZCgcCE58=;
	b=Sy/5EXmBKyzbpZcqhsBr5NkDdzneogHQ0oJ7UlzHFgpNMZlDrQYtaCWrnRbBeKH7QPv4
	 jccEaJY9a5t16xZHK5bkZoNI9uH4l6R1RLJZWV4POiFRI2Vap4pl8CAT5JJSyxyeYwqge
	 RU1s440ScjzwpGh8q8r9YQ5AZFsM5Pk5LCmI8xxx+dI6210FfciE2GGnjgGtDdWqpAmGx
	 EajxvIPAaO4lWOUxSUC4CkcBw9UwXe5GQrP417ipjvx7yeEMjYiP846HPyiFXdw9CZXFe
	 ETGly45rXumceR4J480bv3PXxl9Dm/tXYs5lxzGyhSvA7rHl0BXAUCf6DlFnfvFMAKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="IYeC/haO";
	arc=none smtp.remote-ip=91.218.175.112
Received: from mta0.migadu.com (out-112.mta0.migadu.com [91.218.175.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D468606A31D
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 10:21:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D468606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IYeC/haO
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=3ZIxc/IAoa7Zubru1HmPBCrnsDtXoHR3Sf5ZCgcCE58=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796898091; v=1; x=1797502891;
 b=IYeC/haON96cGRHEBwD38elPkWh3YsvO7aSEbWqBB0/1UuapOatievr8c7za8YxOh0sd/dSU
 3BRQWZnfL59/M6Aedxjy/ZsyPefQl1xUiNQL1FTcjTeZRGuKKlWOrVVUTs+hmTz99iH70rbVBXg
 t5KK+Si1Ed7GZGu26M/g9Q9o=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id dc2c71f46b7af0da;
	Thu, 10 Dec 2026 10:21:31 +0000
X-Mizu-Trace-ID: dc2c71f46b7af0da
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c344fc3e3aso9143e87.0
        for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 02:21:30 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGDJrTVZXffZfHcFCXSaGizTsDA233Rv+TFJpDOcVD9+m/k/wgLxUvsdb+F5ZAIkL/ONJA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHoKOA2QagpuAu1BAAq6Tw6ZoKEgZRIwi9FxpjCNGeifX2LhPMz
	j8oSYrkApFNUVUHy838bOSz9pNkhQsUDqvjFpXwojZuqT/hTLs3T0Mbnd5FFrv24zlXxoXE5wul
	3Dbinu3YzTUkaczRyUKyKVUyUfu4/HUx8M6IlLiRF
X-Received: by 2002:ac2:4e07:0:b0:5c3:a525:759 with SMTP id
 2adb3069b0e04-5c4f393a438mr62428e87.31.1796898089333; Thu, 10 Dec 2026
 02:21:29 -0800 (PST)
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
 <20261210083513.2257593-11-fuad.tabba@linux.dev> <sashiko-outbox-260572@kernel.org>
In-Reply-To: <sashiko-outbox-260572@kernel.org>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Thu, 10 Dec 2026 10:20:53 +0000
X-Gmail-Original-Message-ID: <CA+EHjTwLsz-ibH_mvKpYV=PTM=Wems2QDv7XvVg_26eMfXg1wQ@mail.gmail.com>
X-Gm-Features: Aa3M54og23g1_dqrAs1bqbg78-dk3w6sUvbVG_eMS2sfyriwMTzIKsWSLZ2iDU4
Message-ID: <CA+EHjTwLsz-ibH_mvKpYV=PTM=Wems2QDv7XvVg_26eMfXg1wQ@mail.gmail.com>
Subject: Re: [PATCH v3 10/18] KVM: arm64: selftests: Add pkvm_smccc hypercall test
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, 
	Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Thu, 10 Dec 2026 at 08:48, <sashiko-bot@kernel.org> wrote:
[...]
> [Severity: Medium]
> Should this inline asm clobber x1-x3 (or x1-x7, like __smccc_call())?

Right, a serviced SMC would clobber x1-x3.

Cheers,
/fuad
