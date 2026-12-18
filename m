Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797610504;
	b=1xm/3SlDZHsODlJF+6VJqFFpjbYpj1SWXKtN2lADzGU7Mf6ZIOmafQj34f4d3wZ2hlt2
	 em46HHJ4fbWuRTdx66iE3iil+rAEmGBTBeV55MGJDLdYj1G5rkiAIafwfpFrGtJQIF3Kf
	 Q7fPES0U5qzDcykqtAWVeqeEfnowRC2YEX6uppAEVOnC359P9aO8KPMrHgmY36unR9El8
	 ovy7sAj9Ti65Ym8CQJhzrd6D7IxadP3YAs02N+C+TuKOsOZ7NKE97SiIgzaWYWXXZwYfM
	 vcnW4oX0kasqZNEmoig98dsunMD4BeefeV0erOhYtLvA+C3ZIWt+2Uwj2m6mloByGfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610504;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9JzyeCERP7GdXjZ1X63whRlr7in7O/zwqKXUed99GmU=;
	b=ABWTx4yEgYzETGqFSFFDOjD4CnkrLwecENfX/lvIR2MLg4cdyLAU4E8oQx9sjuVLnm/D
	 CiU68Qtypdi3y9nHjP/5BNu/knPHu9RnIop14f/Hya9oEGSe/J/KOZ8VvDSIkYsXLBu+O
	 mDisx+Ekl7sll/rqii6TtxI+N8NI+AJWwHFNLZvEfQz4OOegmJUoMlAeQ8+1xC0Wj8YQC
	 f4b8EKbuVlYxDpgjl1Xpkgru2KR9gFhiy+UNG4hsXpb2kNrLpWefkjMoqFXJK8OVDysvN
	 FDEXD+ynwEYb6ghQoZ9PO5W+D8PkURbcWXlpM64SBr/ajbT4vZYLz4BiZz0y+w1lm9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UgatXiN9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A484606A332
	for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 16:15:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UgatXiN9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD6A01F000DB;
	Fri, 18 Dec 2026 16:15:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797610504;
	bh=9JzyeCERP7GdXjZ1X63whRlr7in7O/zwqKXUed99GmU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UgatXiN9LoPcl0YxZWcqh7tQEONGx8LqGiLU8mcyaQnZR6JFiu+sRuOfdJtNQX+En
	 ateQf1EDTEfn+1nfzukvtHz77myIyx8GttMkpnPBFN6Gq3cXTu62exx7PXSir/YP7x
	 Cx3BidE9iixWzqdFua3yP8II0RAw+Tqy5SfMxytLwIdLQyzfI5FBXz09OkEYZB4+G1
	 NFw68W4HbK2JUhD6+RqxBt6wGqKqNVccaT75lm0e7FwyGzjhyO11/kt3ZDV8gZd1a2
	 tEm/ukG2URhxxoCOcZ27sAJjwJ/qfNXuzXgyyujRyAOHz9R76sxYJ2CEcL6xlQAown
	 sPc4BuEC1kr0g==
Message-ID: <sashiko-outbox-278157@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] KVM: riscv: Preserve lower-level G-stage tables on
 huge-page mappings
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jinyu Tang" <tjytimi@163.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261218155507.1136314-1-tjytimi@163.com>
References: <20261218155507.1136314-1-tjytimi@163.com>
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
Date: Fri, 18 Dec 2026 16:15:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] KVM: riscv: kvm_riscv_gstage_map_page() permanently demotes
  huge pages
--

commit 61b60c8f9ca43b7b90f21c18f2d8518f01419dd5
Author: Jinyu Tang <tjytimi@163.com>

KVM: riscv: Preserve lower-level G-stage tables on huge-page mappings

This commit stops transparent_hugepage_adjust() from aligning the fault GPA
to the PMD base and bounds kvm_riscv_gstage_map_page() to the level reached
by kvm_riscv_gstage_get_leaf() when lower-level G-stage page tables already
exist.

> diff --git a/arch/riscv/kvm/gstage.c b/arch/riscv/kvm/gstage.c
> index 8aba426a32908..7280441772523 100644
> --- a/arch/riscv/kvm/gstage.c
> +++ b/arch/riscv/kvm/gstage.c

[ ... ]

> @@ -309,6 +310,21 @@ int kvm_riscv_gstage_map_page(struct kvm_gstage *gst=
age,
>  		}
>  	}
> =20
> +	/*
> +	 * If lower-level page tables already exist, map at ptep_level to avoid
> +	 * overwriting them in kvm_riscv_gstage_set_pte(). For example, for a
> +	 * 1G range, map 2M at an empty PMD entry or 4K at an empty PTE entry.
> +	 */
> +	if (unlikely(ptep_level < out_map->level)) {
> +		ret =3D gstage_level_to_page_size(gstage, ptep_level, &leaf_size);
> +		if (ret)
> +			return ret;
> +
> +		out_map->level =3D ptep_level;
> +		out_map->addr =3D ALIGN_DOWN(gpa, leaf_size);
> +		hpa +=3D out_map->addr - ALIGN_DOWN(gpa, page_size);
> +	}

[Severity: High]
Does this permanently prevent 2M and 1G huge-page mappings for any GPA range
that previously had lower-level G-stage page tables?

When a guest faults in 4K pages before khugepaged collapses them into a 2M
THP, kvm_riscv_gstage_unmap_range() clears the leaf PTEs but leaves the
empty PTE table linked until VM teardown.  kvm_riscv_gstage_get_leaf() still
descends into it and returns ptep_level =3D=3D 0, pinning the range to 4K.

Repopulating the range then takes 512x as many G-stage faults (or 262,144x
for a 1G hugetlb range after an unmap or memslot flush), amplifying
kvm->mmu_lock contention, remote HFENCE IPIs on CPUs without SvVPTC, and
permanently losing G-stage TLB reach.

Instead of clamping out_map->level to ptep_level, could
kvm_riscv_gstage_set_pte() unlink and free superseded lower-level page
tables via gstage_free_page_table()?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218155507.1136=
314-1-tjytimi@163.com?part=3D1
