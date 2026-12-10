Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892649;
	b=s9osgNaS53JtYkTLNMeQLOaiWy5WClY98gV/1wXmgfNM+hsbqddL48kjMboxL4p8OALL
	 skvpE4/+ZXT6Wig7MizGxNx30cno0GAIp6TiXDA75oqN1CwXfUwplzkyr+0q9wTJ1msJ0
	 t8XZZAvd/fzfo1aGXJM1my4WpRX+ZLCgJtx5gPKQHmeGg0Bq+uGtL34XNS+Z/J65plMzG
	 HC30XBIzZp67eQUlwhti5otLaBcRzRbZewySLT3vyVGJQ5FugwbinG+Z7KtM/tYueH/Fc
	 5AIhKrVHpTfGkzsUmnwCEZG5v3wBAUGD3ViR8Uu+DFNGfHQY1Yywj7Enl31fcT0yudQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892649;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=27J+y7IvCIRk3GZHnOwGxqhmNz8VKm6LFapvNlEusX8=;
	b=4kHkpK41ukOH7u2MCv5PPy70sE4IQTJovMZrhVO8H/o30FNBaq9Lt+aC6h+RobrHyQ3z
	 tpL8AyHEfwyO2ZFp5uja5r2Na4HQv24hTtgR8v2ypCBh2Tamtno5wIbrIuEw//FG+JUWr
	 AlOfVUIjC+ITUg3ThWdBy9pCvx0kwiSmTVhsVTtaoeo1xkcey+by1XMgXQtIATnoGSRF3
	 oqe/kAKRKI+k6dmy+2gEKFj5v7URTLVciSs7q8UHy58uu96+qpPNIm+A3bUCmsFBh3Of/
	 UH0Qy7xdrE9DOTUA5nzaD9WcGv6XXPKFGWEDBEfLn7KAhJgukLh95TCruMaJ2V8gAUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=j+9zGrfi;
	arc=none smtp.remote-ip=95.215.58.97
Received: from mta1.migadu.com (out-97.mta1.migadu.com [95.215.58.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35819606A31D
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 08:50:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35819606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=j+9zGrfi
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=27J+y7IvCIRk3GZHnOwGxqhmNz8VKm6LFapvNlEusX8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796892646; v=1; x=1797497446;
 b=j+9zGrfi5Xjun5mpewnYW2pg1YMu/MLKNvbopY5L9bY/AWbbRR5ykxLY/dAN+sOrw6IAnNU4
 HlXKUbuId/6MPhLPH8cBYpSeHWTGPfvi6EG8vYyUu/bPDjQ/nNHph2Ws62QKJeDco821Ecp3nXS
 FICc06EJYLtRHLNNxKQm/pJ0=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 111e6e360f431017;
	Thu, 10 Dec 2026 08:50:45 +0000
X-Mizu-Trace-ID: 111e6e360f431017
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c00d7ac49dso4694e87.1
        for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 00:50:41 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG09BwZfZZFxs58uauwvGcZsVg79WRjLCdlBk3bwZTy2138/u/O3WuWLlHuVlKK+Q4gEks=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVThhHSKJtL/ywHVfqPyAaklsJ4rl0kxIUOyHAN0/Rhhy+dYSE
	RZn83Z7krvSPhkSKOfFOkLTitE5dKINW37KUvHzQG+++E1NwXO6OFaRJ+SVpiAANs2/8sx+BqfP
	0ABHtswPtIeMQye2PX4Nluq2qt3dC6fwwiSlvJacn
X-Received: by 2002:a05:6512:3a93:b0:5c3:a201:eff6 with SMTP id
 2adb3069b0e04-5c4e22f98ffmr57776e87.18.1796892640691; Thu, 10 Dec 2026
 00:50:40 -0800 (PST)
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
 <20261210083513.2257593-2-fuad.tabba@linux.dev> <sashiko-outbox-260561@kernel.org>
In-Reply-To: <sashiko-outbox-260561@kernel.org>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Thu, 10 Dec 2026 08:50:04 +0000
X-Gmail-Original-Message-ID: <CA+EHjTwg25oERndxVjJwox1SAmaYyVWdMPydObu0XJjvDqW-bQ@mail.gmail.com>
X-Gm-Features: Aa3M54p0-ToKMY9zmJnuorcXj2nY108PBLFwZVLMSGOuYhqX1kJGsYAhYDuqWxI
Message-ID: <CA+EHjTwg25oERndxVjJwox1SAmaYyVWdMPydObu0XJjvDqW-bQ@mail.gmail.com>
Subject: Re: [PATCH v3 01/18] KVM: arm64: selftests: Inject an abort before a
 vCPU's first run
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, 
	Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Thu, 10 Dec 2026 at 08:44, <sashiko-bot@kernel.org> wrote:
[...]
> [Severity: Low]
> Should test_sea_before_run() call vcpu_assert_serror_pending(vcpu, false)
> before kvm_vm_free(vm)?

Yes, the other cases check it. I'll add it if I respin.

Cheers,
/fuad
