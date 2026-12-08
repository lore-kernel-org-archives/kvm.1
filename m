Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743980;
	b=AyI4R/jXZD5yhWpo9lByEvtN7MGkM1uazSKqdG1OJtH9SDzcD0CWz6uDTD7IIigX6lq3
	 ztqnEWXsUSQaUmZk9YVqll09qIdonW9jLWAYsmv9JaGZhasHvDNZFvxZbwe9KDFSE7G9g
	 +RCMyC1TJDS3NeEc3uof6dPybbhNzNCnNKaL2wzkb7U5s/tlG2i2SY3uuChMil3i4alAw
	 4ARWQywymqJV+JuxtBvvV5ws5lSvu/inMYBbFkgHcgLEyk5FnOkMzlgn0Fb3Rg4mYkqrG
	 nLqHt+dBVODFVu3r2x5/KoLdtbw2dpnDXfpSpvAFRTkJSUGGCCP/M7Z5uvqQr6+7Zbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743980;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+0muSYpD/jW+PYOPu64eGRWEPjdwsnWWAkb3imgRYcg=;
	b=2kizI1C0VVZ7UFK/o3OIWNDbuKZBSenYPd7decEdilizpnR6+IFLuC1qw7qHdNnUKk7J
	 B54G9GGBVt+EX4TC/qmUFUvWQij7qRbaui/rtMVv1uaMAqGbixogbn9vZTHDt80MBuo6l
	 N3LUmbuRi1nNCBHio9zcz5oqd9MGpyG0KgBqSbAFxxAa8OdWT2otWxvj2JH7SL4IK14Ah
	 EfEjALtw/m5RZ4Jii44M2zF2Bx/dF2oNZDeTA7zbgw+b3dF7AJBR6etMti5qXa1LMxuP0
	 kF1sXpz+fe9rkOCh1uNTIqHqtJz12nIme1IUv8VD4BeWE4XTdwYSQV70INrX/IbgllQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mz5RUmxS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93CAF606A330
	for <kvm@vger.kernel.org>; Tue,  8 Dec 2026 15:33:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mz5RUmxS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F6D91F00936;
	Tue,  8 Dec 2026 15:33:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796743980;
	bh=+0muSYpD/jW+PYOPu64eGRWEPjdwsnWWAkb3imgRYcg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Mz5RUmxSQbq7FxgBgBY4bhGzPh97pyTLvqMCBuRERqWvVU+GUQB3NxeU6ar80TCLq
	 InWSKrAkJkZ3xElhL4Zv3NEE15sv2f92aNgAQdoKq9bwqKRtwaIhfSGkbr32H7aAsg
	 nYkuX2qrIOWv04OIMDB8DzjB96rXZRudD20vFlZFZiOzDITi0PpdbjCIzazBjvIal1
	 +ji5kHu3Mk40t5seySHOjAliY0kwmD0waw7l5ZpDDRuG89Cc9AmYnEQJAH89Ff5RTG
	 Pb5haZXWu3nq7qWBejOe9o/nVgDDMGEF0H2eIVIXShWvcYDn3DLPhqxieg136Sawqv
	 JOffVVR9cDTMw==
Message-ID: <sashiko-outbox-256906@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] x86/kvmclock: Leak pages on set_memory_decrypted()
 failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuhan Ren" <kh05ifr4nd98@gmail.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <CAOFUVe4kXDaM7AMXxDjJ7D-iurMm2yz2W3YHaiHJ8nfNgHQWnw@mail.gmail.com>
References: <CAOFUVe4kXDaM7AMXxDjJ7D-iurMm2yz2W3YHaiHJ8nfNgHQWnw@mail.gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 15:32:59 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] x86/kvmclock: Fixes trailer wrapped across two lines in commit
  message
--

commit c8eb9e38642607bcbfb25c6ddbe0fca2a23bb376
Author: Yuhan Ren <kh05ifr4nd98@gmail.com>

> x86/kvmclock: Leak pages on set_memory_decrypted() failure
>
> In kvmclock_init_mem() (reached when num_possible_cpus() > 64), if
> set_memory_decrypted() fails on the allocated hvclock_mem pages in a
> confidential guest, the error path calls __free_pages(p, order).
>
> When set_memory_decrypted() fails partway through or after modifying
> page attributes (for example, when TDX MapGPA fails in
> enc_status_change_finish() after the direct map has already been
> marked shared, or when SEV-SNP page state conversion fails), the
> pages may be left in an indeterminate, unvalidated, or shared state.
> Returning them to the buddy allocator risks exposing subsequent private
> allocations to the host or causing page-validation faults.
>
> Leak the pages instead of calling __free_pages(), matching other
> set_memory_decrypted() callers such as alloc_quote_buf() in tdx-guest.
>
> Fixes: 6a1cac56f41f ("x86/kvm: Use __bss_decrypted attribute in shared
> variables")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuhan Ren <kh05ifr4nd98@gmail.com>

[Severity: Low]
The Fixes: tag is wrapped across two lines, which breaks checkpatch.pl and
automated parsing scripts.  Fixes: tags are exempt from line wrapping and
should stay on a single line:

  Fixes: 6a1cac56f41f ("x86/kvm: Use __bss_decrypted attribute in shared va=
riables")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/CAOFUVe4kXDaM7AMXxD=
jJ7D-iurMm2yz2W3YHaiHJ8nfNgHQWnw@mail.gmail.com?part=3D1
