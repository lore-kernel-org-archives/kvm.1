Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796077574;
	b=uwHYIz8GYCdzPeM/nemMGMTeK6F1lt30HYCifFe7A/iKnvzr6FVrB8Uk/UkZKPaxgxs3
	 08WsH7M7RmQcEcaBMcN2xrzKlKYT4eOBjbp1szSWDaI2uVeK+MmY4RNn8BBjH9eL7GQRO
	 aPHlUyLLhWzWGBqrWbym8mzFtm5J9UKNtXEWZulsaxLrruJzLQk5eZpeFctArj5iPthsk
	 0xyGOimPe7Q1rjOX5TmEGIeyv0XU0QiApZOR5wDplbQV+IcOOKE6Dd2+nJhaxVrVzp9RF
	 I99pvn3ElVeMefaPjhHE81nkn6aNZ0/mVCYgBHPDFSST+ASYuyWFy2lWa08VqJ4zDJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796077574;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=kC6xSPKUZ+5HI6xxKzEHNj4A/7Tw4Z6GVUP2ufQsVt0=;
	b=IHGStZwUWpatA7sULDOH6W4QvN0pC25Pp9gyfF6cxbIsDwQoGV+fluaRrPRTnkNt9EaI
	 4qLyCE/b22F4cYCVwbkKcXeXm0r/L+vtMDTkVqNcBNG4UZeBDCKbJCj2RlTDA58gluWGO
	 fPUPJrtAe5MDEYIjAK1v9qHYhljmVY2dvez0u0zzQSkJYI4n+98FRNJZcuNmlU4JskDOj
	 nHUM94KdF3QCFShNUC+XcXXTZWSus8H+Q3Jno3P4bOCK/bR0k4ZX2jLQSEmvpVlljwco2
	 X5NAtkOsIFoXW/aiPYhYiFMkhn3EqoSvuxd1JGlG8vhQ3GAL9lbFo0olFGmZHxqXZNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JIbmPH92;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A848C606A31A
	for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 22:26:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A848C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JIbmPH92
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-48e47347279so6758368f8f.1
        for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 14:26:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796077572; x=1796682372; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kC6xSPKUZ+5HI6xxKzEHNj4A/7Tw4Z6GVUP2ufQsVt0=;
        b=JIbmPH92J+EHqpNneLnmYmu9bc4+HdICRSX1+9kZidkN+/M6DaPqA/ffR+InvJ6bN9
         7uol+FrkIYrdheltAHYVv44KNc+fC3uNWwz+A1T7mOF951mFzn5rCgKFSdYk5i/5gwPB
         9nYurPH31kdKp+WLFSjfGPWyhuP1BhwQWo/BG5ft0hgYna4HZ5J/5x7a0Q6wbAqRHAml
         t9MhyRap2K9krADD01R34k0f98glrEnnwcb3dNHLiDEYyp7/LIMJZSyfTsoXf+zZitc5
         Jh2blOi8JORuuJaN6g4q1iRR9gRIspygHUeFbyOGYtGYxWGZOm1pT5/kkQ+ZmEHyzEyt
         HLOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796077572; x=1796682372;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kC6xSPKUZ+5HI6xxKzEHNj4A/7Tw4Z6GVUP2ufQsVt0=;
        b=EhMFC6lKNrwZMol+vgeq0hQApFSihtsN2OP2E1QGDqkshrWFvmc+6eubxquEmDFa6B
         n9+MGA8CXhY8Zbd/Upu+V4fhLsxo5/oA19/nrCwhXshhcEvqzT1rZ4c98a1MJRkQvQoR
         NojWQxulY1gJTgAaIc9Ln8N8XAnwHUYeITAJLhpLp/Yvni6Pm2RIVS+t44KYpz5KWSjO
         r2S/xX1BRWV7OLTh6byVH6zTb4HU2GAosxbojxrtRl64g7jjftt7HGSpXeWp2Ny/r3Te
         Xqti5Ou0NlxbYCBgTio5mYCGlMu0lX70ytLfQKF2sK6hr7rTdKEw1JqDUH7ksPCFMrlg
         gcvg==
X-Gm-Message-State: APuU4Z/zQaZcj6rpl7vLM6Bh/MKCqZhzfUHHMdT3I88cU8bpz/H9rMhk
	SEwSFO02Mq2oRqx+uuQcpzU0azwtYGCIE/jlUDc86D2D/TZGs5SbJMFPtM0ENDw8
X-Gm-Gg: AZFdTZfOkmB8EzS0lcoKpl3StQboxDfpay17r5PsNs5Giw7s5tKJHRS+HzQnwSXQIMn
	nCcq2Q/NAxFcUWVbbT5u+if1VijKNdJUvijSbvkPE0ufUqzYzfICpvWYz4brWoEt7xnS9jgLyLi
	Stw0Iq1sgBx4q7Qil2qQlFB3MeU5D7XmA1AjrQrhVWCxWf9/p8GsbDMgsYVoN/HLQ2ThU6dgTB/
	uMS/089v2Itte+/CLM7nJGjKq7rK3tIev8LNNbv1SEdp8TypPLDb/94YkekO6/3SS7LejQPUyfD
	b9G+CMiAvT4zZrfAMWgVr2kVbeGdMRYA+SNOoBhUMl1idIJbnPSapm3roiVL8La8Y1Tp3Jq+Ew6
	wfz8jc8OkQ4HbhswcNQrVGPZIJjsWMXLnqJR4PkzCN5dPQfAUOFX8qmCARvAhfl6+bFLDzG/mMl
	jx1iQ8tB8YiVEnaqmXaW+Ly10fQtNBYqVlwaW6+BQRPnliKsOXBe2sSSAWnBM/6H3OCCwOa8uk5
	MBZJdns+tQGH+Xm6pa1yjOuqqgIJ51xfx5PmbC3aSqpssFEpVL4uyWXGuUSpKYtMvQx+euCtOuZ
	vLEtV45zAj2kCboDfflQYtmHjewvpCMkgTMu2/qNAQ==
X-Received: by 2002:a05:6000:4616:b0:48d:e61d:68da with SMTP id ffacd0b85a97d-4abb3678783mr58380615f8f.20.1796077572026;
        Mon, 30 Nov 2026 14:26:12 -0800 (PST)
Received: from IsoOmenaM3 ([91.136.216.173])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4bef07f9e0dsm19539098f8f.53.2026.11.30.14.26.09
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 14:26:10 -0800 (PST)
From: Mika Tammi <mikatammi@gmail.com>
To: Will Deacon <will@kernel.org>,
	Julien Thierry <julien.thierry.kdev@gmail.com>
Cc: kvm@vger.kernel.org,
	Alexandru Elisei <alexandru.elisei@arm.com>,
	Mika Tammi <mikatammi@gmail.com>
Subject: [PATCH kvmtool] Don't ignore a --vcpu-affinity list that can't be parsed
Date: Mon, 30 Nov 2026 23:26:08 +0100
Message-ID: <20261130222608.90696-1-mikatammi@gmail.com>
X-Mailer: git-send-email 2.54.0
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

Commit 4c90ccf4c593 ("Correctly apply --vcpu-affinity to the VCPU
threads") moved vcpu_affinity_parser() from arm64 to builtin-run.c.
There it returns 0 when cpulist_parse() fails, where it returned the
error before. So lkvm now ignores a CPU list that it can't parse, such
as "foo" or a CPU number of NR_CPUS or more, and runs the guest without
the affinity.

Return the error again, so that lkvm prints its usage and exits.

Fixes: 4c90ccf4c593 ("Correctly apply --vcpu-affinity to the VCPU threads")
Assisted-by: Claude:claude-fable-5-2
Signed-off-by: Mika Tammi <mikatammi@gmail.com>
---
Tested with nixpkgs' kvmtool package at kvmtool master (4b4aceb1dae7)
on x86_64 and arm64 hosts. With "foo", "3-2", "2-" or a CPU number of
NR_CPUS or more, master runs the guest with the VCPU threads on every
CPU. With this patch, lkvm prints its usage and exits with status 129.
A list that can be parsed, such as 2-3, sets the affinity as before.

This doesn't depend on "Set the VCPU affinity with sched_setaffinity()
(for musl compatibility)" [1]: it applies with or without that series.
With both, a static musl lkvm gives the same results on x86_64, and
still boots a guest with --vcpu-affinity 0 on QEMU rv32 and rv64 KVM
hosts.

[1] https://lore.kernel.org/kvm/20261130220543.70217-1-mikatammi@gmail.com/

 builtin-run.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/builtin-run.c b/builtin-run.c
index f06231e..df54619 100644
--- a/builtin-run.c
+++ b/builtin-run.c
@@ -197,7 +197,7 @@ static int vcpu_affinity_parser(const struct option *opt, const char *arg, int u
 
 out_free:
 	free(cpumask);
-	return 0;
+	return ret;
 }
 
 #ifndef OPT_ARCH_RUN
-- 
2.54.0 (Apple Git-157)

