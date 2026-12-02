Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796230463;
	b=CkFIWu24TLUeHZXeu9hncUvFVCVD7ngd/YaTwDdwRb9S9jlI3C8VrsKWkDq76FFVZuSs
	 cf8uLrw4ott9fXha0PU5jSI0iczf95Hnqzel1OkKyk1ej0ew7aWJF6cjuYSm9fmeuxS5O
	 h3vRo2kv2SD9t1iwHvCP56tUlUD6erC1FCUlZVHTTIFuNbPgr+aweke1NsNI5iH4ksS0f
	 bUrOH2N34LTm0/WgS/IPd5IIE7murE6pKUlakj2mXPk9wp9+Mjxhk6nGsG29KV8FUIHHL
	 pCWaa+fREp+XgGAC0uL/9CZnzqzf9n4WbtNc7jq6rkNC/cIwGtd90SgQwl3SRmqa0Sg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cBx3pVpWcr75/akZcf/siPAgYHBkVy1Ko/PPaFGxKsw=;
	b=Ib67OaQkBgxYDNlVuiabg33Z58N5y71c1jmyt5o9tZRKHWrmcZQVr63hVvDEnaHEDcin
	 +JesOR8RM0F3O3QtKjB4+8WNjsAKUJSkHlO1YszdMtljCTXhhQ8wi5BeGEI73FLBOUbED
	 g6RfitG5PsaDNUVsJGZ4iEczQzXMHijiLZmQXUX3giiX2EYklvTd1nnTUWnnFMacfLtFl
	 thbZYOiYRh8WBwRmgNw/jG8JVHEk/rOefH8r0pIPz75g+H3XPxALevGqoyQct95l/AUyy
	 fIgNpc0HFogfAjIBf1e9b2/hGjiLbXZFeY1CmXgoXNdQpl7p3cyjcnjiwEh+UpfXXFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Fh9PnY1a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3B35606A32E
	for <kvm@vger.kernel.org>; Wed,  2 Dec 2026 16:54:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3B35606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Fh9PnY1a
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c5198302d38so1422188366b.0
        for <kvm@vger.kernel.org>; Wed, 02 Dec 2026 08:54:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796230461; cv=none;
        d=google.com; s=arc-20260327;
        b=od1KXUjI6Gawawd1jC2AzAPmPo5Wy9wH35PuowMxRaRA6B1ey17wtbExLsh2IIC6IG
         Zufjt1sn+LX31sM36g+eYwzLA/S/XDg+NZ5+/23/C9/LnjfLBF5ZairOHvuRJE33LI3h
         96koKI024rWkadlK2ciMyl6Cu6AxvCOa/XJMqj8Gn41g+9YN6nGnJkBCol4rjuRobjAG
         2GVVcakyV/GvcZv9zwfZpBPJ2yS5llqtTBU9fWOoEsdIjFKA0Qjz2ye2wVKabissjQui
         qZ5aUp8YV0cA7QUXnk1WMllspYoCUKDSvXV55zI0JggFryhcW5SJa8a6bUhoFDraB6yz
         gQ4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cBx3pVpWcr75/akZcf/siPAgYHBkVy1Ko/PPaFGxKsw=;
        fh=VDhTeQ55QeYS3arhzNN+nUxFAZNPB7E9NWNvcAlSR9M=;
        b=NvgbfszrTOvhk1gaEMc/MZUuAQi/aJsCAM18eGYNlhrOnTFegF4JpcNj1uiBfsJTzt
         TbA0W2Lmeem8PAC8WnxDJXBwXWxGac/7nZwJ8GV7W5kSflGF85ZjqAUSMo4CAVAKkuRq
         /sUv4Q3BvIJNXgDvs+zPjd8mVPWw3wtyhF741ddVcyje/VB89tTBEhXHvSlwW2EgrvxZ
         JgRfDZwg8biI8QxQT0KCifu4kG//TfIDVa3ZYf3IZDO2WF4db+4Gv2J9DVV9dhKIZj/g
         4jPo59oSEjpzX7+U6uXWJGUuV4mHWYISo4OubkZQR46NjKY5FiQ9GtwYJzuNt3yLzHyQ
         HuCg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796230461; x=1796835261; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cBx3pVpWcr75/akZcf/siPAgYHBkVy1Ko/PPaFGxKsw=;
        b=Fh9PnY1agGqTe7MCnQ2gLpY2lsXyBlmDbX8iZ5xiWhzD2YxpHQ+Gr1TWCjI18zUgcL
         ZiqhGqJn3U80lDl4S/3oz+3b1BvN3CoXGUlxYBG3qqSyhCC2l2biI5TuGCel5Dkcg+v2
         q6NKzFT9CzU3T7ytD64nKJh1HBY5d9tieb7Chn7uZDkItO2DByc5gDnrW5KkoQtVPTj4
         sc1kpk/0Hurn16cGjebmp1PpbIYuqZaYK2vJ7Lbedaaqk6ye8ToOAn2jlpRmuTigyQIE
         5UZcp5HXmmVNhmacMBHOE41BpEZCsLETFBexx28FmOgFmA45+jw7SU7RuTHO2T+TL1vx
         cllA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796230461; x=1796835261;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cBx3pVpWcr75/akZcf/siPAgYHBkVy1Ko/PPaFGxKsw=;
        b=sNinX31Z5pfopzhL+zN5PupoFIcqyEtCMU1acEoXOWdj5xgircpWAQciIL6oSP5rTP
         KZTr1LCZor9yohUUBQhWLs6VxPiBMJx0Os18WbomTZw2VtMAdXx2GfkCXcSdXwXq/drJ
         QMWTGXcU+zymxuvZR/e8Q0XpXLPVSTZFU9ZdkzZvBqoYh3sDhHteQ2/gnIjILVSIvwG+
         PXaXqu7i8nr6ZWof6XSLgR4M6ge0MHHsv6+V063LiDA9A5kMdUN6AOL5XSj+afz3jNNa
         2CBs0YxIGicuIxfwL4RtqQ3IWPKIw3AlwKkH6k46gdWMT8u03bdPNZYxyyXWDdUMZVxd
         qAuQ==
X-Forwarded-Encrypted: i=1; AL+hErFptbataa83iz1b25vORvgG5+Y1jLPoXOCRk5xI/tjOU6WhuucLLFewERUTKzwFTtt2rEc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+OnsMLBJIDM3QyQuZBErrnzaQ17H8VWd9Jv2+x5+rmSz34mBGA
	MD/KGH5wTFcfB+n2cIvhdrHVO7v0/FJRM9hQtN95lmiiV9M8JfMHEtQE2SGk2EA+D0ywYYj08sA
	a7AJBzy632gcxu8TWei1gqnLdMW6e8Lj0XgNTBk+2
X-Gm-Gg: AZFdTZfqUAWENHZ6vxjA4Fv0Di+IgpwmeOtOQgw1eD9OJpl0ItNMZHPQSw56OIxMKl0
	YQCNdARG2iu0/dnTCKLRYVH0+AbOwnnvHJSTjQPr891Sj6bbvpdpzNGV2VaYDLb9C6nXyK0qEla
	DtvckIH1pQXbJpUq0CzapkA7Ekh/yRqmXKWsE50tu5/lND7/tQdYcXSTL89cbhJP5uCZSwQPeC3
	AdzB9z1pV9HCCMNWjnlJYjU5rEdAOg7q9eLh/PAC/h+whccwB6txM/imhsJUliKExIjueRM/G1X
	/pKX2By7RYJnbaBgxOc99n2xxKhhAGz+8ScKVVIsAMeiRKq+oYfXvLNg1wXI7EbpBgtd1JiVH5P
	40ycywBXWfMccwoOocR4vIBCeJdLQeO/FsannKGQWBWz9R/qhZ/CJK/wqJJ8JpV2BVl40cqbMGx
	3lAHn+9RhznWn/qNXnMSxZ1CryB2SCk3k0BhnVmqjIumY/XZf94pYoU8BzTEWTeLFctnSl60Yca
	ahi5iyi
X-Received: by 2002:a17:907:1c9d:b0:c37:8c7c:a840 with SMTP id
 a640c23a62f3a-c513a80fcb0mr3314090266b.18.1796230460752; Wed, 02 Dec 2026
 08:54:20 -0800 (PST)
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
 <20261202023920.595207-12-jthoughton@google.com> <20261202123552.32c99eef@pumpkin>
In-Reply-To: <20261202123552.32c99eef@pumpkin>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 11:53:43 -0500
X-Gm-Features: Aa3M54oaSUdvU3ORwDXYhZM02sfNqOfdf7zkNs5FPIhx_h14qA-r7HN_U7R9g0g
Message-ID: <CADrL8HV6W3Tfhd7Ghf4TtQPVioYws7zKfBBws8wQZZOZgi2Qig@mail.gmail.com>
Subject: Re: [PATCH v2 11/12] uaccess: Refuse and warn on masked user accesses
 without an mm
To: David Laight <david.laight.linux@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>, Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	David Hildenbrand <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	Simon Schuster <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-arch@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 7:36=E2=80=AFAM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Wed,  2 Dec 2026 02:39:18 +0000
> James Houghton <jthoughton@google.com> wrote:
>
> > With masked user access (x86-64 and powerpc), mask_user_address() and
> > masked_user_*_access_begin() take the place of access_ok(), so the
> > NULL current->mm check that the previous patch added to access_ok()
> > doesn't cover these paths.
>
> Ugg...
> This adds a conditional branch to hot code paths that are pretty much
> carefully arranged to not contain one.
>
> The WARN_ON_ONCE() also add inline bloat (more so on some architectures
> than others).
> (The same is true for the previous patch.)
>
> Adding tests to the unusual call paths is one thing, but not to the
> normal paths which always run in the context of a system call for a
> normal user process.

Thanks David, yeah I think I'll put the checks back into the copying
routines and leave them out of access_ok() and the masking routines.
Christophe and Dave had similar concerns[1].

The WARN_ON_ONCE() bloat is real but doesn't seem that high; I
measured it[2]. Let me know if those results concern you.

Thanks for the feedback!

[1] https://lore.kernel.org/kvm/b7a920dc-a150-468b-bee1-1c2c22dd75c5@intel.=
com/
[2] https://lore.kernel.org/kvm/CADrL8HWVE7Zj+kFEZbrf16nmmdOONWpobZ7L0KBiD4=
-AcysFkw@mail.gmail.com/
