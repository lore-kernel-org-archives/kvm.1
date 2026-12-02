Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796234125;
	b=BnheD4MKhmDP+XKZs32aQ4pKixoiGm3n8998S8iy31Q3LyqP+Yd9dD042c4fc0cTDxcQ
	 Bbct0qt/4DO4PNxqJAJpr0i/RTBwlNBpARr+lcGuQohQtTU1X1sfTKUO+89XxX6BBCtQl
	 aA32IWtTBBI49w+C3KJFvLk89Bl7RH+c+4oNmPESxxFbyeHRJbhx8EKDOt68rdH3zxT88
	 M2zvUEoIFOFHrwXIdmbbDM7vsl7DcXEVCP67Z0+1Y/61aUoYw+EzcnaA7KqGv6pQ5LeGf
	 2DaOGLtHZ1ylnTb7pSFIzVLk5h0DPFwSckUVwTUpqT/8gJh9uK0xfUV0WGKnLQ/Zcig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796234125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=er6n8NTqcmG9S7zEzjfKVFOQqevfIQ63FthjCWjVPtM=;
	b=F7K9yvM95FkaE39CTPsHba14OnKIq91H1Fltvc9YpXW/XvaIJxsrIeadgapBck60tmDU
	 NyHitbkDi2s3+0+4tfu0FhP+1x9hKG3B8DxvlfaHqgGFIDpw0DX7YjKZtkLhHHRa61eNK
	 gw8obYnUVd6yrn1+dLokiL4zIUjhPuWGOmIPt5iP4/vC4GJgnX9HvlImZ6Y95Md+5Vecn
	 bQxibUA1VTdZW3azRF/debXyw4i6VzSBtqhmSiy0UtSHUqMceZimCUeaD9v6Rkq5dumtC
	 sCjugjLJQl6ex1CEkeojWpr/KdViz49bpFk4eYOxbq+8V+ZTQ2FihXGJQgGxS+fj1rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G7XbM4F8;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43643606A33A
	for <kvm@vger.kernel.org>; Wed,  2 Dec 2026 17:55:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43643606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G7XbM4F8
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso5979077f8f.2
        for <kvm@vger.kernel.org>; Wed, 02 Dec 2026 09:55:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796234124; x=1796838924; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=er6n8NTqcmG9S7zEzjfKVFOQqevfIQ63FthjCWjVPtM=;
        b=G7XbM4F8xKXbcBBqy/J/V3uMAjl48/fAW3swAoflcS8O55Xy8ya5eg7+fYE3m6rOd7
         4atpByzLv7DmrjhVdrmRHXaT/0eLGkdFfUqq3dK6ubkaJrqRsAWtEXi7lCZwAsYSIfcb
         x1FpQU/JqeqCYpkk8HNai3MZlgyCQLD+vBDgvvrn4HuNexD1GEu1joS3HwRoP7g7c1lW
         Mgl5Utpb3EgFLYxwZ5MXg9TI8jh2zXIqAsmPb7mCzb+5QoNKuvd01Bkhstr0LI/AOBKp
         iQ77tYUWgA0fhLgekO7zY3WMFiPRUhxVpUdpGWo08tKNWqkj4/83V26PPgH/bEkP+V6A
         mpWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796234124; x=1796838924;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=er6n8NTqcmG9S7zEzjfKVFOQqevfIQ63FthjCWjVPtM=;
        b=zOLBHWToiAx6Cp2UBI5OYp3fhsA80FnZ8p41YJGt/8t5/MnE9qyaLa/4EUHfg/YA8g
         7vnM489QiRSEJo63gz7+fpsFUWlvmmXPoA7ZOzRTjjIM74ZrkxWLW9RQUlKuGNCkXEIB
         jaBAhYHsVegxppdZCqr3kiUF5JisnPZKDyu3+l5UKvFJ3PEOrANK4d//efXiNwuJb4h4
         B1c+OsOSkyXq1xIe3oEsvm2MirroD210wV6f6f9vOkv2/S+cjPFBW0Qd0alaO72Uvs3i
         lkd5w4CVcGWWzO5ifPs8K2l+/cNkNPBTguRiZ92VwrNaLwzH4YslrZNI4e52nZ68X5hZ
         fU0g==
X-Forwarded-Encrypted: i=1; AL+hErEhzi2p0XUIiZpVQdMKRnhp2tBWeALkhyJagJBELrTerPFFuF2K8lA9hNIRa0e8+MdbWm8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8IEv7ucdKZrmHM3rLtkup22lY15HZ7dSUz8lbdLt6q9M/OKyav
	S0m4hr5c0HQyP/i/e21+kuFv1ldnk1/BM+Tyma0L4BIw/fmgoBIrruT4
X-Gm-Gg: AZFdTZd3danjTcohiNEduKBs9AxB7NdxNRh0BVIYaGYYxs9DKOi1WIgJT+gNcP6Un24
	5GEIVd9BvsSe07HF3o1DhUWr+kbuGm1/Gyvce0YqVbDqJRtKCypJpS5ZJiyjZAcgeWgVbcZbzTX
	/YYV8PhTM/Mo3VIM3NS6zRVWy/NZ+Lm8Dpt161qCEHk+TSPDdahAUVIxnZb9KLvsgPmBkVApdIJ
	paoWyazkwsO3Ean855iZPSePf6ejfZxCPu5GVLK22ncOpC/H74n5X0CvCqBaiYfiA2xCWVdtt25
	tCQXZpCJgx0GfFv8rg7I6bEQWV2KAtWz5amsGOR/hWdCd5byg4r+zJANhI4RJKQtHx9ZpkkkU0T
	2HO0RT93wCcS501VSpwdmTvWZMGgAXP6Ag+v7P2Pi7+5l0ss5qkeLMOXYkD3GNEROhF2Fu2gUrG
	LvsaCS5nsygMm+wrtdX0yiWRZJMsdsmSEdFn2O9lU8eDauGB+1ejLvXx7iJvZOSDVyJHWQSgg5F
	Rr0NaUQC43RrA+QhK5Xs38q8xAhaIjqHVnkvpCk3uuSZFfV3s6nVdr6+yWTZpXFCNbFg+oUQjTA
	+6imcREp0tfUaV03ARENDvE83n3gZTuqQdY+lyKX/PH7F1xWdxxydVlZrED8BcxcarU7B8MxlhM
	ntrWKEFeXuw==
X-Received: by 2002:a5d:5887:0:b0:4ac:84c:70df with SMTP id ffacd0b85a97d-4ac085bb48dmr76337620f8f.45.1796234123552;
        Wed, 02 Dec 2026 09:55:23 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4cedd6e042asm137461f8f.41.2026.12.02.09.55.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 09:55:23 -0800 (PST)
Date: Wed, 2 Dec 2026 17:55:21 +0000
From: David Laight <david.laight.linux@gmail.com>
To: James Houghton <jthoughton@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro
 <viro@zeniv.linux.org.uk>, Arnd Bergmann <arnd@arndb.de>, Sean
 Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>,
 Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, David
 Hildenbrand <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo
 Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen
 <dave.hansen@linux.intel.com>, x86@kernel.org, Catalin Marinas
 <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, Paul Walmsley
 <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou
 <aou@eecs.berkeley.edu>, Madhavan Srinivasan <maddy@linux.ibm.com>, Chris
 Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen
 <dinguyen@kernel.org>, Simon Schuster <schuster.simon@siemens-energy.com>,
 David Sterba <dsterba@suse.com>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko
 <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya
 Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, Matt Bobrowski
 <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, Arnaldo
 Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>,
 Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu
 <mhiramat@kernel.org>, linux-mm@kvack.org, linux-arch@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org,
 linux-btrfs@vger.kernel.org, bpf@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org,
 linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org,
 kvm@vger.kernel.org, io-uring@vger.kernel.org
Subject: Re: [PATCH v2 11/12] uaccess: Refuse and warn on masked user
 accesses without an mm
Message-ID: <20261202175521.7e07b477@pumpkin>
In-Reply-To: <CADrL8HV6W3Tfhd7Ghf4TtQPVioYws7zKfBBws8wQZZOZgi2Qig@mail.gmail.com>
References: <20261202023920.595207-1-jthoughton@google.com>
	<20261202023920.595207-12-jthoughton@google.com>
	<20261202123552.32c99eef@pumpkin>
	<CADrL8HV6W3Tfhd7Ghf4TtQPVioYws7zKfBBws8wQZZOZgi2Qig@mail.gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Wed, 2 Dec 2026 11:53:43 -0500
James Houghton <jthoughton@google.com> wrote:

> On Wed, Dec 2, 2026 at 7:36=E2=80=AFAM David Laight
> <david.laight.linux@gmail.com> wrote:
> >
> > On Wed,  2 Dec 2026 02:39:18 +0000
> > James Houghton <jthoughton@google.com> wrote:
> > =20
> > > With masked user access (x86-64 and powerpc), mask_user_address() and
> > > masked_user_*_access_begin() take the place of access_ok(), so the
> > > NULL current->mm check that the previous patch added to access_ok()
> > > doesn't cover these paths. =20
> >
> > Ugg...
> > This adds a conditional branch to hot code paths that are pretty much
> > carefully arranged to not contain one.
> >
> > The WARN_ON_ONCE() also add inline bloat (more so on some architectures
> > than others).
> > (The same is true for the previous patch.)
> >
> > Adding tests to the unusual call paths is one thing, but not to the
> > normal paths which always run in the context of a system call for a
> > normal user process. =20
>=20
> Thanks David, yeah I think I'll put the checks back into the copying
> routines and leave them out of access_ok() and the masking routines.
> Christophe and Dave had similar concerns[1].
>=20
> The WARN_ON_ONCE() bloat is real but doesn't seem that high; I
> measured it[2]. Let me know if those results concern you.

Try one of the architectures where it ends up being a real call.
IIRC x86 manages to use an undefined instruction and then do all
the work out of line in the trap handler.
The issue with a real call is that it reduces the number of registers
the compiler has for the enclosing function.

David

=20
>=20
> Thanks for the feedback!
>=20
> [1] https://lore.kernel.org/kvm/b7a920dc-a150-468b-bee1-1c2c22dd75c5@inte=
l.com/
> [2] https://lore.kernel.org/kvm/CADrL8HWVE7Zj+kFEZbrf16nmmdOONWpobZ7L0KBi=
D4-AcysFkw@mail.gmail.com/

