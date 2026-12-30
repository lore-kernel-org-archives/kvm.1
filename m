Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798635919;
	b=yJZGpsfQUJI4zd9UVu6hL+13HF64G6CuDBsg37llTsGSJ5fSzhy8PSgD6a6FDHj/gycs
	 b+V2Oybm9u/f+qo5je50w8P+uHh/3ac/01jLO32iwx2Q+TJou3UWk5EiFNuXYyNgeeNB5
	 DtH1478hwYBC0ucx14YPfwUQODGeLd6KQEyUBEdA+gFhv2ipkftMca+aS+TtU6BHqP5fF
	 85ckhqkOkc8K7JAJE8Cu7DGGl3/ihBah9dOImXkbH3rj6nyF1++4g1Ha5W4tbReRc85HB
	 hVXIo6EXKbQXlosLXNOOkvDSRemU0NdbhrDFk4qwo/Mck5Anl2LDNid5opgnI1qgGiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798635919;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=b2vnewmVA8z8RcscoLj2lXI9pdv+d0rz4YTFVm1/DB8=;
	b=Yn1m9Vy8X+tzIOg4bdwKwevMejxN1SZa9qmszlC14Y/30Gl4IaiFJyXFxixdLSL60qf8
	 n2arkybo3FkxYYGrVNwKmb/ND4y4qtMMA60bQHroZ88NpIylp263ACReCjpvAKdrZNv1k
	 C6AiEo7e4hreLezJisa/8zeu0BZ0SxyYKKCkth/kp/4PavQq3WgikN45w11HqTqjJU4EL
	 YySOKG+NbrGJGEATZH4CgskVTylASvh8JPKC10nMvCxXRFV1FyW7cNKr4jRqY0yKgb9eB
	 2p5OJZPED6BkUqunpPL546RfY1f6HIFIaM+ERT8TCB3gi4k5UIFDoItGk5cmKSWzA7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="V/CZDTDs";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F14CA606A686
	for <kvm@vger.kernel.org>; Wed, 30 Dec 2026 13:05:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V/CZDTDs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3ED81F000DD
	for <kvm@vger.kernel.org>; Wed, 30 Dec 2026 13:05:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798635918;
	bh=b2vnewmVA8z8RcscoLj2lXI9pdv+d0rz4YTFVm1/DB8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=V/CZDTDsHKM5GkzLI965ILX+BLsWRPAbyFpeqYw77RC3KNbu7JUjK6y3EeIrQTCrn
	 yLmZN+yCip8UlVmiDXkVt6V6mZ9KLjMb8csS0iPszzoBJUEvFXehKKLWfKpWciKjmo
	 MNZc5dP1TDTrFe/hSglMjdeUilpUwemQA6TpDqsWFdsz8C9vkJ30l9n9CYCVM5lmMB
	 n+yHM2W9gIgmlmBE3jV7a17wzFSXxXPweRZUKps2xnAjHpfwuPiAl8miNny+1TmXNM
	 wTQfvdfh4xCpTKva39vvKHDxcIYwjMlUraKGVl3WKTDv+rom3bEghSclb6V8bxJScT
	 SGGsAsRlPxufQ==
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so56220295e9.1
        for <kvm@vger.kernel.org>; Wed, 30 Dec 2026 05:05:18 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFbAQ9H4VjAerBqpAtpXvA/LtaNBEOawjF0hHDKxIha6GzV6bnjWkuOILEe1afQ2+Upvq0=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5zw1y6w0KjfTlni1icPVnFV4buSgWpsitj+ZbmsWE1cqoVvfn
	+FA66/efCJMeDPsRPEBBoxmOq9qBYnu+N+iwO5K0swEYgcZs6Gn6XfGNAbpN+HP+pWgU7jg6p2F
	flrBDMdR/YbZxe8stwurKBiBy7grJ05k=
X-Received: by 2002:a05:600c:3b99:b0:4bc:2433:520c with SMTP id
 5b1f17b1804b1-4bdcf8dc7f9mr357236585e9.25.1798635917293; Wed, 30 Dec 2026
 05:05:17 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224-aia_imsic_put_fixup-v1-1-c0c816310025@kernel.org>
In-Reply-To: <20261224-aia_imsic_put_fixup-v1-1-c0c816310025@kernel.org>
From: Guo Ren <guoren@kernel.org>
Date: Wed, 30 Dec 2026 21:05:05 +0800
X-Gmail-Original-Message-ID: <CAJF2gTQ89KSJHeFCBLnXOWok6=4X_TnEeANVrBbK+GT6-ExPzw@mail.gmail.com>
X-Gm-Features: Aa3M54o5ryLjvC0Sz5D0SfkIp0mIqoE1FESm_C9_NikwywhErX3UW7ugVJEGDpU
Message-ID: <CAJF2gTQ89KSJHeFCBLnXOWok6=4X_TnEeANVrBbK+GT6-ExPzw@mail.gmail.com>
Subject: Re: [PATCH] RISC-V: KVM: Fixup kvm_riscv_vcpu_aia_imsic_put set local
 IMSIC VS-file
To: Anup Patel <anup@brainfault.org>, Atish Patra <atish.patra@linux.dev>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Nutty Liu <liujingqi@lanxincomputing.com>, 
	Samuel Holland <samuel.holland@sifive.com>, Andrew Jones <andrew.jones@linux.dev>, 
	Fangyu Yu <fangyu.yu@linux.alibaba.com>
Cc: Anup Patel <apatel@ventanamicro.com>, kvm@vger.kernel.org, 
	kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

Hi all,

While revisiting the HGEIE fix, I found that commit 873f10cf8e4d
("RISC-V: KVM: Read HGEIP CSR on the correct cpu") missed another case
in the directed yield path. In kvm_vcpu_on_spin(), a vCPU can check
the pending interrupt state of another vCPU. The target's vcpu->cpu
may match its vsfile_cpu even though the caller is running on a
different hart. As a result, KVM can read the wrong hart's HGEIP CSR.

V2 addresses both issues by using smp_processor_id() to check VS-file
locality before accessing HGEIE and HGEIP, leaving kvm_arch_vcpu_put()
unchanged.

Please disregard v1 and review v2 instead:
https://lore.kernel.org/linux-riscv/20261230-aia_imsic_put_fixup-v2-1-f3ce03d0cb90@kernel.org/

-- 
Best Regards
 GUO Ren
