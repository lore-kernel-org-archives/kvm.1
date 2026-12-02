Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796219062;
	b=Kl6HLQ7JGsvafPrz00ufAAGPFoSlw7LIDPeAMuKe5pI2J1gn6EfyBPCja3qQE3wACFDA
	 GTn0x5KJa62Gx6yf3Ly5gMeAZGi4WgATbeGD4WBV2sgK2pmUmDorkRDZu5MHAUo+Ll0F/
	 O3Y745Q2wVZ2o3JemLqg2e/d8CS+ljrI8n4c2VQxh7oc5k4v3O6ENC/pzlDux3AzqmFp5
	 ffnelABEKCL6uWJ9ikGJdJBTBpfFHEsshZRiVxz5FeeohbDftsrU4LiYmvwGKXxyCNZTZ
	 rM2fxfzULT0Tdg/aXav4K6L3cJ+ug4AwRLu74wNGC9Yx4l0FCWh00muzeue9dbJnsBA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jnSrDgCRV3lYubmrhYN3FV6KS98GfF/SCo3oBE7GHLI=;
	b=ynJspBMJegUn8r14mYT2rV2VqPw7SAHMmIlzVj9Ne9Oau4piZ+8sA/KEYEy8eOmB9fUv
	 rWeCw8ciVu/rNkH66tUdemmhqFe2Pd26CTuGbZQjD1OwKOntWCB2acaHEHVEo9rmqCFd0
	 G2b88g+4vBzfgTKyWUu7ZdrNKJoQe0py+H6rJ7DpSqtoAx+pj4lhaGGbz00Qic0p/K9Dx
	 Ft97/cVcI0Y1gedpAgrHqfvlMY/j9lgY4rk+Vu/3C9hmZ008YTyTQfHtF7MA0HsOR3ojH
	 QC6C+wpX8TA4f/mlglc351lyUXh6+of4q4g2oEFyqY0uMmG6sk2Vo+P3eMGkI0kH72g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=docker.com;
	spf=pass smtp.mailfrom=docker.com;
	dkim=pass header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=LVRBKuOa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC597606A32D
	for <kvm@vger.kernel.org>; Wed,  2 Dec 2026 13:44:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC597606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=docker.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=LVRBKuOa
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-9496577d4c4so1463571385a.1
        for <kvm@vger.kernel.org>; Wed, 02 Dec 2026 05:44:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796219061; cv=none;
        d=google.com; s=arc-20260327;
        b=eTCmrX816EVdrTy03E7IsFHWhasIQ7EDq2hfLFzhF1+beTiygrZ/prWyP4FQfMEnmU
         L/ljEx1ZnMK3kxyLRAPGiDLCaIbHSqLq8MgScY4EEIPlzFbfDVq7XWI/0u+5dRsEg3qy
         oC4XLRFwejqmhY+DwzA+JUPIOE6HCeD0giWdgJDDluJuxT7833nrjL1mQIaCJgU4gmaj
         foQewZm1iVxTrbj5i7ILsPnbp3JTXiLf9Ts2xd3p7le9DS/i/G6vRnZC4Lc4X6RXzZCA
         nRJcjN9PKwSjkjM680XUf9rRQd5JFhig5LE7QlfFXxkUAX6AZVRvfWj1F8Uau2ybkhZ3
         MtiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jnSrDgCRV3lYubmrhYN3FV6KS98GfF/SCo3oBE7GHLI=;
        fh=xIBG8Xe2dcyS1Z1VGVzEE/oWFH1ymWwp+wCJCVwk3bk=;
        b=lw+FNqUKmT63G+50JriKIugPmygElPkSaikScges8xM15Wf6+GkMWwWUvC14YLZz/9
         MWIPi9QMfqnwC6+Vx+JwtjN3W6p6tI697FQla7JIC9vNhgHvF2vLXxvF15VgZb7eumFC
         q9L67ANOFNbfCoJUypWbY9hxpV4qWwUqQAV+fvzlYtsglQ1jPpJ7iXndoe+k8mxRxKj/
         G0ovj+Xkq/GZQq/S6ASu3BOnwS9V0fjHgpL4AFGy1LjyQBRRLUqzhQM1ovjchPsuKW9i
         Nd4mRKrPoBkuQaKcFkVae3zOCJiRHJGxYmmblwjaErriLabPMTkAUQr5q+CjZXv6dBuZ
         U06w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=docker.com; s=google; t=1796219061; x=1796823861; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jnSrDgCRV3lYubmrhYN3FV6KS98GfF/SCo3oBE7GHLI=;
        b=LVRBKuOaK0GJM1YZl4kpZnANaWuhcny/E/1LqhS3w02ZnIgxOEJiSLtiG7mxDPAW7O
         fwYpaiJwfLa+6EhLx7vn9aG6XU00Nc6ZK15Lm4RIAiBC7efNX6K5aGfZLpG10rEBCRoq
         ZcFUtc2DcNAyRKqyy5cyNyDAC2fVR1iSbbslYhpS+Fi+6p+NA/ztviwJabJlXOW6/UdN
         LrNRSK0LDJwh4ce4c5EpmtU4Ee0uzGnHIe5aQNCCRk1iFTo5kz7z3LP3rcnfMX41ML33
         CgShBFyKIF+lnYrkXMusrih6KDCn5rF44BYMs1dosW6CAN9gkDyrtu2FuSVwkifz/a2o
         PkCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796219061; x=1796823861;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jnSrDgCRV3lYubmrhYN3FV6KS98GfF/SCo3oBE7GHLI=;
        b=HYSXPaPjketvMVBWrhZuyzjTUb43uGytY756p2aUgveMAjHigi0E0yHGHAqM+Zrul/
         30zRP1AyFb8As8mGHwqvtouO/Tm5dxsdUsWxYKJ4e5TdPWPKwvZTIY49/L1W0pIduptn
         0Ir46DLS5n8XWsJ+C9Qes6zUe+cGJVSTd30LY2k1MurH12KtQ5UoPr9NStQ2pU/IdIc1
         T13Cw8t1K+3HRGp45dskiViXHY7FmO9+P2u1h0PVgfrszjtnumlpdLpGRoSpaPtND4UI
         5AuNkDooK6NntkDXGVZTqspD6Qw+ZY2KTm2J4SFtMlisr57264VDdLX1Pwn7rFW3z9YK
         GUig==
X-Forwarded-Encrypted: i=1; AL+hErFaYgmRrYKV9KDmbkja1lH56Kzg26IYXjvEG7W4D0zthwkLsbpS6Ddj7QhSzSriqzjinMw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/+av7b5pcK19XekTTTQcweYVuRDkiZBY6AV26Wxw5gFkMADzoH
	FWJVZOYiz0bltepAVUHdPlyjO1k8oh2C9DcsML3a0jJb7vW2D+QPd4bHhxAMTLRZRCB/1YJpCj0
	jdBkTypyZ4ZgRv58ajIOS2OOryNBhT4WFoBhwoYxN4A==
X-Gm-Gg: AZFdTZeHOGE0nsy4SOh0FlyV034n0hR/kBgiB/CIX5QZSzhfnFhn2dFklHci4VKtDb2
	F7DPd5WJ/DIqN+YmPuPI1wtxaA3gWsP/qLk0+UsW7f06fgl7Ew/bzohxR0UNs7C05696v1FDAv4
	mUkN1NS00I0jp8EMwl3+/LiU4Rg6dsJW1Xqra57hdyoFiRUfj0I8FvqWTjyJid3WvcsaGzFRzga
	QWWRDZ/IwBK5p6OhaFYyCnG0U1ohSqPxFsPofQ2hnjfrUvqae9CNKGiDFSNSocUFEm8TLvozipf
	3NsqAo+xZRs1FWHaipkimwylctrcU17Zrbr3mND7iI0Bo0rDQuFIjbtREkpGedZG/iQbJs5xqqZ
	gbuKPG94D0w4ONDuxP+F8/svlSB6XE1IaF5kx+wLBaaJLolIPAE5PSy5bYV4LOVJ91Ybq5w==
X-Received: by 2002:a05:620a:1a09:b0:93f:22af:ccdc with SMTP id
 af79cd13be357-949b340223bmr7157805485a.4.1796219060398; Wed, 02 Dec 2026
 05:44:20 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202032044.1705331-1-ericcurtin17@gmail.com> <aw_jWZ_swp33wzh7@gremlin>
In-Reply-To: <aw_jWZ_swp33wzh7@gremlin>
From: Eric Curtin <eric.curtin@docker.com>
Date: Wed, 2 Dec 2026 13:44:09 +0000
X-Gm-Features: Aa3M54oSStCtf0fr_ZCIJRFm-L9c-4-7fpSwYr_5KTl-ubkqjftmQXy5q7qEtfU
Message-ID: <CAPGL-ufCmU_qk=NQqU9irGg1oLvLbexCKcQt5ME1cXihxKCEhQ@mail.gmail.com>
Subject: Re: [RFC PATCH v2 0/5] RDMA: Prepare for boot-time page size
 selection on arm64
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Eric Curtin <ericcurtin17@gmail.com>, linux-kernel@vger.kernel.org, 
	Ryan Roberts <ryan.roberts@arm.com>, linux-arm-kernel@lists.infradead.org, 
	=?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
	=?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	Alexander Lobakin <aleksander.lobakin@intel.com>, Muchun Song <muchun.song@linux.dev>, 
	Mike Rapoport <rppt@kernel.org>, David Hildenbrand <david@kernel.org>, 
	Vladimir Oltean <vladimir.oltean@nxp.com>, Sabrina Dubroca <sd@queasysnail.net>, 
	Christian Brauner <brauner@kernel.org>, Kees Cook <kees@kernel.org>, Tony Luck <tony.luck@intel.com>, 
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>, Richard Cochran <richardcochran@gmail.com>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Yixun Lan <dlan@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Miguel Ojeda <ojeda@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Russell King <linux@armlinux.org.uk>, Samuel Holland <samuel.holland@sifive.com>, 
	Chen Wang <chen.wang@linux.dev>, Inochi Amaoto <inochiama@gmail.com>, 
	Gary Yang <gary.yang@cixtech.com>, Fugang Duan <fugang.duan@cixtech.com>, 
	CIX Linux Kernel Upstream Group <cix-kernel-upstream@cixtech.com>, Kiryl Shutsemau <kas@kernel.org>, 
	Rick Edgecombe <rick.p.edgecombe@intel.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
	Jesper Dangaard Brouer <hawk@kernel.org>, John Fastabend <john.fastabend@gmail.com>, 
	Stanislav Fomichev <sdf@fomichev.me>, Nick Terrell <terrelln@fb.com>, David Sterba <dsterba@suse.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
	Geert Uytterhoeven <geert+renesas@glider.be>, Magnus Damm <magnus.damm@gmail.com>, 
	Heiko Stuebner <heiko@sntech.de>, Guo Ren <guoren@kernel.org>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Sumit Semwal <sumit.semwal@linaro.org>, =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Philipp Stanner <phasta@kernel.org>, linux-security-module@vger.kernel.org, 
	netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org, linux-mm@kvack.org, 
	linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, 
	rust-for-linux@vger.kernel.org, sophgo@lists.linux.dev, x86@kernel.org, 
	linux-coco@lists.linux.dev, kvm@vger.kernel.org, bpf@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, linux-renesas-soc@vger.kernel.org, 
	linux-rockchip@lists.infradead.org, linux-csky@vger.kernel.org, 
	llvm@lists.linux.dev, linux-media@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, linaro-mm-sig@lists.linaro.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 9:36=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@kernel.or=
g> wrote:
>
> Obviously NAK to this, and everything you're doing. Stop.
>
> On Wed, Dec 02, 2026 at 03:17:36AM +0000, Eric Curtin wrote:
> > From: Eric Curtin <eric.curtin@docker.com>
> > The patches here convert RDMA drivers. They apply on top of the core se=
ries
> > [1], whose patch 1 adds PAGE_SIZE_MIN/MAX, and are otherwise independen=
t
>
> The 'core series' is you taking somebody's previously submitted work, fee=
ding it
> into an LLM and putting your name on it.

Could we avoid telling fibs please? The previous work is attributed
for, one of the
places is literally one line under where you left this comment? The
previous work, is
also 2 years old. At some point it should be ok for someone to pick up
and continue
working on a feature. We can safely assume I think, the intent for the
original work
was to iterate on it and get it into a mergeable state.

I'm hoping to first iterate on the original patchset from yesterday,
pausing this one.

>
> > of each other. Patches authored by Ryan Roberts come from his v1 [2],
> > updated for v7.4-rc5. The full tree is at:
> >   https://github.com/ericcurtin/linux/tree/boot-time-page-size-v2
> >
> > Testing: allmodconfig with the option enabled builds cleanly on arm64
> > with all of these applied, and the defconfig kernel boots to userspace
> > with 4K, 16K and 64K pages under QEMU/KVM (details in [1]). The code in
> > this series is not otherwise exercised on hardware.
> >
> > Tool use: these conversions were prepared with an LLM coding assistant
> > (opencode with Claude Sonnet), driven by build errors and followed by a=
n
>
> Sonnet... *shakes head*.
>
> > automated review pass. I have not hand-audited every patch, so please
> > review with that in mind and tell me where you would prefer a different
> > approach for your subsystem.
>
> "Please donate your actual human time to stuff I got an LLM to do and do =
not
> understand."
>
> >
> >  .clang-format                                 |    807 +
>
> <... 12 MiB of text ...>
>
> Sigh.
>
> Please stop with this, you clearly haven't a clue what you're doing and w=
e're
> not interested in your faulty AI slop, thanks.
>
> --
> Cheers, Lorenzo
