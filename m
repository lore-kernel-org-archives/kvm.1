Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798516410;
	b=RoT4dBuCf1uTn/z1aVwdlayYHzFllvACHhYIShTLsgBHCt1RNpG+BMTeOAMCDPPCnPC6
	 Kvk2GRFBvXKe0U+8XPkomqgzOYioKxpDpj3N9d7WZjA+95pspq/v7kMltLswO+R2ppLmU
	 7KezFu3is0/3M1JsmzzK5/aWH2npFDKXc8m1jBSscRjJx/AzoAOWOZgcerg8peP+/uItf
	 BbPAQegQaxlfiVt3dRJFIIe+FU6jbPPOt/A8VTw3GpltoehiiS0+PHEZip/59bE4Whsre
	 vZRrxPvEqCXCorsQf9G4urlmEJo1kGBAbe00Uq+jPlPyB6Fvqf5h15QA/Kid82X+MOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798516410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=O8rI3iYAjsdDt5DdkC1oYSY8l3K/m6rECXtVZfrWhJk=;
	b=q9mCwKm//gLayjmPY8kDkGPph/dSOfr4zCGdVUQlRB76Xr8V0fqh170qkhhrzxGpkEBH
	 1fVlxHZDur3JwaFpD9fRJE2kCtlPAExsEXbQ9Nk1uOniUtoFxcpVecvJWyuZpllYzBAF5
	 OXSfaEXk2pCr2v6lHTGUKjDRE7GFGlhIwQUGYuDX+G4JHgUoMApA0QP6CDh1+/pEZzUmZ
	 bjh4hnnQE1hCh19mZUZG2nC/gwysaix4hoRQn2wSDlEKVWbtmKuT+p/kKx1Dk4WwfjNEk
	 UwPGsnRKMwvRMQ1HZRCz3ioFDgCEmuTBVf8vtHpuFpy9SxXIOfevOb+wn4cAe6HIbNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mZ8A6UuV;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2368B606A683
	for <kvm@vger.kernel.org>; Tue, 29 Dec 2026 03:53:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2368B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mZ8A6UuV
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so51836225e9.1
        for <kvm@vger.kernel.org>; Mon, 28 Dec 2026 19:53:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798516408; x=1799121208; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O8rI3iYAjsdDt5DdkC1oYSY8l3K/m6rECXtVZfrWhJk=;
        b=mZ8A6UuV5w64lJW/fBqS5OSZNAB4GssOzweu2NxkE5n8PqcuqHCLB3DDKHDyZrGlJ5
         OlwV7IrfqhBZQKX5u91vROeyD7H/eSa7oI8uiC3YMLh+/JODtJXgB14LMbXJ2xmnOH/G
         PiORt+nKWWSPSZwT3CQTxpEh7umleBQV6HyMgQlZuWV3AXum7a//Ipx+kf6QVJLRwA83
         /Cmda4mmTG2Dmgsx6eTujhjxeq5txWGDCooIzDbNZ1CHYUljl84JojkezyjGL+ZbeGSg
         Fv2jhrB3c1ZHYaRBTzM5Y10e6g0MUKbe7DVZP0gqsZCQaOId0i4yZJ2cfvTpZ4RHcIIk
         so7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798516408; x=1799121208;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O8rI3iYAjsdDt5DdkC1oYSY8l3K/m6rECXtVZfrWhJk=;
        b=yZRD7ZwEEa1jWH3Jbumk5ngfaktmRemAIrfec32XW3+Fki+vu0/5JpcMy63A1Srhkg
         zgXg231Nsv2JvnC2bUS5SxVRcF27va7/c1MyPGtfUOyoUG2xz/yiK5H2cW7N8LmP3SU/
         nCSfSRBlkjpgqgn4Bb2ZR1jXGrLi/1RrfECbu8s7j7wy8vedNuKKtB2Lf1eCGyz910d0
         9kHgTlTqFlM21mdxTi0k+asDIP+hoPsXNJ86v1hRyQbTNRKAbfZsK9qNIZ8orMyEM9Rj
         7P9kRaGSEQGaDitl5mQoJ5SQ2ONhdYqhn9tpi0sH31I0JXK39oLjF6qPLCa9C4Nm/+T7
         nKnw==
X-Forwarded-Encrypted: i=1; AL+hErE32OeNwIQshxo45iv3WHRxAS85XA6OnIw+yD0mIaCV4Ox1Qsmu74oxMDCh0kcrhihcs24=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgmndn37yhbofewuNqVm5LUPBWfYZPBDC7utz6f37WcZi1qST2
	K3iyjM+MHoJrPrRwODhK2MEqLS4UZRNIWEm9f7ClM0ewRSbFiSHl4IpT
X-Gm-Gg: AZFdTZdu0RTIc+a6zWqIjpToGxmiJ7MPuvpByNbc0hWhYe4PTBzwzDb/EC/KB2Y8vRj
	F8NM86Zoi5F1l2c1PDfMAgUfJfzGlIpsrXLojtokb0GVuIIG7r6mcsOWRhS2WkA5cMM0pBYxPEJ
	4Bz26VCSldgA6JQRAZNNH1LjSV/qdL/TXQvseH6kBKmS4SZJKHKZA0AOyeKtzZVM7T2CO3R3Ogs
	sF1iCrBLyRXkj0LMi0r4ewvs6HnNLn4qm2xAvVOMBWL37Ao8f7hbQBw8LpA1K7XhME6zBakeGwz
	JJZrbZM02XTt9j40oN+3hTmVaVPVzgNvLWAtHzQJlkwiAiMcNeLiPJsxIszKRmDQ+x3QjNWXrHR
	si+TgF7g0+E1BxSjMniPOgBOWMfnXYy4ncn0ZV8R9AiyRqAIC3EkTK2zy151flcpXHo0MtF2XJh
	oxeasQG1TYuZybzuCHx447FkVCVDOsCMQncKOjvCca/u5zmvjv3AeRmljiuvvBexc8EVmkdOvwR
	ZBJu2C3/jtr3iVoPtIcZ074wpQd025v5Y8vlxrs9JB8Ou5SUSmRIiuwpDQsqC5/xIzJVXvwNE8P
	RvQSmwwNiL0kJzBTp8mpfwMXxFADBPvjiWkxSwVHdmAEye2fx9fsUy0NVPSlKCB+6JqPl14vA4y
	qVg==
X-Received: by 2002:a05:600d:82e6:b0:4bd:c422:c8aa with SMTP id 5b1f17b1804b1-4bdcf8bea79mr313029255e9.31.1798516408311;
        Mon, 28 Dec 2026 19:53:28 -0800 (PST)
Received: from [192.168.0.2] ([212.50.121.5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad3e6esm554655275e9.2.2026.12.28.19.53.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 19:53:27 -0800 (PST)
Message-ID: <f5c5fee3-d3ce-4821-9394-8a2634a559e0@gmail.com>
Date: Tue, 29 Dec 2026 05:53:44 +0200
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 26/33] MIPS: ath25: mark the AHB error interrupts
 IRQF_NO_THREAD
To: =?UTF-8?Q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>,
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>, James Clark
 <james.clark@linaro.org>, Florian Fainelli <florian.fainelli@broadcom.com>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, John Crispin <john@phrozen.org>,
 Jiaxun Yang <jiaxun.yang@flygoat.com>, Huacai Chen <chenhuacai@kernel.org>,
 Paolo Bonzini <pbonzini@redhat.com>, Paul Cercueil <paul@crapouillou.net>,
 Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
 Linus Walleij <linusw@kernel.org>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, linux-perf-users@vger.kernel.org,
 linux-gpio@vger.kernel.org, kvm@vger.kernel.org,
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>,
 Gregory CLEMENT <gregory.clement@bootlin.com>,
 =?UTF-8?Q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>,
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 stable+noautosel@kernel.org, Sashiko <sashiko-bot@kernel.org>
References: <20261224-rt-mips-preempt-rt-v2-0-be8ce9341ef3@bootlin.com>
 <20261224-rt-mips-preempt-rt-v2-26-be8ce9341ef3@bootlin.com>
Content-Language: en-US
From: Sergey Ryazanov <ryazanov.s.a@gmail.com>
In-Reply-To: <20261224-rt-mips-preempt-rt-v2-26-be8ce9341ef3@bootlin.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/24/26 20:45, Théo Lebrun wrote:
> The AR2315 and AR5312 AHB error interrupts are requested from
> arch_init_irq(), before kthreadd exists. With forced irq threading,
> creating their irq threads dereferences a NULL kthreadd_task.
> 
> Request them with IRQF_NO_THREAD. Handlers only access registers, print
> and restart the machine.
> 
> Fixes: 1753e74ed8fa ("MIPS: ath25: add interrupts handling routines")
> Cc: <stable+noautosel@kernel.org> # MIPS doesn't support PREEMPT_RT yet
> Cc: Sergey Ryazanov <ryazanov.s.a@gmail.com>
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/all/sashiko-outbox-281700@kernel.org/
> Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>

Yep. After receiving the AHB error a system is effectively dead and 
there is no more scheduling delay problem.

Reviewed-by: Sergey Ryazanov <ryazanov.s.a@gmail.com>
