Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796183370;
	b=NTR+TzhGUe6+zuCHjEmnFuS8yb9Mom8Aq0aXom1DAwBfODHThBdjXaMyd70c0dqX3Uq2
	 5bq+h1+p/vZRuNjp1/WlYoarNC6nH3Dx0xJ5gn5VWjyf1TyByuY35redG1RvFmkO13JBn
	 JmKJnevs8CedH5Rsc2dWnwew2mE1FiVPHnqw2ivDR6wLzrwFZDk62W2HY+DtliR6gw2K9
	 pTneodrgC309pHSctvR7pnUSyc1k9m9BOtVVQZHANZXqkL5qumP8AZsK2lBMNCbXztMcS
	 UBiQxPMNBx35oIsWLpL+Fhysc3rDy4uXs2ifRm0kwQXU1zc93UGQo1O9A8rLnO3Z+pQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5ZS9emfQaqfzQsXhNBLzEfZOdQa0mHpQNugXwWtvFf0=;
	b=JNxMiHQ1s9PoYVb12W7Y7WPGCoJPq6wmswb10vkBFGJKCfR3JG4H6xsgrypFKtTKBRkH
	 Z9b2i98TZaBCHkFTeCORSMiZuxbY8WWz+MIdW6HlOupJMAjmXAWBqaEWSCb8ZoDPEn6rh
	 WfIdmABH+TpednNJsVeKj3DN35hAaistPF8I58BDwClOvpzMhs+WuDd2lnkcFHogNJeAP
	 2w1DhEse1nc2YmajRt8wQOv34g674aKVciYd5VyzjRUwWZgXoHlFtE5psMY22dTC8djY6
	 ZGVlXo5vN7kLat3vi8IDV+4MZMR9vpcNdhPLorX4jbBlmwQoL6RgUBwadgE6pCkrD8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=Kbti9Ie1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D762606A32A
	for <kvm@vger.kernel.org>; Wed,  2 Dec 2026 03:49:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D762606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=Kbti9Ie1
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cde827b7b95so4525188a12.0
        for <kvm@vger.kernel.org>; Tue, 01 Dec 2026 19:49:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796183370; cv=none;
        d=google.com; s=arc-20260327;
        b=jV/kO4A0I5rpTdwOjvv+bqfTEGCasyiFfYL2kA1e/mnGLIFmx2VQXnWa5YjSx2lRLh
         faSw527pZL1oi0vegg2HMV2A/Ew9/KfF7D9goJk6M3V92iWATz/JPcI03NjZciCNwAKA
         qq/k6O4QN289EqE/ZC3qqtMgLjbIC/vdFhdekefB95JE+59sela6GQwQ0SYpVUf6BzGS
         HbLKovaklzZBIqS1g73CKDkxL1x1eGw4fRmDp4gsAeFm+gIhnhe/45ZboSPzjKV9kjMW
         ofmV6B45xy5lqNmQteUvbaDhi5tzyDSEsW4BMvUfb582V7y0y+M2IVIcba0A/asidG5g
         5C+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5ZS9emfQaqfzQsXhNBLzEfZOdQa0mHpQNugXwWtvFf0=;
        fh=Cq9C1CbKRwWejOrHX4q9MR44P12v7YGTJ6MEvpiWx5U=;
        b=KG1GG3G6CIXCO5inUv6h800c1oithIQL67nfUQ/mwlYYt+eelrQXWqd49oTMAluM3M
         xqh1yllrozqFuYA1lxlifiXbxC9HyeQ1wLdT0C/JuKJdnmmuSczN7vVyotqfEZretwWv
         jA9gJS7hZWxuKSoERjWYLV1uEljdIdwIWabw4SmhH4tHt67HXdY6fJyTT8VHQ3PJlI1q
         TCdQw0At/bJfmp8rFXPG1XsK1AA9aMoWFgchyJAdyHM+YPkLVgwB12SfryYSlxjL02/l
         pvQhHxKIctuaomXlf6kMLPYmcTBdFIxWrTQUQzRAvIS1KLZH2W9XDUapIMhv3BNWHHoP
         8EbQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796183370; x=1796788170; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5ZS9emfQaqfzQsXhNBLzEfZOdQa0mHpQNugXwWtvFf0=;
        b=Kbti9Ie1utI7+hkLwTmrtVdTNwjYnznrPdTe669C01pYyyvJwoZldN1C+1D+vn4dOo
         5TKl/DEAK7Z9Y8YRG3nDInD7ZJKhZhAaPy/5bN8tCSNW3gAHlL9NLbHfNykY2qbK1yiM
         kuOXo+VE7T3t1o+mkaGY3zyBKefP8/C6IixI8UsrF4UFE1+DOgKLIqGgugRI7RsRflHS
         XCcefFeTop80zuJ7K6nep3r8ek4APAY9QN8A2YUwQno/xWb9ggx6C0M4aXPJc9NLQORs
         PxY1JX24wJwblaGO42nSedFr8pH9ygd0rmvBqat86A0gtW4RLfpzOsyvhM4UaD1q+K6P
         Ob+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796183370; x=1796788170;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5ZS9emfQaqfzQsXhNBLzEfZOdQa0mHpQNugXwWtvFf0=;
        b=eQCY7qw/kHMD7kJ0xdDP8NxLr0yjHST6ZdP1tLgfQJtbY9xkw5rlscLT9AIl2gOKvK
         UOoIKYdHWQeWmbjGRqugc0a6MtV55soweahWWULS8U6SXllMe2sTqqd7KMNIvuUHccm/
         v4s6anogGAdTG/yWD+PUdx5t4B5mkEYJyiKcVWZp+gJSpOHVnPtmlv9mhLF4XQXALwt3
         0Uy5ed9gEzP8XgXG4S1bDIDGj+YcjzKASJiWNDkNsCyWoz8MA8MKBEUkPq5pyXc84FHI
         GFa+S82hajhnTsGSDQ9zenaXkU3dcn8wsku1mV0mkxV/4sZvCXpNULCDYkEklMTwP3rj
         K9hw==
X-Forwarded-Encrypted: i=1; AL+hErF5vRlIPPdxgSDmBGTOJLKG1t8q8ApRi+MiidxEzzvz6PIVzq8EbSTtiIXUI2IlasghNs8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+m25En7rtdYYiSy4N7r2OKFQaxjw1c6hA1XUcmMCruMvH2eXmU
	417DoMBcZXbyKDNF9jxAhnbs2jcP1VfWETJJ5iK6MNhBVQbwIEWt6LlkHXJCUifcuH+LfKS3oPJ
	3UF/ZnWSGPssDOdsPQqhxKvV4vLfHJiyIlvfGFQYY
X-Gm-Gg: AZFdTZdOjGQaLAPhuGBFLAbL5iY/C5vHUUC5IIfLnI/dH68a2uSFAUbdsc7FTCbBK2a
	uQmf2NxmsFznDlVveh7iT27vuQUN76eMeety0xLy64MSvrOXgnKU4bpf5PmQD0TghF1EvGikJuE
	oBB6L558kJPzR9x/oAYeKH+d1T8fGcXGmSpz6Y85k77gC726rLRJfUntKnF1Z5rWhYmbaa2xM6G
	VPvoUFiwPjTgTQjjO9SNHlo9BRw8mHRtVDWP2PWnahyvFAwN5R3mHdCwzcG5ovN0iiVGnE5Vzv/
	nzChBRbppgi1+GBInRAhj1TsaZ/BjVgFaiysAwxkMWt0MpOGd6Xxyqe8Md6d/qDp8ot1TYOhmHh
	HbN2QfZb+1Q9kOdkxLyXRpujaxUV+MWuAA/mHKp5NuHrpD0hJYxt4Ac+Uk6ApdqTZKzbV
X-Received: by 2002:a17:90b:1801:b0:3b0:9984:18c9 with SMTP id
 98e67ed59e1d1-3b41c8e16efmr37426913a91.11.1796183369704; Tue, 01 Dec 2026
 19:49:29 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124-late-2026-vma-flags-v2-0-bf3fade93064@kernel.org> <20261124-late-2026-vma-flags-v2-8-bf3fade93064@kernel.org>
In-Reply-To: <20261124-late-2026-vma-flags-v2-8-bf3fade93064@kernel.org>
From: Paul Moore <paul@paul-moore.com>
Date: Tue, 1 Dec 2026 22:49:16 -0500
X-Gm-Features: Aa3M54rT2qnYy7emnbXES_ZTDWJYVOtMkgXZQVmc4-TDaeotIlxuH4o_hlxcR7w
Message-ID: <CAHC9VhRdwy2jBUMhBirO9PocVdD2Xm0d7fwUphxn1be4k5ESkw@mail.gmail.com>
Subject: Re: [PATCH v2 08/11] selinux: convert VMA flag tests to use vma_flags_t
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
	"Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, Rik van Riel <riel@surriel.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
	Jann Horn <jannh@google.com>, Lance Yang <lance.yang@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Matthew Brost <matthew.brost@intel.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
	Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Nicholas Piggin <npiggin@gmail.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Shrikanth Hegde <sshegde@linux.ibm.com>, Pedro Falcato <pfalcato@suse.de>, 
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, Leon Romanovsky <leon@kernel.org>, 
	SJ Park <sj@kernel.org>, Rakie Kim <rakie.kim@sk.com>, David Rientjes <rientjes@google.com>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Masami Hiramatsu <mhiramat@kernel.org>, 
	Oleg Nesterov <oleg@redhat.com>, John Johansen <john.johansen@canonical.com>, 
	Georgia Garcia <georgia.garcia@canonical.com>, James Morris <jmorris@namei.org>, 
	"Serge E. Hallyn" <serge@hallyn.com>, Mimi Zohar <zohar@linux.ibm.com>, 
	Roberto Sassu <roberto.sassu@huawei.com>, Dmitry Kasatkin <dmitry.kasatkin@gmail.com>, 
	Eric Snowberg <eric.snowberg@oracle.com>, Fan Wu <wufan@kernel.org>, 
	Stephen Smalley <stephen.smalley.work@gmail.com>, =?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	kvm@vger.kernel.org, damon@lists.linux.dev, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	apparmor@lists.ubuntu.com, linux-security-module@vger.kernel.org, 
	linux-integrity@vger.kernel.org, selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 24, 2026 at 12:11=E2=80=AFPM Lorenzo Stoakes (ARM) <ljs@kernel.=
org> wrote:
>
> Replace use of the legacy vm_flags_t flags with vma_flags_t values in the
> SELinux mmap backing file and mprotect LSM hooks.
>
> No functional change intended.
>
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> Acked-by: Paul Moore <paul@paul-moore.com>
> Reviewed-by: Lance Yang <lance.yang@linux.dev>
> ---
>  security/selinux/hooks.c | 14 +++++++-------
>  1 file changed, 7 insertions(+), 7 deletions(-)

As it doesn't appear this has been picked up yet (?), I've gone ahead
and merged this patch into selinux/dev.  If you would prefer this to
go up via some other means let me know so I can drop it.

--=20
paul-moore.com
