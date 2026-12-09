Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828010;
	b=eabCkYf5n2vKqbKjzslCloOLoEfOzrtJ9Pa3bzYIsdeDu5PLYqOE2i/TJiEaZb47ZhKL
	 c4z5r0Tx66el4WjdHi5B2GYya9+YwizKBl1o6/S4Dr03Z0TJfAWdwkw6F8jYz9BHkXYk8
	 TQVHVIMw+7IrZvIKEe9QmWCJ+rs9aqdt9u2/q7chehmXXM4mVLDmO8M8lP7i9nHgnXYHz
	 CplqJbBTMk8jGjhzEKw71pEJwvWj+huvwVFo9dqUZVW8Qul5/sQ0VSabBKDGe3wsN5376
	 EgqxSiU30gqk3I6vQnJd6QQhnXphfxhWsxTgeYWUKjiT+NG/tix+5+D1+k5SqsE6gng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828010;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=0Ro3VAXec/a/pbycHT0fToOAlhVOsDjNIjxsK6x7Do0=;
	b=ETigHwt2+G7/0Ys8wZvrB3oki7zJ3YWu+VEkO3HUAjrc79h4Xetuoh1wZvj5wKoGGkQl
	 HkE57KbbQMNApiX6+s80dZ2bG2wZWNnvPrMHehdWIxzf7cFnTmD9/kXBltu885rxWHgQQ
	 UYRV2DGMZgwvfIv2Uvokk9vHjJT0FJfoWD9LZtb1qza7cKSy33ZSolxCQAyUSMooYTN1P
	 ZPrVyE9VG4QLH47FgyVduJ9YFMNMTDHopbrXqMIMvORhmpBr2+zzrSfU4h2z4QmXw7E0b
	 bRCRyZtH3nS715k3MknS97YDthDDWA5OPlY7ywHU4n5CL2Q0kQPlv07WohrV1rf7tTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HTTDcqDv;
	arc=none smtp.remote-ip=95.215.58.30
Received: from mta1.migadu.com (out-30.mta1.migadu.com [95.215.58.30])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2261606B520
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 14:53:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2261606B520
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HTTDcqDv
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=0Ro3VAXec/a/pbycHT0fToOAlhVOsDjNIjxsK6x7Do0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796828007; v=1; x=1797432807;
 b=HTTDcqDvXukQIZWxU4VXq9k6kcfTv8cjpjaAgiNcpoEyaIvPWgDBTpoz6/+jYJd60QxbDkBp
 pWqolgXq5/JeDBELrwTzLKK7p6m5nIyLjhNICzRNuVTtVwtC56Qcu93cdXEsFopLDBpfD/w1vgl
 8hfQexhufhcfudqzWeWdGeIM=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e902860f89e431d5;
	Wed, 09 Dec 2026 14:53:27 +0000
X-Mizu-Trace-ID: e902860f89e431d5
X-Migadu-Flow: FLOW_OUT
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b869ea8224so13061a12.0
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 06:53:26 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEHCvzuW+fjOVos2qE0m1mNu3b5el6JWf7ODzzjERVqr5/ucmXDRPvlTL/7gIc4G76Xhnw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFrTRImHraadfPSq498ZSjmwJAGIQKS/hmIDpINzuAOIp0+p1/1
	wruJoNlQTnEwm3WokOc4zrYl2mzlqZO8SICiwH73L7Td23EGaR/ydE2HmjabHURhcfbiu6I/7fn
	O93XP8ELOb/eg4pSSWCjPEFLQAcMRVSMJS4nKpTgU
X-Received: by 2002:a05:6402:23c3:b0:6bb:c9ea:bb82 with SMTP id
 4fb4d7f45d1cf-6beed037b27mr45821a12.2.1796828005496; Wed, 09 Dec 2026
 06:53:25 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260928152507.2116110-1-fuad.tabba@linux.dev>
 <20260928152507.2116110-3-fuad.tabba@linux.dev> <axlmAlb8ILqZKDph@gremlin>
In-Reply-To: <axlmAlb8ILqZKDph@gremlin>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Wed, 9 Dec 2026 14:52:48 +0000
X-Gmail-Original-Message-ID: <CA+EHjTwRxpe_8dWhuLfrGWf2Q3s1Yn12Bx8ZKgTd3fLk8F3MgQ@mail.gmail.com>
X-Gm-Features: Aa3M54qgXjQcVNAtotTtPZ4YAQCe7LBzmv6_zN4oN1EoiE3llxn1LVy0z4IPU7g
Message-ID: <CA+EHjTwRxpe_8dWhuLfrGWf2Q3s1Yn12Bx8ZKgTd3fLk8F3MgQ@mail.gmail.com>
Subject: Re: [PATCH v1 02/10] KVM: arm64: nv: Don't WARN on an invalid VTCR_EL2
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Steffen Eiden <seiden@linux.ibm.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Jing Zhang <jingzhangos@google.com>, Karl Mehltretter <kmehltretter@gmail.com>, kvm@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Lorenzo,

On Wed, 09 Dec 2026 14:40:56 +0000, "Lorenzo Stoakes (ARM)"
<ljs@kernel.org> wrote:
[...]
> I think Mark said he wanted you to split this up, but since this is easily
> repro, could you possibly prioritise this one and send it out separately as
> a single fixup at least to address this since it's quite easily repro?
>
> Feel free to add:
>
> Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
>
> To it.

Thanks a lot for testing this and for the review. I'll send this patch
on its own soon, and the rest of the series in the next cycle.

Cheers,
/fuad
