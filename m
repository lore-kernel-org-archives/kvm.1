Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796229679;
	b=WzRQgemtnppkQqCxsrd+A25tOVGx72wvD6gVyJYoAebJ4ezk17H/fpKNr8sXifQ2RBJt
	 gI0KpF8n2oTtQ60X+DhgjTu3Ncpjf2HowwPCIFbRgFGoNEvp1TZ5uehms1NGwTCfIH6Ek
	 SSoUtQl0YoIljCJlJa3LI62mnycjZ6+lg1AZ9qzdfGu5X+uhp+TS4cQcU/nbsu31wSqxX
	 bV5V3ZcbTnyIMq6gtvSOHDOlDXCRcJ7MGrxoNyrrCtUaC2hjSV7rP0BTKYaJU70gRDDJz
	 b/uKwoYCUugXfERwb3xeVGmD/Ao/gAsgKeohZjGt+5El4pP1Ma0b5Gq13CKvMg+JGrw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229679;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VkB/j9IY+KR8BTJRYWghtN0EmM7CnZaMkFclM35z97E=;
	b=YY6wHj4cF/OvayOhBq1HlJ6z3MxwR70GnPkrpXMIB3Fh9FsjrXkybsT/T2cyagMy74uT
	 L5IiUzkPo4NHg1mHXrMcRqVwObNO+v3xa5Ua8firAyLYPBWGTpKksHRK+qAaes/zgVB15
	 63Q1NE8t919B9XSjcq8z/e6Lsoqpstukef2ssmALcM8ZMbfij38eVy3EeEDvIM/iULm9o
	 8rxzoKmGjZ5MSL4hslYUpgioscEXmWeR7NVsyDjFUEnNxh8VMbnTa2Hza5axkVM1J1qlW
	 +VZdJT4d1XnEiUjI8vIurvCTQz1LgIUxyBa77QrO3f2ZJKmC3rwk+gPN+cqMdhccy0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YLHuVWcL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73412606A331
	for <kvm@vger.kernel.org>; Wed,  2 Dec 2026 16:41:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73412606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YLHuVWcL
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c4203bbb1e9so2265529666b.3
        for <kvm@vger.kernel.org>; Wed, 02 Dec 2026 08:41:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796229678; cv=none;
        d=google.com; s=arc-20260327;
        b=hEHxWOKvPMhVg/u3NKArPBa+dTL0f0q8vZH8lHDw6C0aXxBGjsqKBs1l6EYPDNB2Av
         1L/apEbrDMPM2FO/rzPMNxM/tjs5fs8C4CW/o+GW/xvUKp9hqEJ8LpKthMixefbEwrwn
         0I9zoeEMOrQCvUL7cwlFf1Nx0IHOYQvKyH5dstn6ukiuqvLhOA81KeX9VygKB2jtehJ9
         wliRkC14jy7bbIb38UtJ44LBhec9XZy2o9bzjsjNaDRQv+DmTWAmhgwG73xs/7pY02Jo
         UL3nDXulfERYfupGMTHj8I5FTWzTHR4qCeMq+AYgy5qFEj09MrLaU/mdGK89mfSnmoQ9
         xT7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VkB/j9IY+KR8BTJRYWghtN0EmM7CnZaMkFclM35z97E=;
        fh=62qnO8wzEsWs4KSVLKa5dt4kPKIUDvxXbEWMla36pvY=;
        b=U+yn1CHG7kydKtA2sVeo0GGOdDxMXxFYZ56A+yoQtTw8C9DjDBSo+vZzQW0Q227dqg
         ZMOaqKjrmwGC+QidTGODhQ5Y/DEv8OXzUIFnp44gGN6UetngPjS8vhMTg/V8edpUe1Ww
         i0yydZTGXNs8kT1RxaPmxFlBnBfQTXEZSqT8GVaIt4VExvchooj3GEJL8EB7lySSsdHq
         1ZbQi/W6nf6jUxp/gvREOPmPvR8w81by6mE16G2peLVQ3k7kckQiP59Ar/P39wxT2hCN
         lPSM1rKXh/eelGq+wO+35+GWmMCkGGAcXua1wh3JLAcNc33UJUKZ8ZQz6rwcyoyUmvKq
         la3Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796229678; x=1796834478; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VkB/j9IY+KR8BTJRYWghtN0EmM7CnZaMkFclM35z97E=;
        b=YLHuVWcLJQy82n3iq3b7BjtKd8jgtGm65AJL+30twWNAP4WkoU2GHwUMnaoattCgzH
         Fys9xuqvzOcvFsRmRGVoA0F8N4UgBWe/adDD5q2lyxTJFNWLCDYuqAMnjsX6Q8+UdXDu
         ulLIb977cMFjNJdwnK/yUiZHtvl4Ox00UzJ9dCPg0iSXzqtRVqovOm3b7tbV7D98Blk9
         66M/wy2nBJ3y0sfTq04LYmCNI+YbfvAZfZxQqoF6O5MsGm/JLpmPniClL5VoJadXi07m
         eTPYYpHVPedBVtYWreyNJXuSVLL+1bDQGXbk4Ri7UgGXnWHyVhIVac1MSgtZwSYE4pGE
         wbLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229678; x=1796834478;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VkB/j9IY+KR8BTJRYWghtN0EmM7CnZaMkFclM35z97E=;
        b=G6Z7P5uueA5Ayl139xKEA1gSp3vlXov2DYHp69IXzpuUVLbhveH+jl8OeHqynyc6fb
         Pz28VdW+GvLhY8FNgN4k2s9Lacp8N3zj76jFiYaSmq5/IjP6UH/5YRD5cyBJOSAHNEm5
         CDGyxXE5jC2YbDM80Jhd9MVTICXWZK68orn+WVB5fG94OzRoUp752OHOIDqflMBCr2ch
         Cot9pBkrw4fmOccriSG/XleU5FwYzL7/jGEaoZW8qhIO9/YMdlL8sZkpnbJesQePNKwQ
         BrCc4yAM7YfPoni2CgKxhvS4gkijp5BKk9PtVlciIbH6IcoN+nFP6FlUQaOH3BfWcW/K
         7BqA==
X-Forwarded-Encrypted: i=1; AL+hErGGJlBl3Ce8zMb20nv7vxyv+cjSywTkulT8YZ3SCPRqvTUONqqE9e1nRfoDz5cmi7knuIg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/U91oqBDlLBQgOfepFXAJAmoXNcP8faqx7yiocFkfd73AItY2e
	UdBaozJWTcC3EDZOLt0dVX1eSyI73jxJT3d0V1nODRkelfFAZGEO2wkcjeEScKULGYLVE3Xm2u9
	0Tz2wK0nByRdl8u9wB0YZxFIqNqVXBkEBrfxPgsqK
X-Gm-Gg: AZFdTZfpdn6voSKJu/GN49NKTJiqXqfvt9vQMQmfz/M8E4NBGOxaCVHG2dF+Q8/KXC0
	KYli/HzT05inLwP0q0T4ag2pqCu0nOvOa5+cJqWIgPl77eeJMbDJRFfGCpHQ8RrpCo9pkNQ18OM
	Jo4rBRDe1yBRwk41g+p4Aw9L3ekfykyv9ykhKce5ZLl7Q39yRUW0joXn8hQHY1qr+VV1YcUanU0
	EBIQxVR+WNmFWEHkT2j4h8IejZZvESprsbdwCHJEB01Zdm7cDGrPtSbUEF8JpWu+5vqDK0rY16k
	+DmvjBrZn55mVvhu5ryEF9xsY9UZ7Qh2YctHSTHbxo2Dxt9tiQ8yZftoUnYO6tf9YLGIVWZS0nD
	LpxMMWsIie9K6YV+88GZN1vvM9aqach6e0m8oIYd3LE11RNsclo31DPuiU8T4BjfIrOmLIVMFph
	ogtrvQKI8M3cp3p3WFjSGybWDRLG3pnfiHEolLMp4tu0/+ekcSru95lh3qkJPrpF+ZvWGdvLHLH
	8lSnY6w
X-Received: by 2002:a17:906:2b0c:b0:c51:22b1:e797 with SMTP id
 a640c23a62f3a-c513a5e20f4mr2738356966b.10.1796229677262; Wed, 02 Dec 2026
 08:41:17 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202023920.595207-1-jthoughton@google.com>
 <20261202023920.595207-7-jthoughton@google.com> <DN9Y8L5AIGLD.W827PTR0U1KG@gmail.com>
 <a611a1a5-e20f-4ff1-aeb1-520a307e6d30@app.fastmail.com>
In-Reply-To: <a611a1a5-e20f-4ff1-aeb1-520a307e6d30@app.fastmail.com>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 11:40:39 -0500
X-Gm-Features: Aa3M54qH3Ajv-WFQHf57TkKQIP6_G21Svxuu-7JqNiv_3bwvOqZ9hx-qfTPH_MA
Message-ID: <CADrL8HXNem+4wdiWfbMURp=wLwRaocEwX0PHNEo3ajgPzBkbew@mail.gmail.com>
Subject: Re: [PATCH v2 06/12] bpf: Don't read user memory without an mm in
 tracing helpers
To: Arnd Bergmann <arnd@arndb.de>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Sean Christopherson <seanjc@google.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	"David Hildenbrand (Red Hat)" <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	"schuster.simon@siemens-energy.com" <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	Linux-Arch <linux-arch@vger.kernel.org>, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 8:02=E2=80=AFAM Arnd Bergmann <arnd@arndb.de> wrote:
>
> On Wed, Dec 2, 2026, at 05:07, Alexei Starovoitov wrote:
> > On Tue, Dec 01, 2026 at 06:39 PM James Houghton <jthoughton@google.com>=
 wrote:
> >> +    /*
> >> +     * Tracing programs may run in any context, including kernel thre=
ads
> >> +     * and exiting tasks, which have no user memory to read. That's n=
ot a
> >> +     * kernel bug, so fail before the user copy helpers warn about it=
.
> >> +     */
> >> +    if (unlikely(!current->mm))
> >> +            ret =3D -EFAULT;
> >> +    else
> >> +            ret =3D copy_from_user_nofault(dst, unsafe_ptr, size);
> >
> > The nofault helpers exist for callers that run in any context.
> > v1 had the check inside the helpers. That was the right place.
> > Nack to v2.
>
> Looking through it all again, I agree with this now, as it simplifies
> the rules. If {copy_from,strncpy_from,strnlen}_user_nofault()
> silently fail on !current->mm, a couple of patches in this series
> are no longer needed, and James has checked the remaining users
> for correctness.

Thanks Alexei, Arnd. I'm happy to go back to how v1 did it (so we can
drop patches 6-8). Here's a WIP of v3 if you want to take a look [1].

[1] https://github.com/48ca/linux uaccess-v3-wip
