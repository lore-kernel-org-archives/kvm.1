Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796774811;
	b=E00tIwuT7XR3d03EMihq/v18T0pvht+P3vsW0gN7fD7Zr4XBNorZuEVl49rRTgu8tOBn
	 19j1aUT2W/K2UhdeeWYzFME03/JPzAOAayhvl7IJbbHRjAyBUjn8HuojNkEt/hAYm0NVB
	 yC9AISfws/rEZJpwaETUiHHCZ4+5a7OdL1Zpc6vPxXsagb6NCNnn2YeCOq/dUWww8Szro
	 +yclrGs2WzuzjV452QmaOC8RyH/Z9NHp03H1jLVPgz71xMrWwZ18q+Q9G5o0OYNrW18cI
	 jUAK6fQmMH1k9TDmBO96uXfAFVmRp1rBUfh/HXGhwZSG744ZzeZuGfxS2Wjxe+RlY+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796774811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=3E5FqsQOn0R3XSl1lPJAoPC3YhYDRgrUh5+HdKsuT2I=;
	b=b3OD53fKUGhD94wwCRNHcGJ6xWdtuwCE+IGBMMxJGsIr1lRVYndNJk1u236GYqMtDjTC
	 utRlkVeOkcT6KU6lWDVRXRTiH6Za+DCSYwn5XhLUbVRq3Zt6l3Om7Uy7dVD1MLZH7jnok
	 W3Qgbp+rHGrS3xPfnIpe/eJyJFgCRjb33lnfdJDoQyfEdLyzstOX3/wylVkiYoq4Wznbf
	 V8rIn4oh7EzxnTBSnYdDZrOicfYhNl270jTa5FyT9HG9YMfG81ymi986iY4dCItuq3baY
	 ftYmeSum94NkSi4Tg5FiERLwvMynIJpEhZN38U2BxknIrg9UPaZk/R4v5COpn9Srq2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jT3BJuLL;
	arc=fail smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1984606A31D
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 00:06:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1984606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jT3BJuLL
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6ba380cd8dbso443852a12.3
        for <kvm@vger.kernel.org>; Tue, 08 Dec 2026 16:06:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796774809; cv=none;
        d=google.com; s=arc-20260327;
        b=bTSG7lucoDiP2KTv4IUXBD2wyBKntcyGd7T/Vod+fDXKDLQfmOo7e0ebx/BpNIXoZI
         gysSPAeTjm5WXbDFmY2/yrLAijp30X58LBqN+kYnSnt8aVxsFvPbR0ZsRUhYshC6nJrz
         auzaKnRf9kxaaZUfmSoMRTC5Imc+elovR8c67yzCwU5pEqxDr2b5NwzDzwOWqd1b9tLO
         79jeEpnwkeuOO5XnFj7MdgX9YgxG+t+AL4JiZ7iV4UUUKmfhAEeqXhZsqBxFVINAis5L
         qJEPh8ceT0Gfr8wsk24zz9hpyGORxxQd2QXoYsKve2TEsCVahg+vmU6lvI345t2OwH8a
         5Jdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3E5FqsQOn0R3XSl1lPJAoPC3YhYDRgrUh5+HdKsuT2I=;
        fh=lxdy+lKFSc33d70yPKnqCAT0BD7AxTmwCg+ltWgIJew=;
        b=kBrzkcOS64mdj26oNhpTb+MUtEa8HUDzc7E078i7z4D/StadVTl+httX8aKPWpS3l3
         XRefMr9XzxPuVz550yo+5dEd7vjJWIk63Jh6o5KrpCQm47n+6AvUHndBCtJRLonppw1o
         8s86GbvVdXLaMv5k6x9mfumHE3huqY5O3N4B7GwkYOxbStU8rFwbvV7eWkAYTGmle9Ox
         AJFToQA8vKbZsVsH7X4JU7xMC/fBsO7tGEv5DFdE1nv/3/rjc/FDdDq7RWP/f16ioTKw
         I2IMKuKnzoAshmxlcLzJcYzX5xRZgtqPBvgXWCY5Vj9SHU6BeHgN9RK0Xk2PzMdcGAYs
         4AoQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796774809; x=1797379609; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3E5FqsQOn0R3XSl1lPJAoPC3YhYDRgrUh5+HdKsuT2I=;
        b=jT3BJuLLEnzOX3EpuCTTt+hQ5KP6Tf3QhCmDGMfRICaaRwUcuR41ov8djz8IqUIJ5L
         HgLZWRCzYOASkH/UZEn7VI+qKkjTCEt1PzjGdDCts46ViTFFoTEn9jBJXsJ+44ZSVKKl
         sBY+L/QtQ5ADYASUDYCUmohQ+ChFIQVSVnVd1CWCahLYzTqQdFNmkri/Hyy9GZxkVvfy
         +mJ7UxAfNGd6GZobsBnYGLnxN0Ma18esONnjfaAapTkw2FHMvzkKbzPZgbZGqlakhpUU
         b3aN1CVpzksPRY6le4HXqg5k6NiMx0iayiK1UyPSu85jB5B99+h7Z+0PBYV9PPIR1o7v
         s7Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796774809; x=1797379609;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3E5FqsQOn0R3XSl1lPJAoPC3YhYDRgrUh5+HdKsuT2I=;
        b=ehjpg11bre8Lyl296prUntFPxOwzRKhxU7mPapHTb3zWz3q4CueuHteIQX3yRDfzjz
         6N/4xSgpX3v7wld2X7nbMz0jKsn7/Yafm45Bt35KMXxZoSpK+sqWijHD+5SraA0EMMql
         a6Dl/Fp79fkCm7A/2gm5WDpbwqgqX2WjMNgyzGQqVMGCW4VOogMCCOIl6vNu6kk6AR6g
         NMJI9rBdvBYmVQ0D1H1m9Brvt2tjQ0S12024phkpNpx9+JdpTiJRpOgjLD3JLu4GF8La
         nQDHroQCbsNRJlqlj4qaOJe/QloOIU0MeTnIk9RbbZ/PHnQ3701jpTSwV3evNBUmFJhG
         8q9w==
X-Forwarded-Encrypted: i=1; AL+hErHSQcgjPG9xY4pVJF2HbffekD3wydO4eGSmyI7u5/1ux0cZgy49EK9PdY2JsNSh45fvE1s=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6vrVkA1zZK8X3yuONhC0tesPTMP6ZLd24cuOoqd0iiLO16luP
	X6NkVOqG8X1cdL9ERsZoh0GhK2En8rF1PoLkjwwRbxgnONOpR6vEZh0fKpBq+2rQnOFZ4RhJ7qh
	v0xPd6iG5xzpCYL8RFEYO7CEtBCh5YQaPCBTQaggy
X-Gm-Gg: AZFdTZdkxXYEMJuwoOKf59nzBkvIXT5y/A/Ied7I5AZIuwIYj/bNsWss6y3X8AWzgEM
	FmNuV+p6gwZFGq0CPhST41+Xguh4qCyVY6GhWhW6MHmEaYv/Wgq2mrkB2zeFwsrm27dvxtfukCY
	A6Q5Rioi2bfE9k2SSmGAN5rTuErCIFqFy26GYtT3jSafrpmuutqryyKh5Zl9gTSU/7OTsTwYXgk
	vWUOescbew0deOEVdu/W8o8NPw15UAG96CKWyaCHBX4t0PCP4EcRlPk7WV4dzstQf37gyYYHo4F
	riT62Gxfy/HOyBsfEbonpnYJ9WwmUr9vrzBVPvPT5n8P5bD4+Jw1E011H+1YBsDeKe6WLBBlTiA
	6GgXqHq11VIbvEfJaKtsiN0CEPANwMY3GTzszAhsFOzgZOuU3zAT4ZNvF8Pz5VbJG2N7bunSoy3
	d58LVMOmd/M/XeuWev0fiPUt4SpXH/8/P17JTg0yEpUIs+MM7xHN3jjulSEC+FiSpSSb2nDCr7Z
	HI00uZ7XHtjiBhrNuR5lOS9rlGZdQ75
X-Received: by 2002:a05:6402:2807:b0:6b7:bffa:6f24 with SMTP id
 4fb4d7f45d1cf-6be5d5c83fdmr512885a12.0.1796774808795; Tue, 08 Dec 2026
 16:06:48 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208191945.2481980-1-jthoughton@google.com>
 <20261208191945.2481980-2-jthoughton@google.com> <20261208164257.39d9b859@shazbot.org>
In-Reply-To: <20261208164257.39d9b859@shazbot.org>
From: James Houghton <jthoughton@google.com>
Date: Tue, 8 Dec 2026 19:06:11 -0500
X-Gm-Features: Aa3M54osJut5hUVz7r7PPj5KcsWF2db9DMLgmInIbAAlWNqm6h0HUgVRw3GTjUY
Message-ID: <CADrL8HXU_uYHGFtGv_iftJcQNWBwEBzJg-WnJw=BnUKhHFHkNA@mail.gmail.com>
Subject: Re: [PATCH 1/3] vfio/type1: Don't unpin pages on iommu_unmap()
 failure in vfio_iommu_replay()
To: Alex Williamson <alex@shazbot.org>
Cc: Cornelia Huck <cohuck@redhat.com>, Samiullah Khawaja <skhawaja@google.com>, kvm@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 6:43=E2=80=AFPM Alex Williamson <alex@shazbot.org> w=
rote:
>
> On Tue,  8 Dec 2026 19:19:43 +0000
> James Houghton <jthoughton@google.com> wrote:
>
> > In vfio_iommu_replay()'s error unwind path, iommu_unmap()'s return valu=
e
> > is ignored before calling vfio_unpin_pages_remote(). If iommu_unmap()
> > fails or only partially unmaps the range, pages that are still mapped i=
n
> > the IOMMU get unpinned (risking DMA UAF), and because pos is not
> > advanced when iommu_iova_to_phys() remains non-zero, the unwind loop
> > spins indefinitely and repeatedly unpins the same pages.
>
> But this is suggesting that there's a mapping that we can't unmap, is
> that really possible?

I think normally no, it isn't possible (unless there's a bug in one of
the IOMMU drivers). So I think I'll drop cc:stable from this patch
given that. (Let me know if you think I should also drop the Fixes:
tag.)

> > Only unpin the pages that were actually unmapped,
>
> I can get behind that.  We could probably even trust the IOMMU to
> advance pos by unmapped.
>
> > and WARN_ON_ONCE and
> > break out of the unwind loop if unmapped !=3D size, matching the error
> > handling pattern used in unmap_unpin_slow().
>
> But the existing code already handles unmapped < size.  We step through
> iova_to_phys, advancing pos, to the point where we find an entry and
> continue from there.  The WARN_ON+break at the first slightly
> unexpected unmap is actually reducing the robustness.
>
> Is the better WARN_ON+break condition (!unmapped)?  Thanks,

Yeah, you're right. I'll change the WARN_ON+break condition that
`!unmapped` and then advance `pos`. Thanks, Alex! I'll send a v2
tomorrow.
