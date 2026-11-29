Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795970409;
	b=PJukM5hf0sKgB5rS5yBP5uYmigj4cs+BmhDz0s6kQaWsaIkDKti58tKajgo/cv+7MXC6
	 NX9I1vFYo7wf9v+lCAQzNFVRdrklsaNgg4+iSozg2KfMPpu12TF9OjiIT4iGeJCNes3rq
	 RoZgUC5M6lpZeyM5Ns/LUZKrqp+mDev0mFJr/rqV6mRXfzzUrSiV6Y3e1vKZUSpgHPyIt
	 v1zbx+eOF6DfEHV11Cb89LI8thcQYvB+mFDFEzvJQigy4iQPYZ211+Po95Ck3HrDQ5DnD
	 BJDfGpdaKpWW/87JXnRvj24m2kA9pUoScnnaTwY3NSoJQGlP+kE3VH+SvD1/uiINpnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795970409;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3K5b3RiKjmie0x7HpU4UpqB/O7CyY/0daDyWYAg+uzk=;
	b=Lpy9V3Hf+l9fdzIjbsJSVhZWHGl/Lr6NIIOzBCAPrgirSic8y6bAlFns2Ss6MgpQX22m
	 a+Cr7Pb3fdm2YiVnNUj9BFgReSQ/PCKn/p1RGUxx+gkDJLCcj9Z4TMsHkw7UJ6qMBopgt
	 HfPnLZzg5SVO1wFLPjZuHNjzNWgRtRpb/wN+37q/tDvbEPANHE8qVqmcrKJPXCaxUBLh1
	 5MtjApRP3HIEKxmypt5nIVNFLp5dgjGHORwScvdNxAiX3CD4a4OrUIqGBWJpF/61XhVp0
	 pGFeVmkFEzISDmXKHWcpL2vhR23WBPDYD48+wAocbmYZcK9Pi3y6vLJ6uyuh20Fa1Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ca6RAqMD;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8717A606A31C
	for <kvm@vger.kernel.org>; Sun, 29 Nov 2026 16:40:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8717A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ca6RAqMD
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-386cf1041cdso8024102eec.0
        for <kvm@vger.kernel.org>; Sun, 29 Nov 2026 08:40:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795970409; x=1796575209; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3K5b3RiKjmie0x7HpU4UpqB/O7CyY/0daDyWYAg+uzk=;
        b=ca6RAqMDKKMVzbHlFZ2v59aLPQ5wvldMquwzVHpE1wTMGL9yC+nszYsigbyXi3Mz8E
         abiW+FllOMNoIPwm9ZjlirkfREzVFWupTGYHCKGWtX5sJUi3cpIriCNqJ6M5uDC6wtnH
         9mAoER8h+wqVRfLYFYMZwoHshHZ4cpeF8ZWE5m7dkbN9//dliJWwS+axtLG2WOxGJZc+
         rMYm1EBHVbXO2WlhmvWGPHVlqQqLXfG1mDw1XqAp35zLaqX6ISlc+NX/h3KkrN4oDMaF
         5S4iwuZxu28hxqruQ/dTKjYnQdZ4s4ndlh5UJ/iI3Drbcvuxww+lSzQ7cYla0T/GXYJU
         XT0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795970409; x=1796575209;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3K5b3RiKjmie0x7HpU4UpqB/O7CyY/0daDyWYAg+uzk=;
        b=XCF3d3tADkFIrm6THRdIQpQaoBJNeYUiRqXIi4QqTzpqUCcjuuubNUAwObaIehKZCQ
         0IUxFyhX96XAvewbsoinxElp3GFqDR4tL3PeEJMxftsoPxaqrSX9V+Bk07scFNh6Hfpm
         OcelnSxHuBa/0IQsRTU7S4fco0AkBZWMb2I9DqxqIgx+EWO+Q3K0+P1vSQZx96Nlabdt
         xmnO1muknxwcNZ6DT8kw/979oe/6ZIOQheR64Ga0U+tFFMEvP1z22w5PekyfIn+Q3cnw
         /SjhKE4p+OS/PU92NCvz9FpZ+YkJOuyQtworJKB5MbC28qlcnSoyinr+4mBUIF/GTHCM
         /zlA==
X-Forwarded-Encrypted: i=1; AL+hErENWUpZ5CF4014i0s/4EpmdB26P4LBVxYr8YHCAmdAthvdBxCI1wd2VEELMOjLKR2531PY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9XB9t8TWH+3yYzFW8L3kZyRd3TkbL2Y2dlK/w07CRHoZDSUjsZ
	swjStfP8z/J3PtQ2WTGOv9LuHvVoJGlFWwkBfQSUAR/c6wS3NT6cSXMp
X-Gm-Gg: AZFdTZfCeI/NqN/1QLpVbJkuQWbb03EfTLC7zbYXJxD4O4sTXx9hBWDytjXkl8uq0Ac
	5aOvipNrhLaRHYmhl5OoxwVy9bZxSkFX0UB+PUbIHdkJc2zkTZrD6NKe2DkajTH7d8unitdJMhs
	yVHn3Sj+0dUi/mhLEWBqvoh+d174vjdjcdnPxpsbHtZcxzsTpsFKyHKtWalT0jkAd/w7ww20z2Z
	OaT0ZKEl9B7e7QNh06g6PChBUnE1Z2UQ/vHuUyd9Oy5c9dmOy5DKSy9Qt8cRG/Te2VdrgPq/O8M
	vvlacacazKTQWMkD1i6vViakc8zz1CRtj9kGjP+6mQVKoeUhCa3izDN53fmJdyTEDgaTL+piqE0
	rmN+f57SdW2UAgMRgsuohtWfgU9pRuSsA864oDwmoAo2KiXuXdKubinO0su0UV7n/k74yCnzE9E
	lClNeWzSlfMkq9SkgvsPTUfbXgena63BDNJ8MqPzPWSb4uxe+jvGUuEby0r94gLyD6woQnPLEKR
	CTJOigZOj6kJCXt4sWFKUClQ/4C7Yu5Io07pwylDBVuPHoCv5iSJ+BxeWHc+2CaGWF5lcpu1myN
	fDhXbs6XYdR9CRmuL0hv7UMz+3uNzYmh6e3hIq946eN+BP+zBH3lFJXHTVEotsVWH34bUdtWO+V
	x+pd3KBUnsMZMs81e
X-Received: by 2002:a05:7300:1909:b0:383:f646:9feb with SMTP id 5a478bee46e88-3856c4b8304mr45182748eec.2.1795970408517;
        Sun, 29 Nov 2026 08:40:08 -0800 (PST)
Received: from dev ([223.181.113.251])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm51901718eec.17.2026.11.29.08.39.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 08:40:07 -0800 (PST)
From: Tanish Desai <tanishdesai37@gmail.com>
To: dwmw2@infradead.org
Cc: joro@8bytes.org,
	pbonzini@redhat.com,
	seanjc@google.com,
	thomas.lendacky@amd.com,
	ashish.kalra@amd.com,
	michael.roth@amd.com,
	nsaenz@amazon.com,
	anelkz@amazon.de,
	James.Bottomley@HansenPartnership.com,
	huibo.wang@amd.com,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	kvmarm@lists.linux.dev,
	loongarch@lists.linux.dev,
	linux-mips@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	kvm-riscv@lists.infradead.org,
	x86@kernel.org,
	coconut-svsm@lists.linux.dev,
	joerg.roedel@amd.com,
	hmushi@amazon.co.uk,
	snambakam@linux.microsoft.com,
	dwmw@amazon.co.uk
Subject: Re: [PATCH 17/16] Documentation: kvm: Renumber KVM_CREATE_PLANE and restore the kvm_run label
Date: Sun, 29 Nov 2026 22:09:55 +0530
Message-ID: <20261129163955.17613-1-tanishdesai37@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261113002948.53522-1-dwmw2@infradead.org>
References: <20261113002948.53522-1-dwmw2@infradead.org>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

David Woodhouse wrote:
> -.. _kvm_run:
> -
>  .. _KVM_CREATE_PLANE:
>  
> -4.145 KVM_CREATE_PLANE
> +4.147 KVM_CREATE_PLANE
>  ----------------------
[...]
> +.. _kvm_run:
> +
>  5. The kvm_run structure
>  ========================

I hit the same kvm_run label problem while reviewing patch 08:
with the original placement, the :ref:`kvm_run` in the
KVM_CAP_SYNC_REGS section rendered as "4.145 KVM_CREATE_PLANE".
Moving the label back above section 5 fixes it in an htmldocs
build, and 4.147 is the next free number after
4.146 KVM_SET_MEMORY_ATTRIBUTES2 in current mainline.

Reviewed-by: Tanish Desai <tanishdesai37@gmail.com>
