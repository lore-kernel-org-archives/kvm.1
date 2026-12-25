Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798192101;
	b=ScThOFxJk/iRAY7GmMfxKu5ypGOFrWlKGFXi13yOItyLA9WV1EQJ0H+YvLyDTr2Kb9KZ
	 Vq9KZ6RJpGBYSjfUHjqM+yDeft6Rgp34Jur3jd4VNKDpL/zD1F5kJrk/+RWmz2AVG4tEv
	 2HhnHv++5dmEAZ/ruZWm9XtlyNIMX8PJyRFgX4qJzXTzIVEw4P/3eXG7hcTK2ro33erLI
	 qIeQLrO/uMZkvgzncB95dpcqrEI6Xr5/wTKMBMYaJ951pusH04A+dagIP/P4c2e23ym2X
	 5cyMdIwzEM9hLRmwUTUA2Wid0FbvuZIJczdJf4tJFxh/OUxRe72/sSwWLN5x3//Prcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798192101;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HS9pTzRw/LKO00lbk7kFHLounZXhA2N9kBeO22fiyII=;
	b=Zo4Hlua3CPaxsIUCjmNL8iLbz7YUI7Dqjyu1bZogtQrv83iheN+vEuYMwuQnUo++i0Bl
	 4Ju7fTDdwh8nB8AKc5Pqo0QQPSAFdytAzl3GRAp7bOyRaJvybgG7YzMHSqG19LYc6bNpt
	 KB9yLPJJPyGNJwFiPHxBXIXH8IkRkEFdCF2jbZJZASpu6LLKXD6XvRRd73BFCze3WYK+1
	 04KaPvRgfxHPL8ga8HCS3MWfFh+Uoqr1CiwoOLMlQVkD+DDKkzrr7+boDPYUoPCDR4TyT
	 iwI1HsyhxVCR+IqJ8wRj+IqnQtzbZ6A29HVROJVeTbuwuL10Jj+srLYHtoP5WTHoFiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XHtOMQrp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DC2E606A334
	for <kvm@vger.kernel.org>; Fri, 25 Dec 2026 09:48:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XHtOMQrp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC5551F000D9;
	Fri, 25 Dec 2026 09:48:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798192100;
	bh=HS9pTzRw/LKO00lbk7kFHLounZXhA2N9kBeO22fiyII=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XHtOMQrpd7YyiKxBkibkIzjH/MmBwyhKVnH6CjcuMcEaaakVWZILbytBGqIBErSqh
	 rAwKsajrWlc+wy7gL4UFCxGq0cz+hpBp+QSIebcYBRcIULWXUZocCcBDmKzRt+y4UJ
	 4EXUzjn+Z09UK7HmVOd/4/UiKzMAxqee1ufsJG3WmX9IWsHZ0UaxS3ysUzS1GGmLYQ
	 NSK5ycVKSgopM+S+p3ICUT3CnmIw7KFknopA3JfqmmwGsGCaDeWaVMmuCiP90GEYuQ
	 ZY3loy1NfQ+oB6xpXZV43vh6ABNOf1DPOxlHljw59o/Uc9pK3ueT/xWCsBdKpXgd3q
	 dseOxBB4f+WXA==
Message-ID: <sashiko-outbox-288130@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] KVM: x86/mmu: Mark L1's page dirty when setting A/D
 bits in L2's page tables
Reply-To: sashiko-reviews@lists.linux.dev
To: "Amirmohammad Eftekhar" <amirmohammad.eftekhar@cispa.de>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261225094208.4018486-1-amirmohammad.eftekhar@cispa.de>
References: <cover.1798169403.git.amirmohammad.eftekhar@cispa.de>
 <20261225094208.4018486-1-amirmohammad.eftekhar@cispa.de>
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
Date: Fri, 25 Dec 2026 09:48:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] KVM: x86/mmu: missing mandatory Signed-off-by trailer in commit
  message
--

commit 79d1bb77f21018205b3aac92d6254391aa98dda9
Author: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>

> KVM: x86/mmu: Mark L1's page dirty when setting A/D bits in L2's page tab=
les
>
> Record the GFN in L1, not the one in L2, for the page tables that KVM fin=
ds
> when it walks L2's page tables, so that the correct page is marked dirty =
if
> KVM sets an accessed or dirty bit.
>
> If L1 uses TDP, a gPTE of L2 yields an L2 GFN.  KVM does translate it to
> read and update the next gPTE, but passes the untranslated GFN to
> kvm_vcpu_mark_page_dirty().  Unless the two happen to be the same, the pa=
ge
> that KVM wrote to doesn't show up in the dirty log, and an unrelated one
> might.
>
> If userspace is live migrating L1 at that point, the destination can end =
up
> with a stale copy of L2's page table.  E.g. if the page that KVM wrote on
> behalf of L2 isn't marked dirty there, L2 may discard its contents.
>
> Shadow paging, the other user of table_gfn, isn't affected.  It walks
> tables whose GFNs are L1 GFNs to begin with.  The tracepoints for setting
> accessed and dirty bits now print the L1 GFN, i.e. the page that is being
> written.
>
> Fixes: 2329d46d213d ("KVM: MMU: Make walk_addr_generic capable for two-le=
vel walking")
> Cc: stable@vger.kernel.org

[Severity: High]
This commit is missing a Signed-off-by trailer certifying the Developer
Certificate of Origin, which is required before a patch can be applied.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798169403.gi=
t.amirmohammad.eftekhar@cispa.de?part=3D1
