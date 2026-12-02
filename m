Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796183610;
	b=01ArlHst/bEdsVegSaOFHHq+gGw0ryI8gayvw6gWHiykifwC90h2ZEVRV4m7UL6IaOPM
	 bw4zt+Omg1m6L+SInDWwiYUF4vZ2xWQhUt224egRJjeJY8YZex+8gQIgEeaqS9ccPx2ze
	 J7TB9asE/C4Ym6kcOCtlMAJPcshtFGjGSXm8WYfRfzk4gTDpmQYdfOeqoLRCC98nErOYu
	 lftoG8Luk5bxhzje+uvYnDivXqIQOf/fsW+fhsWytLxGpmBByOfjfTxYC7zyTDr9emaZL
	 e1qPy2vJQcsdWfGOPVIJIPuebT4EHuN5+j6IfHZYgoEqe2O/o+I08Cgjdw1YAU8ulsg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183610;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8rCuEEE7XGyIIDMuQopaApox1N7Je/PpPPB5eNeNHVM=;
	b=eDvJcJUFPgqh8Uo5oWc1M8QgutixrPeuPpmZPHU6+aaTCBO5O1UOnTDKUgOZaNSQwXY9
	 h5CbgTArNsrA9QOsE3edqSxhND9YlvMNPsCAPiRgsT/bm4x4TDxC0gSolZrO8wHc9QY6n
	 6Wcl+iIu2Gw0lOOSVa/XYAbOmgUzbPB8NE8QyVyctpTTF6sjRB+G0LTCGKCdq3tef8l8t
	 AHMQL4EOlEUfHn2LZLE+PfaSsvUkMt+qgycz8cXYbuWAdewK04itdZrGSj0I8pFTdNBhg
	 6illr1qZvQy78TNqTOhSvI76u3CDjBMV9rD+aM33Zn4RihA01KFvDQwaAqZ/MdZgdSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=OCKXGXGi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BE54606A322
	for <kvm@vger.kernel.org>; Wed,  2 Dec 2026 03:53:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BE54606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=OCKXGXGi
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b413997581so8589700a91.2
        for <kvm@vger.kernel.org>; Tue, 01 Dec 2026 19:53:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796183610; cv=none;
        d=google.com; s=arc-20260327;
        b=piJBtNBS0wiKxMhsMyd89j+OVr+iF+4z6TQ3iH53j+3hn7xrYzGQ1gRyEiRFRh8eSp
         kRn//Ls0x5rp4tt+JrNgOBuWSB0wuchfIeTLa0m6uQ9dyxvPiOcxvLtl6QyuP9U+J819
         FH1dDBp+cxCotwJvu+TaSOFlsnj+Rv229H2h2xTRNQ8S4kO/Hnmpot1U77SQ1GjiudmZ
         qbPHJcL+tvsmUg+w1T3ix1CM7RVNRxxsKU4x6ZgC6FqB3KJZHTkgTbSXc/3dBSqs7eTo
         fdRvlGKSLYLcV/8Ql7EL+Y7Qd/1s4Z/Onongo9LbmQagPGdRKN7vzUGU2kUy5TvAkPhs
         aI/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8rCuEEE7XGyIIDMuQopaApox1N7Je/PpPPB5eNeNHVM=;
        fh=8/LtTEFZMkyo6HKKfVWG8EHmc6NqOwl0bOSFCuWlWxY=;
        b=L3Q4rouYuky/hdiKGMoSHclkIvX7Xg55o/VhqoNEB+5bEdZFz1rptmj4cmyroQBT+g
         gexwyzs9oWsKfOv7zz5Ik6hhPe8vek2Gev/1lAp9BOSg0YpqdUGdxSrVRKM/qJsitfqh
         aSPA9cBd5WMq49aj63QWemNjhE2ceGTVO0K/9Mw2jCldvndEl0/6/Hh+2bGaXQoavLib
         cRX98ZjiRQAUo50VR/RmKvCc9Edgohbwmgmz+62pElB7wpC2jmiI6WJjfXDoraxOJSBX
         B0asoj11Q1re9wCOnCg0LopZLUKcs9EXzzr2Xg+js80xC6xlQLnPLKybtAx90Wtfav7P
         npTQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796183610; x=1796788410; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8rCuEEE7XGyIIDMuQopaApox1N7Je/PpPPB5eNeNHVM=;
        b=OCKXGXGi0f0rXIpCHVdCLpM5KTYfgo+3pPStnDMbmeAAGyTbh3d4jCgi8TnHU6eNrz
         HXaTBCijlgjPJuNKpqktO9Vfn3QjHmpX7te3u1IPBDLV5bjrpBm8xgMC8rue4RRUPOYZ
         8t3hPsRDd4l5j00T9855UArCqKAHl0MSZLIQi+xSNyJklC7AqLtM2p+5oIJyluhb0csH
         kAgPfKGXyjlm/kW/NeuM+YW0+Crff0SqWTjfdDLNPqPbIhY1+LMbParjnA2FN0UoR8aV
         6uk+U5eilF5zuX3zZNbOk0VCGWDCjqI95HwwhDYuWtJfVA34pdUV6WTidovjTW56YLaA
         druA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796183610; x=1796788410;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8rCuEEE7XGyIIDMuQopaApox1N7Je/PpPPB5eNeNHVM=;
        b=qq/46RznUpv4S5VO8DCjinEXkLTrOXrrMIu6cB3lXJRN2Nq2V2nu//mQCydHgyBugB
         kZaW39iD73DQvQWlT1VCsVUfAT0zoUir/koKCTSIMcP7qYbVAdIn44j/jYRD6LQRiKi9
         UvPSzL2aBLP+/bR4QNwglpeW5T4XQym70hyzqSag5nLrDw7+8vL4vQTmri0Xqmro5Okm
         2AwhdegaKDKjcFsqlnD1g/4IwoBSARGqsx+kY2i9DpJrBVf+pKLPU+dw4N6yi00y2XAT
         TIri0yDY1hgpeZpz6dneeQSWaBo0WmfSIaPqkLNUAoBTy1Z5VyJukTZNzyM6ZeFPhYjU
         WKmQ==
X-Forwarded-Encrypted: i=1; AL+hErF3N2CUqJNLLeYQkxGkfc6Gcj8T6jMMuwDofWhbHBot6FQAcPiMj05Qq+8Ynhk1ksxo9Xg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/zZOZ4aRfKouFFNVsdm0RnAQw5zSYqlT1uzWvil7HgxCTn7tTt
	MTOS8UA3GMbx3kcHJzbZRhrF5Pn9JhX+mi3CGS1zWDL1yhZ+QpoJ9HCG43KNoYgGxmWJDAokAf1
	V7wEkt47FvvsOsgXH4dAov0NzwovJjqRerPKD8njy
X-Gm-Gg: AZFdTZfFT8Uv3MvAzS2eX016DIDoiQsbt0W3tHXlodfhvCxvkaKuQ3PAkFdSRVXHDGg
	4DX45fuEb/IgIUIM9CnR31egBDnrI8ce3/Y6+k6YPBaJtTVstECPzoW9Q6SvNCswY0BUdS6HjvS
	UAb886uhZVIqne2LET5JYcP3aIp1jPUjTsD59KKsr5yqNrYdIf82/7JWZizEz85QPtpGf4GFIlL
	e1sAy1a0RaJVJm64G02y1sNqz71DtDtftOYjApwbszzHmzTakbCkG+dVarS1Yjzzstbi5W5XvpW
	7+BdVtL/tHJr2EWiYG3IQbEigwc8ctQqv4T4MJdImTPfxrTdyLGo7QlaE6oO0OgvpVwvolQw+F/
	BPtv8PlOdd2c7qq78fMMmBmK0Y1r7X/jmqwAW5cnaY0Cgh8zq/pHWBSQP8Gf+G55VPjds
X-Received: by 2002:a17:90b:1644:b0:3b0:ae41:2711 with SMTP id
 98e67ed59e1d1-3b41c911824mr38227005a91.24.1796183609731; Tue, 01 Dec 2026
 19:53:29 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124-late-2026-mmap_prepare-v2-0-0b0d99d655f9@kernel.org> <20261124-late-2026-mmap_prepare-v2-6-0b0d99d655f9@kernel.org>
In-Reply-To: <20261124-late-2026-mmap_prepare-v2-6-0b0d99d655f9@kernel.org>
From: Paul Moore <paul@paul-moore.com>
Date: Tue, 1 Dec 2026 22:53:18 -0500
X-Gm-Features: Aa3M54qXNLa11mW5-PL34ooS1lFeTy3AYUCTJ0H2BEELNWwT3VEgSOopmIOJVkY
Message-ID: <CAHC9VhSmBBCFSsG8jXm7fKfPEBLY+sSy4mca3-iwMK2H_Niq8w@mail.gmail.com>
Subject: Re: [PATCH v2 06/13] selinuxfs: convert mmap hooks to mmap_prepare
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Juergen Gross <jgross@suse.com>, 
	Stefano Stabellini <sstabellini@kernel.org>, 
	Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Nicholas Piggin <npiggin@gmail.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Shrikanth Hegde <sshegde@linux.ibm.com>, Haiyang Zhang <haiyangz@microsoft.com>, 
	Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, 
	=?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Jarkko Sakkinen <jarkko@kernel.org>, 
	Dave Hansen <dave.hansen@linux.intel.com>, Thomas Gleixner <tglx@kernel.org>, 
	Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>, Jan Kara <jack@suse.com>, 
	Stephen Smalley <stephen.smalley.work@gmail.com>, =?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>, 
	Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>, 
	Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai <billy_tsai@aspeedtech.com>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Jens Wiklander <jenswi@kernel.org>, 
	Sumit Garg <sumit.garg@kernel.org>, Scott Branden <scott.branden@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Arnd Bergmann <arnd@arndb.de>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Richard Cochran <richardcochran@gmail.com>, 
	David Woodhouse <dwmw2@infradead.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, xen-devel@lists.xenproject.org, 
	linux-kernel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	kvm@vger.kernel.org, linux-hyperv@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-sgx@vger.kernel.org, 
	selinux@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-aspeed@lists.ozlabs.org, linux-arm-msm@vger.kernel.org, 
	op-tee@lists.trustedfirmware.org, netdev@vger.kernel.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 24, 2026 at 9:04=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@kernel.o=
rg> wrote:
>
> Move from the deprecated mmap hook to the new mmap_prepare hook for the
> policy and status files.
>
> The policy file only sets VMA flags and operations. The status file remap=
s
> a single page, so use the PFN remap mmap action to do so.
>
> Acked-by: Paul Moore <paul@paul-moore.com>
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> ---
>  security/selinux/selinuxfs.c | 24 +++++++++++-------------
>  1 file changed, 11 insertions(+), 13 deletions(-)

Similar to the vma_flags_t patch, I didn't see this get picked up so I
just merged it into the selinux/dev branch.  If you are merging this
via another route let me know so I can drop it.

--=20
paul-moore.com
