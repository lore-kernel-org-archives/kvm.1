Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.218.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796918150;
	b=Ywmh7oIsmdgxCBLD25Q4bXGf/4H4m8ZUuZ7uJBIazoIq+Dvpz8SINtbzJp5Nkb1n3lJT
	 mrMiHElzBS//V3N5KGvaIPrfvAveu4PuVyiz3N0IJavVN4btE/CZbjwwqwWyYEGEoVCwu
	 SBVsF+6PW9ogqWbJE7zO0bWY9xfzUAuY0v+SjMELkTwOft3C1dfkDbatdLqewbVqtDue3
	 R2FeXYWsbPcmsvWSu3UhpzYVunWEagqd0m5SIC2QBH7nKkxCVI96bFbHRxXuTqlRsQFG+
	 kXdgiv1/vR4bH2GsdQnGgjw3bDfk786UUqRB4wvqq9RqWXGvSnjh45fFugS4QkOkDoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918150;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=BvR8ROKV3uLChetiQzJpPEKDvqAvYjr4Mhel/LXnOCU=;
	b=lv1ll0oAHgxWRwuQbFgwF4aNYoX2lyPdG3xE8BagbudiEgObG1ywIXdIy256jl2VqDzI
	 a4s6+Vu84WlG3jBPGSm3wZOOzDhY6nam0UORRw5xuRKfbqbdDA11nvOGjMBmRk+pvpIWR
	 VEfEk7zFSYlMOlouqNlsaRgLerkx3+ekwuM0Y0hRq0bKWhT62uEHIlORpPAYGNQQQ7B24
	 9PDpmKrhC4Zfix10gZpnenJTn8o2RC6Bq2RaqyOz/ij0XtCI9hxLMX7LmrT6tZLw20I3u
	 Xekk1jKcjzhK5eM6cfAz1NqLKn2bSNsSWCXeSLzbMG2Av4YOrF36Dk22T1VrGJEkQYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ari06EuB;
	arc=fail smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AA0B606A330
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 15:55:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AA0B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ari06EuB
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c516a192844so329844866b.1
        for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 07:55:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796918149; cv=none;
        d=google.com; s=arc-20260327;
        b=GvCJcZQOWtw1xGVaY9ZcXI1yz/B5TsrFSFQ5kpal2QFlfzWh9I3xj1FaPo9IraDTJX
         IeMJaAP6QIA29CwcsW661t32g3XK3GtLdvKU7rmXgLHYjsJoDSSciuclmIveDfy5j3VS
         C0GQd56ngtJyM+oyoyL0EI2p9xzZDR8gj9yPRKnlYHmXQPZawqWhzpYO0cbUWtIAl3Ih
         BQi4nSMXNu8NYD2CZqjyF1V259xygi5BbCpud1oLv5zPOdOd1nGNXjuWjNZZRlV1hb0R
         /3+P5r6LL9Pp6Vf2yTUeK+SolQ01Pct8pvhDIvbZLivcnuyiHLYN3cJyChA8gy7FvTvm
         fp1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BvR8ROKV3uLChetiQzJpPEKDvqAvYjr4Mhel/LXnOCU=;
        fh=jchP1Fhq8cDsefOl5OTB2TN8s9iylo5UsIStrWh8FsQ=;
        b=YcKVmM4qophuBSL9P3GQuTTvVvKrtb6R6GeL0QH92t2CIfFW986jKaWBFfMtawsXfW
         zz5J8aBh23NGzoCMa4dBw4VAZVvTT/+aHSHWMIfSWKUtVjZP+4tmYJTSZPG04c41mQaB
         3vsqx3CbGwJmXy+e3IZSIG0t+X5iqzfA9vdSUI7igLqbEJ+e8YFSLhowcldh/Du69E0Z
         ECUmfUP68vnHLqyrnUv8MH5S/UfGt149JaBvj5cJbFRC0NfwI0JnuLi3LKhuKb95O1g3
         uMCUOcbJH2E02ZQnmvS1ZIC9Y91uRBbPMABi8nrcdDZ3elIKMmwjxzztl/n9cn/r2/5H
         nOeQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796918149; x=1797522949; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BvR8ROKV3uLChetiQzJpPEKDvqAvYjr4Mhel/LXnOCU=;
        b=ari06EuBjftn48efT93JjEuTj+0ggs9/G8BTsKevIg8DSLKw6aE8vjD0ZETaxQkU1K
         0oogiivGXWQ82/g8EsK0t0ZxiIbJBwUUIUzTWjmUGao97viUraFb2VoIa4x+A8WOnyZO
         BhEnGGgTsHu9JksARYOcFHEcPQJchuxsceWy+gtZNMY9XrslrxwlS5qjxqPZ/PCPzRNl
         Hj8Ui/HLwlp/1nHQ2gqAFbN5SwCFtn1DqL0+eutUCpcZ5UMC8yXHjQuXZqbY0g+ZsgXH
         yzszYqqQnK50BoyxE6WaLqFqBJ+mW7JBp6HuO4LanoX8bHXduncf4o6vz4W1W3XKj1GP
         h/jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796918149; x=1797522949;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BvR8ROKV3uLChetiQzJpPEKDvqAvYjr4Mhel/LXnOCU=;
        b=2d3VjHjeupdNniJA8rflDkTKAYsUslWDi2FXrUBMWww6fJDlmXo9plYVMgRq6SvhCN
         mn7S6116UZRgLwYP2h5ze5jgdzCd7sptt9W5ozgpYjDxmpW47+m8Z8C002KzwbR4BztL
         q4fxNnwHSjb5rELnA8ActbabNfutwEg6nzRDnen48GTie+I3nqvXso1i6xjVUbuxuSll
         952g+Nk2ou1zBX+kVd9PZAp2zQD7uhSbH4dJgrz5XD8U9APbNLCYSFbfCxAjN12OBGwz
         AteSAMH1T3+/efnKogSGHsnM8qjD9fhkpmO7XEfhHrMgW4hRoIQra1E9JRmFJwhXEdPz
         hMeA==
X-Forwarded-Encrypted: i=1; AL+hErGRCsHKBfewca6gLXsKx0p714GD04CqMJ5Um6FEpHQ34eiTdiDxPjj3j/DHxhPxEG5S4DQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDBBaybWIrF2Nmgbxc6FmcvZY4P4dHo87KYIkvG0gdGvxaI9yY
	tG/yqmknTA2zm3IKDPdH6mDM1lUV0FU9yzHDZCWne8lol2GdAls28SucZWT9d/DYtEQdaTAmwuC
	DpFfrd6yegIdTAtJmnxBh8n0gnAYy/lFfEUxLrhT+
X-Gm-Gg: AZFdTZfJZx00QPMG1GE1iF3ZW6hx+0gYXT5AyuORVCnTPWAkNCZsPClQDuVVDadbxmu
	0jTOKaVW9OcdEyI5+QU7l9M7AYXdZ17eBL8/BNKC66+wIfvHlYediQkMfib3ETuiSJOhJQXmAB4
	PwpZ5khCrctz6rzoQrm0UkeVkEujmm5mMFBGAfrsjOgY8VUvuc9tpnsDa3YieRPISyA7R3R2Ixx
	FSsyvuKea+2CzbPkkKf4QqVechPsLh43eEsqlzSZkJmYEd/H+p7C+G0ITbZmRI2+D3vr3pb8gj6
	ZlZ0SxiIXkadgSSleOv4AsxBWHFrROR1CkbFyHq5lhkzuv0e7oPwqju9OIZ2O4UlaOAHeZM+I7M
	yWr2g43bCj8XqMkKKxHPL+OvQaR5hGwotidBS16mVDrkhC7enVYqLpjlbreRwknTrswvhpWHZI4
	/xtaFARgpiwdQ4WBBjqsdfLZAQ+/hCWK8Rq/HQLf8fpgYodWhaycO7FXiVF5OkE61HgjW7HI0uV
	QTO3O/d+WLpa5LsjXd5KOFAo1ReciC0kiAqkhV3vxha5lty16B+4eY=
X-Received: by 2002:a17:906:3e11:b0:c55:8af2:d1d5 with SMTP id
 a640c23a62f3a-c559647436fmr348550666b.39.1796918147961; Thu, 10 Dec 2026
 07:55:47 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209163830.476066-1-jthoughton@google.com>
 <20261209163830.476066-10-jthoughton@google.com> <20261210101100.143fade6@pumpkin>
In-Reply-To: <20261210101100.143fade6@pumpkin>
From: James Houghton <jthoughton@google.com>
Date: Thu, 10 Dec 2026 10:55:01 -0500
X-Gm-Features: Aa3M54q-4iNP2XkXZGRjHg7-dh8gFNsZnWTufnG39vMD4lLJPSxUc1Iz4nKsUCY
Message-ID: <CADrL8HXiSc-xi1Ni8vE-Ds+=zNtLM0LFy-125qgYW72rT+m_iA@mail.gmail.com>
Subject: Re: [PATCH v3 9/9] uaccess: Move the NULL mm warning out of line
To: David Laight <david.laight.linux@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>, Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, David Hildenbrand <david@kernel.org>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	Simon Schuster <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org, 
	linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 5:11=E2=80=AFAM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Wed,  9 Dec 2026 16:38:29 +0000
> James Houghton <jthoughton@google.com> wrote:
>
> > uaccess_without_mm() is inlined into every user copy, including every
> > copy_{to,from}_user() call site on architectures that inline user copie=
s
> > (such as arm, arm64, s390 and loongarch). Each inlined WARN_ON_ONCE()
> > adds either a __bug_table entry or an inline slowpath call.
> >
> > Keep the NULL current->mm check inline, but move the warning into a
> > single out-of-line, __cold function, uaccess_warn_without_mm().
> >
> > The trade-off is that only the first offending access in the system
> > warns, rather than the first one from each call site. The stack trace
> > still identifies the caller, and the access is refused either way.
>
> This also adds a function call to a code which might otherwise not
> contain one - so reducing the number of registers available.

Yeah good point. I don't think this is an issue. Maybe I spent a
little too long looking into this, but I wanted to be quite
comprehensive... :)

s390 is the only somewhat concerning case, but I think the text size
measurement I already did shows it isn't important. Let me explain.

For architectures that don't define INLINE_COPY_USER:
 - `copy_{to,from}_user()` already calls the out-of-line
`_copy_{to,from}_user()`. Perhaps this could be inlined with LTO, but
my tests with CONFIG_LTO_CLANG_THIN=3Dy revealed no inlining. (Results
below.)
 - `__copy_{to,from}_user{,_inatomic}()` on powerpc/riscv/alpha calls
out-of-line assembly (like the non-s390 INLINE_COPY_USER cases below).
 - `__copy_{to,from}_user{,_inatomic}()` on x86_64 is genuinely a leaf
function right now, so that case regresses, you're right. But there
aren't many callers, and I'm looking into removing these entirely as
well. (Perhaps this line of discussion will come up again in that
series.)

For most architectures that define INLINE_COPY_USER (arm, arm64,
loongarch, mips, sparc), notably excepting s390:
raw_copy_{to,from}_user() calls assembly defined in a different .S
translation unit. AFAIA, the compiler will never inline this, and no
forms of LTO that exist today will inline this.

For s390, raw_copy_{to,from}_user() is in fact inlined, so we could
genuinely be losing registers here.
Some .text size results for s390:
 - Without this series: 21,008,672 B
 - Without this patch: +46,195 B (+0.220%)
 - With this patch: +54,440 B (+0.259%), delta: +8,245 B (+0.039%)

+0.039% extra text doesn't strike me as concerning.

For completeness, here's the __bug_table size:
 - Without this series: 178,480 B
 - Without this patch: +19,152 B (+10.731%)
 - With this patch: +96 B (+0.054%)

And the x86_64 defconfig + KVM, CONFIG_LTO_CLANG_THIN results:

Non-LTO (LLVM=3D1):
 - call/jmp to _copy_from_user: 808
 - call/jmp to _copy_to_user: 660
 - call/jmp to uaccess_warn_without_mm: 54

CONFIG_LTO_CLANG_THIN=3Dy:
 - call/jmp to _copy_from_user: 808 (+0)
 - call/jmp to _copy_to_user: 663 (+3)
 - call/jmp to uaccess_warn_without_mm: 55 (+1)

Thanks for making me look into this!

James
