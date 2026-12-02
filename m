Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796184427;
	b=W7qrdnkNH6dfKY4RrHtBz6uP6n/uYR5d9fHaQki7HLbUXvo4ZlY26DPmYgR5DBsbZRK7
	 HWwFVvIa6wPxZ98bezbld3xA9ly08/e1MQFr16Q//W+Og4uaWysrFuWEgZybFvWiknuxa
	 gy5Ql3uuEJTsOlyE7UP/Ep0hoBQxKuHERg43Vy7w/9jj0i4g26itXtzmjfeW5sLk9jW7i
	 5oY2EwIav5uHyrEEShvfKyzEXJW2bWyZHrW1OnLviPLwMDiyFb0FDKprW3nJvMphNEBX7
	 d/lbRDQjmz5XxxB0nr2Qgnh+zQxoFHZ1xYsQGR1YGGZfK9oOnuI6XARlKT7qOqyrHAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796184427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Subject:From:To:Cc:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=ICAIu5rsNFAEp+o5alrfqdl+znI9wwcst/4cqHXUf6U=;
	b=LOeIPnLkLuRng/Dbb6GSDHfHhm9hkteN0nbaqCPdu7Un22KikClkOiUDUrmWE7lt9y2+
	 /XJWv6D8+Qn3KZ+y4vUYd8gfJAmtsYKXMcOhWNHxStWb5oVtwAuPT+7QoGfuDABqIFA1r
	 j6K6Xn/Fvx4JwhylCKEXRILxevcobEVM4HOeO0xVijvEgl9BaqW5WqFtctHsj7GDUt3HH
	 5qqL0TMfuDHg8v+M1ZG67UYxCwiSa0lZkTKjHdeRzBKZ5OIktw23dwUUWbwgK6sBRho1R
	 H/NhV1Vbt3/hpPBaney+hw/jGSaOO/ZDfmx0Ow2Zm5PuyfiV6ZvDBbC8ej3d9HN9OBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XHjqw7LS;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEED8606A31A
	for <kvm@vger.kernel.org>; Wed,  2 Dec 2026 04:07:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEED8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XHjqw7LS
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8d1aec63541so2378761b3a.3
        for <kvm@vger.kernel.org>; Tue, 01 Dec 2026 20:07:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796184426; x=1796789226; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ICAIu5rsNFAEp+o5alrfqdl+znI9wwcst/4cqHXUf6U=;
        b=XHjqw7LS97Jf6ow0mBEQacQDjPFfNoOCJ1DEpKaIWdZbjptrkLaKjWCTLMQRA6Jiqs
         GvhGHMRibNLz1l0tN7yeme5B8HFYdRuK+jl2EbPwbrz/9ighFcY6vD3UJJbsrBpFy5Xj
         JYGb99XVJs5sWaN9K/4NLt7RPuZlvBRyo+6jrJ6NzWDnxCdqx1DG9hAeASSv1Aay/KRa
         mIxOkOb/fOjTSDgn05YvOJoyN7aaNAyBTysiP66wOY1biU/D2c8lPSMygyxYmKQzWDEK
         kFrwoTILFkjwzLVCdNaDLPKOyyQjBh7JC0HjxQHHb3qwz/eO/ZWm1rD5Li7BlrS4z6pE
         ngtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796184426; x=1796789226;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ICAIu5rsNFAEp+o5alrfqdl+znI9wwcst/4cqHXUf6U=;
        b=M/Jn7uTZx49neApg/0hGfHJ+xdvdnzTurd4+3gkRs7G9c3VeNgsXXdLA5WUG9A3ERQ
         Y6JaYJTN2FN1sZzrZKxmV599w2wMol42+dzMrSKs7LsVPMxY9Q7ZxJAybHLnjWf+CbL4
         aG8oQ9xdCYgEMJjqx2UerdoRr2R/rpAxUBTalnPcn2JQiGefMgf5O6aLFQILrXxNsX+5
         RWsgspmt81HJCQmBJo2sAg3fca1P8hxGEqAxbIxspYwMQh8tg0b/sy5wK3+jnTEdRvOO
         iT3ExQfJ5TmyPGQpmGGvjan1H99PzLoLQK4Ny1+JJp2FU5MzAYY7365QeMy3bmAuOVa4
         uGMA==
X-Forwarded-Encrypted: i=1; AL+hErFKuiOL5KlYs+dFE4FISADpY1pJgftNEy8rBCHCYIpBUvdvMiurNqORzsERRc35AOas8IE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+6dB2ksmS46MArtvWM5CN2GQ/1L79zKCgyYVBG/y3pDOMIBg8n
	iEFXERXIRY+TlZqeaFNpLsEfyn+CuGlc72i1wQqOLo2AHfSMF76Ynori
X-Gm-Gg: AZFdTZcNqW/v9ZZg8uZwXPGMsdmZSV2xex30DPJW0EYcQ60LDZ+q2BhfQzOiKknW8xC
	nAViFyBd3rbOphnO+UNxVhY9TrABf2KafP7CYm36Vaf7XHJrPsKVSdjo7B4LKx24cJ3CCKD+dxX
	3miOVNQTeDyLYIg3SrdpJtawyDPeV2U6uVb4+HZLh/Yi5WLYbT/PAZ4tZZ/p359bSv+BTofFuPx
	z95ZzCVqSifM3FTGORv6zhcsJLG8oyvVb/8DF+fif6HS5hoMVIL6lQU8tb3xjW54v+AUuEFSnzh
	HagpD/SI8tLQ5W00KqlTEccgA0w4JF3ChsVH6Z5bNyPUNUviJHlhLzovrGc7Lv5Jh6IEbWzSuaq
	6dbHJ0WV5SoMuXbot4fZIqyk7XdGimqB6E/Gpi8+nzWjWXVB9L/WIejBb9k4kWJiaiIUzYbHfwE
	ZfwZGm3BNooh9rSphAO250fXxMlGEDImCi1IHs/aQJJkI1Xg0jQeiyw9wLZuuI6K7TeJlRqCnJL
	1y+Zh4hPx0CYc76/JTc3LMoLF1J2FXFVQ5ig5yYYa33PQVlTmVPAEvXpxKza4fJl2pFOWlRJ9hN
	6CvZ9312gTqW6RkyzU2dGMhjflWMTSxH8UkoRcnSBcwXKH4DKyflGw/HcrFr6dvYqOpjPEXrOdg
	5LiCBg2nasuuIAk4goJDPC1hwN8NErin5mVXnN2FWmnOh0YOS95oFw/o=
X-Received: by 2002:a05:6a00:10c4:b0:886:3bd6:fe65 with SMTP id d2e1a72fcca58-8c87b9d0526mr41994300b3a.19.1796184426014;
        Tue, 01 Dec 2026 20:07:06 -0800 (PST)
Received: from localhost ([153.61.198.254])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872951febsm20735054b3a.14.2026.12.01.20.07.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 20:07:05 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 04:07:04 +0000
Message-Id: <DN9Y8L5AIGLD.W827PTR0U1KG@gmail.com>
Subject: Re: [PATCH v2 06/12] bpf: Don't read user memory without an mm in
 tracing helpers
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "James Houghton" <jthoughton@google.com>, "Andrew Morton"
 <akpm@linux-foundation.org>, "Alexander Viro" <viro@zeniv.linux.org.uk>,
 "Arnd Bergmann" <arnd@arndb.de>
Cc: "Sean Christopherson" <seanjc@google.com>, "Paolo Bonzini"
 <pbonzini@redhat.com>, "Jim Mattson" <jmattson@google.com>, "Jens Axboe"
 <axboe@kernel.dk>, "David Hildenbrand" <david@kernel.org>, "Thomas
 Gleixner" <tglx@kernel.org>, "Ingo Molnar" <mingo@redhat.com>, "Borislav
 Petkov" <bp@alien8.de>, "Dave Hansen" <dave.hansen@linux.intel.com>,
 <x86@kernel.org>, "Catalin Marinas" <catalin.marinas@arm.com>, "Will
 Deacon" <will@kernel.org>, "Paul Walmsley" <pjw@kernel.org>, "Palmer
 Dabbelt" <palmer@dabbelt.com>, "Albert Ou" <aou@eecs.berkeley.edu>,
 "Madhavan Srinivasan" <maddy@linux.ibm.com>, "Chris Zankel"
 <chris@zankel.net>, "Max Filippov" <jcmvbkbc@gmail.com>, "Dinh Nguyen"
 <dinguyen@kernel.org>, "Simon Schuster"
 <schuster.simon@siemens-energy.com>, "David Sterba" <dsterba@suse.com>,
 "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "KP Singh" <kpsingh@kernel.org>,
 "Matt Bobrowski" <matt@bobrowski.net>, "Peter Zijlstra"
 <peterz@infradead.org>, "Arnaldo Carvalho de Melo" <acme@kernel.org>,
 "Namhyung Kim" <namhyung@kernel.org>, "Steven Rostedt"
 <rostedt@goodmis.org>, "Masami Hiramatsu" <mhiramat@kernel.org>,
 <linux-mm@kvack.org>, <linux-arch@vger.kernel.org>,
 <linux-fsdevel@vger.kernel.org>, <linux-block@vger.kernel.org>,
 <linux-btrfs@vger.kernel.org>, <bpf@vger.kernel.org>,
 <linux-trace-kernel@vger.kernel.org>, <linux-perf-users@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>, <linux-riscv@lists.infradead.org>,
 <linuxppc-dev@lists.ozlabs.org>, <linux-kernel@vger.kernel.org>,
 <kvm@vger.kernel.org>, <io-uring@vger.kernel.org>
In-Reply-To: <20261202023920.595207-7-jthoughton@google.com>
References: <20261202023920.595207-1-jthoughton@google.com> <20261202023920.595207-7-jthoughton@google.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Tue, Dec 01, 2026 at 06:39 PM James Houghton <jthoughton@google.com> wrote:
> +	/*
> +	 * Tracing programs may run in any context, including kernel threads
> +	 * and exiting tasks, which have no user memory to read. That's not a
> +	 * kernel bug, so fail before the user copy helpers warn about it.
> +	 */
> +	if (unlikely(!current->mm))
> +		ret = -EFAULT;
> +	else
> +		ret = copy_from_user_nofault(dst, unsafe_ptr, size);

The nofault helpers exist for callers that run in any context.
v1 had the check inside the helpers. That was the right place.
Nack to v2.

pw-bot: cr
