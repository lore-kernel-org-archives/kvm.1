Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796145783;
	b=KxJYWC456ymxkDNm0Ar6jnmSiTBjulKje1tTwLasBVSYsxHw5/Pf40Gc8l1TS5MWhmgb
	 AOSeiSs0psFQb/DPZZZG0QHEtCf9XstfWmRuhyqV1FK3nn7kJ4608HdcnFYaixe5hoMJT
	 JaXBM4pV/p/oD+6QAJJjXngwE0p0Ezk/MB2kSY22fruffJ6YaS1SGjZLcx9oYUwpz68tw
	 bgfLBqYNWp5sg0c/s2tgA8TnItYwyHohGF99khS9nuCm7oLf5z/LnHLODN0UnH64bIgvE
	 I5uPA8O29SIVhfFjKdI0zpgbQVR9PAoppNOtU4cuSNqzlaYLcH8j9fQXAwLP4G7aEkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145783;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ypjc5/W3upbWN4rnrPXGgVRtQXnlp9uefy5l6SGeccQ=;
	b=iN4o1mw8bAZXKfZiWf3nYX0CefAx+7bbSnF7TusJ3bYTWSTWQ2paKtdysZltCHHBeII6
	 BjIR0QJny+s2hrD/lGs8wUVOIux8OSCDUJMLIUrqL9/LxWR599G1Ck9LumBsCw8LdVZDn
	 1nXKIL33R1sYJj4A1FQwhmj946j/LbZY/vyLHKkyWl+1xB8tRFuvuGxPolg/AeltxIW7q
	 UJXGrvVHBDPrVrp/uyAIHvKYbn1EKH1sFnXmh3+YWefnPjSiRn/Iih0Thj6fuE+TS1U2C
	 Z+yzM2h5jCpWyIkGZwAe+oBLOQqoOlHqUYcEVr2f/yUrK/phqlISFSBqxQC2gPIZ1IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JfVV4lns;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B9EA606A320
	for <kvm@vger.kernel.org>; Tue,  1 Dec 2026 17:23:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JfVV4lns
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71A531F00931;
	Tue,  1 Dec 2026 17:23:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796145782;
	bh=ypjc5/W3upbWN4rnrPXGgVRtQXnlp9uefy5l6SGeccQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JfVV4lns8JglzyzvNcL8GtSbFQPHo3uDaUTBUo/FqNB0AdEzdZhzGN4Kj9Fp1t8EY
	 tQtCWMCAD1s0InGHFJ4ygfV3r5LKRg4aSQ1cNpZQMYR5zLwycSb+RE2tkdrBynUtmh
	 KuPwwOjFX/yu38Q3GCA5eiucmfzeHholC28CgKX96Jgczxsxyr1wa2q/Rze2D2oeVX
	 AuyepWf+7BMirjN27+A3+iJa67kpEWq3r2a//bizSzIDRfktC9d7HMsun8NjM/J3QW
	 vuI3StBL/qQTEg30YhziXzS6Xtc5q309348b2w/xK1VBXovNPEM35LU0zi4OWVCQ/W
	 V/t+H0gOwJlaw==
Message-ID: <sashiko-outbox-243819@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 07/20] mm/pgtable: define (pgd|p4d|pud)_leaf() for
 folded page tables
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yeoreum Yun" <yeoreum.yun@arm.com>, "Russell King" <linux@armlinux.org.uk>, "Huacai
 Chen" <chenhuacai@kernel.org>, "WANG Xuerui" <kernel@xen0n.name>, "Thomas
 Bogendoerfer" <tsbogend@alpha.franken.de>, "Catalin Marinas" <catalin.marinas@arm.com>, "Will
 Deacon" <will@kernel.org>, "Arnd Bergmann" <arnd@arndb.de>, "Andrew Morton" <akpm@linux-foundation.org>, "Kairui
 Song" <kasong@tencent.com>, "Qi Zheng" <qi.zheng@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Barry
 Song" <baohua@kernel.org>, "Axel Rasmussen" <axelrasmussen@google.com>, "Yuanchu
 Xie" <yuanchu@google.com>, "Wei Xu" <weixugc@google.com>, "Johannes Weiner" <hannes@cmpxchg.org>, "David
 Hildenbrand" <david@kernel.org>, "Michal Hocko" <mhocko@kernel.org>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Tianrui Zhao" <zhaotianrui@loongson.cn>, "Bibo
 Mao" <maobibo@loongson.cn>, "Anup Patel" <anup@brainfault.org>, "Atish
 Patra" <atish.patra@linux.dev>, "Paul Walmsley" <pjw@kernel.org>, "Palmer
 Dabbelt" <palmer@dabbelt.com>, "Albert Ou" <aou@eecs.berkeley.edu>, "Alexandre
 Ghiti" <alex@ghiti.fr>, "Dave Hansen" <dave.hansen@linux.intel.com>, "Andy
 Lutomirski" <luto@kernel.org>, "Peter Zijlstra" <peterz@infradead.org>, "Thomas
 Gleixner" <tglx@kernel.org>, "Ingo Molnar" <mingo@redhat.com>, "Borislav
 Petkov" <bp@alien8.de>, x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, "Liam
 R. Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Suren Baghdasaryan" <surenb@google.com>, "Michal
 Hocko" <mhocko@suse.com>, "Jonas Bonn" <jonas@southpole.se>, "Stefan
 Kristiansson" <stefan.kristiansson@saunalahti.fi>, "Stafford Horne" <shorne@gmail.com>
Cc: linux-mm@kvack.org, kvm@vger.kernel.org
In-Reply-To: <20261130-dummy_ptxp3-v3-7-456081a8ed0e@arm.com>
References: <20261130-dummy_ptxp3-v3-0-456081a8ed0e@arm.com>
 <20261130-dummy_ptxp3-v3-7-456081a8ed0e@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 17:23:00 +0000
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm/pgtable: accidental reintroduction of p4d_ERROR() and
  pud_ERROR() macros
--

commit 4f4710330321ad7b7abc216651a2c4ee859b7809
Author: David Hildenbrand (Arm) <david@kernel.org>

mm/pgtable: define (pgd|p4d|pud)_leaf() for folded page tables

This commit defines pgd_leaf(), p4d_leaf(), and pud_leaf() returning
false for folded page tables and adds #define guards for them.

> diff --git a/include/asm-generic/pgtable-nop4d.h b/include/asm-generic/pg=
table-nop4d.h
> index 9a912545a7b92..019c3f074b771 100644
> --- a/include/asm-generic/pgtable-nop4d.h
> +++ b/include/asm-generic/pgtable-nop4d.h
> @@ -22,6 +22,9 @@ static inline int pgd_none(pgd_t pgd)		{ return 0; }
>  static inline int pgd_bad(pgd_t pgd)		{ return 0; }
>  static inline int pgd_present(pgd_t pgd)	{ return 1; }
>  static inline void pgd_clear(pgd_t *pgd)	{ }
> +static inline bool pgd_leaf(pgd_t pgd)		{ return false; }
> +#define pgd_leaf pgd_leaf
> +#define p4d_ERROR(p4d)				(pgd_ERROR((p4d).pgd))
> =20
>  #define pgd_populate(mm, pgd, p4d)		do { } while (0)
>  #define pgd_populate_safe(mm, pgd, p4d)		do { } while (0)

[ ... ]

> diff --git a/include/asm-generic/pgtable-nopud.h b/include/asm-generic/pg=
table-nopud.h
> index 68df1a06b570c..5a2b0a81ae197 100644
> --- a/include/asm-generic/pgtable-nopud.h
> +++ b/include/asm-generic/pgtable-nopud.h
> @@ -29,6 +29,9 @@ static inline int p4d_none(p4d_t p4d)		{ return 0; }
>  static inline int p4d_bad(p4d_t p4d)		{ return 0; }
>  static inline int p4d_present(p4d_t p4d)	{ return 1; }
>  static inline void p4d_clear(p4d_t *p4d)	{ }
> +static inline bool p4d_leaf(p4d_t p4d)		{ return false; }
> +#define p4d_leaf p4d_leaf
> +#define pud_ERROR(pud)				(p4d_ERROR((pud).p4d))

[Severity: Low]
Were p4d_ERROR() and pud_ERROR() accidentally reintroduced here during a
rebase?  Commit c970236c300f ("mm: drop pxd_ERROR()") removed both macros
along with pgd_ERROR() tree-wide, so they now expand to an undeclared
pgd_ERROR identifier.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130-dummy_ptxp=
3-v3-0-456081a8ed0e@arm.com?part=3D7
