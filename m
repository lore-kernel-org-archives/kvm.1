Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796572887;
	b=CLnbkwoCTFFviqea20MgBf+iqtvPmu5SvCrfqwD32JoDRwoMmZMouIu9L4kiuVKS7zi4
	 x5sME01dtJHfmL46WQQYlhfCOYg5qFrnFctBQejKYODyC+t05Ph/SVQeGHgoNLXvxGDIf
	 KXPWjSuWZgyXG78IjtpY1s1siAJV6NAZgBdDe7x4ovTy/xOEbXf9rbyyLnlAtTJIlRTTO
	 fCT3kbL+YWF5H6xO7+TyJxq8SAl+OoCRmlO92EbBotzsThuaYnc7YCZ+z3ohaOQdemy3D
	 D8bXnxgZdQ+OCHl2a81Zv09FQPTh9xL5IAPy0WygzPUbDtjIWdCgEwZ6JIuDHjuIJfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796572887;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MCDoKESt1K/ZJqssmFI5BfW+Fm1W6HEcWZHd9km1WIc=;
	b=mnRIyqJpCJOX1MDYpYzINcTk0bGBchJa/APVTN8obEVtw7HEzj8uEO0zpwcPpwYdolW8
	 N0WJXZmCtgeq6PEBYxleVJ5aeOHaASXNWW+H8fA8BSdxxtO1Zttlg7wOkglUmaalaiOkE
	 uq1GxyzM6B5+YsA55T7oA8m6hC/oAHWfKDpOHgzahrtkQZ7jf5feVL9dX/f5SmWvYBNM+
	 2ReGoKgaouWhcLYLtgT/O1NOdU4R2Td1kJLy1vCwHp9s1sVQ12SyAg9ic+fBCP+aC2Fc8
	 f/z2pOWNuxaJamSQPBUJzktVqjUPdCM0D/qN+geUx7c4Enn8lfh4Wf195SQr6DpXYBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="XM/z6KqD";
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFFB1606A31F
	for <kvm@vger.kernel.org>; Sun,  6 Dec 2026 16:01:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFFB1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XM/z6KqD
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso25293275e9.0
        for <kvm@vger.kernel.org>; Sun, 06 Dec 2026 08:01:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796572885; x=1797177685; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MCDoKESt1K/ZJqssmFI5BfW+Fm1W6HEcWZHd9km1WIc=;
        b=XM/z6KqD86xn7idgxjz8LinAl5wCqH8bxp44uY46Do/emsjKplp3Ba3yO4yilRf4St
         IUyLm/sJlRxR2dJIyBg9m1jpMpSh0kiv8lVTUmyVJuZ/ERh8wYYOVd1c/PZ76TgAkHOx
         ej4giR8h3VIYJrjA9I0zs8y8ANXUZaAsaKWZbF3gxdtY3n0Z5PgeET809tEUEFIoHopp
         koqFX2SeXNMM0JE2/+fUgTWB6tR49KA6NupI+dxssj88mmo1/CEvjMLh7GMDx2sD3Vnl
         MYeNbx4B8UL1QH2euG0x5FNwaEkhfbPpHRisi4NpIm8iGtneirVzQ+vME1g3Y2UL0ucM
         ARbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796572885; x=1797177685;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MCDoKESt1K/ZJqssmFI5BfW+Fm1W6HEcWZHd9km1WIc=;
        b=j2fgGXk93HjZchPdRhQIfiSt48XXYkpY1+0ORC0qHY6Ec7ItA6V8wA4TqV/X24UmQ8
         TMpUoQ2M9gkJX+e9vu6ymRwYDQGaUSeSVGuouUeL41xdmJYd5roc9vrtIRBK828R9t5n
         QVUW5tiyyUgrvbm+YYCOya6SnF+S2mYJq4wOvEa41FUzLniE0WMjKQGdV7BkTtxP8AhE
         SWFTtAGUkbHPMF/ReSVACnxNaIam3bGaaLSrBKZ32J40ohFAXJ4ojlFwCwzQOa6agtmH
         ditR910+bwrQlp5O1SEhxfEAl3063r6SK51t7wn2rHQQDf2IarzSnOgYx4/2yQt3ycOu
         1miA==
X-Gm-Message-State: APuU4Z8ils3QABthJLkLfd6XfWZw0Vi0YGc4UBSLdXW7pRGUAtjslPsw
	UVSIM2flIjrjSqKXfXT7V2lTZkk2DLwd7JcdIFGQOmd1iKknB7BsnJKv
X-Gm-Gg: AZFdTZfuy5M1f6F0EYnB7llkai67Js4sTbFIbBsqTeMJ3drShUSFo5EvP7c9zT6WgKE
	AmPhmT1M4SdKDxvHUJcvDYoeFsG2mQZSiJIeB199TWW5u6MSPLwUAUanltPaCA1X8cAKPcK7uWq
	mBM9ik65JoTyac9+vyy1VCA9+uo92+rzXptWLOjz2qJ0P9ezvFWPmGEyDXeZqscbOuEf7KoAvLA
	nhWFWGDcPsPRk85A92e+wdZyQLMFr1LzGZY9OzmFLvbc7J2XQFfqjBQgxyY5z1wT4rjoXoz0XSg
	5tqKreng6qzn8i5azLMzs/SlYv8mcK/JIarEuosJ4t0zm2LQoApCvsClYNhXnkNCoB73vMn3WKU
	HkUYtnf0bHMrPCEYgVqgALMMHQhF/Yq/GfkpF5DyUvSrK5YXDB2eqSi8siy5GVGszW8z90JwBgM
	D4Valu4qfLKDsR9zJzFNzWUqcEK9cxoNu4drrDNO6rDoXM3I4hVHfghlUovA0zBgLBRuDCr6Vdf
	/BCftuIi1lUzLQfaKcpOo73iI/zezIteMg9TdqQvzmprZjVP5lR4e0uncVCN4TQAxJ5FuvkVx0X
	PmWAsJNNRJxSAd1JjdybIlbtt1/z2fJ0w7717EWOYLGf6eH6PA==
X-Received: by 2002:a05:600c:8b13:b0:4bb:d8f0:20a4 with SMTP id 5b1f17b1804b1-4bbeb8cde5dmr166424805e9.26.1796572885040;
        Sun, 06 Dec 2026 08:01:25 -0800 (PST)
Received: from IsoOmenaM3 ([2a02:908:1344:982:1464:ae2c:ba3b:ef01])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea29f9fesm211230335e9.10.2026.12.06.08.01.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 08:01:24 -0800 (PST)
From: Mika Tammi <mikatammi@gmail.com>
To: Will Deacon <will@kernel.org>,
	Julien Thierry <julien.thierry.kdev@gmail.com>
Cc: kvm@vger.kernel.org,
	Alexandru Elisei <alexandru.elisei@arm.com>,
	Mika Tammi <mikatammi@gmail.com>
Subject: [PATCH kvmtool v2] Reject invalid --vcpu-affinity values
Date: Sun,  6 Dec 2026 17:01:22 +0100
Message-ID: <20261206160122.39961-1-mikatammi@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261130222608.90696-1-mikatammi@gmail.com>
References: <20261130222608.90696-1-mikatammi@gmail.com>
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

cpulist_parse() also accepts a list without any CPUs, such as "" or
",", and vcpu_affinity_parser() has taken such a list since
--vcpu-affinity was added. lkvm then only fails later, when it can't
give the VCPU threads an empty affinity.

Return the error again, and reject a list without CPUs too, so that
lkvm says what is wrong with the list, prints its usage and exits.

Fixes: 4c90ccf4c593 ("Correctly apply --vcpu-affinity to the VCPU threads")
Suggested-by: Alexandru Elisei <alexandru.elisei@arm.com>
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Mika Tammi <mikatammi@gmail.com>
---
v2:
- Also reject a list without CPUs, such as "" or "," (Alexandru)
- Say what is wrong with the list (Alexandru)
- New subject, as the patch now rejects both kinds of invalid list

v1: https://lore.kernel.org/kvm/20261130222608.90696-1-mikatammi@gmail.com/

Unlike the check suggested in the review of v1, this one counts the
CPUs after the list is parsed, so it also rejects lists such as "," or
" ", which cpulist_parse() takes as no CPUs too.

Tested with nixpkgs' kvmtool package at kvmtool master (4b4aceb1dae7)
on x86_64 and arm64 hosts. With "foo" or a CPU number of NR_CPUS or
more, master runs the guest with the VCPU threads on every CPU, and
with "", "," or " " it fails when it creates the VCPU threads ("unable
to create KVM VCPU thread: Invalid argument"). With this patch lkvm
prints

   Error: Malformed or invalid VCPU affinity cpulist 'foo'

or

   Error: Empty VCPU affinity cpulist

and its usage, and exits with status 129. --no-vcpu-affinity, which
calls the parser without a list and failed like an empty list, now
gets the second message. Lists that can be parsed, such as 2-3 or
1,,2, set the affinity as before. A static musl lkvm, with the affinity
fix [1] that master needs to build with musl, behaves the same on
x86_64. Cross builds for riscv32 and riscv64 build.

[1] https://lore.kernel.org/kvm/20261130220543.70217-1-mikatammi@gmail.com/

 builtin-run.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/builtin-run.c b/builtin-run.c
index f06231e..d0e5a87 100644
--- a/builtin-run.c
+++ b/builtin-run.c
@@ -183,8 +183,10 @@ static int vcpu_affinity_parser(const struct option *opt, const char *arg, int u
 		die_perror("calloc");
 
 	ret = cpulist_parse(cpulist, cpumask);
-	if (ret)
+	if (ret) {
+		pr_err("Malformed or invalid VCPU affinity cpulist '%s'", cpulist);
 		goto out_free;
+	}
 
 	kvm->vcpu_affinity = CPU_ALLOC(NR_CPUS);
 	if (!kvm->vcpu_affinity)
@@ -195,9 +197,14 @@ static int vcpu_affinity_parser(const struct option *opt, const char *arg, int u
 	for_each_cpu(cpu, cpumask)
 		CPU_SET_S(cpu, setsize, kvm->vcpu_affinity);
 
+	if (!CPU_COUNT_S(setsize, kvm->vcpu_affinity)) {
+		pr_err("Empty VCPU affinity cpulist");
+		ret = -EINVAL;
+	}
+
 out_free:
 	free(cpumask);
-	return 0;
+	return ret;
 }
 
 #ifndef OPT_ARCH_RUN
-- 
2.54.0 (Apple Git-157)

